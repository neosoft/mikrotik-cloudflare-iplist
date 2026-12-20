# More details at https://github.com/neosoft/mikrotik-cloudflare-iplist
# Script to update the Cloudflare list
/system script add name="update-cloudflare-ips" policy=ftp,read,write,test comment="Update Cloudflare IPs" source={:do {
  :log info "Download Cloudflare IP list";
  /tool fetch url="https://raw.githubusercontent.com/neosoft/mikrotik-cloudflare-iplist/main/cloudflare-ips-v4.rsc" mode=https check-certificate=yes-without-crl dst-path=cloudflare-ips-v4.rsc;
  :log info "Remove current Cloudflare IPs";
  /ip firewall address-list remove [find where list="cloudflare-ips"];
  :log info "Import newest Cloudflare IPs";
  /import file-name=cloudflare-ips-v4.rsc;
} on-error={
  :log error "Cloudflare IPs: download failed, list left unchanged"
  :error "Download failed"
}}

# Initialize the scheduler with the script
/system scheduler
add interval=1d name="update-cloudflare-ips" start-date=Jan/01/2000 start-time=00:05:00 on-event=update-cloudflare-ips policy=ftp,read,write,test comment="Update Cloudflare IPs"
