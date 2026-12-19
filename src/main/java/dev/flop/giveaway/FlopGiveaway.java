package dev.flop.giveaway;

import com.mojang.blaze3d.platform.InputConstants;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.event.lifecycle.v1.ClientTickEvents;
import net.fabricmc.fabric.api.client.keymapping.v1.KeyMappingHelper;
import net.fabricmc.fabric.api.client.rendering.v1.hud.HudElementRegistry;
import net.fabricmc.fabric.api.client.rendering.v1.hud.VanillaHudElements;
import net.minecraft.client.KeyMapping;
import net.minecraft.resources.Identifier;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public final class FlopGiveaway implements ClientModInitializer {
    public static final String MOD_ID = "flopgiveaway";
    public static final Logger LOG = LoggerFactory.getLogger("Flop Giveaway");
    public static KeyMapping openKey;

    @Override
    public void onInitializeClient() {
        Config.load();

        KeyMapping.Category category = KeyMapping.Category.register(Identifier.fromNamespaceAndPath(MOD_ID, "main"));
        openKey = KeyMappingHelper.registerKeyMapping(new KeyMapping(
                "key.flopgiveaway.open", InputConstants.Type.KEYSYM, InputConstants.KEY_O, category));

        HudElementRegistry.attachElementAfter(VanillaHudElements.CHAT,
                Identifier.fromNamespaceAndPath(MOD_ID, "countdown"), Hud::render);

        ClientTickEvents.END_CLIENT_TICK.register(client -> {
            while (openKey.consumeClick()) {
                if (client.gui.screen() == null) {
                    client.gui.setScreen(Giveaway.state == Giveaway.State.DRAWING
                            ? new WheelScreen() : new GiveawayScreen());
                }
            }
            Giveaway.tick(client);
        });

        Config c = Config.get();
        if (!c.twitchChannel.isBlank()) TwitchChat.INSTANCE.connect(c.twitchChannel);
        if (!c.streamlabsToken.isBlank()) StreamlabsSocket.INSTANCE.connect(c.streamlabsToken);
        LOG.info("Flop Giveaway ready (press O)");
    }
}
