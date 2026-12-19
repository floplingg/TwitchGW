#!/usr/bin/env bash
# Prints the public API of the Minecraft/Fabric classes this mod uses.
set +e
MC=$(find ~/.gradle .gradle -name "*.jar" 2>/dev/null | grep -i minecraft | grep -iv -e sources -e fabric-api -e loader | xargs ls -S 2>/dev/null | head -5)
echo "== minecraft jars"; echo "$MC"
CP=$(echo "$MC" | tr '\n' ':')
FAPI=$(find ~/.gradle -name "fabric-*.jar" 2>/dev/null | grep -v sources | tr '\n' ':')
for c in net.minecraft.client.Minecraft net.minecraft.client.gui.Gui net.minecraft.client.gui.GuiGraphics \
  net.minecraft.client.gui.screens.Screen net.minecraft.client.gui.components.EditBox net.minecraft.client.KeyMapping \
  'net.minecraft.client.KeyMapping$Category' com.mojang.blaze3d.platform.InputConstants net.minecraft.client.input.MouseButtonEvent \
  net.minecraft.client.resources.sounds.SimpleSoundInstance net.minecraft.client.gui.Font net.minecraft.client.KeyboardHandler \
  net.minecraft.client.DeltaTracker net.minecraft.client.gui.components.events.AbstractContainerEventHandler; do
  echo "== $c"; javap -cp "$CP" -public "$c" 2>&1 | head -150
done
echo "== SoundEvents (subset)"; javap -cp "$CP" -public net.minecraft.sounds.SoundEvents 2>&1 | grep -E "UI_BUTTON_CLICK|NOTE_BLOCK_HAT|NOTE_BLOCK_CHIME|PLAYER_LEVELUP "
echo "== Options hide"; javap -cp "$CP" -public net.minecraft.client.Options 2>&1 | grep -i -E "hide|gui"
echo "== InputConstants KEY_O"; javap -cp "$CP" -public -constants com.mojang.blaze3d.platform.InputConstants 2>&1 | grep -E "KEY_O |KEY_O=|KEY_O;|Type|MOUSE_BUTTON_LEFT"
echo "== gui classes list"; for j in $(echo "$MC"); do unzip -l "$j" 2>/dev/null | grep -E "net/minecraft/client/gui/(Gui|GuiGraphics|Hud)[A-Za-z]*\.class|client/input/[A-Za-z]*\.class" ; done | head -40
echo "== fabric api client classes"
for j in $(echo "$FAPI" | tr ':' ' '); do unzip -l "$j" 2>/dev/null | grep -E "api/client/(keymapping|keybinding|rendering/v1/hud|event/lifecycle/v1/ClientTick)[^$]*\.class" ; done | sort -u | head -40
for c in net.fabricmc.fabric.api.client.rendering.v1.hud.HudElementRegistry net.fabricmc.fabric.api.client.rendering.v1.hud.HudElement \
  net.fabricmc.fabric.api.client.rendering.v1.hud.VanillaHudElements net.fabricmc.fabric.api.client.keymapping.v1.KeyMappingHelper \
  net.fabricmc.fabric.api.client.keybinding.v1.KeyBindingHelper net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents; do
  echo "== $c"; javap -cp "$CP:$FAPI" -public "$c" 2>&1 | head -40
done
