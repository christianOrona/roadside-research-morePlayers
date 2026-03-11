using BepInEx;
using BepInEx.Logging;
using BepInEx.Unity.IL2CPP;
using HarmonyLib;

namespace MaxPlayersMod
{
    [BepInPlugin(MyPluginInfo.PLUGIN_GUID, MyPluginInfo.PLUGIN_NAME, MyPluginInfo.PLUGIN_VERSION)]
    public class Plugin : BasePlugin
    {
        internal static ManualLogSource PluginLog;

        public override void Load()
        {
            PluginLog = Log;
            Log.LogInfo("MaxPlayersMod loaded — patching max lobby size to 12.");

            var harmony = new Harmony(MyPluginInfo.PLUGIN_GUID);
            harmony.PatchAll();

            Log.LogInfo("MaxPlayersMod patches applied.");
        }
    }

    /// <summary>
    /// Patches FusionConnection.LaunchAsMultiplayer to raise MaxPlayers to 12
    /// before the StartGameArgs struct is built and sent to Photon Fusion.
    /// MaxPlayers is a plain int field (offset 0x54) — safe to set from IL2CPP interop.
    /// </summary>
    [HarmonyPatch(typeof(AvocadoShark.FusionConnection), nameof(AvocadoShark.FusionConnection.LaunchAsMultiplayer))]
    public static class Patch_LaunchAsMultiplayer
    {
        static void Prefix(AvocadoShark.FusionConnection __instance)
        {
            Plugin.PluginLog.LogInfo("[MaxPlayersMod] Intercepted LaunchAsMultiplayer. " +
                                     "Old MaxPlayers=" + __instance.MaxPlayers + ", setting to 12.");
            __instance.MaxPlayers = 12;
        }
    }
}
