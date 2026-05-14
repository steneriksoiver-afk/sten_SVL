import os
import sys
import random
from datetime import datetime

def main():
    if len(sys.argv) < 2:
        print("Viga: Anna kausta nimi argumendina!")
        sys.exit(1)

    dir_path = sys.argv[1]

    if not os.path.isdir(dir_path):
        print(f"Viga: Kausta '{dir_path}' ei eksisteeri!")
        sys.exit(1)

    files = [f for f in os.listdir(dir_path) if os.path.isfile(os.path.join(dir_path, f))]
    
    if not files:
        print("Viga: Kaust on tühi!")
        sys.exit(1)

    random_file = random.choice(files)
    full_path = os.path.join(dir_path, random_file)
    
    # Metaandmed
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    ctime = datetime.fromtimestamp(os.path.getctime(full_path)).strftime("%Y-%m-%d %H:%M:%S")
    name_no_ext, ext = os.path.splitext(random_file)
    ext = ext.replace(".", "")
    parts = name_no_ext.replace("_", ",")
    size = os.path.getsize(full_path)

    line = f"{now} | {ctime} | {random_file} | {parts} | {ext} | {size}\n"

    with open("results.txt", "a") as f:
        f.write(line)

if __name__ == "__main__":
    main()