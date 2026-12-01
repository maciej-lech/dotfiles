import { Platform } from "react-native";

const STYLE_ID = "paseo-custom-look";

const CSS = `
[data-testid^="sidebar-project-row-"],
[data-testid^="sidebar-workspace-row-"] {
  padding-top: 2px !important;
  padding-bottom: 2px !important;
  min-height: 0 !important;
}
[data-testid^="sidebar-workspace-list-"] {
  gap: 0 !important;
  margin-top: 0 !important;
  margin-bottom: 4px !important;
}
`;

// DOM globals are typed loosely because the plugin tsconfig omits the DOM lib.
export function injectCustomStyle(): () => void {
  const doc = Platform.OS === "web" ? (globalThis as any).document : null;
  if (!doc) return () => {};
  doc.getElementById(STYLE_ID)?.remove();
  const style = doc.createElement("style");
  style.id = STYLE_ID;
  style.textContent = CSS;
  doc.head.appendChild(style);
  return () => style.remove();
}
