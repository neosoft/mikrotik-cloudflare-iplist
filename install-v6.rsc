# More details at https://github.com/neosoft/mikrotik-cloudflare-iplist
# Script to download the Cloudflare list
/system script add name="d3-cloudflare-download-v6" policy=read,write,test comment="Download Cloudflare IPs (v6)" source={
:log info "Download Cloudflare IP list (v6)";
/tool fetch url="https://raw.githubusercontent.com/neosoft/mikrotik-cloudflare-iplist/main/cloudflare-ips-v6.rsc" mode=https check-certificate=yes-without-crl dst-path=cloudflare-ips-v6.rsc;
}

# Script to replace the Cloudflare list
/system script add name="d3-cloudflare-replace-v6" policy=read,write,test comment="Replace Cloudflare IPs (v6)" source {
:log info "Remove current Cloudflare IPs (v6)";
/ipv6 firewall address-list remove [find where list="Cloudflare-IPs-v6"];
:log info "Import newest Cloudflare IPs (v6)";
/import file-name=cloudflare-ips-v6.rsc;
}

# Initialize the scheduler with the scripts
/system scheduler
add interval=1d name="download-cloudflare-ips-v6" start-date=Jan/01/2000 start-time=00:05:00 on-event=download-cloudflare-ips-v6 policy=read,write,test comment="Download Cloudflare IPs (v6)"
add interval=1d name="replace-cloudflare-ips" start-date=Jan/01/2000 start-time=00:10:00 on-event=replace-cloudflare-ips-v6 policy=read,write,test comment="Replace Cloudflare IPs (v6)"
