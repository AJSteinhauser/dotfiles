vim.opt.termguicolors = true
-- No remote plugins in use: skip the Perl/Ruby/Node/Python host providers
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
require('config.options.defaults')
require('config.remapping.universal')
require('config.lazy')

