let g:airline_powerline_fonts = 1
let g:airline_theme = 'ayu'

set laststatus=2


function! CustomStatusLine()
  if &filetype ==# 'nerdtree'
    return '╒ PROJECT ╕  ' . fnamemodify(getcwd(), ':t') . ' '
  endif

  let l:status = '│ FILE:  %f %m %r │'
  let l:status .= '%='
  let l:status .= '┇ TYPE: %y ┇ ┉ ┋ LINE:  %l:%c ┋'
  return l:status
endfunction

set statusline=%!CustomStatusLine()

function! ForceApplyMonochromeColors()
  highlight! StatusLine guifg=#ffffff ctermfg=15 guibg=#121212 ctermbg=233 gui=bold cterm=bold
  highlight! StatusLineNC guifg=#555555 ctermfg=240 guibg=#121212 ctermbg=233 gui=none cterm=none
  highlight! VertSplit guifg=#121212 ctermfg=233 guibg=#121212 ctermbg=233 gui=none cterm=none
endfunction

augroup ForceMonochromeStatus
  autocmd!
  autocmd VimEnter,ColorScheme,BufWinEnter,WinEnter,BufEnter * call ForceApplyMonochromeColors()
  autocmd FileType nerdtree setlocal statusline=%!CustomStatusLine()
augroup END
