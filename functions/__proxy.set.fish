function __proxy.set -a proxy \
  -d "Set all proxy vars to specified value"
  # If first arg is '--session', use session-local export instead of universal
  set -l session_only false
  if test $proxy = '--session'
    set session_only true
    set proxy $argv[2]
  end

  set -l envars http_proxy HTTP_PROXY \
    https_proxy HTTPS_PROXY \
    ftp_proxy FTP_PROXY \
    all_proxy ALL_PROXY
  for envar in $envars
    if test $proxy = '-e'
      set -e $envar
    else if test $session_only = true
      set -x $envar $proxy
    else
      set -Ux $envar $proxy
    end
  end
end
