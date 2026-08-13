# qbx_spawn (compatibility marker)

This is **not** Qbox's spawn resource. It's a tiny, script-free marker resource from Hryzen Studios.

`qbx_core`'s own multichar flow checks `GetResourceState('qbx_spawn')` by the literal resource name before it will trigger the spawn-selector event (`qb-spawn:client:setupSpawns`) at all — it doesn't check whether anything registered a handler for that event, just whether a resource named exactly `qbx_spawn` is running.

If you've replaced the real `qbx_spawn` with another spawn selector (such as [hryzn_spawn](https://github.com/Hryzen-Studios/hryzn_spawn)) and removed the original resource, `qbx_core` will otherwise think no spawn resource exists and silently fall back to its own default behavior — your replacement's UI will never open.

## Install

Drag this folder into your `resources` directory and add it to `server.cfg`, anywhere before a player can connect:

```ini
ensure qbx_spawn
```

No configuration needed. This only matters on QBX — it's harmless (but unnecessary) to run alongside QBCore or ESX.
