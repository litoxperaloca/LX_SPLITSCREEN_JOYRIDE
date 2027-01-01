<p align="center"><a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/portada.es.jpg" alt="Joyride Split. Uno maneja. El otro dispara desde el techo." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE/archive/refs/heads/main.zip"><img src=".github/img/b-zip.es.svg" alt="Descargar ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3862988809"><img src=".github/img/b-orig.es.svg" alt="Mod original"></a>
  <a href="#mods"><img src=".github/img/b-todos.es.svg" alt="Todos los mods LX"></a>
</p>

<div align="center">

[English](README.md) · **Español** · [Русский](README.ru.md)

`Project Zomboid B42.23+` · `CC0` · [Novedades](CHANGELOG.md)

</div>

# LX Joyride Split-Screen + Gamepad

[Joyride](https://steamcommunity.com/sharedfiles/filedetails/?id=3862988809) en pantalla dividida, para dos jugadores en la misma PC con un mando cada uno.

<table>
  <tr>
    <td width="33%" valign="top">Asomate por la ventana o viajá en el techo o en la caja mientras tu amigo maneja.</td>
    <td width="33%" valign="top">La rueda de Joyride, a un botón: cruceta arriba.</td>
    <td width="33%" valign="top">Desde el techo se acierta hacia todos lados.</td>
  </tr>
</table>

> [!NOTE]
> **Versión temprana.** Probada casi toda fuera del juego, con su motor de Lua, su cuenta real de acierto y dos mandos simulados. Falta ver en partida los ángulos de tiro de la 0.2.0. En una partida online se comporta como el original, con estos arreglos; no se probó en un servidor.

<h3><img src=".github/img/t-hace.es.svg" alt="Qué hace" width="100%"></h3>

- **La rueda, a un botón.** Viajando afuera, la cruceta arriba abre directo la rueda de Joyride, con la ayuda de botones en tu mitad de la pantalla.
- **El stick derecho ya no te corta la pose.** Tocarlo sin un arma en la mano la cortaba, o hacía desaparecer al conductor asomado.
- **Caerte te devuelve el mando.** Antes la rueda abierta se quedaba con él.
- **Un tirón de la PC ya no te tira.** Uno solo al frenar podía gastar casi todo el agarre sin aviso.
- **Desde el techo se dispara a todos lados.** El juego solo dejaba acertar hacia tu costado del auto. Desde la caja, a todos menos hacia adelante, que lo tapa la cabina.
- **Sin techo ni capó en los helicópteros.** Tampoco se salta en vuelo. Asomarse se puede.
- **Los NPC se quedan adentro.** Los que van en otro auto del mismo modelo ya no se ven a través de la carrocería.
- **Liviano.** Sin nadie afuera no hace nada por cuadro.
- **Joyride en español.** Los menús y las opciones de la partida.
- **No se redistribuye el código de Joyride.** Sus archivos se leen de tu copia instalada, se parchean en memoria y se ejecutan desde ahí. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

<h3><img src=".github/img/t-mando.es.svg" alt="Con el mando" width="100%"></h3>

| Dónde | Qué hacer |
|---|---|
| Sentado en el auto | Mantener la cruceta arriba, marcar **Joyride** con el stick derecho y soltar. Después, elegir el lugar. |
| Viajando afuera | Mantener la cruceta arriba: poses, otros lugares, volver adentro, saltar y menú del vehículo. |
| Parado al lado de un auto | Mantener la cruceta arriba: subirse al techo o a la caja. |
| En la segunda rueda | Marcar con el stick derecho y apretar y soltar la cruceta otra vez. <kbd>B</kbd> cierra. |
| Para disparar desde afuera | Stick derecho con un arma en la mano, y <kbd>RT</kbd>. |

Desde el techo se acierta hacia todos lados; desde la caja, hacia todos menos adelante, que lo tapa la cabina. El juego solo deja acertar hacia el costado propio del auto, y eso sigue igual adentro, en la ventana y en el capó. La velocidad del auto también sigue restando acierto.

<h3><img src=".github/img/t-instalar.es.svg" alt="Instalación" width="100%"></h3>

**Necesita:** [Joyride](https://steamcommunity.com/sharedfiles/filedetails/?id=3862988809).

1. **Bajá el ZIP.** Todavía no está en Steam: [descargalo de acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE/archive/refs/heads/main.zip), descomprimilo y copiá la carpeta a tus mods, como se explica más abajo. En Steam, suscribite a [Joyride](https://steamcommunity.com/sharedfiles/filedetails/?id=3862988809).
2. **Poné el LX abajo.** En **Mods**, en el menú principal, activá todos y dejá este después de Joyride. El `mod.info` ya lo declara. Con activarlo una vez alcanza para todos los jugadores. Las partidas guardadas tienen su propia lista: cambiala también ahí.

<details>
<summary><b>Instalar a mano</b></summary>

1. Descargá [el ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE/archive/refs/heads/main.zip) y descomprimilo.
2. Cambiale el nombre a la carpeta `LX_SPLITSCREEN_JOYRIDE-main` por `LX_SPLITSCREEN_JOYRIDE` y copiala a tu carpeta de mods:
   - Windows: `C:\Users\<vos>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. Tiene que quedar `...\Zomboid\mods\LX_SPLITSCREEN_JOYRIDE\42\mod.info`. Abrí el juego, entrá a **Mods** y activalo.

</details>

<h3><img src=".github/img/t-opciones.es.svg" alt="Opciones" width="100%"></h3>

Este parche no agrega ninguna. Las de siempre están en la página Joyride de las opciones de la partida.

<a name="mods"></a>

<h3><img src=".github/img/t-suite.es.svg" alt="Más mods para dos" width="100%"></h3>

**Los mods preguntan por «el jugador». Siempre contesta el 1.** La pantalla dividida es la modalidad con más bugs de la B42 estable, y los mods que valen la pena están pensados para un jugador o para online. Con mando es peor: el apuntado nuevo ni siquiera deja dispararle a un zombi en el suelo. Los mods LX cierran esa brecha. Cada uno funciona por separado: instalá solo los que precises.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Volvé a pegarle al que está en el piso." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Los bandidos ya saben que son dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Entren los dos. Salgan los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Pedí un taxi en pleno apocalipsis." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. Matamos a sus seres queridos. ¿En qué le puedo servir?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. Los NPC ven a los dos. Y actúan en consecuencia." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. El parche que hay que poner primero." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. El jugador 2 también vuela." width="15%"></a>
<img src=".github/img/m-joyride-aca.jpg" alt="Joyride Split. Uno maneja. El otro dispara desde el techo." width="15%">
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. Una cuadrilla para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Construí sin abrir la ventana gigante." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Escopeta, machete y mochila desde el minuto uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Arrancá peleando, no subiendo niveles." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cocina para los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/m-living-npc.jpg" alt="Living NPC Split. Dos familias. Una pantalla." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. Un botón para levantar a tu amigo." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Herido en la pierna, al hombro del otro." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. La misma historia, contada a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. Ella se queda con los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. Una pareja para cada uno." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Tu hijo por fin los ve a los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. El mapa se sigue poblando mientras viajan." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Bajen los dos. Cada uno con su máscara." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. Aparece un auto y la pantalla no se congela." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. La granada cae donde apuntás." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Bailen juntos. El mundo ya se terminó." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. El jugador 2 vuelve tal como lo dejaste." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. Vienen en auto. Y ahora van por los dos." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Que la pila de muertos no te frene el juego." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. El juego pinta todo dos veces. Este mod lo reparte." width="15%"></a>
</p>

<details>
<summary><b>Qué hace cada uno</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Volvé a pegarle al que está en el piso.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Los bandidos ya saben que son dos.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Entren los dos. Salgan los dos.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Pedí un taxi en pleno apocalipsis.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). Matamos a sus seres queridos. ¿En qué le puedo servir?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). Los NPC ven a los dos. Y actúan en consecuencia.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). El parche que hay que poner primero.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). El jugador 2 también vuela.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). Una cuadrilla para cada uno.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Construí sin abrir la ventana gigante.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Escopeta, machete y mochila desde el minuto uno.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Arrancá peleando, no subiendo niveles.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cocina para los dos.
- [LX Living NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC). Dos familias. Una pantalla.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). Un botón para levantar a tu amigo.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Herido en la pierna, al hombro del otro.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). La misma historia, contada a los dos.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). Ella se queda con los dos.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). Una pareja para cada uno.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Tu hijo por fin los ve a los dos.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). El mapa se sigue poblando mientras viajan.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Bajen los dos. Cada uno con su máscara.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). Aparece un auto y la pantalla no se congela.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). La granada cae donde apuntás.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Bailen juntos. El mundo ya se terminó.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). El jugador 2 vuelve tal como lo dejaste.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). Vienen en auto. Y ahora van por los dos.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Que la pila de muertos no te frene el juego.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). El juego pinta todo dos veces. Este mod lo reparte.

</details>

¿Encontraste un error? [Contalo acá](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE/issues) y sumá el final de tu archivo `console.txt`.

Si estos mods te arreglaron el coop, podés invitarme un café.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.es.svg" alt="Invitame un café"></a>

### Licencia

**CC0 1.0 Universal**, dominio público. Hacé lo que quieras: copialo, modificalo, metelo en un modpack, publicalo, vendelo. No hace falta permiso ni crédito (aunque siempre se agradece). Ver [`LICENSE`](LICENSE).

<details>
<summary><b>Cómo está hecho</b></summary>

- `42/media/lua/**/JR_*.lua`: parches de texto sobre los archivos del original. Los genera `_claude_work/scripts/gen_joyride_split.py`; no se editan a mano.
- `LXJR_Core.lua`: carga los parches y sabe qué vehículos son helicópteros.
- `LXJR_Ride.lua`: cuándo trabaja Joyride y cuándo descansa, qué asientos se dibujan y qué hace el stick derecho.
- `LXJR_Wheel.lua`: la rueda con mando y su ayuda de botones.
- `LXJR_Aim.lua`: hacia dónde se puede acertar desde el techo y la caja. `LXJR.BED_FRONT` es el ángulo que tapa la cabina.
- `LXJR_Patch.lua`, `LXJR_Notice.lua`, `LXJR_Target.lua` y `Translate/*/UI.json` también son generados (los textos salen de `textos.json`). `Translate/ES` y `AR`, `IG_UI.json` y `Sandbox.json`: la traducción de Joyride.

#### Probar

Desde `_claude_work`:

    python scripts/gen_joyride_split.py
    bash scripts/test_joyride_split.sh
    bash scripts/test_java_mod.sh LX_SplitAim JoyrideShotTest <ruta de LXJR_Aim.lua>

La segunda corre también el original sin parches y verifica que cada error se reproduzca. La tercera usa la cuenta de acierto real del juego. `tests/joyride_perf_bench.lua` mide las llamadas al motor por cuadro.

</details>

<p align="center"><sub>Mods hechos por <a href="https://github.com/litoxperaloca">litoxperaloca</a>, sin relación con The Indie Stone. Project Zomboid es de ellos y cada mod original es de su autor.</sub></p>
