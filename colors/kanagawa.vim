" ============================================================================
" Kanagawa for Vim
" 基于 Windows Terminal Kanagawa 16 色板，无第三方依赖。
"
" Palette (WT scheme):
"   black       #1F1F28    brightBlack  #2A2A37
"   red         #E82424    brightRed    #FF5D62
"   green       #76946A    brightGreen  #98BB6C
"   yellow      #FF9E3B    brightYellow #E6C384
"   blue        #658594    brightBlue   #7FB4CA
"   purple      #957FB8    brightPurple #D27E99
"   cyan        #9CABCA    brightCyan   #A3D4D5
"   white       #DCD7BA    brightWhite  #DCD7BA
"   background  #1F1F28    foreground   #DCD7BA
"   selection   #2A2A37    cursor       #DCD7BA
" ============================================================================
if exists('syntax_on')
  syntax reset
endif

set background=dark
hi clear
let g:colors_name = 'kanagawa'

" ── 选项 ───────────────────────────────────────────────────────────────────
let g:kanagawa_bold = get(g:, 'kanagawa_bold', 1)
let g:kanagawa_italic = get(g:, 'kanagawa_italic', 1)
let g:kanagawa_underline = get(g:, 'kanagawa_underline', 1)
let g:kanagawa_undercurl = get(g:, 'kanagawa_undercurl', 1)
let g:kanagawa_italic_comments = get(g:, 'kanagawa_italic_comments', 1)
let g:kanagawa_transparent = get(g:, 'kanagawa_transparent', 0)
let g:kanagawa_lineNr_bg = get(g:, 'kanagawa_lineNr_bg', 0)
let g:kanagawa_invert_signs = get(g:, 'kanagawa_invert_signs', 0)
let g:kanagawa_terminal_colors = get(g:, 'kanagawa_terminal_colors', 1)
let g:kanagawa_indent_line = get(g:, 'kanagawa_indent_line', 1)

" ── 调色板 ─────────────────────────────────────────────────────────────────
" [gui, cterm]
let s:p = {
      \ 'bg':            ['#1F1F28', 235],
      \ 'bg_alt':        ['#2A2A37', 236],
      \ 'red':           ['#E82424', 160],
      \ 'green':         ['#76946A', 101],
      \ 'yellow':        ['#FF9E3B', 215],
      \ 'blue':          ['#658594', 66],
      \ 'purple':        ['#957FB8', 103],
      \ 'cyan':          ['#9CABCA', 146],
      \ 'fg':            ['#DCD7BA', 187],
      \ 'bright_black':  ['#2A2A37', 236],
      \ 'bright_red':    ['#FF5D62', 203],
      \ 'bright_green':  ['#98BB6C', 107],
      \ 'bright_yellow': ['#E6C384', 180],
      \ 'bright_blue':   ['#7FB4CA', 110],
      \ 'bright_purple': ['#D27E99', 174],
      \ 'bright_cyan':   ['#A3D4D5', 152],
      \ 'bright_white':  ['#DCD7BA', 187],
      \ }

function! s:color(name) abort
  if a:name ==# 'NONE'
    return ['NONE', 'NONE']
  endif
  return get(s:p, a:name, ['NONE', 'NONE'])
endfunction

function! s:attrs(attr) abort
  if empty(a:attr)
    return 'NONE'
  endif
  let l:out = []
  for l:a in split(a:attr, ',')
    if l:a ==# 'bold' && !g:kanagawa_bold
      continue
    elseif l:a ==# 'italic' && !g:kanagawa_italic
      continue
    elseif l:a ==# 'underline' && !g:kanagawa_underline
      continue
    elseif l:a ==# 'undercurl' && !g:kanagawa_undercurl
      continue
    endif
    call add(l:out, l:a)
  endfor
  return empty(l:out) ? 'NONE' : join(l:out, ',')
endfunction

function! s:hl(group, fg, bg, ...) abort
  let l:fg = s:color(a:fg)
  let l:bg = s:color(a:bg)
  let l:attr = s:attrs(a:0 >= 1 ? a:1 : '')
  let l:cmd = printf('hi %s guifg=%s guibg=%s gui=%s ctermfg=%s ctermbg=%s cterm=%s term=%s',
        \ a:group, l:fg[0], l:bg[0], l:attr, l:fg[1], l:bg[1], l:attr, l:attr)
  if a:0 >= 2 && !empty(a:2)
    let l:cmd .= ' guisp=' . s:color(a:2)[0]
  endif
  execute l:cmd
