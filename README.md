# LX Joyride Split-Screen + Gamepad [B42]

`Project Zomboid B42.23+` · `v0.1.0` · `CC0`

Parche de [Joyride](https://steamcommunity.com/sharedfiles/filedetails/?id=3862988809) para dos jugadores en la misma PC, con un mando cada uno. Necesita ese mod activo y va después de él. No se redistribuye nada del original: sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en pantalla al empezar la partida.

## Con mando

| Dónde | Qué hacer |
|---|---|
| Sentado en el auto | Mantener la cruceta arriba, marcar **Joyride** con el stick derecho y soltar. Después, elegir el lugar. |
| Viajando afuera | Mantener la cruceta arriba: poses, otros lugares, volver adentro, saltar y menú del vehículo. |
| Parado al lado de un auto | Mantener la cruceta arriba: subirse al techo o a la caja. |
| En la segunda rueda | Marcar con el stick derecho y apretar y soltar la cruceta otra vez. B cierra. |

Para disparar desde afuera: stick derecho con un arma en la mano, y RT.

## Cómo está hecho

- `42/media/lua/**/JR_*.lua`: parches de texto sobre los archivos del original. Los genera `_claude_work/scripts/gen_joyride_split.py`; no se editan a mano.
- `LXJR_Core.lua`: carga los parches y sabe qué vehículos son helicópteros.
- `LXJR_Ride.lua`: cuándo trabaja Joyride y cuándo descansa, qué asientos se dibujan y qué hace el stick derecho.
- `LXJR_Wheel.lua`: la rueda con mando y su ayuda de botones.
- `LXJR_Patch.lua`, `LXJR_Notice.lua`, `LXJR_Target.lua` y `Translate/*/UI.json` también son generados (los textos salen de `textos.json`). `Translate/ES` y `AR`, `IG_UI.json` y `Sandbox.json`: la traducción de Joyride.

## Probar

Desde `_claude_work`:

    python scripts/gen_joyride_split.py
    bash scripts/test_joyride_split.sh

La segunda corre también el original sin parches y verifica que cada error se reproduzca. `tests/joyride_perf_bench.lua` mide las llamadas al motor por cuadro.

## Límites

- Probado solo fuera del juego, con su motor de Lua, dos mandos simulados y vehículos de mentira. Falta verlo en partida: posiciones, animaciones y disparos reales.
- En una partida online se comporta como el original, con estos arreglos. No se probó en un servidor.
