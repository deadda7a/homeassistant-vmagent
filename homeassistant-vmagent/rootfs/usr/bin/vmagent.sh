#!/command/with-contenv bashio
# shellcheck shell=bash

main() {
  local args
  local url
  bashio::log.trace "${FUNCNAME[0]}"

  export SUPERVISOR_TOKEN
  # shellcheck disable=SC2155
  export TOKEN=$(bashio::config 'token')

  bashio::log.info "Generating config"
  envsubst < /etc/scraper.yml.tmpl > /etc/scraper.yml

  url=$(bashio::config 'url')
  bashio::log.info "Pushing metrics to ${url}"
  args="-httpListenAddr=127.0.0.1:7777 -promscrape.config=/etc/scraper.yml -remoteWrite.url=${url}"

  if bashio::config.has_value 'username'; then
    bashio::log.info "Logging in as $(bashio::config 'username')"
    args="${args} -remoteWrite.basicAuth.username=$(bashio::config 'username')"
  fi

  if bashio::config.has_value 'password'; then
    bashio::log.info "Password is supplied."
    args="${args} -remoteWrite.basicAuth.password=$(bashio::config 'password')"
  fi

  # shellcheck disable=SC2086
  /usr/bin/vmagent-prod ${args}
}

if bashio::config.has_value 'log_level'; then
  bashio::log.level "$(bashio::config 'log_level')"
fi

main "$@"