endfunction

let s:normal_bg = g:kanagawa_transparent ? 'NONE' : 'bg'
let s:tab_bg = g:kanagawa_transparent ? 'NONE' : 'bg'
let s:fold_bg = g:kanagawa_transparent ? 'NONE' : 'bg_alt'
let s:line_nr_bg = g:kanagawa_lineNr_bg ? 'bg_alt' : 'NONE'
let s:sign_attr = g:kanagawa_invert_signs ? 'reverse' : ''
let s:comment_attr = g:kanagawa_italic_comments ? 'italic' : ''

" ── 基础语义色组 ────────────────────────────────────────────────────────────
call s:hl('KanagawaRed',          'red',           'NONE')
call s:hl('KanagawaRedBold',      'red',           'NONE', 'bold')
call s:hl('KanagawaBrightRed',    'bright_red',    'NONE')
call s:hl('KanagawaBrightRedBold','bright_red',    'NONE', 'bold')
call s:hl('KanagawaGreen',        'green',         'NONE')
call s:hl('KanagawaGreenBold',    'green',         'NONE', 'bold')
call s:hl('KanagawaBrightGreen',  'bright_green',  'NONE')
call s:hl('KanagawaBrightGreenBold','bright_green','NONE', 'bold')
call s:hl('KanagawaYellow',       'yellow',        'NONE')
call s:hl('KanagawaYellowBold',   'yellow',        'NONE', 'bold')
call s:hl('KanagawaBrightYellow', 'bright_yellow', 'NONE')
call s:hl('KanagawaBrightYellowBold','bright_yellow','NONE', 'bold')
call s:hl('KanagawaBlue',         'blue',          'NONE')
call s:hl('KanagawaBlueBold',     'blue',          'NONE', 'bold')
call s:hl('KanagawaBrightBlue',   'bright_blue',   'NONE')
call s:hl('KanagawaBrightBlueBold','bright_blue',  'NONE', 'bold')
call s:hl('KanagawaPurple',       'purple',        'NONE')
call s:hl('KanagawaPurpleBold',   'purple',        'NONE', 'bold')
call s:hl('KanagawaBrightPurple', 'bright_purple', 'NONE')
call s:hl('KanagawaBrightPurpleBold','bright_purple','NONE', 'bold')
call s:hl('KanagawaCyan',         'cyan',          'NONE')
call s:hl('KanagawaCyanBold',     'cyan',          'NONE', 'bold')
call s:hl('KanagawaBrightCyan',   'bright_cyan',   'NONE')
call s:hl('KanagawaBrightCyanBold','bright_cyan',  'NONE', 'bold')
call s:hl('KanagawaBrightWhite',  'bright_white',  'NONE')
call s:hl('KanagawaBlack',        'bg',           'NONE')
call s:hl('KanagawaBrightBlack',  'bg_alt',       'NONE')

" Sign 语义组（供 gitgutter / coc / ALE 等链接）
call s:hl('KanagawaRedSign',      'red',           'NONE', s:sign_attr)
call s:hl('KanagawaGreenSign',    'bright_green',  'NONE', s:sign_attr)
call s:hl('KanagawaYellowSign',   'yellow',        'NONE', s:sign_attr)
call s:hl('KanagawaBlueSign',     'bright_blue',   'NONE', s:sign_attr)
call s:hl('KanagawaPurpleSign',   'purple',        'NONE', s:sign_attr)
call s:hl('KanagawaCyanSign',     'cyan',          'NONE', s:sign_attr)
call s:hl('KanagawaPinkSign',     'bright_purple', 'NONE', s:sign_attr)

" ── 基础 UI ────────────────────────────────────────────────────────────────
call s:hl('Normal',       'fg', s:normal_bg)
call s:hl('NormalNC',     'fg', s:normal_bg)
hi! link NormalSB Normal
hi! link SignColumnSB SignColumn
call s:hl('EndOfBuffer',  g:kanagawa_transparent ? 'NONE' : 'bg', 'NONE')
call s:hl('NonText',      'blue', 'NONE')
call s:hl('SpecialKey',   'blue', 'NONE')
call s:hl('Whitespace',   'blue', 'NONE')
call s:hl('Conceal',      'cyan', 'NONE', 'bold')
call s:hl('Ignore',       'NONE', 'NONE')
call s:hl('Bold',         'NONE', 'NONE', 'bold')
call s:hl('Italic',       'NONE', 'NONE', 'italic')

