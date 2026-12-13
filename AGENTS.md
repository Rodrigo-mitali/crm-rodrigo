# Project rules

- Render the installation's company logo through `Marca` and `MARCA.logo` on access, navigation and setup screens, keeping third-party integration branding separate so changing the company logo never changes connector identity.

- Keep `incrementar_campanha_voz` and `garantir_infra_do_projeto` executable only by internal service callers, not PUBLIC, anon or authenticated; their elevated operations must not bypass client access rules.