let s:plugin_dir = expand('~/.vim/plugged')

function! s:ensure(repo)
  let name = split(a:repo, '/')[-1]
  let path = s:plugin_dir . '/' . name

  if !isdirectory(path)
    if !isdirectory(s:plugin_dir)
      call mkdir(s:plugin_dir, 'p')
    endif
    execute '!git clone --depth=1 https://github.com/' . a:repo . ' ' . shellescape(path)
  endif

  execute 'set runtimepath+=' . fnameescape(path)
endfunction

" call s:ensure('ghifarit53/tokyonight-vim')
call s:ensure('chrisbra/Colorizer')
call s:ensure('junegunn/fzf')
call s:ensure('morhetz/gruvbox')
call s:ensure('junegunn/fzf.vim')
call s:ensure('yegappan/lsp')
call s:ensure('tpope/vim-fugitive')
call s:ensure('sheerun/vim-polyglot')

function! s:update_all()
  for path in glob(s:plugin_dir . '/*', 0, 1)
    execute '!git -C ' . shellescape(path) . ' pull --ff-only'
  endfor
endfunction

command! PluginsUpdate call s:update_all()