" ── 光标 / 行号 / 折叠 / 分隔 ──────────────────────────────────────────────
call s:hl('Cursor',       'bg', 'fg')
call s:hl('lCursor',      'bg', 'fg')
call s:hl('CursorIM',     'bg', 'fg')
call s:hl('CursorLine',   'NONE', 'bg_alt')
call s:hl('CursorColumn', 'NONE', 'bg_alt')
call s:hl('LineNr',       'blue', s:line_nr_bg)
call s:hl('LineNrAbove',  'blue', s:line_nr_bg)
call s:hl('LineNrBelow',  'blue', s:line_nr_bg)
call s:hl('CursorLineNr', 'yellow', 'bg_alt', 'bold')
call s:hl('SignColumn',   'blue', 'NONE')
hi! link CursorLineSign SignColumn
call s:hl('FoldColumn',   'blue', s:fold_bg)
hi! link CursorLineFold FoldColumn
call s:hl('Folded',       'cyan', 'bg_alt')
call s:hl('ColorColumn',  'NONE', 'bg_alt')
call s:hl('WinSeparator', 'blue', 'NONE')
call s:hl('VertSplit',    'blue', 'NONE')
call s:hl('VertSplitNC',  'bg_alt', 'NONE')

" ── 选区 / 搜索 ────────────────────────────────────────────────────────────
call s:hl('Visual',     'NONE', 'bg_alt')
call s:hl('VisualNOS',  'NONE', 'bg_alt')
call s:hl('Search',     'bg', 'bright_blue')
call s:hl('IncSearch',  'bg', 'yellow')
call s:hl('CurSearch',  'bg', 'yellow')
call s:hl('Substitute', 'bg', 'bright_red', 'bold')
call s:hl('MatchParen', 'yellow', 'bg_alt', 'bold')

" ── 弹出菜单 / 标签栏 ──────────────────────────────────────────────────────
call s:hl('Pmenu',       'fg', 'bg_alt')
call s:hl('PmenuSel',    'bg', 'bright_blue', 'bold')
call s:hl('PmenuKind',   'cyan', 'bg_alt')
call s:hl('PmenuKindSel','bg', 'bright_blue')
call s:hl('PmenuExtra',  'blue', 'bg_alt')
call s:hl('PmenuExtraSel','bg', 'bright_blue')
call s:hl('PmenuMatch',  'yellow', 'NONE', 'bold')
call s:hl('PmenuMatchSel','bg', 'bright_yellow', 'bold')
call s:hl('PmenuBorder', 'blue', 'bg_alt')
call s:hl('PmenuShadow', 'NONE', 'bg')
call s:hl('PmenuSbar',   'NONE', 'bg_alt')
call s:hl('PmenuThumb',  'NONE', 'blue')
call s:hl('WildMenu',    'bg', 'bright_blue', 'bold')
call s:hl('TabLine',     'cyan', s:tab_bg)
call s:hl('TabLineFill', 'NONE', s:tab_bg)
call s:hl('TabLineSel',  'fg', 'bg_alt', 'bold')
call s:hl('TabPanel',     'cyan', s:tab_bg)
call s:hl('TabPanelFill', 'NONE', s:tab_bg)
call s:hl('TabPanelSel',  'fg', 'bg_alt', 'bold')

" ── 浮动窗口 / 弹窗 / 消息区 ────────────────────────────────────────────────
call s:hl('NormalFloat',  'fg', 'bg_alt')
call s:hl('FloatBorder',  'blue', 'bg_alt')
call s:hl('FloatTitle',   'yellow', 'bg_alt', 'bold')
call s:hl('FloatFooter',  'cyan', 'bg_alt', 'italic')
call s:hl('FloatShadow',  'NONE', 'bg')
call s:hl('FloatShadowThrough', 'NONE', 'bg')
hi! link MessageWindow NormalFloat
call s:hl('Popup',        'fg', 'bg_alt')
hi! link PopupBorder      PmenuBorder
call s:hl('PopupTitle',   'yellow', 'bg_alt', 'bold')
hi! link PopupNotification WarningMsg
hi! link PopupSelected    PmenuSel
call s:hl('ToolbarLine',   'NONE', 'bg_alt')
call s:hl('ToolbarButton', 'fg', 'NONE')
call s:hl('MsgArea',      'fg', s:normal_bg)
call s:hl('MsgSeparator', 'blue', s:tab_bg)
call s:hl('QuickFixLine', 'NONE', 'bg_alt', 'bold')
call s:hl('ComplMatchIns','fg', 'NONE', 'bold')
call s:hl('PreInsert',    'NONE', 'bg_alt')

