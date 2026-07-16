# Vesper Geometry and HyDE Gallery Polish Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Apply One Dark's space-efficient window geometry, make the repository public-installation ready, publish it under `KitsuneKode`, and open the official HyDE Gallery contribution pull request.

**Architecture:** Geometry changes remain isolated to `hypr.theme` and explicit validator assertions. Repository presentation is owned by `README.md`, `preview.jpg`, and a small GitHub Actions workflow. Publication uses the existing local Git history, while the Gallery contribution is prepared in a temporary clone so upstream files never enter the theme repository.

**Tech Stack:** Bash, Hyprland configuration, ShellCheck, ImageMagick, Git, GitHub CLI, GitHub Actions, Python, JSON.

## Global Constraints

- Installed and Gallery theme name is exactly `Vesper`.
- Public repository is exactly `https://github.com/KitsuneKode/vesper-hyde-theme`.
- Gallery owner is exactly `https://github.com/KitsuneKode`.
- Geometry is exactly `border_size = 2`, `gaps_in = 4`, `gaps_out = 10`, and `rounding = 2`.
- Preserve all existing Vesper colors, blur settings, group-border states, wallpapers, GTK, Kvantum, terminal palettes, and portable symlinks.
- Do not copy One Dark's shadows, cursor, GTK package, Waybar transparency, or layout override.
- Gallery metadata colors are exactly `#101010` and `#99FFE4`.
- Gallery description is exactly `Near-black Vesper theme with mint, peach, and coral accents.`
- Gallery changes are limited to `Vesper/preview.jpg`, `hyde-themes.json`, and deterministic generated `README.md` changes.
- Do not merge the upstream Gallery pull request.
- Stop before publication if validation fails or a conflicting remote repository or Gallery entry appears.

---

### Task 1: Enforce and apply One Dark geometry

**Files:**
- Modify: `scripts/validate-theme.sh`
- Modify: `Configs/.config/hyde/themes/Vesper/hypr.theme`

**Interfaces:**
- Consumes: existing `fail`, `pass`, and theme-path helpers in `validate-theme.sh`.
- Produces: validator-enforced `4 / 10 / 2` geometry.

- [ ] **Step 1: Add failing geometry assertions**

Add a helper to `scripts/validate-theme.sh`:

```bash
assert_hypr_value() {
    local key="$1"
    local expected="$2"
    local file="$theme_root/hypr.theme"

    grep -Eq "^[[:space:]]*${key}[[:space:]]*=[[:space:]]*${expected}[[:space:]]*$" "$file" ||
        fail "hypr.theme must set ${key} = ${expected}"
}
```

Call it after destination-directive validation:

```bash
assert_hypr_value "border_size" "2"
assert_hypr_value "gaps_in" "4"
assert_hypr_value "gaps_out" "10"
assert_hypr_value "rounding" "2"
pass "One Dark window geometry"
```

- [ ] **Step 2: Run validation and confirm the expected failure**

Run:

```bash
bash scripts/validate-theme.sh
```

Expected: non-zero exit with `FAIL: hypr.theme must set gaps_in = 4`.

- [ ] **Step 3: Apply the geometry**

Change only these values in `hypr.theme`:

```ini
gaps_in = 4
gaps_out = 10
rounding = 2
```

Keep `border_size = 2` and every unrelated line unchanged.

- [ ] **Step 4: Verify and commit**

Run:

```bash
bash scripts/validate-theme.sh
bash scripts/simulate-install.sh
git diff --check
```

Expected: all commands exit zero.

Commit:

```bash
git add scripts/validate-theme.sh Configs/.config/hyde/themes/Vesper/hypr.theme
git commit -m "style: tighten Vesper window geometry"
```

---

### Task 2: Rewrite the README and add repository CI

**Files:**
- Modify: `README.md`
- Create: `.github/workflows/validate.yml`
- Modify: `scripts/validate-theme.sh`

**Interfaces:**
- Consumes: public repository URL and existing validation commands.
- Produces: accurate public installation documentation and automated checks.

- [ ] **Step 1: Add failing repository-presentation checks**

Add these required files and content checks to `validate-theme.sh`:

```bash
[[ -f "$repo_root/README.md" ]] || fail "missing README.md"
[[ -f "$repo_root/.github/workflows/validate.yml" ]] ||
    fail "missing GitHub validation workflow"

grep -Fq 'https://github.com/KitsuneKode/vesper-hyde-theme' "$repo_root/README.md" ||
    fail "README must include the public repository URL"
grep -Fq 'gaps_in = 4' "$repo_root/README.md" ||
    fail "README must document Vesper geometry"
grep -Fq 'bash scripts/validate-theme.sh' "$repo_root/.github/workflows/validate.yml" ||
    fail "workflow must run theme validation"
pass "repository documentation and CI contract"
```

