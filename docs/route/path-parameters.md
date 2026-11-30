# Route Path Parameters

Path parameters are named placeholders in `Route(path=...)`. They let the route build outgoing Telegram URLs and parse incoming framework path values.

```python
from aiogram_webhook.route import BotTokenParam, Route

route = Route(
    base_url="https://example.com",
    path="/webhook/{bot_token}",
    params={"bot_token": BotTokenParam()},
)
```

## Validation rules

* Every placeholder in `path` must be built-in or declared in `params`.
* Unused `params` declarations are rejected.
* Repeated path placeholders are rejected.
* Missing leading slashes are normalized.

## Custom parameter

Implement `RouteParam` when the built-in parameters do not match your target model.

```python
from aiogram_webhook.engines.target import Target
from aiogram_webhook.route import Route
from aiogram_webhook.route.params import RouteParams


class TenantParam:
    async def build(self, target: Target, params: RouteParams) -> str:
        return f"tenant-{target.bot_id}"

    async def parse(self, value: str, params: RouteParams) -> str:
        return value.lower()


Route(base_url="https://example.com", path="/t/{tenant}", params={"tenant": TenantParam()})
```