" ── 状态栏 / 信息 ──────────────────────────────────────────────────────────
call s:hl('StatusLine',   'fg', 'bg_alt')
call s:hl('StatusLineNC', 'blue', 'bg_alt')
hi! link StatusLineTerm   StatusLine
hi! link StatusLineTermNC StatusLineNC
call s:hl('WinBar',       'fg', 'bg_alt', 'bold')
call s:hl('WinBarNC',     'blue', 'bg_alt')
hi! link TitleBar         StatusLine
hi! link TitleBarNC       StatusLineNC
call s:hl('ModeMsg',      'yellow', 'NONE', 'bold')
call s:hl('MoreMsg',      'bright_green', 'NONE')
call s:hl('Question',     'bright_green', 'NONE')
call s:hl('ErrorMsg',     'red', 'NONE', 'bold')
call s:hl('WarningMsg',   'yellow', 'NONE')
call s:hl('Todo',         'bg', 'yellow', 'bold')
call s:hl('Title',        'bright_blue', 'NONE', 'bold')
call s:hl('Directory',    'bright_blue', 'NONE')
hi! link qfFileName       KanagawaBrightBlue
hi! link qfLineNr         KanagawaYellow
hi! link helpExample      Comment
hi! link healthError      Error
hi! link healthWarning    WarningMsg
hi! link healthSuccess    MoreMsg

" ── Diff / Git ─────────────────────────────────────────────────────────────
call s:hl('DiffAdd',    'bright_green', 'bg_alt')
call s:hl('DiffChange', 'bright_blue', 'bg_alt')
call s:hl('DiffDelete', 'bright_red', 'bg_alt')
call s:hl('DiffText',   'bg', 'yellow', 'bold')
hi! link DiffTextAdd DiffText
call s:hl('Added',      'bright_green', 'NONE')
call s:hl('Changed',    'bright_blue', 'NONE')
call s:hl('Removed',    'bright_red', 'NONE')
hi! link Terminal       Normal
hi! link TermCursor     Cursor
call s:hl('TermCursorNC', 'fg', 'blue')

" ── 语法 ───────────────────────────────────────────────────────────────────
call s:hl('Comment', 'blue', 'NONE', s:comment_attr)

hi! link Constant          KanagawaYellow
hi! link String            KanagawaBrightGreen
hi! link Character         KanagawaBrightGreen
call s:hl('Number',        'bright_purple', 'NONE')
call s:hl('Float',         'bright_purple', 'NONE')
call s:hl('Boolean',       'yellow', 'NONE', 'bold')
hi! link Identifier        KanagawaBrightYellow
hi! link Function          KanagawaBrightBlue
hi! link Statement         KanagawaPurpleBold
hi! link Conditional       KanagawaPurpleBold
hi! link Repeat            KanagawaPurpleBold
hi! link Label             KanagawaPurpleBold
call s:hl('Keyword',       'purple', 'NONE', 'italic')
call s:hl('Operator',      'bright_yellow', 'NONE')
hi! link Delimiter         KanagawaCyan
hi! link PreProc           KanagawaBrightRed
hi! link Include           KanagawaBrightRed
hi! link Define            KanagawaBrightRed
hi! link Macro             KanagawaBrightRed
hi! link PreCondit         KanagawaBrightRed
hi! link Type              KanagawaBrightCyan
hi! link StorageClass      KanagawaBrightCyan
hi! link Structure         KanagawaBrightCyan
hi! link Typedef           KanagawaBrightCyan
hi! link Special           KanagawaCyan
hi! link SpecialChar       KanagawaCyan
hi! link SpecialComment    KanagawaCyan
hi! link Tag               KanagawaCyan
hi! link Debug             KanagawaCyan
call s:hl('Underlined',    'bright_blue', 'NONE', 'underline')
hi! link Error             KanagawaRed
hi! link Exception         KanagawaBrightRed

" ── 拼写检查 ───────────────────────────────────────────────────────────────
call s:hl('SpellBad',   'NONE', 'NONE', 'undercurl', 'red')
call s:hl('SpellCap',   'NONE', 'NONE', 'undercurl', 'yellow')
call s:hl('SpellLocal', 'NONE', 'NONE', 'undercurl', 'cyan')
call s:hl('SpellRare',  'NONE', 'NONE', 'undercurl', 'bright_purple')

