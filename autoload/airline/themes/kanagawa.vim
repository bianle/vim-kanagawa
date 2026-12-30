" vim-airline 主题：Kanagawa
" 参考 gruvbox/autoload/airline/themes/gruvbox.vim 的动态实现：
" 不写死颜色，而是从当前 colorscheme 的高亮组读取，颜色变更或覆盖后
" 重新加载主题即可自动跟随。

let g:airline#themes#kanagawa#palette = {}

function! airline#themes#kanagawa#refresh() abort
  " 修改标记：Identifier 前景（brightYellow）
  let l:m0 = airline#themes#get_highlight('Identifier')
  let l:modified_group = [l:m0[0], '', l:m0[2], '', '']

  " 诊断标记：底色取 Normal 背景，文字色取告警/错误前景
  let l:warning_group = airline#themes#get_highlight2(['Normal', 'bg'], ['WarningMsg', 'fg'])
  let l:error_group   = airline#themes#get_highlight2(['Normal', 'bg'], ['Error', 'fg'])

  " 三段式：
  "   airline_a/z：模式块，Normal.bg 作前景 + 各模式强调色作背景
  "   airline_b/y：中间段，TabLine.fg / TabLine.bg
  "   airline_c/x：主体段，Normal.fg / StatusLine.bg
  let l:n1 = airline#themes#get_highlight2(['Normal', 'bg'], ['Search', 'bg'])
  let l:n2 = airline#themes#get_highlight2(['TabLine', 'fg'], ['TabLine', 'bg'])
  let l:n3 = airline#themes#get_highlight2(['Normal', 'fg'], ['StatusLine', 'bg'])

  let g:airline#themes#kanagawa#palette.normal = airline#themes#generate_color_map(l:n1, l:n2, l:n3)
  let g:airline#themes#kanagawa#palette.normal_modified = { 'airline_c': l:modified_group }
  let g:airline#themes#kanagawa#palette.normal.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.normal_modified.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.normal.airline_error = l:error_group
  let g:airline#themes#kanagawa#palette.normal_modified.airline_error = l:error_group

  " insert：绿色强调
  let l:i1 = airline#themes#get_highlight2(['Normal', 'bg'], ['String', 'fg'])
  let l:i2 = l:n2
  let l:i3 = airline#themes#get_highlight2(['Normal', 'fg'], ['Pmenu', 'bg'])
  let g:airline#themes#kanagawa#palette.insert = airline#themes#generate_color_map(l:i1, l:i2, l:i3)
  let g:airline#themes#kanagawa#palette.insert_modified = g:airline#themes#kanagawa#palette.normal_modified
  let g:airline#themes#kanagawa#palette.insert.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.insert_modified.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.insert.airline_error = l:error_group
  let g:airline#themes#kanagawa#palette.insert_modified.airline_error = l:error_group

  " replace：红色强调
  let l:r1 = airline#themes#get_highlight2(['Normal', 'bg'], ['Exception', 'fg'])
  let l:r2 = l:i2
  let l:r3 = l:i3
  let g:airline#themes#kanagawa#palette.replace = airline#themes#generate_color_map(l:r1, l:r2, l:r3)
  let g:airline#themes#kanagawa#palette.replace_modified = g:airline#themes#kanagawa#palette.normal_modified
  let g:airline#themes#kanagawa#palette.replace.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.replace_modified.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.replace.airline_error = l:error_group
  let g:airline#themes#kanagawa#palette.replace_modified.airline_error = l:error_group

  " visual：黄色强调，主体背景取 TabLine 前景
  let l:v1 = airline#themes#get_highlight2(['Normal', 'bg'], ['WarningMsg', 'fg'])
  let l:v2 = l:n2
  let l:v3 = airline#themes#get_highlight2(['Normal', 'bg'], ['TabLine', 'fg'])
  let g:airline#themes#kanagawa#palette.visual = airline#themes#generate_color_map(l:v1, l:v2, l:v3)
  let g:airline#themes#kanagawa#palette.visual_modified = { 'airline_c': [l:v3[0], '', l:v3[2], '', ''] }
  let g:airline#themes#kanagawa#palette.visual.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.visual_modified.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.visual.airline_error = l:error_group
  let g:airline#themes#kanagawa#palette.visual_modified.airline_error = l:error_group

  " commandline：亮紫强调
  let l:c1 = airline#themes#get_highlight2(['Normal', 'bg'], ['Number', 'fg'])
  let l:c2 = l:n2
  let l:c3 = l:n3
  let g:airline#themes#kanagawa#palette.commandline = airline#themes#generate_color_map(l:c1, l:c2, l:c3)
  let g:airline#themes#kanagawa#palette.commandline_modified = g:airline#themes#kanagawa#palette.normal_modified
  let g:airline#themes#kanagawa#palette.commandline.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.commandline_modified.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.commandline.airline_error = l:error_group
  let g:airline#themes#kanagawa#palette.commandline_modified.airline_error = l:error_group

  " terminal：青色强调
  let l:t1 = airline#themes#get_highlight2(['Normal', 'bg'], ['Special', 'fg'])
  let l:t2 = l:n2
  let l:t3 = l:n3
  let g:airline#themes#kanagawa#palette.terminal = airline#themes#generate_color_map(l:t1, l:t2, l:t3)
  let g:airline#themes#kanagawa#palette.terminal_modified = g:airline#themes#kanagawa#palette.normal_modified
  let g:airline#themes#kanagawa#palette.terminal.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.terminal_modified.airline_warning = l:warning_group
  let g:airline#themes#kanagawa#palette.terminal.airline_error = l:error_group
  let g:airline#themes#kanagawa#palette.terminal_modified.airline_error = l:error_group

  " inactive：Comment 前景 + StatusLine 背景
  let l:ia = airline#themes#get_highlight2(['Comment', 'fg'], ['StatusLine', 'bg'])
  let g:airline#themes#kanagawa#palette.inactive = airline#themes#generate_color_map(l:ia, l:ia, l:ia)
  let g:airline#themes#kanagawa#palette.inactive_modified = { 'airline_c': l:modified_group }

  " accents
  let g:airline#themes#kanagawa#palette.accents = {
        \ 'red':    airline#themes#get_highlight('Error'),
        \ 'yellow': airline#themes#get_highlight('WarningMsg'),
        \ 'green':  airline#themes#get_highlight('String'),
        \ 'blue':   airline#themes#get_highlight('Function'),
        \ }

  " tabline
  let l:tf = airline#themes#get_highlight2(['Normal', 'bg'], ['Normal', 'bg'])
  let g:airline#themes#kanagawa#palette.tabline = {
        \ 'airline_tab':    l:n2,
        \ 'airline_tabsel': l:n1,
        \ 'airline_tabtype': l:v1,
        \ 'airline_tabfill': l:tf,
        \ 'airline_tabhid': l:ia,
        \ 'airline_tabmod': l:i1,
        \ }
endfunction

call airline#themes#kanagawa#refresh()

" vim: set sw=2 ts=2 sts=2 et tw=80 ft=vim fdm=marker:
