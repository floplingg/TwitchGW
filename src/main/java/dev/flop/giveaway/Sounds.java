package dev.flop.giveaway;

import net.minecraft.client.Minecraft;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;

public final class Sounds {
    private Sounds() {}

    private static void play(SoundEvent e, float pitch, float volume) {
        Minecraft mc = Minecraft.getInstance();
        mc.execute(() -> mc.getSoundManager().play(SimpleSoundInstance.forUI(e, pitch, volume)));
    }

    public static void click() { play(SoundEvents.UI_BUTTON_CLICK.value(), 1.0f, 0.35f); }
    public static void tick(float pitch) { play(SoundEvents.NOTE_BLOCK_HAT.value(), pitch, 0.6f); }
    public static void wheelTick() { play(SoundEvents.NOTE_BLOCK_HAT.value(), 1.7f, 0.35f); }
    public static void win() {
        play(SoundEvents.PLAYER_LEVELUP, 1.0f, 0.8f);
        play(SoundEvents.NOTE_BLOCK_CHIME.value(), 1.5f, 0.7f);
    }
}
