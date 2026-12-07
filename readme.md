## Supervisor and Webhook

`apt install --assume-yes supervisor webhook`

`nano /etc/supervisor/supervisord.conf`

```
[program:webhook]
command=/usr/bin/webhook -hooks /opt/repos/stacks/webhooks.json -verbose
```

`supervisorctl update`


curl --silent --url 'http://127.0.0.1:9000/hooks/docker-ps'
curl --silent --url 'http://127.0.0.1:9000/hooks/docker-down?profile=docker2&service=httpbin'
curl --silent --url 'http://docker2.bob.house:9000/hooks/docker-up?profile=docker2&service=httpbin'
