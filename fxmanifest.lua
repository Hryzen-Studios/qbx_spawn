fx_version 'cerulean'
game 'gta5'

name 'qbx_spawn'
author 'Hryzen Studios'
version '1.0.0'
description 'Compatibility marker only — do not remove. qbx_core checks for a resource literally named qbx_spawn before it will trigger the spawn selector; the real logic lives in hryzn_spawn (or whichever spawn resource you run).'

-- Intentionally no scripts. This resource only needs to exist and stay
-- started so GetResourceState('qbx_spawn') resolves to 'started'.
