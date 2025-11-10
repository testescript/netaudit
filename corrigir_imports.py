import os
import re

base_dir = "app"
renames = {
    r"from\s+dashboard": "from app.scripts.dashboard",
    r"import\s+dashboard": "from app.scripts import dashboard",
    r"from\s+create_tables": "from app.scripts.create_tables",
    r"from\s+reset_db": "from app.scripts.reset_db",
}

for root, _, files in os.walk(base_dir):
    for fname in files:
        if not fname.endswith(".py"):
            continue
        path = os.path.join(root, fname)
        with open(path, "r", encoding="utf-8") as f:
            content = f.read()
        original = content
        for pattern, replacement in renames.items():
            content = re.sub(pattern, replacement, content)
        if content != original:
            with open(path, "w", encoding="utf-8") as f:
                f.write(content)
            print(f"✅ Atualizado: {path}")
