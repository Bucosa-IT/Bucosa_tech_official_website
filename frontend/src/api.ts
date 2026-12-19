const configuredApi = import.meta.env.VITE_API_URL?.trim();
const API = (configuredApi || "https://bucosa-tech-official-website-8.bucosatechofficial.workers.dev").replace(/\/+$/, "");

export async function request<T = any>(
  path: string,
  options: RequestInit = {},
  token?: string,
): Promise<T> {
  const headers = new Headers(options.headers);
  if (options.body) headers.set("Content-Type", "application/json");
  if (token) headers.set("Authorization", `Bearer ${token}`);

  const res = await fetch(`${API}${path.startsWith("/") ? path : `/${path}`}`, {
    ...options,
    headers,
  });
  const data = await res.json().catch(() => ({ error: "Invalid server response" }));
  if (!res.ok) throw new Error(data.error || `Request failed (${res.status})`);
  return data as T;
}

export const apiBase = API;
