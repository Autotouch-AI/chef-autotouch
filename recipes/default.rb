#
# Cookbook:: autotouch
# Recipe:: default
#
# Copyright:: 2026, Autotouch AI
# License:: MIT
#

version = node['autotouch']['version']
install_dir = node['autotouch']['install_dir']
binary_path = ::File.join(install_dir, 'autotouch')

os_name = platform?('mac_os_x') ? 'darwin' : 'linux'
raw_arch = node['kernel']['machine']
arch = case raw_arch
       when 'x86_64', 'amd64'
         'amd64'
       when 'arm64', 'aarch64'
         'arm64'
       else
         raise "Unsupported architecture '#{raw_arch}' for autotouch CLI"
       end

platform_key = "#{os_name}_#{arch}"
checksum = node['autotouch']['checksums'][platform_key]
raise "Unsupported platform '#{platform_key}' for autotouch CLI" if checksum.nil? || checksum.empty?

archive_name = "autotouch_#{version}_#{platform_key}.tar.gz"
archive_url = "#{node['autotouch']['download_base_url']}/v#{version}/#{archive_name}"
archive_path = ::File.join(Chef::Config[:file_cache_path], archive_name)

directory install_dir do
  recursive true
  mode '0755'
  action :create
end

remote_file archive_path do
  source archive_url
  checksum checksum
  mode '0644'
  action :create
  notifies :run, 'execute[extract_autotouch_cli]', :immediately
end

execute 'extract_autotouch_cli' do
  command "tar -xzf #{archive_path} -C #{install_dir} autotouch && chmod 0755 #{binary_path}"
  action :nothing
  not_if { ::File.exist?(binary_path) }
end

if node['autotouch']['manage_config']
  directory node['autotouch']['config_dir'] do
    recursive true
    mode '0750'
    action :create
  end

  template ::File.join(node['autotouch']['config_dir'], 'config.json') do
    source 'config.json.erb'
    mode '0640'
    sensitive true
    variables(
      api_base_url: node['autotouch']['api_base_url'],
      api_key: node['autotouch']['api_key']
    )
    action :create
  end
end
