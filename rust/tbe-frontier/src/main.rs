//! CLI binary for `tbe-frontier`: composable agent-in-the-loop dataset development toolkit.

use std::collections::BTreeMap;
use std::fs;
use std::path::Path;
use tbe_frontier::audit::{draw_blind_sample, summarize_audit, AuditDraw, AuditRating};
use tbe_frontier::dag::{build_dag, ReachabilityDag};
use tbe_frontier::export::{export_bundle, verify_bundle, ExportConfig, PropertyExportMeta};
use tbe_frontier::mine::{filter_mined, mine_combined, ClosureFilter, MineFilter, MinedGaps};
use tbe_frontier::pool::{build_pool, exact_closure, solver_from_clauses, BuiltPool, ExtraPoolInput};
use tbe_frontier::screen::{
    merge_reserves, screen_triples, ScreenConfig, ScreenedReserve, DEFAULT_FIXED_BASE_SPACES,
};
use tbe_frontier::select::{
    deep_verify_and_backfill, run_sweep, select_portfolio, AntichainMode, SelectConfig,
    SelectedPortfolio,
};
use tbe_frontier::shadow::{validate_overlay, ShadowOverlay};
use tbe_frontier::shadow_impact::compute_shadow_impact;
use tbe_query_core::kb::{KbIndex, KnowledgeBase};
use tbe_query_core::SearchBudget;