- [ ] **Step 2: Run validation and confirm the expected failure**

Run:

```bash
bash scripts/validate-theme.sh
```

Expected: non-zero exit with `FAIL: missing GitHub validation workflow`.

- [ ] **Step 3: Rewrite README.md**

Use the `create-readme` skill. The final README must contain:

1. title and one-sentence Vesper description;
2. `preview.jpg`;
3. compact feature bullets;
4. palette table;
5. public install commands:

```bash
hydectl theme import \
    --name Vesper \
    --url https://github.com/KitsuneKode/vesper-hyde-theme
hydectl theme set Vesper
```

6. cloned-development commands with `just`;
7. a geometry block containing:

```ini
border_size = 2
gaps_in = 4
gaps_out = 10
rounding = 2
```

8. accurate supported and deliberately untouched surfaces;
9. wallpaper list and defaults;
10. validation and GTK-rebuild commands;
11. attribution and GPL-3.0 explanation;
12. a Gallery section that initially says submission is being prepared.

- [ ] **Step 4: Add GitHub Actions**

Create `.github/workflows/validate.yml`:

```yaml
name: Validate theme

on:
  push:
    branches: [main]
  pull_request:

permissions:
  contents: read

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install validation tools
        run: sudo apt-get update && sudo apt-get install -y imagemagick shellcheck
      - name: Check shell scripts
        run: |
          bash -n scripts/*.sh
          shellcheck scripts/*.sh
      - name: Validate theme package
        run: bash scripts/validate-theme.sh
      - name: Simulate installation
        run: bash scripts/simulate-install.sh
```

- [ ] **Step 5: Verify and commit**

Run:

```bash
bash -n scripts/*.sh
shellcheck scripts/*.sh
bash scripts/validate-theme.sh
bash scripts/simulate-install.sh
git diff --check
```

Expected: all commands exit zero.

Commit:

```bash
git add README.md .github/workflows/validate.yml scripts/validate-theme.sh
git commit -m "docs: prepare Vesper for public installation"
```

---

### Task 3: Publish the theme repository

**Files:**
- Modify Git metadata only: `origin` remote.

**Interfaces:**
- Consumes: clean validated `main` branch.
- Produces: public `KitsuneKode/vesper-hyde-theme` repository.

- [ ] **Step 1: Recheck remote availability**

Run:

```bash
gh repo view KitsuneKode/vesper-hyde-theme --json nameWithOwner,url,visibility
```

Expected before creation: repository not found. If it exists, stop and verify it
is the intended empty or matching repository.

- [ ] **Step 2: Verify publication gate**

Run:

```bash
bash scripts/validate-theme.sh
test -z "$(git status --short)"
test "$(git branch --show-current)" = "main"
```

Expected: all commands exit zero.

- [ ] **Step 3: Create and push the public repository**

Run:

```bash
gh repo create KitsuneKode/vesper-hyde-theme \
    --public \
    --source=. \
    --remote=origin \
    --push \
    --description "A near-black Vesper theme for HyDE with mint, peach, and coral accents."
```

- [ ] **Step 4: Verify publication**

Run:

```bash
gh repo view KitsuneKode/vesper-hyde-theme \
    --json nameWithOwner,url,visibility,defaultBranchRef
git remote -v
git ls-remote origin
```

Expected:

```text
nameWithOwner: KitsuneKode/vesper-hyde-theme
visibility: PUBLIC
default branch: main
```

---

### Task 4: Submit Vesper to HyDE Gallery

**Files in temporary Gallery clone:**
- Create: `Vesper/preview.jpg`
- Modify: `hyde-themes.json`
- Modify: `README.md`

**Interfaces:**
- Consumes: public theme repository and `preview.jpg`.
- Produces: upstream Gallery pull request targeting `master`.

- [ ] **Step 1: Recheck for conflicts**

Run:

```bash
gh api -H 'Accept: application/vnd.github.raw+json' \
    repos/HyDE-Project/hyde-gallery/contents/hyde-themes.json |
    jq -e '.[] | select(.THEME == "Vesper")'
```

Expected: exit 1 with no output. Any matching entry is a stop condition.

- [ ] **Step 2: Create or reuse the Gallery fork**

Run:

```bash
gh repo fork HyDE-Project/hyde-gallery --clone=false
```

