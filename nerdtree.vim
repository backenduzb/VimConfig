let g:NERDTreeWinSize=28
let g:NERDTreeShowHidden=1
let g:NERDTreeChDirMode=2

let g:NERDTreeMinimalUI=1
let g:NERDTreeMinimalMenu=1

let g:NERDTreeDirArrowExpandable = '┃'
let g:NERDTreeDirArrowCollapsible = '┗ '


let g:NERDTreeIgnore = ['^\.git$[[dir]]', '^\.zed$[[dir]]', '^\.vscode$[[dir]]', '^\.idea$[[dir]]']

let g:NERDTreeCascadeSingleChildDir = 0
let g:NERDTreeDirArrows = 1
autocmd FileType nerdtree setlocal conceallevel=3
autocmd FileType nerdtree syntax match NERDTreeDirSlash #/# containedin=NERDTreeDir conceal

autocmd FileType nerdtree nnoremap <buffer> <C-n> :call nerdtree#ui_glue#invokeKeyMap("m")<CR>a
autocmd FileType nerdtree nnoremap <buffer> <C-M-n> :call nerdtree#ui_glue#invokeKeyMap("m")<CR>A
autocmd FileType nerdtree nnoremap <buffer> <M-n> :call nerdtree#ui_glue#invokeKeyMap("m")<CR>A
autocmd FileType nerdtree nnoremap <buffer> <C-d> :call nerdtree#ui_glue#invokeKeyMap("m")<CR>d
autocmd FileType nerdtree nnoremap <buffer> <C-s> :call nerdtree#ui_glue#invokeKeyMap("m")<CR>r

function! s:nerd_black_white_style()

  highlight NERDTreeDir guifg=#9a9a9a ctermfg=247 gui=bold cterm=bold
  highlight NERDTreeClosable guifg=#ffffff ctermfg=15
  highlight NERDTreeOpenable guifg=#888888 ctermfg=102

  highlight NERDTreeFile guifg=#e0e0e0 ctermfg=254
  highlight NERDTreeExecFile guifg=#ffffff ctermfg=15 gui=bold cterm=bold

  highlight NERDTreeUp guifg=#555555 ctermfg=240
  highlight NERDTreePart guifg=#444444 ctermfg=238
  highlight NERDTreePartFile guifg=#444444 ctermfg=238

  highlight NERDTreeCurrentNode guifg=#ffffff ctermfg=15 guibg=#262626 ctermbg=235 gui=bold cterm=bold
  highlight CursorLine guifg=#ffffff guibg=#262626 ctermbg=235

  highlight StatusLine guifg=#ffffff guibg=#1c1c1c gui=bold cterm=bold
  highlight StatusLineNC guifg=#888888 guibg=#1c1c1c
  
  highlight NERDTreeFlags guifg=#888888 ctermfg=102
  highlight WebDevIconsDefaultFileSymbol guifg=#e0e0e0 ctermfg=254
  highlight WebDevIconsDefaultFolderSymbol guifg=#9a9a9a ctermfg=247
endfunction

augroup NERDTreeBlackWhite
  autocmd!
  autocmd FileType nerdtree call s:nerd_black_white_style()
augroup END
