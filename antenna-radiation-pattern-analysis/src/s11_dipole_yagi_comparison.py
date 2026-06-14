import pandas as pd
import matplotlib.pyplot as plt

# ==========================================
# 1. AYARLAR
# ==========================================
# Dosya isimlerini buraya yazıyoruz
file_yagi = '2800.csv'
file_dipole = '2800.2DIPOLE.csv'


# ==========================================
# 2. VERİ OKUMA FONKSİYONU
# ==========================================
def parse_fieldfox_data(filename):
    data = []
    try:
        with open(filename, 'r') as f:
            lines = f.readlines()

        is_data = False
        for line in lines:
            line = line.strip()
            # Veri 'BEGIN' satırından sonra başlar
            if line == 'BEGIN':
                is_data = True
                continue
            # 'END' görünce durur
            if line == 'END':
                break

            if is_data:
                try:
                    # Virgülle ayrılmış veriyi (Frekans, Değer) al
                    parts = line.split(',')
                    if len(parts) >= 2:
                        freq = float(parts[0])
                        val = float(parts[1])
                        data.append([freq, val])
                except ValueError:
                    continue

        if not data:
            return None

        df = pd.DataFrame(data, columns=['Frequency', 'RL'])

        # Frekansı GHz'e çevir (Eğer Hz ise)
        if df['Frequency'].mean() > 1e6:
            df['Freq_GHz'] = df['Frequency'] / 1e9
        else:
            df['Freq_GHz'] = df['Frequency']

        # Return Loss (RL) pozitif gelir, S11 negatiftir -> S11 = -RL
        df['S11_dB'] = -df['RL']

        return df
    except FileNotFoundError:
        print(f"HATA: '{filename}' bulunamadı.")
        return None


# ==========================================
# 3. VERİLERİ YÜKLE
# ==========================================
df_yagi = parse_fieldfox_data(file_yagi)
df_dipole = parse_fieldfox_data(file_dipole)

# ==========================================
# 4. GRAFİK ÇİZİMİ
# ==========================================
plt.figure(figsize=(10, 6))

# Yagi Çizimi
if df_yagi is not None:
    plt.plot(df_yagi['Freq_GHz'], df_yagi['S11_dB'], label='Yagi-Uda (2800.csv)', color='blue', linewidth=2)
    # Min Nokta
    min_idx = df_yagi['S11_dB'].idxmin()
    min_freq = df_yagi.loc[min_idx, 'Freq_GHz']
    min_val = df_yagi.loc[min_idx, 'S11_dB']
    plt.plot(min_freq, min_val, 'bo')
    plt.text(min_freq, min_val - 2, f'{min_freq:.3f} GHz\n{min_val:.2f} dB', color='blue', ha='center')

# Dipol Çizimi
if df_dipole is not None:
    plt.plot(df_dipole['Freq_GHz'], df_dipole['S11_dB'], label='Dipole (2800.2DIPOLE.csv)', color='red', linestyle='--',
             linewidth=2)
    # Min Nokta
    min_idx = df_dipole['S11_dB'].idxmin()
    min_freq = df_dipole.loc[min_idx, 'Freq_GHz']
    min_val = df_dipole.loc[min_idx, 'S11_dB']
    plt.plot(min_freq, min_val, 'ro')
    plt.text(min_freq, min_val - 2, f'{min_freq:.3f} GHz\n{min_val:.2f} dB', color='red', ha='center')

# Sınır Çizgisi (-10 dB)
plt.axhline(y=-10, color='black', linestyle=':', label='-10 dB Threshold')

# Ayarlar
plt.title('S11 Reflection Coefficient Parameter Comparison')
plt.xlabel('Frequency (GHz)')
plt.ylabel('Magnitude (dB)')
plt.legend()
plt.grid(True, which='both', linestyle='--', alpha=0.7)
plt.tight_layout()

# Göster
plt.show()