//! CLI binary for `tbe-frontier`: composable agent-in-the-loop dataset development toolkit.

use std::collections::BTreeMap;
use std::fs;
use std::path::Path;
use tbe_frontier::audit::{draw_blind_sample, summarize_audit, AuditDraw, AuditRating};
use tbe_frontier::dag::{build_dag, ReachabilityDag};
use tbe_frontier::export::{
    export_bundle, score_release, verify_bundle, ExportConfig, PropertyExportMeta,
};
use tbe_frontier::mine::{filter_mined, mine_combined, ClosureFilter, MineFilter, MinedGaps};
use tbe_frontier::pool::{
    build_pool, exact_closure, solver_from_clauses, BuiltPool, ExtraPoolInput,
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

fn get_arg(args: &[String], flag: &str) -> Option<String> {
    args.windows(2).find(|w| w[0] == flag).map(|w| w[1].clone())
}

fn cap(args: &[String], flag: &str) -> Result<usize, String> {
    get_arg(args, flag).map_or(Ok(0), |value| {
        value.parse().map_err(|_| format!("invalid {flag}"))
    })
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
    let path = get_arg(rest, "--kb").ok_or("missing --kb")?;
    let mut kb: KnowledgeBase = load_json(&path)?;
    if let Some(path) = get_arg(rest, "--shadow") {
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
    Ok(())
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
    let coverage = |flag: &str| {
        get_arg(rest, flag)
            .map(|s| s.parse::<u16>().map_err(|_| format!("invalid {flag}")))
            .transpose()
    };
    let exclude_props: Vec<usize> = match get_arg(rest, "--exclude-props") {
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
    let exclude_lits: Vec<u16> = match get_arg(rest, "--exclude-lits") {
        Some(s) => s
            .split(',')
            .filter(|x| !x.trim().is_empty())
            .map(|raw| parse_lit(pool, raw))
            .collect::<Result<Vec<_>, String>>()?,
        None => Vec::new(),
    };
    Ok(MineFilter {
        zero_compat_min_cov: coverage("--zero-compat-cov")?,
        zero_compat_named_min_cov: coverage("--zero-compat-named-cov")?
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
            "Usage: tbe-frontier <build-pool|mine|filter-mined|sample-mined|sweep-mined|screen|reserves-to-mined|merge-reserves|dag|select|deep-verify|verify-portfolio|sweep|shadow-check|shadow-impact|dump-closures|audit-draw|audit-report|export|verify|score-release> [flags]"
                .into(),
        );
    }
    let cmd = args[1].as_str();
    let rest = &args[2..];

    match cmd {
        "build-pool" => {
            let kb_path = get_arg(rest, "--kb").ok_or("missing --kb")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let extra: Option<ExtraPoolInput> = match get_arg(rest, "--extra") {
                Some(p) => Some(load_json(&p)?),
                None => None,
            };
            let shadow: Option<ShadowOverlay> = match get_arg(rest, "--shadow") {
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
            if let Some(path) = get_arg(rest, "--json-out") {
                if path == out_path {
                    return Err("--json-out and --out need different files".into());
                }
                save_json(&path, &pool)?;
            }
            save_bin(&out_path, &pool)?;
        }
        "mine" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let min_arity: usize = get_arg(rest, "--min-arity")
                .and_then(|s| s.parse().ok())
                .unwrap_or(2);
            let max_arity: usize = get_arg(rest, "--max-arity")
                .and_then(|s| s.parse().ok())
                .unwrap_or(3);
            let pool: BuiltPool = load_bin(&pool_path)?;
            let parse_lit = |raw: &str| parse_lit(&pool, raw);
            let filter = mine_filter(rest, &pool)?;
            let anchors: Vec<u16> = match get_arg(rest, "--anchors") {
                Some(s) => s
                    .split(',')
                    .filter(|x| !x.trim().is_empty())
                    .map(parse_lit)
                    .collect::<Result<Vec<_>, _>>()?,
                None => Vec::new(),
            };
            let anchor_pairs: Vec<(u16, u16)> = match get_arg(rest, "--anchor-pairs") {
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
            let anchor_triples: Vec<(u16, u16, u16)> = match get_arg(rest, "--anchor-triples") {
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
        "filter-mined" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let mined_path = get_arg(rest, "--mined").ok_or("missing --mined")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mut mined: MinedGaps = load_bin(&mined_path)?;
            check_mined(&mined, &pool)?;
            if let Some(paths) = get_arg(rest, "--exclude-mined") {
                let mut excluded = rustc_hash::FxHashSet::default();
                for path in paths.split(',') {
                    let previous: MinedGaps = load_bin(path.trim())?;
                    check_mined(&previous, &pool)?;
                    excluded.extend(previous.queries);
                }
                mined.queries.retain(|q| !excluded.contains(q));
            }
            let model = get_arg(rest, "--model-json")
                .map(|path| {
                    CompiledScorer::from_json_file(
                        Path::new(&path),
                        &pool.prop_ids,
                        &pool.kb_fingerprint,
                    )
                })
                .transpose()?;
            let ranking = match (model.as_ref(), get_arg(rest, "--limit")) {
                (Some(m), Some(n)) => Some((m, n.parse().map_err(|_| "invalid --limit")?)),
                (None, None) => None,
                _ => return Err("filter-mined requires --model-json and --limit together".into()),
            };
            let parse_list = |flag: &str| -> Result<Vec<u16>, String> {
                match get_arg(rest, flag) {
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
                property_cap: cap(rest, "--property-cap")?,
                pair_cap: cap(rest, "--pair-cap")?,
            };
            let t0 = std::time::Instant::now();
            let profiles = mine_filter(rest, &pool)?;
            if !profiles.is_empty() {
                let before = mined.queries.len();
                profiles.retain_candidates(&pool, &mut mined.queries);
                eprintln!(
                    "filter-mined: profile filters {before} -> {}",
                    mined.queries.len()
                );
            }
            let (stats, out) = filter_mined(&pool, &mined, &filter, ranking);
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
            let paths = get_arg(rest, "--mined").ok_or("missing --mined a.bin,b.bin,...")?;
            let out = get_arg(rest, "--out").ok_or("missing --out")?;
            let limit = get_arg(rest, "--per-file")
                .ok_or("missing --per-file")?
                .parse::<usize>()
                .map_err(|_| "invalid --per-file")?;
            let seed = get_arg(rest, "--seed")
                .unwrap_or_else(|| "42".into())
                .parse::<u64>()
                .map_err(|_| "invalid --seed")?;
            let mut combined: Option<MinedGaps> = None;
            for (i, path) in paths.split(',').enumerate() {
                let mut batch: MinedGaps = load_bin(path.trim())?;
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
            if let Some(path) = get_arg(rest, "--queries-out") {
                save_json(&path, &sample.queries)?;
            }
            save_bin(&out, &sample)?;
        }
        "sweep-mined" => {
            let pool: BuiltPool = load_bin(&get_arg(rest, "--pool").ok_or("missing --pool")?)?;
            let kb = load_checked_kb(rest, &pool)?;
            let out = get_arg(rest, "--out-dir").ok_or("missing --out-dir")?;
            let inputs = get_arg(rest, "--mined").ok_or("missing --mined a.bin,b.bin,...")?;
            let mut batches = BTreeMap::new();
            for path in inputs.split(',').map(str::trim) {
                let name = Path::new(path).file_name().ok_or("invalid input path")?;
                let dest = Path::new(&out).join(name);
                if dest.exists() || batches.contains_key(&dest) {
                    return Err(format!("refusing to overwrite {}", dest.display()));
                }
                let batch: MinedGaps = load_bin(path)?;
                check_mined(&batch, &pool)?;
                batches.insert(dest, batch);
            }
            let index = tbe_query_core::kb::KbIndex::build(kb);
            let bank = tbe_frontier::ops::OperatorBank::build(&index, &pool, &[]);
            let outputs = tbe_frontier::screen::operator_columns(&pool, &bank, None);
            eprintln!(
                "sweep-mined: {} distinct operator outputs",
                outputs.n_profiles
            );
            for (dest, mut batch) in batches {
                let before = batch.queries.len();
                tbe_frontier::screen::filter_witnessed(&mut batch.queries, &outputs);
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
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let mined_path = get_arg(rest, "--mined").ok_or("missing --mined")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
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
            if let Some(d) = get_arg(rest, "--query-depth").and_then(|s| s.parse().ok()) {
                cfg.query_depth = d;
            }
            if let Some(ms) = get_arg(rest, "--query-timeout-ms").and_then(|s| s.parse().ok()) {
                cfg.query_timeout_ms = ms;
            }
            let kb = load_checked_kb(rest, &pool)?;
            let res = screen_triples(&kb, &pool, &mined, &cfg);
            print_screen_summary(&res);
            if let Some(p) = get_arg(rest, "--summary-out") {
                save_json(&p, &res.summary)?;
            }
            if let Some(p) = get_arg(rest, "--opps-out") {
                save_json(&p, &res.theorem_opportunities)?;
            }
            save_bin(&out_path, &res)?;
        }
        "reserves-to-mined" => {
            let reserves_arg =
                get_arg(rest, "--reserves").ok_or("missing --reserves r1.bin,r2.bin,...")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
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
            let reserves_arg =
                get_arg(rest, "--reserves").ok_or("missing --reserves r1.bin,r2.bin,...")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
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
            if let Some(p) = get_arg(rest, "--summary-out") {
                save_json(&p, &merged.summary)?;
            }
            if let Some(p) = get_arg(rest, "--opps-out") {
                save_json(&p, &merged.theorem_opportunities)?;
            }
            save_bin(&out_path, &merged)?;
        }
        "dag" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let fixed: Vec<String> = match get_arg(rest, "--fixed-base") {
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
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let dag_path = get_arg(rest, "--dag").ok_or("missing --dag")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let mut cfg = SelectConfig::default();
            if let Some(n) = get_arg(rest, "--target").and_then(|s| s.parse().ok()) {
                cfg.target_n = n;
            }
            if let Some(m) = get_arg(rest, "--mode") {
                cfg.antichain_mode = match m.as_str() {
                    "sink" => AntichainMode::Sink,
                    "source" => AntichainMode::Source,
                    "none" => AntichainMode::None,
                    _ => return Err(format!("unknown mode {m}")),
                };
            }
            if let Some(t) = get_arg(rest, "--cov-threshold").and_then(|s| s.parse().ok()) {
                cfg.cov_threshold_pct = t;
            }
            if let Some(mc) = get_arg(rest, "--max-compat-cov").and_then(|s| s.parse().ok()) {
                cfg.max_compat_cov = Some(mc);
            }
            if let Some(mnc) = get_arg(rest, "--max-compat-named-cov").and_then(|s| s.parse().ok())
            {
                cfg.max_compat_named_cov = Some(mnc);
            }
            if let Some(s) = get_arg(rest, "--require-closure-all") {
                cfg.require_closure_all = s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect();
            }
            if let Some(s) = get_arg(rest, "--require-closure-any") {
                cfg.require_closure_any = s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect();
            }
            if let Some(s) = get_arg(rest, "--exclude-closure-any") {
                cfg.exclude_closure_any = s
                    .split(',')
                    .map(|x| x.trim().to_string())
                    .filter(|x| !x.is_empty())
                    .collect();
            }
            if let Some(k) = get_arg(rest, "--min-arity").and_then(|s| s.parse().ok()) {
                cfg.min_arity = Some(k);
            }
            if let Some(k) = get_arg(rest, "--max-arity").and_then(|s| s.parse().ok()) {
                cfg.max_arity = Some(k);
            }
            if let Some(m1) = get_arg(rest, "--max-1miss").and_then(|s| s.parse().ok()) {
                cfg.max_compat_named_1miss = Some(m1);
            }
            if let Some(value) = get_arg(rest, "--bucket-cap") {
                cfg.bucket_cap = value.parse().map_err(|_| "invalid --bucket-cap")?;
            }
            cfg.property_cap = cap(rest, "--property-cap")?;
            cfg.pair_cap = cap(rest, "--pair-cap")?;
            if let Some(value) = get_arg(rest, "--tournament-k") {
                cfg.tournament_k = value.parse().map_err(|_| "invalid --tournament-k")?;
            }
            if let Some(w) = get_arg(rest, "--w-near").and_then(|s| s.parse().ok()) {
                cfg.w_near = w;
            }
            if let Some(w) = get_arg(rest, "--w-cone").and_then(|s| s.parse().ok()) {
                cfg.w_cone = w;
            }
            if let Some(w) = get_arg(rest, "--w-1miss").and_then(|s| s.parse().ok()) {
                cfg.w_1miss = w;
            }
            if let Some(w) = get_arg(rest, "--w-2miss").and_then(|s| s.parse().ok()) {
                cfg.w_2miss = w;
            }
            if let Some(w) = get_arg(rest, "--w-any-1miss").and_then(|s| s.parse().ok()) {
                cfg.w_any_1miss = w;
            }
            if let Some(w) = get_arg(rest, "--w-near-count").and_then(|s| s.parse().ok()) {
                cfg.w_near_count = w;
            }
            if has_flag(rest, "--tiered-1miss") {
                cfg.tiered_1miss = true;
            }
            if let Some(p) = get_arg(rest, "--model-json") {
                cfg.model_json = Some(p);
            }
            if has_flag(rest, "--min-p-unsolved") {
                let p =
                    get_arg(rest, "--min-p-unsolved").ok_or("missing --min-p-unsolved value")?;
                cfg.min_p_unsolved = Some(p.parse().map_err(|_| "invalid --min-p-unsolved")?);
            }
            if has_flag(rest, "--w-p-unsolved") {
                let w = get_arg(rest, "--w-p-unsolved").ok_or("missing --w-p-unsolved value")?;
                cfg.w_p_unsolved = w.parse().map_err(|_| "invalid --w-p-unsolved")?;
            }
            if has_flag(rest, "--holdout") {
                let path = get_arg(rest, "--holdout").ok_or("missing --holdout path")?;
                let queries: Vec<Vec<u16>> = load_json(&path)?;
                cfg.held_out_components = hold_out(&pool, &reserve, &dag, &queries)?;
                eprintln!(
                    "held out {} components for {} pilot items",
                    cfg.held_out_components.len(),
                    queries.len()
                );
            }
            if let Some(s) = get_arg(rest, "--seed").and_then(|s| s.parse().ok()) {
                cfg.seed = s;
            }
            let sel = select_portfolio(&pool, &reserve, &dag, &cfg)?;
            eprintln!("selected: {:?}", sel.metrics);
            save_json(&out_path, &sel)?;
        }
        "deep-verify" | "verify-portfolio" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let dag_path = get_arg(rest, "--dag").ok_or("missing --dag")?;
            let in_path = get_arg(rest, "--portfolio").ok_or("missing --portfolio")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let mut pf: SelectedPortfolio = load_json(&in_path)?;
            if cmd == "verify-portfolio" {
                verify_portfolio(&pool, &reserve, &dag, &pf)?;
                eprintln!(
                    "verified {} minimal, pairwise incomparable questions",
                    pf.items.len()
                );
                return Ok(());
            }
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let kb = load_checked_kb(rest, &pool)?;
            let defaults = ScreenConfig::default();
            let budget = SearchBudget {
                max_construction_depth: get_arg(rest, "--depth")
                    .and_then(|s| s.parse().ok())
                    .unwrap_or(defaults.deep_depth),
                max_construction_nodes: get_arg(rest, "--max-nodes")
                    .and_then(|s| s.parse().ok())
                    .unwrap_or(defaults.deep_max_nodes),
                max_candidates_per_var: get_arg(rest, "--max-candidates")
                    .and_then(|s| s.parse().ok())
                    .unwrap_or(defaults.deep_max_candidates),
                max_prover_nodes: get_arg(rest, "--max-prover-nodes")
                    .and_then(|s| s.parse().ok())
                    .unwrap_or(defaults.deep_max_prover_nodes),
                timeout_ms: get_arg(rest, "--timeout-ms")
                    .and_then(|s| s.parse().ok())
                    .unwrap_or(defaults.deep_timeout_ms),
                max_witnesses: Some(1),
                include_partial: false,
            };
            let replaced = deep_verify_and_backfill(&kb, &pool, &reserve, &dag, &mut pf, budget)?;
            eprintln!("deep-verify replaced={replaced}, final={}", pf.items.len());
            save_json(&out_path, &pf)?;
        }
        "sweep" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let dag_path = get_arg(rest, "--dag").ok_or("missing --dag")?;
            let cfg_path = get_arg(rest, "--configs").ok_or("missing --configs")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let configs: Vec<(String, SelectConfig)> = load_json(&cfg_path)?;
            let rows = run_sweep(&pool, &reserve, &dag, &configs)?;
            save_json(&out_path, &rows)?;
            eprintln!("sweep completed: {} runs -> {out_path}", rows.len());
        }
        "shadow-check" => {
            let kb_path = get_arg(rest, "--kb").ok_or("missing --kb")?;
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let shadow_path = get_arg(rest, "--shadow").ok_or("missing --shadow")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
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
            let kb_path = get_arg(rest, "--kb").ok_or("missing --kb")?;
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let shadow_path = get_arg(rest, "--shadow").ok_or("missing --shadow")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: Option<ReachabilityDag> = match get_arg(rest, "--dag") {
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
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let arms_arg = get_arg(rest, "--arms").ok_or("missing --arms label=path,...")?;
            let per_arm: usize = get_arg(rest, "--per-arm")
                .and_then(|s| s.parse().ok())
                .unwrap_or(50);
            let seed: u64 = get_arg(rest, "--seed")
                .and_then(|s| s.parse().ok())
                .unwrap_or(20261225);
            let out_items = get_arg(rest, "--out-blind").ok_or("missing --out-blind")?;
            let out_key = get_arg(rest, "--out-key").ok_or("missing --out-key")?;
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
            let key_path = get_arg(rest, "--key").ok_or("missing --key")?;
            let ratings_path = get_arg(rest, "--ratings").ok_or("missing --ratings")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let key = load_json::<Vec<_>>(&key_path)?;
            let ratings: Vec<AuditRating> = load_json(&ratings_path)?;
            let report = summarize_audit(&key, &ratings);
            save_json(&out_path, &report)?;
            eprintln!("{}", serde_json::to_string_pretty(&report).unwrap());
        }
        "export" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let pf_path = get_arg(rest, "--portfolio").ok_or("missing --portfolio")?;
            let meta_path = get_arg(rest, "--prop-meta").ok_or("missing --prop-meta")?;
            let out_dir = get_arg(rest, "--out-dir").ok_or("missing --out-dir")?;
            let cfg = ExportConfig {
                dataset_id: get_arg(rest, "--dataset-id").unwrap_or_else(|| "TBE-EVAL-FQ".into()),
                slug: get_arg(rest, "--slug").unwrap_or_else(|| "frontier-questions".into()),
                version: get_arg(rest, "--version").unwrap_or_else(|| "1.0.0".into()),
                title: get_arg(rest, "--title").unwrap_or_else(|| {
                    "Topology by Example: Frontier Questions Evaluation Set".into()
                }),
                git_commit: get_arg(rest, "--git-commit").ok_or("missing --git-commit")?,
                mathlib_rev: get_arg(rest, "--mathlib-rev").ok_or("missing --mathlib-rev")?,
                require_zero_shadow: !has_flag(rest, "--allow-shadow"),
            };
            let pool: BuiltPool = load_bin(&pool_path)?;
            let pf: SelectedPortfolio = load_json(&pf_path)?;
            let reserve = load_bin(&get_arg(rest, "--reserve").ok_or("missing --reserve")?)?;
            let dag = load_bin(&get_arg(rest, "--dag").ok_or("missing --dag")?)?;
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
            let dir = get_arg(rest, "--dir").ok_or("missing --dir")?;
            let strict = !has_flag(rest, "--allow-shadow");
            let man = verify_bundle(Path::new(&dir), strict)?;
            eprintln!(
                "verified {} v{}: {} questions, zero_shadow={}",
                man.dataset_id, man.version, man.question_count, man.zero_shadow
            );
        }
        "score-release" => {
            let dir = get_arg(rest, "--dir").ok_or("missing --dir")?;
            let pool: BuiltPool = load_bin(&get_arg(rest, "--pool").ok_or("missing --pool")?)?;
            let model = get_arg(rest, "--model-json").ok_or("missing --model-json")?;
            let scorer = CompiledScorer::from_json_file(
                Path::new(&model),
                &pool.prop_ids,
                &pool.kb_fingerprint,
            )?;
            let holdout: Vec<Vec<u16>> = get_arg(rest, "--holdout")
                .map(|path| load_json(&path))
                .transpose()?
                .unwrap_or_default();
            let items = score_release(Path::new(&dir), &pool, &scorer, &holdout)?;
            serde_json::to_writer(std::io::stdout().lock(), &items).map_err(|e| e.to_string())?;
        }
        "dump-closures" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let queries_path = get_arg(rest, "--queries").ok_or("missing --queries")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            if get_arg(rest, "--fingerprint").is_some_and(|fp| fp != pool.kb_fingerprint) {
                return Err("closure pool and knowledge base do not match".into());
            }
            let queries: Vec<Vec<u16>> = load_json(&queries_path)?;
            let n_props = pool.prop_ids.len();
            let mut sat = solver_from_clauses(n_props, &pool.zfc_clauses);
            let mut out: Vec<Option<Vec<u16>>> = Vec::with_capacity(queries.len());
            for q in &queries {
                if q.iter().any(|&l| l as usize >= 2 * n_props) {
                    return Err("literal outside the pool".into());
                }
                let cl = exact_closure(&mut sat, n_props, q)
                    .map(|bits| bits.iter_ones().map(|i| i as u16).collect());
                out.push(cl);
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