If the fork already exists, continue without changing its default branch.

- [ ] **Step 3: Clone and branch in a temporary directory**

Run:

```bash
gallery_dir="$(mktemp -d /tmp/vesper-gallery.XXXXXX)"
git clone https://github.com/KitsuneKode/hyde-gallery.git "$gallery_dir"
git -C "$gallery_dir" remote add upstream https://github.com/HyDE-Project/hyde-gallery.git
git -C "$gallery_dir" fetch upstream master
git -C "$gallery_dir" switch -c add-vesper-theme upstream/master
```

- [ ] **Step 4: Add preview and metadata**

Copy `preview.jpg` to `$gallery_dir/Vesper/preview.jpg`.

Append the exact metadata object using `jq`:

```bash
jq '. + [{
  "THEME": "Vesper",
  "LINK": "https://github.com/KitsuneKode/vesper-hyde-theme",
  "OWNER": "https://github.com/KitsuneKode",
  "DESCRIPTION": "Near-black Vesper theme with mint, peach, and coral accents.",
  "COLORSCHEME": ["#101010", "#99FFE4"]
}]' "$gallery_dir/hyde-themes.json" > "$gallery_dir/hyde-themes.json.new"
mv "$gallery_dir/hyde-themes.json.new" "$gallery_dir/hyde-themes.json"
```

- [ ] **Step 5: Regenerate and inspect Gallery README**

Run:

```bash
(cd "$gallery_dir" && python generate_readme.py)
jq empty "$gallery_dir/hyde-themes.json"
git -C "$gallery_dir" diff --check
git -C "$gallery_dir" status --short
```

Expected changed paths:

```text
README.md
Vesper/preview.jpg
hyde-themes.json
```

If the generator changes other files, restore those unrelated files before
continuing.

- [ ] **Step 6: Commit, push, and open the pull request**

Run:

```bash
git -C "$gallery_dir" add README.md Vesper/preview.jpg hyde-themes.json
git -C "$gallery_dir" commit -m "Add Vesper theme"
git -C "$gallery_dir" push -u origin add-vesper-theme
gh pr create \
    --repo HyDE-Project/hyde-gallery \
    --head KitsuneKode:add-vesper-theme \
    --base master \
    --title "Add Vesper theme" \
    --body "Adds Vesper, a near-black HyDE theme inspired by the Omarchy Vesper palette. It includes mint, peach, and coral accents, complete GTK and Kvantum assets, Kitty and Ghostty themes, and ten validated 4K wallpapers."
```

- [ ] **Step 7: Verify the pull request**

Run:

```bash
gh pr view \
    --repo HyDE-Project/hyde-gallery \
    --json url,state,headRefName,headRepositoryOwner,baseRefName,title,files
```

Expected:

- state `OPEN`;
- head `add-vesper-theme`;
- owner `KitsuneKode`;
- base `master`;
- title `Add Vesper theme`;
- only `README.md`, `Vesper/preview.jpg`, and `hyde-themes.json`.

---

### Task 5: Link the Gallery submission and run final verification

**Files:**
- Modify: `README.md`

**Interfaces:**
- Consumes: the open Gallery PR URL.
- Produces: final public repository state linked to its submission.

- [ ] **Step 1: Replace temporary Gallery wording**

Update the README Gallery section to link:

- official Gallery:
  `https://hydeproject.pages.dev/en/theming/gallery/`;
- the exact open pull-request URL returned by Task 4.

- [ ] **Step 2: Run complete local verification**

Run:

```bash
bash -n scripts/*.sh
shellcheck scripts/*.sh
bash scripts/validate-theme.sh
bash scripts/simulate-install.sh
git diff --check
```

Run the isolated real importer against a temporary HOME and verify:

```text
Vesper/hypr.theme exists
Vesper/wall.set is a link
Vesper/wall.hyprlock.png is a link
Vesper-Gtk/index.theme exists
```

- [ ] **Step 3: Commit and push the final README**

Run:

```bash
git add README.md docs/superpowers/plans/2026-07-16-vesper-gallery-polish.md
git commit -m "docs: link HyDE Gallery submission"
git push origin main
```

- [ ] **Step 4: Verify public and local final state**

Run:

```bash
gh repo view KitsuneKode/vesper-hyde-theme --json url,visibility,defaultBranchRef
gh pr view --repo HyDE-Project/hyde-gallery --json url,state,files
git status --short
git log -5 --oneline --decorate
```

Expected:

- theme repository is public on `main`;
- Gallery PR is open with three intended files;
- local worktree is clean.
