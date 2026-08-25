# qbx_spawn (compatibility marker)

This is **not** Qbox's spawn resource. It's a tiny, script-free marker resource from Hryzen Studios.

## Why this exists

`qbx_core`'s own multichar flow checks `GetResourceState('qbx_spawn')` by the literal resource name before it will trigger the spawn-selector event (`qb-spawn:client:setupSpawns`) at all — it doesn't check whether anything registered a handler for that event, just whether a resource named exactly `qbx_spawn` is running.

If you've replaced the real `qbx_spawn` with another spawn selector (such as [hryzn_spawn](https://github.com/Hryzen-Studios/hryzn_spawn)) and removed the original resource, `qbx_core` will otherwise think no spawn resource exists at all and silently fall back to its own default behavior (spawning at the character's last saved position) — your replacement's UI will never open.

## Install

::: warning
**Delete the real Qbox `qbx_spawn` first if you still have it.** Running both the real `qbx_spawn` and this marker at the same time means the real one's own UI will also fire, alongside whatever replaced it — you want this marker *instead of* the real one, not in addition to it.
:::

Drag this folder into your `resources` directory and add its own line to `server.cfg` — **not** just a category/bracket ensure like `ensure [qbx]`, which may not pick up every resource depending on how your server folders are organized:

```ini
ensure qbx_spawn
```

No configuration needed. This only matters on QBX — it's harmless (but unnecessary) to run alongside QBCore.
