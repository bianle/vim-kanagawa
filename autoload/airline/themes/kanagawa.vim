" vim-airline 主题：Kanagawa
" 参考 gruvbox 的动态实现：从当前 colorscheme 的高亮组取色。
" 透明模式（Normal.bg=NONE）下回退到 KanagawaBlack，避免模式块前景丢失。

let g:airline#themes#kanagawa#palette = {}

" 组合成 [guifg, guibg, ctermfg, ctermbg, attrs]
" fg 来源为空/NONE 时回退到 KanagawaBlack.fg（#1F1F28）
function! s:pair(fg_group, fg_attr, bg_group, bg_attr) abort
  let l:fg = airline#themes#get_highlight2(
        \ [a:fg_group, a:fg_attr], [a:fg_group, a:fg_attr])
  let l:bg = airline#themes#get_highlight2(
        \ [a:bg_group, a:bg_attr], [a:bg_group, a:bg_attr])
  if empty(l:fg[0]) || l:fg[0] ==# 'NONE'
    let l:fg = airline#themes#get_highlight2(
          \ ['KanagawaBlack', 'fg'], ['KanagawaBlack', 'fg'])
  endif
  return [l:fg[0], l:bg[0], l:fg[2], l:bg[2], '']
endfunction

function! s:common(palette, mode, term_section, warning, error) abort
  let l:p = a:palette[a:mode]
  let l:p['airline_warning'] = a:warning
  let l:p['airline_error'] = a:error
  let l:p['airline_term'] = a:term_section

  let l:modified = a:mode . '_modified'
  if has_key(a:palette, l:modified)
    let a:palette[l:modified]['airline_warning'] = a:warning
    let a:palette[l:modified]['airline_error'] = a:error
    let a:palette[l:modified]['airline_term'] = a:term_section
  endif
endfunction

function! airline#themes#kanagawa#refresh() abort
  " 修改标记：Identifier 前景（brightYellow）
  let l:m0 = airline#themes#get_highlight('Identifier')
  let l:modified_group = [l:m0[0], '', l:m0[2], '', '']

  " 诊断标记：深色文字 + 告警/错误背景
  let l:warning_group = s:pair('Normal', 'bg', 'WarningMsg', 'fg')
  let l:error_group   = s:pair('Normal', 'bg', 'Error', 'fg')

  " 三段式：
  "   airline_a/z：模式块，深色前景 + 各模式强调色背景
  "   airline_b/y：中间段，TabLine.fg / TabLine.bg
  "   airline_c/x：主体段，Normal.fg / StatusLine.bg
  let l:n1 = s:pair('Normal', 'bg', 'Search', 'bg')
  let l:n2 = s:pair('TabLine', 'fg', 'TabLine', 'bg')
  let l:n3 = s:pair('Normal', 'fg', 'StatusLine', 'bg')

  let g:airline#themes#kanagawa#palette.normal = airline#themes#generate_color_map(l:n1, l:n2, l:n3)
  let g:airline#themes#kanagawa#palette.normal_modified = { 'airline_c': l:modified_group }
  call s:common(g:airline#themes#kanagawa#palette, 'normal', l:n3, l:warning_group, l:error_group)

  " insert：绿色强调
  let l:i1 = s:pair('Normal', 'bg', 'String', 'fg')
  let l:i2 = l:n2
  let l:i3 = s:pair('Normal', 'fg', 'Pmenu', 'bg')
  let g:airline#themes#kanagawa#palette.insert = airline#themes#generate_color_map(l:i1, l:i2, l:i3)
  let g:airline#themes#kanagawa#palette.insert_modified = g:airline#themes#kanagawa#palette.normal_modified
  call s:common(g:airline#themes#kanagawa#palette, 'insert', l:i3, l:warning_group, l:error_group)

  " replace：红色强调
  let l:r1 = s:pair('Normal', 'bg', 'Exception', 'fg')
  let l:r2 = l:i2
  let l:r3 = l:i3
  let g:airline#themes#kanagawa#palette.replace = airline#themes#generate_color_map(l:r1, l:r2, l:r3)
  let g:airline#themes#kanagawa#palette.replace_modified = g:airline#themes#kanagawa#palette.normal_modified
  call s:common(g:airline#themes#kanagawa#palette, 'replace', l:r3, l:warning_group, l:error_group)

  " visual：黄色强调，主体背景取 TabLine 前景
  let l:v1 = s:pair('Normal', 'bg', 'WarningMsg', 'fg')
  let l:v2 = l:n2
  let l:v3 = s:pair('Normal', 'bg', 'TabLine', 'fg')
  let g:airline#themes#kanagawa#palette.visual = airline#themes#generate_color_map(l:v1, l:v2, l:v3)
  let g:airline#themes#kanagawa#palette.visual_modified = { 'airline_c': [l:v3[0], '', l:v3[2], '', ''] }
  call s:common(g:airline#themes#kanagawa#palette, 'visual', l:v3, l:warning_group, l:error_group)

  " commandline：亮紫强调
  let l:c1 = s:pair('Normal', 'bg', 'Number', 'fg')
  let l:c2 = l:n2
  let l:c3 = l:n3
  let g:airline#themes#kanagawa#palette.commandline = airline#themes#generate_color_map(l:c1, l:c2, l:c3)
  let g:airline#themes#kanagawa#palette.commandline_modified = g:airline#themes#kanagawa#palette.normal_modified
  call s:common(g:airline#themes#kanagawa#palette, 'commandline', l:c3, l:warning_group, l:error_group)

  " terminal：青色强调
  let l:t1 = s:pair('Normal', 'bg', 'Special', 'fg')
  let l:t2 = l:n2
  let l:t3 = l:n3
  let g:airline#themes#kanagawa#palette.terminal = airline#themes#generate_color_map(l:t1, l:t2, l:t3)
  let g:airline#themes#kanagawa#palette.terminal_modified = g:airline#themes#kanagawa#palette.normal_modified
  call s:common(g:airline#themes#kanagawa#palette, 'terminal', l:t3, l:warning_group, l:error_group)

  " inactive：Comment 前景 + StatusLine 背景
  let l:ia = s:pair('Comment', 'fg', 'StatusLine', 'bg')
  let g:airline#themes#kanagawa#palette.inactive = airline#themes#generate_color_map(l:ia, l:ia, l:ia)
  let g:airline#themes#kanagawa#palette.inactive_modified = { 'airline_c': l:modified_group }
  call s:common(g:airline#themes#kanagawa#palette, 'inactive', l:ia, l:warning_group, l:error_group)

  " accents
  let g:airline#themes#kanagawa#palette.accents = {
        \ 'red':    airline#themes#get_highlight('Error'),
        \ 'yellow': airline#themes#get_highlight('WarningMsg'),
        \ 'green':  airline#themes#get_highlight('String'),
        \ 'blue':   airline#themes#get_highlight('Function'),
        \ }

  " tabline
  let l:tf = s:pair('Normal', 'bg', 'TabLineFill', 'bg')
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
