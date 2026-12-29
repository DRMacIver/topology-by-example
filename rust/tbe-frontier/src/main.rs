//! CLI binary for `tbe-frontier`: composable agent-in-the-loop dataset development toolkit.

use std::collections::BTreeMap;
use std::fs;
use std::path::Path;
use tbe_frontier::audit::{draw_blind_sample, summarize_audit, AuditDraw, AuditRating};
use tbe_frontier::dag::{build_dag, ReachabilityDag};
use tbe_frontier::export::{
    export_bundle, score_release, verify_bundle, ExportConfig, PropertyExportMeta,
};
use tbe_frontier::mine::{
    filter_mined, mine_combined, rank_units, ClosureFilter, MineFilter, MinedGaps,
};
use tbe_frontier::pool::{
    build_pool, exact_closure, solver_from_clauses, BuiltPool, ExtraPoolInput, Holdout,
};
use tbe_frontier::score::CompiledScorer;
use tbe_frontier::screen::{
    merge_reserves, screen_triples, ScreenConfig, ScreenedReserve, DEFAULT_FIXED_BASE_SPACES,
};
use tbe_frontier::select::{
    deep_verify_and_backfill, hold_out, run_sweep, select_portfolio, shuffle_indices,
    verify_portfolio, AntichainMode, SelectConfig, SelectedPortfolio,
};
use tbe_frontier::shadow::{validate_overlay, ShadowOverlay};
use tbe_frontier::shadow_impact::compute_shadow_impact;
use tbe_query_core::kb::{KbIndex, KnowledgeBase};
use tbe_query_core::SearchBudget;

fn required(args: &[String], flag: &str) -> Result<String, String> {
    value(args, flag)?.ok_or_else(|| format!("missing {flag}"))
}

// Distinguish an omitted setting from a malformed one. In particular a typo
// in a search budget must not turn a deterministic run into a timed search.
fn value(args: &[String], flag: &str) -> Result<Option<String>, String> {
    let Some(i) = args.iter().position(|a| a == flag) else {
        return Ok(None);
    };
    if has_flag(&args[i + 1..], flag) {
        return Err(format!("duplicate {flag}"));
    }
    args.get(i + 1)
        .filter(|s| !s.starts_with("--"))
        .cloned()
        .map(Some)
        .ok_or_else(|| format!("missing {flag} value"))
}

fn number<T: std::str::FromStr>(args: &[String], flag: &str) -> Result<Option<T>, String> {
    value(args, flag)?
        .map(|s| s.parse().map_err(|_| format!("invalid {flag}")))
        .transpose()
}

/// Both selection and release replay take a single combined list of exclusions.
fn read_holdout(args: &[String]) -> Result<Option<Holdout>, String> {
    let Some(i) = args.iter().position(|arg| arg == "--holdout") else {
        return Ok(None);
    };
    if has_flag(&args[i + 1..], "--holdout") {
        return Err("duplicate --holdout: combine the exclusions in one file".into());
    }
    let path = args
        .get(i + 1)
        .filter(|p| !p.is_empty() && !p.starts_with("--"))
        .ok_or("missing --holdout path")?;
    load_json(path).map(Some)
}

fn holdout_components(
    args: &[String],
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
) -> Result<Option<Vec<u32>>, String> {
    let Some(holdout) = read_holdout(args)? else {
        return Ok(None);
    };
    let components = hold_out(pool, reserve, dag, &holdout)?;
    eprintln!(
        "held out {} components for {} excluded questions",
        components.len(),
        holdout.question_count()
    );
    Ok(Some(components))
}

/// When supplied, replay the signed exclusions against the *whole* reserve.
fn check_holdout(
    args: &[String],
    pool: &BuiltPool,
    reserve: &ScreenedReserve,
    dag: &ReachabilityDag,
    pf: &SelectedPortfolio,
) -> Result<(), String> {
    if let Some(components) = holdout_components(args, pool, reserve, dag)? {
        if components != pf.config.held_out_components {
            return Err("portfolio does not match the supplied holdout".into());
        }
    }
    Ok(())
}

fn has_flag(args: &[String], flag: &str) -> bool {
    args.iter().any(|a| a == flag)
}

fn load_json<T: serde::de::DeserializeOwned>(path: &str) -> Result<T, String> {
    let text = fs::read_to_string(path).map_err(|e| format!("read {path}: {e}"))?;
    serde_json::from_str(&text).map_err(|e| format!("parse JSON {path}: {e}"))
}

fn save_json<T: serde::Serialize>(path: &str, value: &T) -> Result<(), String> {
    if let Some(parent) = Path::new(path).parent() {
        if !parent.as_os_str().is_empty() {
            fs::create_dir_all(parent).map_err(|e| e.to_string())?;
        }
    }
    let text = serde_json::to_string_pretty(value).map_err(|e| e.to_string())? + "\n";
    fs::write(path, text).map_err(|e| format!("write {path}: {e}"))
}

fn load_bin<T: serde::de::DeserializeOwned>(path: &str) -> Result<T, String> {
    let bytes = fs::read(path).map_err(|e| format!("read {path}: {e}"))?;
    bincode::deserialize(&bytes).map_err(|e| format!("deserialize {path}: {e}"))
}

