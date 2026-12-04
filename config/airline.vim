
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif


let g:airline_powerline_fonts = 1 "Включить поддержку Powerline шрифтов
let g:airline#extensions#xkblayout#enabled = 0 "Про это позже расскажу


"
" powerline symbols
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''

let g:airline_symbols.colnr = ' ℅:'
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ' :'
let g:airline_symbols.maxlinenr = '☰ '
let g:airline_symbols.dirty='⚡'

let g:airline_mode_map = {
    \ '__'     : '-',
    \ 'c'      : 'C',
    \ 'i'      : 'I',
    \ 'ic'     : 'I',
    \ 'ix'     : 'I',
    \ 'n'      : 'N',
    \ 'multi'  : 'M',
    \ 'ni'     : 'N',
    \ 'no'     : 'N',
    \ 'R'      : 'R',
    \ 'Rv'     : 'R',
    \ 's'      : 'S',
    \ 'S'      : 'S',
    \ ''     : 'S',
    \ 't'      : 'T',
    \ 'v'      : 'V',
    \ 'V'      : 'V',
    \ ''     : 'V',
    \ }

" -----------------------------------------------------------------------------
" Keyboard layout indicator (macOS)
" -----------------------------------------------------------------------------

function! GetInputLayout() abort
    if !executable('/usr/local/bin/im-select')
        return ''
    endif

    let l:layout = trim(system('/usr/local/bin/im-select'))

    if v:shell_error
        return '?'
    elseif l:layout =~? 'Russian'
        return 'RU'
    elseif l:layout =~? '\.\(ABC\|US\)$'
        return 'EN'
    endif

    return substitute(l:layout, '^.*\.', '', '')
endfunction


" -----------------------------------------------------------------------------
" Statusline customization
" -----------------------------------------------------------------------------

function! AirlineSetup() abort
    call airline#parts#define_function(
        \ 'inputlayout', 'GetInputLayout')

    let g:airline_section_a = airline#section#create_left([
        \ 'mode',
        \ 'inputlayout',
        \ 'crypt',
        \ 'paste',
        \ 'keymap',
        \ 'spell',
        \ 'capslock',
        \ 'iminsert',
        \ 'executable'
        \ ])
endfunction

augroup AirlineConfig
    autocmd!
    autocmd User AirlineAfterInit call AirlineSetup()
augroup END
