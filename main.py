"""Punto de entrada de MLauncher."""

from __future__ import annotations

from mlauncher.ui.app import MLauncherApp


def main() -> None:
    app = MLauncherApp()
    app.mainloop()


if __name__ == "__main__":
    main()