" ── 插件 ───────────────────────────────────────────────────────────────────
" gitgutter / signify
if !exists('g:gitgutter_override_sign_column_highlight')
  let g:gitgutter_override_sign_column_highlight = 0
endif
hi! link GitGutterAdd          KanagawaGreenSign
hi! link GitGutterChange       KanagawaBlueSign
hi! link GitGutterDelete       KanagawaRedSign
hi! link GitGutterChangeDelete KanagawaPinkSign
hi! link GitGutterAddLine      DiffAdd
hi! link GitGutterChangeLine   DiffChange
hi! link GitGutterDeleteLine   DiffDelete
hi! link GitGutterChangeDeleteLine DiffChange
hi! link GitGutterAddLineNr    KanagawaGreenSign
hi! link GitGutterChangeLineNr KanagawaBlueSign
hi! link GitGutterDeleteLineNr KanagawaRedSign
hi! link GitGutterChangeDeleteLineNr KanagawaPinkSign
hi! link SignifySignAdd        KanagawaGreenSign
hi! link SignifySignChange     KanagawaBlueSign
hi! link SignifySignDelete     KanagawaRedSign

" gitcommit
hi! link gitcommitSelectedFile   KanagawaBrightGreen
hi! link gitcommitDiscardedFile  KanagawaBrightRed
hi! link gitcommitUntrackedFile  KanagawaBrightYellow

" fugitive
hi! link fugitiveHeader       KanagawaBrightBlue
hi! link fugitiveHelpHeader   fugitiveHeader
hi! link fugitiveHelpTag      KanagawaCyan
hi! link fugitiveHeading      KanagawaPurpleBold
hi! link fugitiveUntrackedHeading KanagawaBrightYellowBold
hi! link fugitiveUnstagedHeading  KanagawaCyanBold
hi! link fugitiveStagedHeading    KanagawaBrightGreenBold
hi! link fugitiveModifier     KanagawaBrightYellow
hi! link fugitiveUntrackedModifier KanagawaBrightYellow
hi! link fugitiveUnstagedModifier  KanagawaCyan
hi! link fugitiveStagedModifier    KanagawaBrightGreen
hi! link fugitiveInstruction  KanagawaBrightCyan
hi! link fugitiveStop         KanagawaBrightBlue
hi! link fugitiveHash         KanagawaBrightYellow
hi! link fugitiveSymbolicRef  KanagawaBrightBlue
hi! link fugitiveCount        KanagawaBrightPurple
hi! link FugitiveblameBoundary KanagawaBlue
hi! link FugitiveblameBoundaryIgnore KanagawaBlue
hi! link FugitiveblameDelimiter KanagawaBlue
hi! link FugitiveblameHash    KanagawaBrightYellow
hi! link FugitiveblameLineNumber KanagawaBlue
hi! link FugitiveblameNotCommittedYet KanagawaBrightRed
hi! link FugitiveblameOriginalFile KanagawaCyan
hi! link FugitiveblameOriginalLineNumber KanagawaBlue
hi! link FugitiveblameScoreDebug KanagawaBlue
hi! link FugitiveblameShort   KanagawaBrightYellow
hi! link FugitiveblameTime    KanagawaCyan
hi! link FugitiveblameUncommitted KanagawaBrightRed

" coc.nvim
hi! link CocErrorSign     KanagawaRedSign
hi! link CocWarningSign   KanagawaYellowSign
hi! link CocInfoSign      KanagawaBlueSign
hi! link CocHintSign      KanagawaCyanSign
hi! link CocErrorFloat    KanagawaRed
hi! link CocWarningFloat  KanagawaYellow
hi! link CocInfoFloat     KanagawaBrightBlue
hi! link CocHintFloat     KanagawaCyan
hi! link CocErrorVirtualText   KanagawaRed
hi! link CocWarningVirtualText KanagawaYellow
hi! link CocInfoVirtualText    KanagawaBlue
hi! link CocHintVirtualText    KanagawaCyan
hi! link CocCodeLens      KanagawaBlue
hi! link CocInlayHint     KanagawaBlue
call s:hl('CocSelectedText',  'bg', 'yellow')
call s:hl('CocHighlightText', 'NONE', 'bg_alt')
call s:hl('CocErrorHighlight',   'NONE', 'NONE', 'undercurl', 'red')
call s:hl('CocWarningHighlight', 'NONE', 'NONE', 'undercurl', 'yellow')
call s:hl('CocInfoHighlight',    'NONE', 'NONE', 'undercurl', 'bright_blue')
call s:hl('CocHintHighlight',    'NONE', 'NONE', 'undercurl', 'cyan')

