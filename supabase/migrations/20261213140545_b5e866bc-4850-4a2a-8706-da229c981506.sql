REVOKE EXECUTE ON FUNCTION public.incrementar_campanha_voz(uuid, text, integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.incrementar_campanha_voz(uuid, text, integer) TO service_role;

REVOKE EXECUTE ON FUNCTION public.garantir_infra_do_projeto(text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.garantir_infra_do_projeto(text) TO service_role;

-- Regression checks: client roles must be denied and internal callers retained.
DO $test_voice_campaign$
BEGIN
  IF has_function_privilege('anon', 'public.incrementar_campanha_voz(uuid,text,integer)', 'EXECUTE')
     OR has_function_privilege('authenticated', 'public.incrementar_campanha_voz(uuid,text,integer)', 'EXECUTE') THEN
    RAISE EXCEPTION 'Voice campaign counter must not be executable by client roles';
  END IF;
  IF NOT has_function_privilege('service_role', 'public.incrementar_campanha_voz(uuid,text,integer)', 'EXECUTE') THEN
    RAISE EXCEPTION 'Voice campaign counter must remain executable by the internal service';
  END IF;
END
$test_voice_campaign$;

DO $test_project_infrastructure$
BEGIN
  IF has_function_privilege('anon', 'public.garantir_infra_do_projeto(text)', 'EXECUTE')
     OR has_function_privilege('authenticated', 'public.garantir_infra_do_projeto(text)', 'EXECUTE') THEN
    RAISE EXCEPTION 'Project infrastructure must not be executable by client roles';
  END IF;
  IF NOT has_function_privilege('service_role', 'public.garantir_infra_do_projeto(text)', 'EXECUTE') THEN
    RAISE EXCEPTION 'Project infrastructure must remain executable by the internal service';
  END IF;
END
$test_project_infrastructure$;