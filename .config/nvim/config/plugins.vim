" Ayu
" ==========================================================

let ayucolor="dark"
colorscheme ayu

" Make line numbers more readable
highlight LineNr ctermfg=DarkGrey guifg=#6A737D

" Higlight markdown code
highlight link markdownCode String
highlight link markdownCodeBlock String

" The default is red text on white bg, which is hard to read
highlight ErrorMsg guifg=#FF3333 guibg=#0F1419 gui=NONE cterm=NONE term=NONE
highlight Error guifg=#FF3333 guibg=#0F1419 gui=NONE cterm=NONE term=NONE

" Tweak some nvim-tree colors
highlight Directory guifg=#B8CC52
highlight link NvimTreeFolderIcon String

" Higlight the current search result differently
highlight Search guibg=#FFB454
highlight CurSearch guibg=#FFEE99 gui=bold

" lualine
" ==========================================================

lua << END
local custom_ayu = require'lualine.themes.ayu'

-- Change the default bright blue to a more pleasant grey
custom_ayu.normal.a.bg = '#bfbdb4'
-- Make the filename more noticeable
custom_ayu.normal.c.fg = '#87919c'
-- Inactive status bars should have a visible bg so you can see where window splits are
custom_ayu.inactive.c = { fg = '#9aa4ae', bg = '#1c2128' }

require('lualine').setup {
    options = {
        theme  = custom_ayu
    },
    tabline = {
        lualine_a = {
            -- Give the inactive buffers a dimmed fg and bg
            {
                'buffers',
                buffers_color = {
                    inactive = {
                        fg = '#9aa4ae',
                        bg = '#243340'
                    }
                }
            }
        },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = {'tabs'},
    },
}
END

" indentLine
" ==========================================================

let g:indentLine_showFirstIndentLevel=1

" FZF
" ==========================================================

let $FZF_DEFAULT_OPTS='--height 50% --reverse --prompt=$\ ' .
\ ' --bind ctrl-a:select-all --bind ctrl-d:deselect-all'

" gitgutter
" ==========================================================

" Disable by default (ugly)
let g:gitgutter_enabled=0

" Update more quickly
set updatetime=500

" nvim-tree
" ==========================================================

lua << EOF
require("nvim-tree").setup()
EOF

" ALE
" ==========================================================

let g:ale_fixers={}
" let g:ale_hover_cursor=0 " This causes errors for me
let g:ale_fixers['python']=['black']
" let g:ale_fixers['php']=['php_cs_fixer']
let g:ale_fixers['javascript']=['prettier', 'eslint']
let g:ale_fixers['vue']=['prettier', 'eslint']

" matchup
" ==========================================================

let g:matchup_matchparen_status_offscreen=0
