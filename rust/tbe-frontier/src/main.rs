//! CLI binary for `tbe-frontier`: composable agent-in-the-loop dataset development toolkit.

use std::collections::BTreeMap;
use std::fs;
use std::path::Path;
use tbe_frontier::audit::{draw_blind_sample, summarize_audit, AuditDraw, AuditRating};
use tbe_frontier::dag::{build_dag, ReachabilityDag};
use tbe_frontier::export::{export_bundle, verify_bundle, ExportConfig, PropertyExportMeta};
use tbe_frontier::mine::{mine_minimal_gaps, MinedGaps};
use tbe_frontier::pool::{build_pool, BuiltPool, ExtraPoolInput};
use tbe_frontier::screen::{
    screen_triples, ScreenConfig, ScreenedReserve, DEFAULT_FIXED_BASE_SPACES,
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
            "Usage: tbe-frontier <build-pool|mine|screen|dag|select|deep-verify|sweep|shadow-check|shadow-impact|audit-draw|audit-report|export|verify> [flags]"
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
                "pool built: {} props, {} raw -> {} unique profiles, {} ZFC clauses, {} excl3, zero_shadow={}, skipped={}",
                pool.prop_ids.len(),
                pool.raw_profile_count,
                pool.profiles.len(),
                pool.zfc_clauses.len(),
                pool.excluded_triples.len(),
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
            let max_arity: usize = get_arg(rest, "--max-arity")
                .and_then(|s| s.parse().ok())
                .unwrap_or(3);
            let pool: BuiltPool = load_bin(&pool_path)?;
            let mined = mine_minimal_gaps(&pool, max_arity);
            eprintln!(
                "mined: arity2 raw={} sat={} excl={}, arity3 raw={} sat={} excl={}",
                mined.raw_minimal_2,
                mined.sat_2,
                mined.after_excl_2,
                mined.raw_minimal_3,
                mined.sat_3,
                mined.after_excl_3,
            );
            save_bin(&out_path, &mined)?;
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
            if has_flag(rest, "--tiered-1miss") {
                cfg.tiered_1miss = true;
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
