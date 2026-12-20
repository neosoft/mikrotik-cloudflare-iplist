# More details at https://github.com/neosoft/mikrotik-cloudflare-iplist
# Script to update the Cloudflare list
/system script add name="update-cloudflare-ips-v6" policy=ftp,read,write,test comment="Update Cloudflare IPs (v6)" source={:do {
  :log info "Download Cloudflare IP list (v6)";
  /tool fetch url="https://raw.githubusercontent.com/neosoft/mikrotik-cloudflare-iplist/main/cloudflare-ips-v6.rsc" mode=https check-certificate=yes-without-crl dst-path=cloudflare-ips-v6.rsc;
  :log info "Remove current Cloudflare IPs (v6)";
/ipv6 firewall address-list remove [find where list="cloudflare-ips-v6"];
:log info "Import newest Cloudflare IPs (v6)";
/import file-name=cloudflare-ips-v6.rsc;
} on-error={
  :log error "Cloudflare IPs (v6): download failed, list left unchanged"
  :error "Download failed (v6)"
}}

# Initialize the scheduler with the scripts
/system scheduler
add interval=1d name="update-cloudflare-ips-v6" start-date=Jan/01/2000 start-time=00:05:00 on-event=update-cloudflare-ips-v6 policy=ftp,read,write,test comment="Update Cloudflare IPs (v6)"
