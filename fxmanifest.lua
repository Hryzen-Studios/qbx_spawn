fx_version 'cerulean'
game 'gta5'

name 'qbx_spawn'
author 'Hryzen Studios'
version '1.0.0'
description 'Compatibility marker only — this is NOT Qbox''s real qbx_spawn resource. Required alongside hryzn_spawn (or any other spawn-selector replacement) on QBX.'

-- Intentionally no scripts. qbx_core checks GetResourceState('qbx_spawn')
-- by literal resource name before it will trigger the spawn-selector flow
-- at all — it doesn't check whether anything registered a handler for the
-- event, just whether a resource with this exact folder name is running.
-- This resource only needs to exist and stay started to satisfy that check.
