# Instalace worktree-create.sh

## Základní instalace
```bash
# 1. Vytvoř adresář (pokud neexistuje)
mkdir -p ~/bin

# 2. Vytvoř script
nano ~/bin/worktree-create.sh

# 3. Vlož obsah scriptu a ulož (Ctrl+O, Enter, Ctrl+X)

# 4. Nastav práva na spuštění
chmod +x ~/bin/worktree-create.sh

# 5. Ověř že ~/bin je v PATH
echo $PATH | grep "$HOME/bin"
```

## Přidání do PATH (pokud potřeba)

Pokud `~/bin` **není** v PATH, přidej do `~/.bashrc`:
```bash
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

## Použití

### Základní použití
```bash
cd ~/projects/pov-master
worktree-create.sh ../pov-feature feature/new-api
```

### Alias pro pohodlnější použití

Přidej alias do `~/.bashrc`:
```bash
echo "alias wt='worktree-create.sh'" >> ~/.bashrc
source ~/.bashrc
```

Pak stačí:
```bash
cd ~/projects/pov-master
wt ../pov-feature feature/new-api
```

## Ověření instalace
```bash
# Zkontroluj že script existuje a je spustitelný
ls -la ~/bin/worktree-create.sh

# Zkus spustit help
worktree-create.sh
```