" ALE
hi! link ALEErrorSign   KanagawaRedSign
hi! link ALEWarningSign KanagawaYellowSign
hi! link ALEInfoSign    KanagawaBlueSign
call s:hl('ALEError',   'NONE', 'NONE', 'undercurl', 'red')
call s:hl('ALEWarning', 'NONE', 'NONE', 'undercurl', 'yellow')
call s:hl('ALEInfo',    'NONE', 'NONE', 'undercurl', 'bright_blue')

" fern
hi! link FernRootText   KanagawaBrightBlue
hi! link FernRootSymbol KanagawaBrightBlue
hi! link FernBranchText KanagawaBlue

" fzf
call s:hl('fzf1', 'bg', 'bright_blue')
call s:hl('fzf2', 'bg', 'yellow')
call s:hl('fzf3', 'fg', 'bg_alt')

" sneak / easymotion
hi! link Sneak      Search
hi! link SneakLabel Search
hi! link SneakScope Visual
hi! link EasyMotionTarget Search
hi! link EasyMotionShade  Comment

" vim-which-key
hi! link WhichKey          KanagawaCyan
hi! link WhichKeyGroup     KanagawaBrightBlue
hi! link WhichKeyDesc      KanagawaBrightYellow
hi! link WhichKeySeperator Comment
hi! link WhichKeySeparator Comment
hi! link WhichKeyFloating  Pmenu

" vista.vim
hi! link VistaFloat        Pmenu
hi! link VistaBracket      KanagawaBrightBlue
hi! link VistaChildrenNr   KanagawaBrightPurple
hi! link VistaScope        KanagawaBrightBlue
hi! link VistaTag          KanagawaPurpleBold
hi! link VistaKind         KanagawaBrightCyan
hi! link VistaPrefix       KanagawaBrightGreen
hi! link VistaLineNr       LineNr
hi! link VistaColon        KanagawaCyan
hi! link VistaIcon         KanagawaBrightCyan
hi! link VistaParenthesis  KanagawaBrightYellow
hi! link VistaArgs         Comment

" Vim 9 LSP diagnostics
hi! link LspDiagSignErrorText      KanagawaRedBold
hi! link LspDiagSignWarningText    KanagawaYellowBold
hi! link LspDiagSignInfoText       KanagawaBrightGreenBold
hi! link LspDiagSignHintText       KanagawaBrightBlueBold
hi! link LspDiagVirtualTextError   KanagawaRedBold
hi! link LspDiagVirtualTextWarning KanagawaYellowBold
hi! link LspDiagVirtualTextInfo    KanagawaBrightGreenBold
hi! link LspDiagVirtualTextHint    KanagawaBrightBlueBold

" startify
hi! link StartifyBracket KanagawaCyan
hi! link StartifyFile    KanagawaBrightWhite
hi! link StartifyNumber  KanagawaBrightBlue
hi! link StartifyPath    KanagawaBlue
hi! link StartifySlash   KanagawaBlue
hi! link StartifySection KanagawaYellow
hi! link StartifySpecial KanagawaCyan
hi! link StartifyHeader  KanagawaBrightYellow
hi! link StartifyFooter  KanagawaCyan
hi! link StartifySelect  KanagawaBrightBlueBold
hi! link StartifyVar     KanagawaBrightPurple
hi! link StartifyEndOfBuffer KanagawaBlue

" netrw
hi! link netrwDir      KanagawaCyan
hi! link netrwClassify KanagawaCyan
hi! link netrwLink     KanagawaBlue
hi! link netrwSymLink  KanagawaBrightWhite
hi! link netrwExe      KanagawaYellow
hi! link netrwComment  KanagawaBlue
hi! link netrwList     KanagawaBrightBlue
hi! link netrwHelpCmd  KanagawaCyan
hi! link netrwCmdSep   KanagawaCyan
hi! link netrwVersion  KanagawaBrightGreen

