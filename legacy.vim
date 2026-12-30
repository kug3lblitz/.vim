set nocompatible
filetype plugin indent on
syntax enable

set mouse=
set ruler
set nu

function! s:CleanBlame()
    let l:line = line('.')
    let l:file = expand('%')
    let l:raw = system('git blame -L ' . l:line . ',' . l:line . ' --date=relative ' . l:file)

    if v:shell_error
        echo "Not a git repository"
        return
    endif

    let l:match = matchlist(l:raw, '\(\k\+\).*(\(.\{-}\)\s\+\(\d\+.\{-}ago\)\s\+\d\+)')

    if len(l:match) > 0
        echo strpart(l:match[1], 0, 7) . ' • ' . l:match[2] . ' • ' . l:match[3]
    else
        echo "Not committed yet"
    endif
endfunction

nnoremap <silent> gb :call <SID>CleanBlame()<CR>

set background=dark
colorscheme molokai
set noswapfile

let g:EasyMotion_leader_key = '<Leader>'

set tabstop=4
set shiftwidth=4
set expandtab

set listchars=tab:}.,trail:≠,nbsp:•,precedes:…,extends:↲

set laststatus=2
set termguicolors
let g:airline_theme='powerlineish'
set t_Co=256
set cursorline

if executable('rg')
  let g:ctrlp_user_command = 'rg %s --files --color=never --glob ""'
  let g:ctrlp_use_caching = 0
endif

let g:airline_powerline_fonts = 0
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

let g:airline_left_sep = '▶ '
let g:airline_right_sep = '◀'
let g:airline_symbols.linenr = '¶'
let g:airline_symbols.branch = '⎇'
let g:airline_symbols.paste = '∥'
let g:airline_symbols.whitespace = 'Ξ'
let g:tmuxline_powerline_separators = 0

if has('nvim')
  lua << EOF
local ok, blink = pcall(require, 'blink.cmp')
if ok then
  blink.setup({
    keymap = { preset = 'default' },
    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },
    },
  })
end
EOF
endif
