## Supervisor and Webhook

`apt install --assume-yes jq supervisor webhook`

`nano /etc/supervisor/supervisord.conf`

```
[program:webhook]
command=/usr/bin/webhook -hooks /opt/repos/stacks/webhooks.json -verbose
```

`supervisorctl update`


curl --silent --url 'http://127.0.0.1:9000/hooks/docker-ps'
curl --silent --url 'http://127.0.0.1:9000/hooks/docker-down?profile=docker2&service=httpbin'
