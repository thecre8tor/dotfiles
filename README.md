# Setting Up a Dotfiles Repo with Stow

## 1. Install stow

Add to your `configuration.nix`:

```nix
environment.systemPackages = with pkgs; [
  stow
];
```

Then run:

```bash
sudo nixos-rebuild switch
```

## 2. Set up the repo structure

```bash
mkdir -p ~/dotfiles/helix/.config/helix
cp -r ~/.config/helix/* ~/dotfiles/helix/.config/helix/
```

The directory structure mirrors your home directory — that's how stow knows where to symlink things.

## 3. Remove the original and create symlinks

```bash
rm -rf ~/.config/helix
cd ~/dotfiles
stow helix
```

This creates a symlink from `~/.config/helix` pointing to `~/dotfiles/helix/.config/helix`.

> **Why remove `~/.config/helix`?** Stow creates a symlink at `~/.config/helix` pointing to your dotfiles repo. If the real directory already exists there, stow can't create the symlink — something is already occupying that path. After stow runs, `~/.config/helix` will still work exactly as before — it's just a symlink now instead of a real directory. Helix won't notice any difference.

## 4. Init the git repo

```bash
cd ~/dotfiles
git init
git add .
git commit -m "Add helix config"
```

## 5. Push to GitHub

```bash
git remote add origin git@github.com:yourusername/dotfiles.git
git push -u origin main
```

## Adding more apps later

You can add other apps by creating the same mirrored structure:

```bash
mkdir -p ~/dotfiles/zsh/.config/zsh
mkdir -p ~/dotfiles/git/.config/git
# etc.
```

Then just run `stow <appname>` from `~/dotfiles` and stow handles all the symlinking.
