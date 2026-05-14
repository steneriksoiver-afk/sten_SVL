import os

def main():
    if not os.path.exists("results.txt"):
        print("Viga: results.txt faili ei leitud!")
        return

    stats = {}

    with open("results.txt", "r", encoding="utf-8") as f:
        for line in f:
            parts = line.split(" | ")
            if len(parts) < 6: continue
            
            # Võtame loomisaja ja sealt kuu (YYYY-MM)
            creation_date = parts[1].strip() 
            month = creation_date[:7] 
            
            try:
                size = int(parts[5].strip())
            except ValueError: continue

            if month not in stats:
                stats[month] = {"count": 0, "size": 0}
            
            stats[month]["count"] += 1
            stats[month]["size"] += size

    print(f"{'Kuu':<12} | {'Kogus':<10} | {'Maht (Baitides)':<15}")
    print("-" * 45)
    for month in sorted(stats.keys()):
        print(f"{month:<12} | {stats[month]['count']:<10} | {stats[month]['size']:<15}")

if __name__ == "__main__":
    main()