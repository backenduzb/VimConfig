nnoremap <silent> <C-b> :NERDTreeToggle<CR>
nnoremap <leader>n :NERDTreeFind<CR>

nnoremap <C-p> :Files<CR>
nnoremap <leader>f :Rg<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>g :GFiles<CR>
nnoremap <leader>h :History<CR>
nnoremap <C-a> ggVG

set virtualedit=all

inoremap <silent><expr> <CR> pumvisible() ? coc#_select_confirm() : "\<CR>"
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<Tab>"

vnoremap <C-c> "+y
inoremap <C-c> <Esc>"+y

vnoremap <C-x> "+d
inoremap <C-x> <Esc>"+d

inoremap <C-v> <C-o>"+p
vnoremap <C-v> c<C-o>"+p
nnoremap <C-v> "+p

function! OpenSmallTerminal()
    let l:term_buffers = filter(range(1, bufnr('$')), 'getbufvar(v:val, "&buftype") ==# "terminal"')
    for buf in l:term_buffers
        execute 'bdelete! ' . buf
    endfor
    
    let l:term_buf = term_start(&shell, {'hidden': 1})
    
    execute 'botright 10split'
    execute 'buffer ' . l:term_buf
    startinsert
endfunction

function! CheckTerminalClose()
    if &buftype == 'terminal' && !term_getstatus(bufnr('%'))
        bd!
    endif
endfunction

augroup TerminalCheck
    autocmd!
    autocmd CursorHold,CursorHoldI * call CheckTerminalClose()
augroup END

nnoremap <C-`> :call OpenSmallTerminal()<CR>
tnoremap <C-`> <C-\><C-n>:bd!<CR>
tnoremap <Esc> <C-\><C-n>
tnoremap <silent> <C-b> <C-\><C-n>:NERDTreeToggle<CR>:if &buftype == 'terminal' \| startinsert \| else \| wincmd p \| startinsert \| endif<CR>