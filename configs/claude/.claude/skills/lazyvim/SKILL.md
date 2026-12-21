---
name: lazyvim
description: Instant answers about the user's own Neovim/LazyVim setup - keymaps, commands, motions, plugins, options and how to do things in the editor. Use for any "how do I..." or "what does <key> do" question about nvim, vim, LazyVim, <leader> keys, splits, buffers, windows, pickers, search/replace, surround, git hunks, LSP or folding, even if the user only says "in my editor" and never names LazyVim.
effort: low
---

# LazyVim quick answers

The user is mid-edit and wants the keys now. Everything needed for most questions is already on this page, so answer straight from it without calling tools: each lookup costs more time than the answer is worth.

## How to answer

- Lead with the keys, then a few words on what they do. One to three lines is usually right. Skip preamble and follow-up offers.
- Write keys as typed, e.g. `<leader>ff` (leader is Space). Say which mode if it isn't normal mode.
- Give the best one way. Add a second only if it's useful in a different situation.
- Trust this page over what you remember of LazyVim. The keymaps were taken from this user's running nvim, so there's no need to add that you haven't checked their config.
- Read `~/.config/nvim/lua/` only if the question is about the config code itself, or the user says something changed or a key here doesn't work.
- Plain Vim questions (motions, registers, macros, `:s`) can come from your own knowledge, as long as nothing here remaps the key.
- If the answer isn't here and you aren't sure, make one targeted search of `~/.local/share/nvim/lazy/` (installed plugin source; LazyVim's own is in `LazyVim/lua/lazyvim/`). If that doesn't settle it, say so and point to `<leader>sk` (search keymaps) instead of guessing.
- Answer questions only. Edit the config when the user asks for a change; it lives in `~/.config/nvim/lua/`.

**Example**
Q: how do i rename a variable everywhere
A: `<leader>cr` with the cursor on it. Renames it across the project (needs a language server).

## The user's own changes to LazyVim

- `<leader>yp` copies the file's absolute path. `<leader>gq` exits diff mode.
- Completion: `<Tab>` / `<S-Tab>` pick the next/previous item.
- Surround is on `;` instead of `gs`. `f` `F` `t` `T` use flash, so repeat a jump by pressing the same key again, not `;`.
- `g/` opens rip-substitute.
- Python uses the `ty` language server, with inlay hints off.
- The project root is the git repo, then the cwd. "Root" below means that.
- Extras on: yanky, mini-files, dial, toml, test (neotest), mini-surround. Off: bufferline (so no `<leader>bp`-style keys) and nvim-spider.
- Picker and explorer are Snacks, not Telescope or neo-tree. Completion is blink.cmp.

## Keymaps

`L` = `<leader>` (Space). Normal mode unless noted.

**Find / files:** `L Space` or `Lff` files (root) · `LfF` files (cwd) · `Lfg` git files · `Lfr` recent · `LfR` recent (cwd) · `Lfb` or `L,` buffers · `LfB` all buffers · `Lfc` config files · `Lfp` projects · `Lfn` new file · `Le` explorer (root) · `LE` explorer (cwd) · `Lfm` mini.files at current file · `LfM` mini.files (cwd) · `Lft` or `<C-/>` terminal (root) · `LfT` terminal (cwd) · `Lyp` copy absolute path

**Search:** `L/` or `Lsg` grep (root) · `LsG` grep (cwd) · `Lsw` word or selection (root) · `LsW` same (cwd) · `Lsb` lines in buffer · `LsB` grep open buffers · `Lsr` search and replace across files (grug-far) · `g/` search and replace in buffer (rip-substitute, n/x) · `Lss` symbols in file · `LsS` symbols in workspace · `Lsd` diagnostics · `LsD` buffer diagnostics · `Lsk` keymaps · `Lsh` help · `LsC` commands · `Lsc` or `L:` command history · `Ls/` search history · `Ls"` registers · `Lsm` marks · `Lsj` jumps · `Lsu` undo tree · `LsR` resume last picker · `Lst` todos · `LsT` todo/fix/fixme · `Lsq` quickfix · `Lsl` location list · `Lsa` autocmds · `LsH` highlights · `Lsi` icons · `LsM` man pages · `Lsp` plugin spec

**Code / LSP:** `gd` definition · `gr` references · `gI` implementation · `gy` type definition · `gD` declaration · `K` hover · `gK` signature (insert: `<C-k>`) · `gai` incoming calls · `gao` outgoing calls · `Lcr` rename symbol · `LcR` rename file · `Lca` code action (n/x) · `LcA` source action · `Lcf` format (n/x) · `LcF` format injected code · `Lcd` line diagnostics · `Lcs` symbols panel · `LcS` references panel · `Lcl` LSP info · `Lcm` Mason · `]]` `[[` next/prev reference of word

**Diagnostics / lists:** `]d` `[d` diagnostic · `]e` `[e` error · `]w` `[w` warning · `]q` `[q` quickfix or Trouble item · `Lxx` project diagnostics · `LxX` buffer diagnostics · `Lxq` quickfix · `Lxl` location list · `LxQ` `LxL` same in Trouble · `Lxt` todos · `LxT` todo/fix/fixme · `]t` `[t` todo comment

**Git:** `Lgg` lazygit (root) · `LgG` lazygit (cwd) · `Lgs` status · `Lgd` diff hunks · `LgD` diff vs origin · `Lgb` blame line · `Lgf` file history · `Lgl` log · `LgL` log (cwd) · `LgS` stash · `LgB` open in browser · `LgY` copy web link · `Lgi` `LgI` GitHub issues open/all · `Lgp` `LgP` PRs open/all · `Lgq` exit diff mode
Hunks: `]h` `[h` next/prev · `]H` `[H` last/first · `Lghs` stage (n/x) · `Lghu` undo stage · `Lghr` reset (n/x) · `LghS` stage buffer · `LghR` reset buffer · `Lghp` preview · `Lghb` blame line · `LghB` blame buffer · `Lghd` diff this · `LghD` diff vs last commit · `ih` hunk text object

**Buffers / windows / tabs:** `H` `L`(shift+l) or `[b` `]b` prev/next buffer · `Lbb` or `` L` `` last buffer · `Lbd` close buffer · `Lbo` close others · `LbD` close buffer and window · `L-` split below · `L|` split right · `Lwd` close window · `Lwm` or `LuZ` maximize · `<C-h/j/k/l>` move between windows · `<C-arrows>` resize · `L Tab Tab` new tab · `L Tab ]` `L Tab [` next/prev tab · `L Tab d` close tab · `L Tab o` close other tabs · `L Tab f` `L Tab l` first/last tab

**Move / select:** `s` flash jump · `S` flash treesitter select · `r` (operator) remote flash · `R` (o/x) treesitter search · `<C-Space>` grow selection, `<BS>` shrink · `]f` `[f` function · `]c` `[c` class · `]a` `[a` argument (capitals go to the end) · `<A-j>` `<A-k>` move line or selection · `<C-o>` `<C-i>` jump back/forward
Text objects with `a`/`i`: `f` function · `c` class · `o` block/loop/if · `a` argument · `u` function call · `t` tag · `q` quotes · `b` brackets · `g` whole buffer · `d` digits · `e` part of a camelCase word

**Edit:** `;;` add surround (n/x, e.g. `;;iw"`) · `;d` delete surround · `;r` replace surround · `;f` `;F` find · `;h` highlight · `gcc` comment line · `gc` comment (motion or selection) · `gco` `gcO` comment below/above · `Lp` yank history · `[y` `]y` cycle yanks after pasting · `]p` `[p` paste indented below/above · `<C-a>` `<C-x>` increment/decrement (also true/false, dates) · `<C-s>` save (any mode) · `<Esc>` clear search highlight
Completion: `<Tab>` `<S-Tab>` next/prev item or snippet field · `<CR>` accept · `<C-y>` select and accept · `<C-Space>` open menu or docs · `<C-e>` close

**Toggles (`Lu`):** `f` auto format · `F` same, this buffer · `w` wrap · `l` line numbers · `L` relative numbers · `d` diagnostics · `h` inlay hints · `s` spelling · `c` conceal · `g` indent guides · `G` git signs · `p` auto pairs · `z` zen · `D` dimming · `b` dark/light · `a` animations · `S` smooth scroll · `T` treesitter · `C` pick colorscheme · `n` dismiss notifications · `r` redraw and clear search · `i` inspect highlight · `I` inspect tree

**Tests:** `Ltr` nearest · `Ltt` file · `LtT` all · `Ltl` last · `Lts` summary · `Lto` output · `LtO` output panel · `Ltw` watch · `LtS` stop

**Session / misc:** `Lqq` quit all · `Lqs` restore session · `Lql` last session · `LqS` pick session · `Ll` Lazy · `LL` changelog · `Ln` notifications · `L.` scratch buffer · `LS` pick scratch · `L?` keys for this buffer · `LK` keywordprg · `Lsna` message history

**Inside mini.files:** `l` open · `h` up · `=` apply renames, moves and deletes made by editing the text · `g.` hidden files · `gc` set cwd · `<C-w>v` `<C-w>s` open in split · `q` close

**Commands:** `:Lazy` plugins · `:LazyExtras` turn on extras · `:LazyHealth` checks · `:LazyFormat` format · `:Mason` tools · `:LspInfo` · `:ConformInfo` formatters · `:Trouble` · `:Noice` messages

**Options worth knowing:** system clipboard on (except over SSH) · 2-space indent · format on save on · wrap off · folds start open (`za` toggle, `zM` close all, `zR` open all) · case-insensitive search unless you type a capital · undo survives restarts

## Refreshing this page

Only when the user asks, or after they change their nvim config: run `scripts/dump-keymaps.sh` (prints the live keymaps, about 2 seconds), read their files in `~/.config/nvim/lua/` (skip `example.lua`, it's switched off), and update the two sections above. Per-buffer keys (LSP, git hunks, `]f`-style motions) aren't in the dump; they're in LazyVim's `plugins/lsp/init.lua`, `plugins/editor.lua` and `plugins/treesitter.lua`.
