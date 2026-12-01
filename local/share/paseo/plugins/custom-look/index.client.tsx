import type { PluginClientContext } from "@getpaseo/plugin/client";
import { injectCustomStyle } from "./client/web";

export default function contribute(_client: PluginClientContext) {
  return injectCustomStyle();
}
