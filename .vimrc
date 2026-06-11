".vimrc
set nocompatible                "Remove compatibility with vi
colorscheme slate              "Set colorscheme

"General settings
set number		"Show lines
set relativenumber	"Show relative lines
set ruler		"Highlights cursorline
set showcmd		"Show incomplete commands

"Tabs and Indentation
set expandtab		"Replace tabs with spaces
set tabstop=4		"tab equals 4 spaces
set shiftwidth=4
set smartindent		"Auto indent for codeblocks

"Search
set ignorecase		"Ignore casing
set smartcase		
set incsearch		"Highlight searchhits while writing
set hlsearch		"Hightlight all hits on RETURN

"Navigation
set scrolloff=4		"Space to the top and bottom of the screen on scrolling
set wildmenu		"Extended autocompletion
set lazyredraw		"No redraw on makros

"Backspace
"set backspace=indend,eol,start

"Leader Key
let mapleader=","	"Set Leder-Key to ,

"Mappings
nnoremap <Leader>w :w<CR>	"Save file with ,w
nnoremap <Leader>x :x<CR>	"Save and exit file with ,x
vnoremap <Leader>y "+y<CR>  "Copy to Systemclipboard in visual mode
nnoremap <Leader>dd :Lexplore %:p:h<CR>

"Netrw
let g:netrw_keepdir = 0
let g:netrw_winsize = 30
let g:netrw_localcopydircmd = 'cp -r'

" Persistent Undo/Redo
if has("persistent_undo")
    if !isdirectory($HOME."/.vim/undodir")
	call mkdir($HOME."/.vim/undodir", "p", 0700)
    endif
    set undodir=~/.vim/undodir
    set undofile
endif	

"Auto source .vimrc on save
if has("autocmd")
    autocmd bufwritepost .vimrc source $MYVIMRC
endif