" ── 文件类型 / diff ────────────────────────────────────────────────────────
hi! link diffAdded   KanagawaBrightGreen
hi! link diffRemoved KanagawaBrightRed
hi! link diffChanged KanagawaCyan
hi! link diffFile    KanagawaYellow
hi! link diffNewFile KanagawaBrightYellow
hi! link diffLine    KanagawaBrightBlue

hi! link htmlTag           KanagawaBrightBlue
hi! link htmlEndTag        KanagawaBrightBlue
hi! link htmlTagName       KanagawaCyanBold
hi! link htmlArg           KanagawaCyan
hi! link htmlScriptTag     KanagawaPurple
hi! link htmlSpecialTagName KanagawaCyanBold
hi! link htmlSpecialChar   KanagawaYellow
call s:hl('htmlLink', 'fg', 'NONE', 'underline')
call s:hl('htmlBold', 'fg', s:normal_bg, 'bold')
call s:hl('htmlItalic', 'fg', s:normal_bg, 'italic')
call s:hl('htmlUnderline', 'fg', s:normal_bg, 'underline')

hi! link xmlTag        KanagawaBrightBlue
hi! link xmlEndTag     KanagawaBrightBlue
hi! link xmlTagName    KanagawaBrightBlue
hi! link xmlEqual      KanagawaBrightBlue
hi! link xmlAttrib     KanagawaCyan
hi! link xmlEntity     KanagawaYellow
hi! link xmlEntityPunct KanagawaYellow

hi! link vimNotation   KanagawaYellow
hi! link vimBracket    KanagawaYellow
hi! link vimMapModKey  KanagawaYellow
hi! link vimFuncSID    KanagawaCyan
hi! link vimSetSep     KanagawaCyan
hi! link vimSep        KanagawaCyan
hi! link vimContinue   KanagawaCyan

hi! link markdownHeadingDelimiter KanagawaBrightRed
hi! link markdownRule             KanagawaBlue
hi! link markdownLinkText         KanagawaBrightBlue
hi! link markdownUrl              KanagawaCyan
hi! link markdownCode             KanagawaBrightGreen
hi! link markdownCodeBlock        KanagawaBrightGreen
hi! link htmlH1             KanagawaBrightBlueBold
hi! link htmlH2             KanagawaCyanBold
hi! link htmlH3             KanagawaBrightGreenBold
hi! link htmlH4             KanagawaBrightYellowBold
hi! link htmlH5             KanagawaBrightPurpleBold
hi! link htmlH6             KanagawaPurpleBold
hi! link mkdHeading        KanagawaBrightRed
hi! link mkdBlockquote     KanagawaBlue
hi! link mkdListItem       KanagawaBrightYellow
hi! link mkdRule           KanagawaBlue
hi! link mkdLink           KanagawaBrightBlue
hi! link mkdURL            KanagawaCyan
hi! link mkdCode           KanagawaBrightGreen
hi! link mkdDelimiter      KanagawaCyan

" ── 语言特定补充 ────────────────────────────────────────────────────────────
" python
hi! link pythonBoolean      Boolean
hi! link pythonBuiltin      KanagawaCyan
hi! link pythonBuiltinFunc  KanagawaBrightBlue
hi! link pythonBuiltinObj   KanagawaBrightCyan
hi! link pythonConditional  KanagawaPurpleBold
hi! link pythonDecorator    KanagawaYellow
hi! link pythonDot          KanagawaCyan
hi! link pythonDottedName   KanagawaBrightCyan
hi! link pythonException    KanagawaBrightRed
hi! link pythonExceptions   KanagawaPurple
hi! link pythonFunction     KanagawaBrightBlue
hi! link pythonImport       KanagawaPurpleBold
hi! link pythonInclude      KanagawaPurpleBold
hi! link pythonOperator     KanagawaBrightYellow
hi! link pythonRepeat       KanagawaPurpleBold
hi! link pythonRun          KanagawaPurpleBold

" go
hi! link goBuiltins        KanagawaCyan
hi! link goConstants        KanagawaBrightYellow
hi! link goDeclType         KanagawaBrightCyan
hi! link goDeclaration      KanagawaPurpleBold
hi! link goDirective        KanagawaPurpleBold

" lua
hi! link luaFunction        KanagawaBrightBlue
hi! link luaIn              KanagawaPurpleBold
hi! link luaTable           KanagawaCyan

" json
hi! link jsonBraces         Delimiter
hi! link jsonKeyword        KanagawaBrightYellow
hi! link jsonQuote          KanagawaCyan
hi! link jsonString         KanagawaBrightGreen

