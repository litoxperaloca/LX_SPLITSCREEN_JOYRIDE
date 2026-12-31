# Cambios

## 0.1.0 (2026-12-30)

Primera versión, para Joyride 1.0.5 y el juego 42.23. Probada solo fuera del juego.

### Mando y pantalla partida

- Viajando afuera, la cruceta arriba abre directo la rueda de Joyride. Desde ahí se llega al menú del vehículo.
- Con un solo lugar posible (el conductor, un helicóptero, o si no se permite viajar afuera) se asoma sin otra rueda.
- Ayuda de botones debajo de la rueda, en la mitad de cada jugador.
- Tocar el stick derecho sin un arma en la mano ya no corta la pose ni hace desaparecer al conductor asomado. Con RB se sigue pudiendo correr la cámara.
- Si el viaje termina con la rueda abierta, se cierra y devuelve el mando.

### Arreglos

- Un tirón de la PC mientras el auto frena ya no gasta casi todo el agarre de una vez: en la prueba, 0,7 s pasan de costar 92 % a 14 %.
- En los helicópteros solo se puede asomarse: ni techo, ni capó, ni saltar en vuelo.
- Los NPC sentados en un auto del mismo modelo ya no se ven a través de la carrocería.

### Rendimiento

- Sin nadie afuera no hace nada por cuadro. El original, después del primer viaje, seguía trabajando hasta cerrar el juego.
- Con los dos afuera y uno apuntando pasa de 173 a 89 llamadas al motor por cuadro.
- En pantalla partida ya no manda la puntería al servidor local (unos 6 mensajes por segundo que nadie leía).

### Textos

- Joyride en español (España y Argentina).