fn save_bin<T: serde::Serialize>(path: &str, value: &T) -> Result<(), String> {
    if let Some(parent) = Path::new(path).parent() {
        if !parent.as_os_str().is_empty() {
            fs::create_dir_all(parent).map_err(|e| e.to_string())?;
        }
    }
    let bytes = bincode::serialize(value).map_err(|e| e.to_string())?;
    fs::write(path, bytes).map_err(|e| format!("write {path}: {e}"))
}

fn load_checked_kb(rest: &[String], pool: &BuiltPool) -> Result<KnowledgeBase, String> {
    let path = required(rest, "--kb")?;
    let mut kb: KnowledgeBase = load_json(&path)?;
    if let Some(path) = value(rest, "--shadow")? {
        let overlay: ShadowOverlay = load_json(&path)?;
        kb = tbe_frontier::shadow::augment_kb(&kb, &overlay, !has_flag(rest, "--no-shadow-extra"));
    }
    if kb.fingerprint != pool.kb_fingerprint
        || !kb.properties.iter().map(|p| &p.id).eq(&pool.prop_ids)
    {
        return Err("knowledge base does not match the pool".into());
    }
    Ok(kb)
}

fn check_mined(mined: &MinedGaps, pool: &BuiltPool) -> Result<(), String> {
    if mined.kb_fingerprint != pool.kb_fingerprint
        || mined.pool_digest != pool.digest()
        || mined.n_props != pool.prop_ids.len()
        || mined.n_profiles != pool.profiles.len()
        || mined.zero_shadow != pool.zero_shadow
    {
        return Err("mined candidates do not match the pool".into());
    }
    mined.validate_queries()
}

fn sweep_queries(
    cmd: &str,
    pool: &BuiltPool,
    kb: KnowledgeBase,
    batches: &mut [&mut Vec<Vec<u16>>],
    stream: bool,
) {
    let index = KbIndex::build(kb);
    let bank = tbe_frontier::ops::OperatorBank::build(&index, pool, &[]);
    if stream {
        let n = tbe_frontier::screen::stream_operators(pool, &bank, batches);
        eprintln!("{cmd}: {n} operator outputs including repeats across blocks");
    } else {
        let n = tbe_frontier::screen::sweep_operators(pool, &bank, None, batches);
        eprintln!("{cmd}: {n} distinct operator outputs");
    }
}

fn parse_lit(pool: &BuiltPool, raw: &str) -> Result<u16, String> {
    let s = raw.trim();
    let (pos, pid) = if let Some(r) = s.strip_prefix('~') {
        (false, r.trim())
    } else {
        (true, s)
    };
    let pi = pool
        .prop_ids
        .iter()
        .position(|p| p == pid)
        .ok_or_else(|| format!("unknown property id: {pid}"))?;
    Ok(tbe_frontier::bitset::lit_code(pi, pos))
}

fn mine_filter(rest: &[String], pool: &BuiltPool) -> Result<MineFilter, String> {
    let exclude_props: Vec<usize> = match value(rest, "--exclude-props")? {
        Some(s) => s
            .split(',')
            .filter(|x| !x.trim().is_empty())
            .map(|raw| {
                let pid = raw.trim();
                pool.prop_ids
                    .iter()
                    .position(|p| p == pid)
                    .ok_or_else(|| format!("unknown property id in --exclude-props: {pid}"))
            })
            .collect::<Result<Vec<_>, String>>()?,
        None => Vec::new(),
    };
    let exclude_lits: Vec<u16> = match value(rest, "--exclude-lits")? {
        Some(s) => s
            .split(',')
            .filter(|x| !x.trim().is_empty())
            .map(|raw| parse_lit(pool, raw))
            .collect::<Result<Vec<_>, String>>()?,
        None => Vec::new(),
    };
    Ok(MineFilter {
        zero_compat_min_cov: number(rest, "--zero-compat-cov")?,
        zero_compat_named_min_cov: number(rest, "--zero-compat-named-cov")?
            .or_else(|| has_flag(rest, "--zero-compat").then_some(0)),
        no_named_1miss: has_flag(rest, "--no-named-1miss"),
        no_any_1miss: has_flag(rest, "--no-any-1miss"),
        exclude_props,
        exclude_lits,
    })
}

