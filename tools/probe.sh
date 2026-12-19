#!/usr/bin/env bash
set +e
MC=$(find ~/.gradle -name "minecraft-merged-deobf-26.3.jar" 2>/dev/null | head -1)
[ -z "$MC" ] && MC=$(find .gradle -name "minecraft-merged*.jar" | head -1)
FAPI=$(find ~/.gradle -name "fabric-*.jar" 2>/dev/null | grep -v sources | tr '\n' ':')
CP="$MC:$FAPI"
p() { echo "== $1"; javap -cp "$CP" ${2:--public} "$1" 2>&1 | head -${3:-200}; }
p net.minecraft.client.gui.GuiGraphicsExtractor -public 260
p net.minecraft.client.gui.Hud -public 80
p net.minecraft.client.gui.components.events.ContainerEventHandler
p net.minecraft.client.gui.components.events.GuiEventListener
p net.minecraft.client.gui.screens.Screen -protected 120
p net.minecraft.client.gui.components.AbstractWidget -public 90
p net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents
p 'net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents$EndTick'
p net.fabricmc.fabric.api.client.keymapping.v1.KeyMappingHelper
p net.fabricmc.fabric.api.client.rendering.v1.hud.VanillaHudElements
echo "== Identifier"; javap -cp "$CP" -public net.minecraft.resources.Identifier | grep -E "static .*Identifier (fromNamespaceAndPath|of|parse|withDefaultNamespace)"
echo "== Component"; javap -cp "$CP" -public net.minecraft.network.chat.Component | grep -E "static .*(literal|empty)\("
echo "== levelup"; javap -cp "$CP" -public net.minecraft.sounds.SoundEvents | grep -i levelup
echo "== hideGui"; for c in net.minecraft.client.Options net.minecraft.client.gui.Hud net.minecraft.client.gui.Gui; do javap -cp "$CP" -public "$c" | grep -i -E "hidegui|hide_gui|isHidden|hudHidden|guiHidden"; done
echo "== Matrix stack type used by pose"; javap -cp "$CP" -public net.minecraft.client.gui.GuiGraphicsExtractor | grep -i -E "pose|stratum|layer"
