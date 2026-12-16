# More details at https://github.com/neosoft/mikrotik-cloudflare-iplist
# Script to download the Cloudflare list
/system script add name="download-cloudflare-ips" policy=read,write,test comment="Download Cloudflare IPs" source={
:log info "Download Cloudflare IP list";
/tool fetch url="https://raw.githubusercontent.com/neosoft/mikrotik-cloudflare-iplist/main/cloudflare-ips-v4.rsc" mode=https check-certificate=yes-without-crl dst-path=cloudflare-ips-v4.rsc;
}

# Script to replace the Cloudflare list
/system script add name="replace-cloudflare-ips" policy=read,write,test comment="Replace Cloudflare IPs" source {
:log info "Remove current Cloudflare IPs";
/ip firewall address-list remove [find where list="Cloudflare-IPs"];
:log info "Import newest Cloudflare IPs";
/import file-name=cloudflare-ips-v4.rsc;
}

# Initialize the scheduler with the scripts
/system scheduler
add interval=1d name="download-cloudflare-ips" start-date=Jan/01/2000 start-time=00:05:00 on-event=download-cloudflare-ips policy=read,write,test comment="Download Cloudflare IPs"
add interval=1d name="replace-cloudflare-ips" start-date=Jan/01/2000 start-time=00:10:00 on-event=replace-cloudflare-ips policy=read,write,test comment="Replace Cloudflare IPs"