fn run() -> Result<(), String> {
    let args: Vec<String> = std::env::args().collect();
    if args.len() < 2 {
        return Err(
            "Usage: tbe-frontier <build-pool|mine|rank-units|filter-mined|sample-mined|sweep-mined|sweep-queries|screen|reserves-to-mined|merge-reserves|dag|select|deep-verify|verify-portfolio|sweep|shadow-check|shadow-impact|dump-closures|audit-draw|audit-report|export|verify|score-release> [flags]"
                .into(),
        );
    }
    let cmd = args[1].as_str();
    let rest = &args[2..];

    match cmd {
        "build-pool" => {
            let kb_path = required(rest, "--kb")?;
            let out_path = required(rest, "--out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let extra: Option<ExtraPoolInput> = match value(rest, "--extra")? {
                Some(p) => Some(load_json(&p)?),
                None => None,
            };
            let shadow: Option<ShadowOverlay> = match value(rest, "--shadow")? {
                Some(p) => Some(load_json(&p)?),
                None => None,
            };
            let include_extra = !has_flag(rest, "--no-shadow-extra");
            let pool = build_pool(&kb, extra.as_ref(), shadow.as_ref(), include_extra)?;
            eprintln!(
                "pool built: {} props, {} raw -> {} unique profiles, {} ZFC clauses, {} excl, zero_shadow={}, skipped={}",
                pool.prop_ids.len(),
                pool.raw_profile_count,
                pool.profiles.len(),
                pool.zfc_clauses.len(),
                pool.excluded_queries.len(),
                pool.zero_shadow,
                pool.inconsistent_skipped.len(),
            );
            if !pool.inconsistent_skipped.is_empty() {
                eprintln!(
                    "  inconsistent skipped: {:?}",
                    &pool.inconsistent_skipped[..pool.inconsistent_skipped.len().min(10)]
                );
            }
            // Let a second solver replay the clauses and witnesses without
            // depending on bincode's representation of Rust structs.
            if let Some(path) = value(rest, "--json-out")? {
                if path == out_path {
                    return Err("--json-out and --out need different files".into());
                }
                save_json(&path, &pool)?;
            }
            save_bin(&out_path, &pool)?;
        }
        "mine" => {
            let pool_path = required(rest, "--pool")?;
            let out_path = required(rest, "--out")?;
            let min_arity: usize = number(rest, "--min-arity")?.unwrap_or(2);
            let max_arity: usize = number(rest, "--max-arity")?.unwrap_or(3);
            if min_arity < 2 || max_arity > 6 || min_arity > max_arity {
                return Err("expected 2 <= --min-arity <= --max-arity <= 6".into());
            }
            let pool: BuiltPool = load_bin(&pool_path)?;
            let parse_lit = |raw: &str| parse_lit(&pool, raw);
            let filter = mine_filter(rest, &pool)?;
            let anchors: Vec<u16> = match value(rest, "--anchors")? {
                Some(s) => s
                    .split(',')
                    .filter(|x| !x.trim().is_empty())
                    .map(parse_lit)
                    .collect::<Result<Vec<_>, _>>()?,
                None => Vec::new(),
            };
            let anchor_pairs: Vec<(u16, u16)> = match value(rest, "--anchor-pairs")? {
                Some(s) => s
                    .split(',')
                    .filter(|x| !x.trim().is_empty())
                    .map(|pair| {
                        let (a, b) = pair
                            .split_once(':')
                            .ok_or_else(|| format!("expected a:b in --anchor-pairs, got {pair}"))?;
                        Ok((parse_lit(a)?, parse_lit(b)?))
                    })
                    .collect::<Result<Vec<_>, String>>()?,
                None => Vec::new(),
            };
            let anchor_triples: Vec<(u16, u16, u16)> = match value(rest, "--anchor-triples")? {
                Some(s) => s
                    .split(',')
                    .filter(|x| !x.trim().is_empty())
                    .map(|tri| {
                        let mut parts = tri.split(':');
                        let a = parts.next().ok_or_else(|| {
                            format!("expected a:b:c in --anchor-triples, got {tri}")
                        })?;
                        let b = parts.next().ok_or_else(|| {
                            format!("expected a:b:c in --anchor-triples, got {tri}")
                        })?;
                        let c = parts.next().ok_or_else(|| {
                            format!("expected a:b:c in --anchor-triples, got {tri}")
                        })?;
                        if parts.next().is_some() {
                            return Err(format!("expected a:b:c in --anchor-triples, got {tri}"));
                        }
                        Ok((parse_lit(a)?, parse_lit(b)?, parse_lit(c)?))
                    })
                    .collect::<Result<Vec<_>, String>>()?,
                None => Vec::new(),
            };
            let mined = mine_combined(
                &pool,
                min_arity,
                max_arity,
                &anchors,
                &anchor_pairs,
                &anchor_triples,
                &filter,
            );
            eprintln!("mined total={}: {:?}", mined.queries.len(), mined.by_arity);
            save_bin(&out_path, &mined)?;
        }
        "filter-mined" | "rank-units" => {
            let pool_path = required(rest, "--pool")?;
            let mined_path = required(rest, "--mined")?;
            let out_path = required(rest, "--out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mut mined: MinedGaps = load_bin(&mined_path)?;
            check_mined(&mined, &pool)?;
            if let Some(paths) = value(rest, "--exclude-mined")? {
                let mut excluded = rustc_hash::FxHashSet::default();
                for path in paths.split(',') {
                    let previous: MinedGaps = load_bin(path.trim())?;
                    check_mined(&previous, &pool)?;
                    excluded.extend(previous.queries);
                }
                mined.queries.retain(|q| !excluded.contains(q));
            }
            let model = value(rest, "--model-json")?
                .map(|path| CompiledScorer::from_json_file(Path::new(&path), &pool))
                .transpose()?;
            let ranking = match (model.as_ref(), number(rest, "--limit")?) {
                (Some(m), Some(n)) => Some((m, n)),
                (None, None) if cmd == "filter-mined" => None,
                _ => return Err(format!("{cmd} requires --model-json and --limit together")),
            };
            let parse_list = |flag: &str| -> Result<Vec<u16>, String> {
                match value(rest, flag)? {
                    Some(s) => s
                        .split(',')
                        .filter(|x| !x.trim().is_empty())
                        .map(|raw| parse_lit(&pool, raw))
                        .collect(),
                    None => Ok(Vec::new()),
                }
            };
            let filter = ClosureFilter {
                require_closure_all: parse_list("--require-closure-all")?,
                require_closure_any: parse_list("--require-closure-any")?,
                exclude_closure_any: parse_list("--exclude-closure-any")?,
                dedup_closures: has_flag(rest, "--dedup-closures"),
                holdout: read_holdout(rest)?,
                property_cap: number(rest, "--property-cap")?.unwrap_or(0),
                pair_cap: number(rest, "--pair-cap")?.unwrap_or(0),
            };
            let t0 = std::time::Instant::now();
            let profiles = mine_filter(rest, &pool)?;
            if !profiles.is_empty() {
                let before = mined.queries.len();
                profiles.retain_candidates(&pool, &mut mined.queries);
                eprintln!("{cmd}: profile filters {before} -> {}", mined.queries.len());
            }
            if cmd == "rank-units" {
                let (model, limit) = ranking.expect("rank-units requires a scoring model");
                let out = rank_units(&pool, &mined, &filter, model, limit)?;
                eprintln!(
                    "rank-units: {} -> {} in {:.1}s (approximate, repeat exact filters with filter-mined)",
                    mined.queries.len(),
                    out.queries.len(),
                    t0.elapsed().as_secs_f64()
                );
                return save_bin(&out_path, &out);
            }
            let (stats, out) = filter_mined(&pool, &mined, &filter, ranking)?;
            eprintln!(
                "filter-mined: in={} after_fast={} after_exact={} out={} in {:.1}s",
                stats.input,
                stats.after_fast,
                stats.after_exact,
                stats.output,
                t0.elapsed().as_secs_f64()
            );
            save_bin(&out_path, &out)?;
        }
        "sample-mined" => {
            let paths = required(rest, "--mined")?;
            let out = required(rest, "--out")?;
            let limit: usize = number(rest, "--per-file")?.ok_or("missing --per-file")?;
            let seed: u64 = number(rest, "--seed")?.unwrap_or(42);
            let mut combined: Option<MinedGaps> = None;
            for (i, path) in paths.split(',').enumerate() {
                let mut batch: MinedGaps = load_bin(path.trim())?;
                batch.validate_queries()?;
                let mut order: Vec<_> = (0..batch.queries.len()).collect();
                shuffle_indices(&mut order, seed.wrapping_add(i as u64));
                let dest = combined.get_or_insert_with(|| MinedGaps {
                    kb_fingerprint: batch.kb_fingerprint.clone(),
                    pool_digest: batch.pool_digest.clone(),
                    zero_shadow: batch.zero_shadow,
                    n_props: batch.n_props,
                    n_profiles: batch.n_profiles,
                    by_arity: BTreeMap::new(),
                    queries: Vec::new(),
                });
                if dest.kb_fingerprint != batch.kb_fingerprint
                    || dest.pool_digest != batch.pool_digest
                    || dest.n_props != batch.n_props
                    || dest.n_profiles != batch.n_profiles
                    || dest.zero_shadow != batch.zero_shadow
                {
                    return Err(format!("incompatible mining inputs in {path}"));
                }
                for j in order.into_iter().take(limit) {
                    dest.queries.push(std::mem::take(&mut batch.queries[j]));
                }
            }
            let mut sample = combined.ok_or("no mining inputs")?;
            sample.queries.sort_unstable();
            sample.queries.dedup();
            for q in &sample.queries {
                sample.by_arity.entry(q.len()).or_default().after_excl += 1;
            }
            eprintln!(
                "sampled {} unique queries: {:?}",
                sample.queries.len(),
                sample.by_arity
            );
            if let Some(path) = value(rest, "--queries-out")? {
                save_json(&path, &sample.queries)?;
            }
            save_bin(&out, &sample)?;
        }
        "sweep-queries" => {
            // A question from a different search need not be a minimal gap
            // here. Return only signed lists, never a mined batch for this pool.
            #[derive(serde::Deserialize)]
            #[serde(deny_unknown_fields)]
            struct Probes {
                kb_fingerprint: String,
                prop_ids: Vec<String>,
                queries: Vec<Vec<u16>>,
            }
            let pool: BuiltPool = load_bin(&required(rest, "--pool")?)?;
            let kb = load_checked_kb(rest, &pool)?;
            let mut probes: Probes = load_json(&required(rest, "--queries")?)?;
            let out = required(rest, "--out")?;
            if probes.kb_fingerprint != pool.kb_fingerprint || probes.prop_ids != pool.prop_ids {
                return Err("query vocabulary or fingerprint does not match the pool".into());
            }
            tbe_frontier::mine::validate_queries(&probes.queries, pool.prop_ids.len())?;
            sweep_queries(
                cmd,
                &pool,
                kb,
                &mut [&mut probes.queries],
                has_flag(rest, "--stream"),
            );
            save_json(&out, &probes.queries)?;
        }
        "sweep-mined" => {
            let pool: BuiltPool = load_bin(&required(rest, "--pool")?)?;
            let kb = load_checked_kb(rest, &pool)?;
            let out = required(rest, "--out-dir")?;
            let inputs = required(rest, "--mined")?;
            let mut batches = BTreeMap::new();
            for path in inputs.split(',').map(str::trim) {
                let name = Path::new(path).file_name().ok_or("invalid input path")?;
                let dest = Path::new(&out).join(name);
                if dest.exists() || batches.contains_key(&dest) {
                    return Err(format!("refusing to overwrite {}", dest.display()));
                }
                let batch: MinedGaps = load_bin(path)?;
                check_mined(&batch, &pool)?;
                batches.insert(dest, (batch.queries.len(), batch));
            }
            let mut queries = batches
                .values_mut()
                .map(|(_, batch)| &mut batch.queries)
                .collect::<Vec<_>>();
            sweep_queries(cmd, &pool, kb, &mut queries, has_flag(rest, "--stream"));
            for (dest, (before, mut batch)) in batches {
                batch.by_arity.clear();
                for q in &batch.queries {
                    batch.by_arity.entry(q.len()).or_default().after_excl += 1;
                }
                eprintln!(
                    "{}: {before} -> {} candidates",
                    dest.display(),
                    batch.queries.len()
                );
                save_bin(dest.to_str().ok_or("invalid output path")?, &batch)?;
            }
        }
        "screen" => {
            let pool_path = required(rest, "--pool")?;
            let mined_path = required(rest, "--mined")?;
            let out_path = required(rest, "--out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mined: MinedGaps = load_bin(&mined_path)?;
            check_mined(&mined, &pool)?;
            let mut cfg = ScreenConfig::default();
            if has_flag(rest, "--skip-query") {
                cfg.run_query_screen = false;
            }
            if has_flag(rest, "--skip-op-sweep") {
                cfg.run_operator_sweep = false;
            }
            if has_flag(rest, "--deep-query") {
                if !cfg.run_query_screen {
                    return Err("--deep-query conflicts with --skip-query".into());
                }
                cfg.query_depth = cfg.deep_depth;
                cfg.query_max_nodes = cfg.deep_max_nodes;
                cfg.query_max_candidates = cfg.deep_max_candidates;
                cfg.query_max_prover_nodes = cfg.deep_max_prover_nodes;
                cfg.query_timeout_ms = cfg.deep_timeout_ms;
            }
            if let Some(d) = number(rest, "--query-depth")? {
                cfg.query_depth = d;
            }
            if let Some(ms) = number(rest, "--query-timeout-ms")? {
                cfg.query_timeout_ms = ms;
            }
            let kb = load_checked_kb(rest, &pool)?;
            let res = screen_triples(&kb, &pool, &mined, &cfg);
            print_screen_summary(&res);
            if let Some(p) = value(rest, "--summary-out")? {
                save_json(&p, &res.summary)?;
            }
            if let Some(p) = value(rest, "--opps-out")? {
                save_json(&p, &res.theorem_opportunities)?;
            }
            save_bin(&out_path, &res)?;
        }
        "reserves-to-mined" => {
            let reserves_arg = required(rest, "--reserves")?;
            let out_path = required(rest, "--out")?;
            let pool_path = required(rest, "--pool")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mut reserve_inputs = Vec::new();
            for path in reserves_arg.split(',') {
                reserve_inputs.push(load_bin(path.trim())?);
            }
            let out = tbe_frontier::mine::remine_reserves(&pool, &reserve_inputs)?;
            eprintln!(
                "reserves-to-mined: {} unique current gaps",
                out.queries.len()
            );
            save_bin(&out_path, &out)?;
        }
        "merge-reserves" => {
            let reserves_arg = required(rest, "--reserves")?;
            let out_path = required(rest, "--out")?;
            let mut loaded: Vec<ScreenedReserve> = Vec::new();
            for p in reserves_arg
                .split(',')
                .map(str::trim)
                .filter(|s| !s.is_empty())
            {
                loaded.push(load_bin(p)?);
            }
            let merged = merge_reserves(&loaded)?;
            print_screen_summary(&merged);
            if let Some(p) = value(rest, "--summary-out")? {
                save_json(&p, &merged.summary)?;
            }
            if let Some(p) = value(rest, "--opps-out")? {
                save_json(&p, &merged.theorem_opportunities)?;
            }
            save_bin(&out_path, &merged)?;
        }
        "dag" => {
            let pool_path = required(rest, "--pool")?;
            let reserve_path = required(rest, "--reserve")?;
            let out_path = required(rest, "--out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let fixed: Vec<String> = match value(rest, "--fixed-base")? {
                Some(s) => s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect(),
                None => DEFAULT_FIXED_BASE_SPACES
                    .iter()
                    .map(|s| (*s).to_string())
                    .collect(),
            };
            let kb = load_checked_kb(rest, &pool)?;
            if pool.kb_fingerprint != reserve.kb_fingerprint
                || pool.digest() != reserve.pool_digest
                || pool.prop_ids != reserve.prop_ids
                || pool.zero_shadow != reserve.zero_shadow
            {
                return Err("reserve does not match the pool".into());
            }
            let dag = build_dag(&kb, &pool, &reserve, &fixed);
            let n_excl = dag.excluded.iter().filter(|&&b| b).count();
            eprintln!(
                "dag built: {} triples, {} excluded (direct+propagated), {} SCCs (max {}), {} direct edges, {} reach edges, full Dilworth width={}",
                dag.n_triples,
                n_excl,
                dag.n_sccs,
                dag.max_scc_size,
                dag.direct_edge_count,
                dag.down_indices.len(),
                dag.full_width,
            );
            save_bin(&out_path, &dag)?;
        }
        "select" => {
            let pool_path = required(rest, "--pool")?;
            let reserve_path = required(rest, "--reserve")?;
            let dag_path = required(rest, "--dag")?;
            let out_path = required(rest, "--out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let mut cfg = SelectConfig::default();
            if let Some(n) = number(rest, "--target")? {
                cfg.target_n = n;
            }
            if let Some(m) = value(rest, "--mode")? {
                cfg.antichain_mode = match m.as_str() {
                    "sink" => AntichainMode::Sink,
                    "source" => AntichainMode::Source,
                    "none" => AntichainMode::None,
                    "ranked" => AntichainMode::Ranked,
                    "greedy" => AntichainMode::Greedy,
                    _ => return Err(format!("unknown mode {m}")),
                };
            }
            cfg.cov_threshold_pct =
                number(rest, "--cov-threshold")?.unwrap_or(cfg.cov_threshold_pct);
            cfg.max_compat_cov = number(rest, "--max-compat-cov")?;
            cfg.max_compat_named_cov = number(rest, "--max-compat-named-cov")?;
            if let Some(s) = value(rest, "--require-closure-all")? {
                cfg.require_closure_all = s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect();
            }
            if let Some(s) = value(rest, "--require-closure-any")? {
                cfg.require_closure_any = s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect();
            }
            if let Some(s) = value(rest, "--exclude-closure-any")? {
                cfg.exclude_closure_any = s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect();
            }
            cfg.min_arity = number(rest, "--min-arity")?;
            cfg.max_arity = number(rest, "--max-arity")?;
            cfg.max_compat_named_1miss = number(rest, "--max-1miss")?;
            cfg.bucket_cap = number(rest, "--bucket-cap")?.unwrap_or(cfg.bucket_cap);
            cfg.property_cap = number(rest, "--property-cap")?.unwrap_or(cfg.property_cap);
            cfg.pair_cap = number(rest, "--pair-cap")?.unwrap_or(cfg.pair_cap);
            cfg.triple_cap = number(rest, "--triple-cap")?.unwrap_or(cfg.triple_cap);
            cfg.face_cap = number(rest, "--face-cap")?.unwrap_or(cfg.face_cap);
            cfg.distinct_property_sets = has_flag(rest, "--distinct-property-sets");
            cfg.max_near_jaccard_pct = number(rest, "--max-near-jaccard-pct")?;
            cfg.max_witness_groups = number(rest, "--max-witness-groups")?;
            cfg.tournament_k = number(rest, "--tournament-k")?.unwrap_or(cfg.tournament_k);
            cfg.w_near = number(rest, "--w-near")?.unwrap_or(cfg.w_near);
            cfg.w_cone = number(rest, "--w-cone")?.unwrap_or(cfg.w_cone);
            cfg.w_1miss = number(rest, "--w-1miss")?.unwrap_or(cfg.w_1miss);
            cfg.w_2miss = number(rest, "--w-2miss")?.unwrap_or(cfg.w_2miss);
            cfg.w_any_1miss = number(rest, "--w-any-1miss")?.unwrap_or(cfg.w_any_1miss);
            cfg.w_near_count = number(rest, "--w-near-count")?.unwrap_or(cfg.w_near_count);
            cfg.tiered_1miss = has_flag(rest, "--tiered-1miss");
            cfg.model_json = value(rest, "--model-json")?;
            cfg.min_p_unsolved = number(rest, "--min-p-unsolved")?;
            cfg.w_p_unsolved = number(rest, "--w-p-unsolved")?.unwrap_or(cfg.w_p_unsolved);
            cfg.held_out_components =
                holdout_components(rest, &pool, &reserve, &dag)?.unwrap_or_default();
            cfg.seed = number(rest, "--seed")?.unwrap_or(cfg.seed);
            let sel = select_portfolio(&pool, &reserve, &dag, &cfg)?;
            eprintln!("selected: {:?}", sel.metrics);
            save_json(&out_path, &sel)?;
        }
        "deep-verify" | "verify-portfolio" => {
            let pool_path = required(rest, "--pool")?;
            let reserve_path = required(rest, "--reserve")?;
            let dag_path = required(rest, "--dag")?;
            let in_path = required(rest, "--portfolio")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let mut pf: SelectedPortfolio = load_json(&in_path)?;
            check_holdout(rest, &pool, &reserve, &dag, &pf)?;
            if cmd == "verify-portfolio" {
                verify_portfolio(&pool, &reserve, &dag, &pf)?;
                eprintln!(
                    "verified {} minimal, pairwise incomparable questions",
                    pf.items.len()
                );
                return Ok(());
            }
            let out_path = required(rest, "--out")?;
            let kb = load_checked_kb(rest, &pool)?;
            let defaults = ScreenConfig::default();
            let budget = SearchBudget {
                max_construction_depth: number(rest, "--depth")?.unwrap_or(defaults.deep_depth),
                max_construction_nodes: number(rest, "--max-nodes")?
                    .unwrap_or(defaults.deep_max_nodes),
                max_candidates_per_var: number(rest, "--max-candidates")?
                    .unwrap_or(defaults.deep_max_candidates),
                max_prover_nodes: number(rest, "--max-prover-nodes")?
                    .unwrap_or(defaults.deep_max_prover_nodes),
                timeout_ms: number(rest, "--timeout-ms")?.unwrap_or(defaults.deep_timeout_ms),
                max_witnesses: Some(1),
                include_partial: false,
            };
            let replaced = deep_verify_and_backfill(&kb, &pool, &reserve, &dag, &mut pf, budget)?;
            eprintln!("deep-verify replaced={replaced}, final={}", pf.items.len());
            save_json(&out_path, &pf)?;
        }
        "sweep" => {
            let pool_path = required(rest, "--pool")?;
            let reserve_path = required(rest, "--reserve")?;
            let dag_path = required(rest, "--dag")?;
            let cfg_path = required(rest, "--configs")?;
            let out_path = required(rest, "--out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let mut configs: Vec<(String, SelectConfig)> = load_json(&cfg_path)?;
            if let Some(components) = holdout_components(rest, &pool, &reserve, &dag)? {
                for (label, cfg) in &mut configs {
                    if !cfg.held_out_components.is_empty() && cfg.held_out_components != components
                    {
                        return Err(format!("{label} does not match the supplied holdout"));
                    }
                    cfg.held_out_components.clone_from(&components);
                }
            }
            let rows = run_sweep(&pool, &reserve, &dag, &configs)?;
            save_json(&out_path, &rows)?;
            eprintln!("sweep completed: {} runs -> {out_path}", rows.len());
        }
        "shadow-check" => {
            let kb_path = required(rest, "--kb")?;
            let pool_path = required(rest, "--pool")?;
            let shadow_path = required(rest, "--shadow")?;
            let out_path = required(rest, "--out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let ov: ShadowOverlay = load_json(&shadow_path)?;
            let idx = KbIndex::build(kb);
            let rep = validate_overlay(
                &idx,
                &pool.profiles,
                &ov,
                !has_flag(rest, "--no-shadow-extra"),
            );
            eprintln!(
                "shadow-check rules: new={} implied={} contradicted={} unknown={} | spaces: new={} witnessed={} inc_ver={} inc_sh={} unknown={}",
                rep.rules_valid_new,
                rep.rules_already_implied,
                rep.rules_contradicted,
                rep.rules_unknown_prop,
                rep.spaces_valid_new,
                rep.spaces_already_witnessed,
                rep.spaces_inconsistent_verified,
                rep.spaces_inconsistent_shadow,
                rep.spaces_unknown_prop,
            );
            save_json(&out_path, &rep)?;
        }
        "shadow-impact" => {
            let kb_path = required(rest, "--kb")?;
            let pool_path = required(rest, "--pool")?;
            let reserve_path = required(rest, "--reserve")?;
            let shadow_path = required(rest, "--shadow")?;
            let out_path = required(rest, "--out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: Option<ReachabilityDag> = match value(rest, "--dag")? {
                Some(p) => Some(load_bin(&p)?),
                None => None,
            };
            let ov: ShadowOverlay = load_json(&shadow_path)?;
            let fixed: Vec<String> = DEFAULT_FIXED_BASE_SPACES
                .iter()
                .map(|s| (*s).to_string())
                .collect();
            let rep = compute_shadow_impact(
                &kb,
                &pool,
                &reserve,
                dag.as_ref(),
                &ov,
                !has_flag(rest, "--no-shadow-extra"),
                &fixed,
            );
            save_json(&out_path, &rep)?;
            eprintln!(
                "shadow-impact wrote {} entries -> {out_path}",
                rep.entries.len()
            );
        }
        "audit-draw" => {
            let pool_path = required(rest, "--pool")?;
            let arms_arg = required(rest, "--arms")?;
            let per_arm: usize = number(rest, "--per-arm")?.unwrap_or(50);
            let seed: u64 = number(rest, "--seed")?.unwrap_or(20261225);
            let out_items = required(rest, "--out-blind")?;
            let out_key = required(rest, "--out-key")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mut loaded: Vec<(String, SelectedPortfolio)> = Vec::new();
            for pair in arms_arg.split(',') {
                let (label, path) = pair
                    .split_once('=')
                    .ok_or("expected label=path in --arms")?;
                loaded.push((label.trim().to_string(), load_json(path.trim())?));
            }
            let refs: Vec<(String, &SelectedPortfolio)> =
                loaded.iter().map(|(l, p)| (l.clone(), p)).collect();
            let draw: AuditDraw = draw_blind_sample(&pool.prop_ids, &refs, per_arm, seed);
            save_json(&out_items, &draw.blind_items)?;
            save_json(&out_key, &draw.key)?;
            eprintln!(
                "audit-draw: {} unique blind questions",
                draw.blind_items.len()
            );
        }
        "audit-report" => {
            let key_path = required(rest, "--key")?;
            let ratings_path = required(rest, "--ratings")?;
            let out_path = required(rest, "--out")?;
            let key = load_json::<Vec<_>>(&key_path)?;
            let ratings: Vec<AuditRating> = load_json(&ratings_path)?;
            let report = summarize_audit(&key, &ratings);
            save_json(&out_path, &report)?;
            eprintln!("{}", serde_json::to_string_pretty(&report).unwrap());
        }
        "export" => {
            let pool_path = required(rest, "--pool")?;
            let pf_path = required(rest, "--portfolio")?;
            let meta_path = required(rest, "--prop-meta")?;
            let out_dir = required(rest, "--out-dir")?;
            let cfg = ExportConfig {
                dataset_id: value(rest, "--dataset-id")?.unwrap_or_else(|| "TBE-EVAL-FQ".into()),
                slug: value(rest, "--slug")?.unwrap_or_else(|| "frontier-questions".into()),
                version: value(rest, "--version")?.unwrap_or_else(|| "1.0.0".into()),
                title: value(rest, "--title")?.unwrap_or_else(|| {
                    "Topology by Example: Frontier Questions Evaluation Set".into()
                }),
                git_commit: required(rest, "--git-commit")?,
                mathlib_rev: required(rest, "--mathlib-rev")?,
                require_zero_shadow: !has_flag(rest, "--allow-shadow"),
            };
            let pool: BuiltPool = load_bin(&pool_path)?;
            let pf: SelectedPortfolio = load_json(&pf_path)?;
            let reserve = load_bin(&required(rest, "--reserve")?)?;
            let dag = load_bin(&required(rest, "--dag")?)?;
            check_holdout(rest, &pool, &reserve, &dag, &pf)?;
            verify_portfolio(&pool, &reserve, &dag, &pf)?;
            let pmeta: BTreeMap<String, PropertyExportMeta> = load_json(&meta_path)?;
            let man = export_bundle(&pf, &pool.prop_ids, &pmeta, &cfg, Path::new(&out_dir))?;
            eprintln!(
                "exported {} v{}: {} questions, {} properties, zero_shadow={}",
                man.dataset_id,
                man.version,
                man.question_count,
                man.property_count,
                man.zero_shadow
            );
        }
        "verify" => {
            let dir = required(rest, "--dir")?;
            let strict = !has_flag(rest, "--allow-shadow");
            let man = verify_bundle(Path::new(&dir), strict)?;
            eprintln!(
                "verified {} v{}: {} questions, zero_shadow={}",
                man.dataset_id, man.version, man.question_count, man.zero_shadow
            );
        }
        "score-release" => {
            let dir = required(rest, "--dir")?;
            let pool: BuiltPool = load_bin(&required(rest, "--pool")?)?;
            let model = required(rest, "--model-json")?;
            let scorer = CompiledScorer::from_json_file(Path::new(&model), &pool)?;
            let holdout = read_holdout(rest)?.unwrap_or_else(|| Holdout::Equivalent(Vec::new()));
            let items = score_release(Path::new(&dir), &pool, &scorer, &holdout)?;
            serde_json::to_writer(std::io::stdout().lock(), &items).map_err(|e| e.to_string())?;
        }
        "dump-closures" => {
            use rayon::prelude::*;

            let pool_path = required(rest, "--pool")?;
            let queries_path = required(rest, "--queries")?;
            let out_path = required(rest, "--out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            if value(rest, "--fingerprint")?.is_some_and(|fp| fp != pool.kb_fingerprint) {
                return Err("closure pool and knowledge base do not match".into());
            }
            let queries: Vec<Vec<u16>> = load_json(&queries_path)?;
            let n_props = pool.prop_ids.len();
            if queries.iter().flatten().any(|&l| l as usize >= 2 * n_props) {
                return Err("literal outside the pool".into());
            }
            // Reuse a solver within each batch while bounding the growth of
            // its learnt clauses. The indexed collection preserves input order.
            let out: Vec<Option<Vec<u16>>> = queries
                .par_chunks(512)
                .flat_map_iter(|batch| {
                    let mut sat = solver_from_clauses(n_props, &pool.zfc_clauses);
                    batch.iter().map(move |q| {
                        exact_closure(&mut sat, n_props, q)
                            .map(|bits| bits.iter_ones().map(|i| i as u16).collect())
                    })
                })
                .collect();
            if let Some(path) = value(rest, "--support-out")? {
                use tbe_frontier::support::{Support, BASE_FEATURES, NAMES};
                let support = Support::new(&pool);
                let count = if has_flag(rest, "--both-signs") {
                    NAMES.len()
                } else {
                    BASE_FEATURES
                };
                let rows: Vec<_> = queries
                    .iter()
                    .map(|q| support.features(q)[..count].to_vec())
                    .collect();
                let mut data = serde_json::json!({
                    "pool_digest": pool.digest(),
                    "names": &NAMES[..count],
                    "rows": rows,
                });
                if has_flag(rest, "--pair-counts") {
                    let named = pool.profiles.iter().filter(|p| p.is_named).count();
                    data["totals"] = serde_json::json!([pool.profiles.len(), named]);
                    data["pairs"] = serde_json::json!(support.pair_counts());
                }
                save_json(&path, &data)?;
            } else if has_flag(rest, "--pair-counts") {
                return Err("--pair-counts requires --support-out".into());
            } else if has_flag(rest, "--both-signs") {
                return Err("--both-signs requires --support-out".into());
            }
            save_json(&out_path, &out)?;
            let ok = out.iter().filter(|x| x.is_some()).count();
            eprintln!(
                "dump-closures: {ok}/{} satisfiable -> {out_path}",
                queries.len()
            );
        }
        _ => return Err(format!("Unknown subcommand: {cmd}")),
    }
    Ok(())
}

fn print_screen_summary(res: &ScreenedReserve) {
    let s = &res.summary;
    eprintln!(
        "screened: in={} op_removed={} | q: yes={} no={} indep={} cond={} impact={} inc={} err={} clean={} | op_contra={} ({} opps) | 0_compat_named={} 0_compat_any={} 0_1miss_named={} | surviving={}",
        s.input_triples,
        s.op_sweep_removed,
        s.query_yes,
        s.query_no,
        s.query_independent,
        s.query_conditional,
        s.query_impact_linked,
        s.query_incomplete,
        s.query_error,
        s.query_clean,
        s.op_contradictions,
        s.distinct_theorem_opportunities,
        s.zero_compat_named,
        s.zero_compat_any,
        s.one_miss_named_zero,
        s.surviving_triples,
    );
}

fn main() {
    if let Err(e) = run() {
        eprintln!("error: {e}");
        std::process::exit(1);
    }
}