" javascript / typescript
hi! link javaScriptBraces   Delimiter
hi! link javaScriptFunction KanagawaBrightBlue
hi! link javaScriptIdentifier KanagawaBrightYellow
hi! link javaScriptMember   KanagawaBrightYellow
hi! link javaScriptNull     KanagawaBrightPurple
hi! link javaScriptNumber   KanagawaBrightPurple
hi! link javaScriptParens   Delimiter
hi! link javaScriptOperator KanagawaBrightYellow
hi! link javaScriptArrowFunc KanagawaBrightBlue
hi! link javaScriptClassKeyword KanagawaPurpleBold
hi! link javaScriptClassExtends KanagawaPurpleBold
hi! link javaScriptImport   KanagawaPurpleBold
hi! link javaScriptExport   KanagawaPurpleBold
hi! link javaScriptTemplateSB KanagawaCyan
hi! link jsFunction         KanagawaBrightBlue
hi! link jsFuncParens       Delimiter
hi! link jsNull             KanagawaBrightPurple
hi! link jsUndefined        KanagawaBrightPurple
hi! link jsClassKeyword     KanagawaPurpleBold
hi! link jsExtendsKeyword   KanagawaPurpleBold
hi! link jsTemplateBraces   KanagawaCyan
hi! link typeScriptFuncKeyword KanagawaPurpleBold
hi! link typeScriptIdentifier  KanagawaBrightYellow
hi! link typeScriptLogicSymbols KanagawaBrightYellow
hi! link typeScriptNull     KanagawaBrightPurple
hi! link typeScriptOpSymbols KanagawaBrightYellow
hi! link typeScriptParens   Delimiter
hi! link typeScriptBraces   Delimiter
hi! link typeScriptReserved KanagawaPurpleBold

" css
hi! link cssBraces          Delimiter
hi! link cssClassName       KanagawaBrightYellow
hi! link cssColor           KanagawaBrightPurple
hi! link cssColorProp       KanagawaCyan
hi! link cssFunctionName    KanagawaBrightBlue
hi! link cssIdentifier      KanagawaBrightYellow
hi! link cssImportant       KanagawaBrightRedBold
hi! link cssSelectorOp      KanagawaBrightYellow
hi! link cssSelectorOp2     KanagawaBrightYellow
hi! link cssTextProp        KanagawaCyan

" ── IndentLine 默认值 ───────────────────────────────────────────────────────
if g:kanagawa_indent_line
  if !exists('g:indentLine_color_gui')
    let g:indentLine_color_gui = s:p.bright_black[0]
  endif
  if !exists('g:indentLine_color_term')
    let g:indentLine_color_term = s:p.bright_black[1]
  endif
endif

" ── 内置终端 16 色 ─────────────────────────────────────────────────────────
if g:kanagawa_terminal_colors
  " Vim 内置 :terminal
  let g:terminal_ansi_colors = [
        \ s:p.bg[0],            s:p.red[0],           s:p.green[0],
        \ s:p.yellow[0],        s:p.blue[0],          s:p.purple[0],
        \ s:p.cyan[0],          s:p.fg[0],            s:p.bright_black[0],
        \ s:p.bright_red[0],    s:p.bright_green[0],  s:p.bright_yellow[0],
        \ s:p.bright_blue[0],   s:p.bright_purple[0], s:p.bright_cyan[0],
        \ s:p.bright_white[0],
        \ ]
endif
if has('nvim') && g:kanagawa_terminal_colors
  let g:terminal_color_0  = s:p.bg[0]
  let g:terminal_color_1  = s:p.red[0]
  let g:terminal_color_2  = s:p.green[0]
  let g:terminal_color_3  = s:p.yellow[0]
  let g:terminal_color_4  = s:p.blue[0]
  let g:terminal_color_5  = s:p.purple[0]
  let g:terminal_color_6  = s:p.cyan[0]
  let g:terminal_color_7  = s:p.fg[0]
  let g:terminal_color_8  = s:p.bright_black[0]
  let g:terminal_color_9  = s:p.bright_red[0]
  let g:terminal_color_10 = s:p.bright_green[0]
  let g:terminal_color_11 = s:p.bright_yellow[0]
  let g:terminal_color_12 = s:p.bright_blue[0]
  let g:terminal_color_13 = s:p.bright_purple[0]
  let g:terminal_color_14 = s:p.bright_cyan[0]
  let g:terminal_color_15 = s:p.bright_white[0]
endif
