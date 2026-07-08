
" ─── Базовое ────────────────────────────────────────────────────────────────
set nocompatible                 " отключаем совместимость со старым vi
filetype plugin indent on        " автоопределение типа файла + отступы
syntax enable                    " подсветка синтаксиса

" ─── Кодировка ──────────────────────────────────────────────────────────────
set encoding=utf-8
set fileencoding=utf-8

" ─── Внешний вид ────────────────────────────────────────────────────────────

set number                       " номера строк
set relativenumber               " + относительная нумерация для быстрых прыжков
set signcolumn=yes               " колонка слева не «прыгает»
set showmatch                    " подсвечивать парную скобку
set showcmd                      " показывать набираемую команду
set scrolloff=8                  " запас в 8 строк сверху/снизу
set sidescrolloff=8
set wrap                         " перенос длинных строк
set linebreak                    " переносить по словам, а не по буквам
set title                        " имя файла в заголовке окна терминала
set laststatus=2                 " всегда показывать статусную строку
set noshowmode                   " режим рисуем сами (см. статусную строку ниже)

" ─── Отступы ────────────────────────────────────────────────────────────────
set expandtab                    " пробелы вместо табов
set tabstop=4                    " ширина таба
set shiftwidth=4                 " шаг сдвига (>> и <<)
set softtabstop=4
set autoindent
set smartindent

" ─── Поиск ──────────────────────────────────────────────────────────────────
set incsearch                    " поиск по мере набора
set hlsearch                     " подсветка совпадений
set ignorecase                   " игнорировать регистр…
set smartcase                    " …кроме случая, когда есть заглавные буквы

" ─── Поведение ──────────────────────────────────────────────────────────────
set mouse=a                      " поддержка мыши
set clipboard=unnamedplus        " общий буфер обмена с системой
set hidden                       " переключать буферы без сохранения
set splitright                   " новые вертикальные окна — справа
set splitbelow                   " новые горизонтальные окна — снизу
set wildmenu                     " удобное меню автодополнения команд
set wildmode=longest:full,full
set backspace=indent,eol,start   " нормальный Backspace
set confirm                      " спрашивать, а не ругаться при выходе
set updatetime=300               " отзывчивость
set ttimeoutlen=10               " быстрый выход из режимов (без задержки Esc)
set virtualedit=onemore
" ─── Файлы, бэкапы, история отмен ───────────────────────────────────────────
set noswapfile
set nobackup
set undofile                     " постоянная история отмен между сессиями
set undodir=~/.vim/undodir
" создаём папку для undo автоматически, если её ещё нет
if !isdirectory($HOME . '/.vim/undodir')
  call mkdir($HOME . '/.vim/undodir', 'p', 0700)
endif

" ─── Производительность ─────────────────────────────────────────────────────
set lazyredraw
set ttyfast


let mapleader = " "              " лидер — пробел
inoremap jj <Esc>
" Снять подсветку поиска
nnoremap <leader>h :nohlsearch<CR>

" Быстрые сохранение / выход
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>x :x<CR>

" Прыжки между окнами через Ctrl + h/j/k/l
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Перемещать строки Alt + j/k (в т.ч. в визуальном режиме)
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" Не сбрасывать выделение при сдвиге < и >
vnoremap < <gv
vnoremap > >gv

" Центрировать экран при переходах по результатам поиска
nnoremap n nzzzv
nnoremap N Nzzzv

" Встроенный файловый менеджер (netrw) на <leader>e
nnoremap <leader>e :Lexplore<CR>


augroup filetype_settings
  autocmd!
  " Веб-стек — отступ в 2 пробела
  autocmd FileType html,css,scss,javascript,typescript,json,yaml,vue
        \ setlocal shiftwidth=2 tabstop=2 softtabstop=2
  " C / C++ — отступ в 4 пробела + сишные отступы
  autocmd FileType c,cpp setlocal shiftwidth=4 tabstop=4 cindent
  " Makefile требует настоящих табов
  autocmd FileType make setlocal noexpandtab
augroup END

let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 25
function! StatuslineMode() abort
  let l:m = mode()
  if     l:m ==# 'n'        | return 'NORMAL'
  elseif l:m ==# 'i'        | return 'INSERT'
  elseif l:m ==# 'v'        | return 'VISUAL'
  elseif l:m ==# 'V'        | return 'V·LINE'
  elseif l:m ==# "\<C-v>"   | return 'V·BLOCK'
  elseif l:m ==# 'R'        | return 'REPLACE'
  elseif l:m ==# 'c'        | return 'COMMAND'
  else                      | return toupper(l:m)
  endif
endfunction

set statusline=
set statusline+=\ %{StatuslineMode()}\ 
set statusline+=│\ %f\ %m
set statusline+=%=
set statusline+=%y\ 
set statusline+=│\ %{&fenc!=''?&fenc:&enc}\ 
set statusline+=│\ %l:%c\ 
set statusline+=│\ %p%%\ 

