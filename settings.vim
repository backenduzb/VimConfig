let mapleader=" "

set number
set relativenumber
set cursorline
set showcmd
set wildmenu
set noreadonly

set tabstop=4
set shiftwidth=4
set expandtab
set smartindent

set ignorecase
set smartcase
set incsearch
set hlsearch

set backspace=indent,eol,start
set virtualedit=onemore
set mouse=a
set clipboard=unnamedplus
set colorcolumn=
let g:coc_disable_signs = 1

syntax on
set termguicolors

set shortmess+=I

autocmd BufRead,BufNewFile * if &buftype == '' | setlocal noreadonly | setlocal modifiable | endif

command! Scratch enew | setlocal buftype=nofile bufhidden=wipe noswapfile modifiable

function! VimSplash()
    let g:splash_buffer = bufnr('%')

    setlocal buftype=nofile
    setlocal bufhidden=wipe
    setlocal noswapfile
    setlocal nobuflisted
    setlocal nonumber
    setlocal norelativenumber
    setlocal nocursorline
    setlocal modifiable

    silent! %delete _

    let width = &columns
    let height = &lines

    let art = [
        \ "██╗   ██╗██╗███╗   ███╗",
        \ "██║   ██║██║████╗ ████║",
        \ "██║   ██║██║██╔████╔██║",
        \ "╚██╗ ██╔╝██║██║╚██╔╝██║",
        \ " ╚████╔╝ ██║██║ ╚═╝ ██║",
        \ "  ╚═══╝  ╚═╝╚═╝     ╚═╝"
    \ ]

    let greeting = "こんにちは!"
    let help = ":e file  •  :q quit  •  Ctrl+B NERDTree"

    let total_height = len(art) + 4
    let pad_top = (height - total_height) / 2
    if pad_top < 0 | let pad_top = 0 | endif

    call setline(1, repeat([''], pad_top))

    for l in art
        let pad = (width - strdisplaywidth(l)) / 2
        if pad < 0 | let pad = 0 | endif
        call append('$', repeat(' ', pad) . l)
    endfor

    call append('$', '')

    let gpad = (width - strdisplaywidth(greeting)) / 2
    if gpad < 0 | let gpad = 0 | endif
    call append('$', repeat(' ', gpad) . greeting)

    call append('$', '')

    let hpad = (width - strdisplaywidth(help)) / 2
    if hpad < 0 | let hpad = 0 | endif
    call append('$', repeat(' ', hpad) . help)

    setlocal nomodifiable
    normal! gg
endfunction

augroup VimSplash
    autocmd!
    autocmd VimEnter * if argc() == 0 | call VimSplash() | endif
augroup END

augroup CloseSplash
    autocmd!
    autocmd BufReadPre * if exists('g:splash_buffer')
        \ && bufnr('%') != g:splash_buffer
        \ && bufexists(g:splash_buffer) |
        \ execute 'bwipeout ' . g:splash_buffer |
        \ unlet g:splash_buffer |
        \ endif
augroup END