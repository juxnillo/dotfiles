# Migración Niri → Umbriel

## Instalación

1. Copia el directorio `umbriel` a `~/.config/umbriel/`.
2. Revisa los nombres de monitor con `umbriel outputs`.
3. Valida antes de iniciar sesión:

   ```bash
   umbriel config validate
   ```

4. Selecciona la sesión Umbriel en tu gestor de inicio de sesión. Conserva Niri como sesión de recuperación hasta comprobarlo todo.

## Estructura

- `config.toml`: includes, autostart, entorno, layout, overview y animaciones.
- `outputs.toml`: DP-3 a 1920x1080@144 y HDMI-A-1 a 1920x1080@60.
- `input.toml`: teclado español, NumLock y cursor Bibata Modern Ice de 34 px.
- `appearance.toml`: colores Tokyo Night, esquinas de 25 px, sin borde y sombra.
- `keybinds.toml`: traducción de los atajos personales.
- `rules.toml`: PiP flotante y regla visual global.

## Ajustes que requieren revisión manual

- Los nombres `DP-3` y `HDMI-A-1` se han conservado literalmente. Confírmalos con `umbriel outputs`.
- Niri tenía el TrackPoint desactivado. Umbriel usa reglas por dispositivo: ejecuta `libinput list-devices`, copia el nombre exacto del TrackPoint y completa el bloque comentado de `input.toml`.
- Se eliminó `DISPLAY=:0`: es un valor fijo de la antigua configuración y no conviene forzarlo en una sesión Wayland.
- `Mod+3` y `Mod+4` estaban vacíos, por lo que no se han creado bindings.
- Los atajos de cambio de anchura/altura se han aproximado a las acciones de extent de Umbriel. La semántica no es idéntica en todos los layouts.
- `animations.kdl` estaba sin incluir en `config.kdl`; por eso el shader GLSL personalizado no estaba activo. Además, el shader utiliza la API de Niri y no se puede copiar directamente a Umbriel.
- La regla `place-within-backdrop` de Niri no tiene una traducción directa asumida aquí.
- No se ha añadido una regla de VRR para todas las ventanas; la salida DP-3 usa VRR en fullscreen, que es lo más parecido al comportamiento on-demand que tenías.

## Comprobaciones recomendadas

```bash
umbriel config validate
umbriel outputs
libinput list-devices
```

Después de iniciar sesión:

```bash
umbriel msg --help
```

Comprueba especialmente los atajos de workspace, las capturas, el panel de sesión de Noctalia y la posición relativa de ambos monitores.