fn get_arg(args: &[String], flag: &str) -> Option<String> {
    args.windows(2)
        .find(|w| w[0] == flag)
        .map(|w| w[1].clone())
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

fn run() -> Result<(), String> {
    let args: Vec<String> = std::env::args().collect();
    if args.len() < 2 {
        return Err(
            "Usage: tbe-frontier <build-pool|mine|filter-mined|screen|merge-reserves|dag|select|deep-verify|sweep|shadow-check|shadow-impact|audit-draw|audit-report|export|verify> [flags]"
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
                eprintln!("  inconsistent skipped: {:?}", &pool.inconsistent_skipped[..pool.inconsistent_skipped.len().min(10)]);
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
            let parse_lit = |raw: &str| -> Result<u16, String> {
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
                    .ok_or_else(|| format!("unknown property id in anchor: {pid}"))?;
                Ok(tbe_frontier::bitset::lit_code(pi, pos))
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
                    .map(parse_lit)
                    .collect::<Result<Vec<_>, String>>()?,
                None => Vec::new(),
            };
            let filter = MineFilter {
                zero_compat_min_cov: get_arg(rest, "--zero-compat-cov").and_then(|s| s.parse().ok()),
                zero_compat_named_min_cov: get_arg(rest, "--zero-compat-named-cov")
                    .and_then(|s| s.parse().ok())
                    .or_else(|| has_flag(rest, "--zero-compat").then_some(0)),
                no_named_1miss: has_flag(rest, "--no-named-1miss"),
                no_any_1miss: has_flag(rest, "--no-any-1miss"),
                exclude_props,
                exclude_lits,
            };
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
                        let a = parts
                            .next()
                            .ok_or_else(|| format!("expected a:b:c in --anchor-triples, got {tri}"))?;
                        let b = parts
                            .next()
                            .ok_or_else(|| format!("expected a:b:c in --anchor-triples, got {tri}"))?;
                        let c = parts
                            .next()
                            .ok_or_else(|| format!("expected a:b:c in --anchor-triples, got {tri}"))?;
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
            let mined: MinedGaps = load_bin(&mined_path)?;
            let parse_lit = |raw: &str| -> Result<u16, String> {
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
            };
            let parse_list = |flag: &str| -> Result<Vec<u16>, String> {
                match get_arg(rest, flag) {
                    Some(s) => s
                        .split(',')
                        .filter(|x| !x.trim().is_empty())
                        .map(parse_lit)
                        .collect(),
                    None => Ok(Vec::new()),
                }
            };
            let filter = ClosureFilter {
                require_closure_all: parse_list("--require-closure-all")?,
                require_closure_any: parse_list("--require-closure-any")?,
                exclude_closure_any: parse_list("--exclude-closure-any")?,
                dedup_closures: has_flag(rest, "--dedup-closures"),
            };
            let t0 = std::time::Instant::now();
            let (stats, out) = filter_mined(&pool, &mined, &filter);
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
        "screen" => {
            let kb_path = get_arg(rest, "--kb").ok_or("missing --kb")?;
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let mined_path = get_arg(rest, "--mined").ok_or("missing --mined")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mined: MinedGaps = load_bin(&mined_path)?;
            let mut cfg = ScreenConfig::default();
            if has_flag(rest, "--skip-query") {
                cfg.run_query_screen = false;
            }
            if has_flag(rest, "--skip-op-sweep") {
                cfg.run_operator_sweep = false;
            }
            if let Some(d) = get_arg(rest, "--query-depth").and_then(|s| s.parse().ok()) {
                cfg.query_depth = d;
            }
            if let Some(ms) = get_arg(rest, "--query-timeout-ms").and_then(|s| s.parse().ok()) {
                cfg.query_timeout_ms = ms;
            }
            if let Some(shadow_path) = get_arg(rest, "--shadow") {
                let ov: ShadowOverlay = load_json(&shadow_path)?;
                let kb_aug = tbe_frontier::shadow::augment_kb(&kb, &ov, !has_flag(rest, "--no-shadow-extra"));
                let res = screen_triples(&kb_aug, &pool, &mined, &cfg);
                print_screen_summary(&res);
                if let Some(p) = get_arg(rest, "--summary-out") {
                    save_json(&p, &res.summary)?;
                }
                if let Some(p) = get_arg(rest, "--opps-out") {
                    save_json(&p, &res.theorem_opportunities)?;
                }
                save_bin(&out_path, &res)?;
            } else {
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
        }
        "reserves-to-mined" => {
            let reserves_arg = get_arg(rest, "--reserves").ok_or("missing --reserves r1.bin,r2.bin,...")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let mut kb_fingerprint = String::new();
            let mut zero_shadow = true;
            let mut ref_props: Option<Vec<String>> = None;
            let mut prop_to_idx: std::collections::HashMap<String, usize> = std::collections::HashMap::new();
            let mut seen = std::collections::HashSet::<Vec<u16>>::new();
            let mut queries: Vec<Vec<u16>> = Vec::new();
            let mut by_arity: BTreeMap<usize, tbe_frontier::mine::ArityStats> = BTreeMap::new();
            for p in reserves_arg.split(',').map(str::trim).filter(|s| !s.is_empty()) {
                let r: ScreenedReserve = load_bin(p)?;
                if ref_props.is_none() {
                    kb_fingerprint = r.kb_fingerprint.clone();
                    zero_shadow = r.zero_shadow;
                    for (i, pid) in r.prop_ids.iter().enumerate() {
                        prop_to_idx.insert(pid.clone(), i);
                    }
                    ref_props = Some(r.prop_ids.clone());
                } else {
                    zero_shadow = zero_shadow && r.zero_shadow;
                }
                for t in &r.triples {
                    let mut remapped = Vec::with_capacity(t.lits.len());
                    let mut ok = true;
                    for &lc in &t.lits {
                        let pid = &r.prop_ids[(lc >> 1) as usize];
                        if let Some(&ni) = prop_to_idx.get(pid) {
                            remapped.push(((ni << 1) | ((lc & 1) as usize)) as u16);
                        } else {
                            ok = false;
                            break;
                        }
                    }
                    if !ok {
                        continue;
                    }
                    remapped.sort_unstable();
                    if seen.insert(remapped.clone()) {
                        let st = by_arity.entry(remapped.len()).or_default();
                        st.raw_minimal += 1;
                        st.passed_zero_compat += 1;
                        st.sat += 1;
                        st.after_excl += 1;
                        queries.push(remapped);
                    }
                }
            }
            let n_props = ref_props.as_ref().map(|v| v.len()).unwrap_or(0);
            let out = MinedGaps {
                kb_fingerprint,
                zero_shadow,
                n_props,
                n_profiles: 0,
                by_arity,
                queries,
            };
            eprintln!("reserves-to-mined: {} unique queries (n_props={n_props})", out.queries.len());
            save_bin(&out_path, &out)?;
        }
        "merge-reserves" => {
            let reserves_arg = get_arg(rest, "--reserves").ok_or("missing --reserves r1.bin,r2.bin,...")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let mut loaded: Vec<ScreenedReserve> = Vec::new();
            for p in reserves_arg.split(',').map(str::trim).filter(|s| !s.is_empty()) {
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
            let kb_path = get_arg(rest, "--kb").ok_or("missing --kb")?;
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let fixed: Vec<String> = match get_arg(rest, "--fixed-base") {
                Some(s) => s.split(',').map(|x| x.trim().to_string()).filter(|x| !x.is_empty()).collect(),
                None => DEFAULT_FIXED_BASE_SPACES.iter().map(|s| (*s).to_string()).collect(),
            };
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
            if let Some(mnc) = get_arg(rest, "--max-compat-named-cov").and_then(|s| s.parse().ok()) {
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
            if let Some(c) = get_arg(rest, "--bucket-cap").and_then(|s| s.parse().ok()) {
                cfg.bucket_cap = c;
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
            if let Some(v) = get_arg(rest, "--min-p-unsolved").and_then(|s| s.parse().ok()) {
                cfg.min_p_unsolved = Some(v);
            }
            if let Some(w) = get_arg(rest, "--w-p-unsolved").and_then(|s| s.parse().ok()) {
                cfg.w_p_unsolved = w;
            }
            if let Some(s) = get_arg(rest, "--seed").and_then(|s| s.parse().ok()) {
                cfg.seed = s;
            }
            let sel = select_portfolio(&pool, &reserve, &dag, &cfg);
            eprintln!("selected: {:?}", sel.metrics);
            save_json(&out_path, &sel)?;
        }
        "deep-verify" => {
            let kb_path = get_arg(rest, "--kb").ok_or("missing --kb")?;
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let reserve_path = get_arg(rest, "--reserve").ok_or("missing --reserve")?;
            let dag_path = get_arg(rest, "--dag").ok_or("missing --dag")?;
            let in_path = get_arg(rest, "--portfolio").ok_or("missing --portfolio")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let kb: KnowledgeBase = load_json(&kb_path)?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let reserve: ScreenedReserve = load_bin(&reserve_path)?;
            let dag: ReachabilityDag = load_bin(&dag_path)?;
            let mut pf: SelectedPortfolio = load_json(&in_path)?;
            let budget = SearchBudget {
                max_construction_depth: get_arg(rest, "--depth").and_then(|s| s.parse().ok()).unwrap_or(4),
                max_construction_nodes: get_arg(rest, "--max-nodes").and_then(|s| s.parse().ok()).unwrap_or(4096),
                max_candidates_per_var: get_arg(rest, "--max-candidates").and_then(|s| s.parse().ok()).unwrap_or(1500),
                max_prover_nodes: get_arg(rest, "--max-prover-nodes").and_then(|s| s.parse().ok()).unwrap_or(12000),
                timeout_ms: get_arg(rest, "--timeout-ms").and_then(|s| s.parse().ok()).unwrap_or(10000),
                max_witnesses: Some(1),
                include_partial: false,
            };
            let replaced = deep_verify_and_backfill(&kb, &pool, &reserve, &dag, &mut pf, budget);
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
            let rows = run_sweep(&pool, &reserve, &dag, &configs);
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
            let rep = validate_overlay(&idx, &pool.profiles, &ov, !has_flag(rest, "--no-shadow-extra"));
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
            let fixed: Vec<String> = DEFAULT_FIXED_BASE_SPACES.iter().map(|s| (*s).to_string()).collect();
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
            eprintln!("shadow-impact wrote {} entries -> {out_path}", rep.entries.len());
        }
        "audit-draw" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let arms_arg = get_arg(rest, "--arms").ok_or("missing --arms label=path,...")?;
            let per_arm: usize = get_arg(rest, "--per-arm").and_then(|s| s.parse().ok()).unwrap_or(50);
            let seed: u64 = get_arg(rest, "--seed").and_then(|s| s.parse().ok()).unwrap_or(20261225);
            let out_items = get_arg(rest, "--out-blind").ok_or("missing --out-blind")?;
            let out_key = get_arg(rest, "--out-key").ok_or("missing --out-key")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mut loaded: Vec<(String, SelectedPortfolio)> = Vec::new();
            for pair in arms_arg.split(',') {
                let (label, path) = pair.split_once('=').ok_or("expected label=path in --arms")?;
                loaded.push((label.trim().to_string(), load_json(path.trim())?));
            }
            let refs: Vec<(String, &SelectedPortfolio)> = loaded.iter().map(|(l, p)| (l.clone(), p)).collect();
            let draw: AuditDraw = draw_blind_sample(&pool.prop_ids, &refs, per_arm, seed);
            save_json(&out_items, &draw.blind_items)?;
            save_json(&out_key, &draw.key)?;
            eprintln!("audit-draw: {} unique blind questions", draw.blind_items.len());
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
                dataset_id: get_arg(rest, "--dataset-id").unwrap_or_else(|| "TBE-EVAL-FT".into()),
                slug: get_arg(rest, "--slug").unwrap_or_else(|| "frontier-triples".into()),
                version: get_arg(rest, "--version").unwrap_or_else(|| "1.0.0".into()),
                title: get_arg(rest, "--title")
                    .unwrap_or_else(|| "Topology by Example: Frontier Triples Evaluation Set".into()),
                git_commit: get_arg(rest, "--git-commit").unwrap_or_else(|| "unknown".into()),
                mathlib_rev: get_arg(rest, "--mathlib-rev").unwrap_or_else(|| "unknown".into()),
                require_zero_shadow: !has_flag(rest, "--allow-shadow"),
            };
            let pool: BuiltPool = load_bin(&pool_path)?;
            let pf: SelectedPortfolio = load_json(&pf_path)?;
            let pmeta: BTreeMap<String, PropertyExportMeta> = load_json(&meta_path)?;
            let man = export_bundle(&pf, &pool.prop_ids, &pmeta, &cfg, Path::new(&out_dir))?;
            eprintln!(
                "exported {} v{}: {} questions, {} properties, zero_shadow={}",
                man.dataset_id, man.version, man.question_count, man.property_count, man.zero_shadow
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
        "dump-closures" => {
            let pool_path = get_arg(rest, "--pool").ok_or("missing --pool")?;
            let queries_path = get_arg(rest, "--queries").ok_or("missing --queries")?;
            let out_path = get_arg(rest, "--out").ok_or("missing --out")?;
            let pool: BuiltPool = load_bin(&pool_path)?;
            let queries: Vec<Vec<u16>> = load_json(&queries_path)?;
            let n_props = pool.prop_ids.len();
            let mut sat = solver_from_clauses(n_props, &pool.zfc_clauses);
            let mut out: Vec<Option<Vec<u16>>> = Vec::with_capacity(queries.len());
            for q in &queries {
                let cl = exact_closure(&mut sat, n_props, q)
                    .map(|bits| bits.iter_ones().map(|i| i as u16).collect());
                out.push(cl);
            }
            save_json(&out_path, &out)?;
            let ok = out.iter().filter(|x| x.is_some()).count();
            eprintln!("dump-closures: {ok}/{} satisfiable -> {out_path}", queries.len());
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
