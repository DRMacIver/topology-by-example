//! Property-based tests using Hegel (`hegeltest`) for the Topological Space Query Engine:
//!
//! 1. `hegel_arbitrary_queries_lean_compiles`:
//!    Generates arbitrary well-typed first-order queries (1–2 variables, `exists`/`forall`,
//!    boolean connectives, properties, qualified relations) and asserts that whenever the
//!    engine produces a Lean 4 proof, `lake env lean` compiles it cleanly.
//! 2. `hegel_satisfiable_queries_found_and_lean_compiles`:
//!    Generates queries that by construction MUST have witness space(s) from the verified
//!    knowledge base, and asserts the engine answers `Yes` AND the emitted Lean 4 compiles.
//! 3. `hegel_unsatisfiable_queries_refuted_and_lean_compiles`:
//!    Generates queries that by construction CANNOT have a solution (from verified ZFC
//!    implications, relational transfers, or direct contradictions + random conjuncts),
//!    and asserts the engine answers `No` AND the emitted Lean 4 compiles.

use hegel::generators as gs;
use hegel::TestCase;
use std::collections::{BTreeMap, HashMap};
use std::io::Write;
use std::path::{Path, PathBuf};
use std::process::{Command, Stdio};
use std::sync::{Mutex, OnceLock};
use tbe_query_core::{QueryEngine, QueryResult, SearchBudget};

fn repo_root() -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .parent()
        .unwrap()
        .parent()
        .unwrap()
        .to_path_buf()
}

fn load_engine() -> &'static QueryEngine {
    static ENGINE: OnceLock<QueryEngine> = OnceLock::new();
    ENGINE.get_or_init(|| {
        let root = repo_root();
        let kb_path = std::env::var("TBE_QUERY_KB")
            .map(PathBuf::from)
            .unwrap_or_else(|_| root.join("work").join("query_kb.json"));
        if !kb_path.exists() {
            let py = root.join(".venv").join("bin").join("python");
            let status = Command::new(&py)
                .args(["-m", "topology_by_example.query", "--compile-kb"])
                .arg(&kb_path)
                .current_dir(&root)
                .status()
                .expect("failed to invoke python to compile KB");
            assert!(status.success(), "failed to compile KB JSON");
        }
        let text = std::fs::read_to_string(&kb_path)
            .unwrap_or_else(|e| panic!("failed to read KB at {}: {e}", kb_path.display()));
        QueryEngine::from_json(&text).expect("invalid KB JSON")
    })
}

/// Emitted proofs are compiled when the Lean library is built, or always or never as
/// `TBE_VERIFY_LEAN` says. A run that leaves them unchecked says so.
fn lean_verification_enabled() -> bool {
    static ENABLED: OnceLock<bool> = OnceLock::new();
    *ENABLED.get_or_init(|| {
        let enabled = match std::env::var("TBE_VERIFY_LEAN") {
            Ok(v) => v != "0" && v.to_lowercase() != "false",
            Err(_) => repo_root().join("lean").join(".lake").join("build").is_dir(),
        };
        if !enabled {
            // Written to the stream itself, because the harness hides `eprintln!` in passing tests.
            let _ = writeln!(
                std::io::stderr(),
                "warning: emitted Lean proofs are NOT being compiled (build the Lean library, or set TBE_VERIFY_LEAN=1)"
            );
        }
        enabled
    })
}

fn lean_env() -> &'static (String, String) {
    static LEAN_ENV: OnceLock<(String, String)> = OnceLock::new();
    LEAN_ENV.get_or_init(|| {
        let lean_dir = repo_root().join("lean");
        let out = Command::new("lake")
            .args(["env", "sh", "-c", "printf '%s\\n%s\\n' \"$(command -v lean)\" \"$LEAN_PATH\""])
            .current_dir(&lean_dir)
            .output()
            .expect("failed to query `lake env` for lean binary and LEAN_PATH");
        assert!(out.status.success(), "lake env failed: {}", String::from_utf8_lossy(&out.stderr));
        let text = String::from_utf8_lossy(&out.stdout);
        let mut lines = text.lines();
        let lean_bin = lines.next().expect("missing lean binary path").to_string();
        let lean_path = lines.next().expect("missing LEAN_PATH").to_string();
        (lean_bin, lean_path)
    })
}

/// Compile a generated Lean 4 snippet via `lean --stdin` (using cached `LEAN_PATH` and memoized results).
fn verify_lean(lean_source: &str, context_query: &str) {
    if !lean_verification_enabled() {
        return;
    }
    let trace = std::env::var("TBE_HEGEL_TRACE").is_ok();
    static CACHE: OnceLock<Mutex<HashMap<String, Result<(), String>>>> = OnceLock::new();
    let cache = CACHE.get_or_init(|| Mutex::new(HashMap::new()));
    let cached = {
        cache
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .get(lean_source)
            .cloned()
    };
    if let Some(res) = cached {
        if let Err(err) = res {
            panic!("Emitted Lean 4 proof FAILED to compile (cached)!\nQuery: {context_query}\n{err}");
        }
        return;
    }
    if trace {
        eprintln!("[hegel/lean] compiling for: {context_query}");
    }
    let (lean_bin, lean_path) = lean_env();
    let lean_dir = repo_root().join("lean");
    let mut child = Command::new(lean_bin)
        .args(["--stdin"])
        .env("LEAN_PATH", lean_path)
        .current_dir(&lean_dir)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .stderr(Stdio::piped())
        .spawn()
        .expect("failed to spawn `lean --stdin`");
    {
        let stdin = child.stdin.as_mut().expect("stdin unavailable");
        stdin
            .write_all(lean_source.as_bytes())
            .expect("failed to write Lean source to stdin");
    }
    let output = child.wait_with_output().expect("failed waiting for lean");
    // Lean only warns about a proof that is left out.
    let incomplete = String::from_utf8_lossy(&output.stdout).contains("declaration uses");
    if !output.status.success() || incomplete {
        let stdout = String::from_utf8_lossy(&output.stdout);
        let stderr = String::from_utf8_lossy(&output.stderr);
        let detail = format!(
            "\n--- Lean source ---\n{lean_source}\n--- stdout ---\n{stdout}\n--- stderr ---\n{stderr}"
        );
        if trace {
            eprintln!("[hegel/lean] FAIL: {context_query} -> {}", stdout.lines().next().unwrap_or(""));
        }
        cache
            .lock()
            .unwrap()
            .insert(lean_source.to_string(), Err(detail.clone()));
        panic!(
            "Emitted Lean 4 proof FAILED to compile!\nQuery: {context_query}{detail}"
        );
    }
    if trace {
        eprintln!("[hegel/lean] OK: {context_query}");
    }
    cache
        .lock()
        .unwrap()
        .insert(lean_source.to_string(), Ok(()));
}

/// Compile several proofs, those with the same imports in one Lean run. Proofs with different
/// imports are kept apart, so that none is helped by an import that only another one has.
fn verify_batch(proofs: &[(String, String)]) {
    let mut groups: BTreeMap<Vec<&str>, String> = BTreeMap::new();
    for (i, (query, lean)) in proofs.iter().enumerate() {
        let (imports, body): (Vec<&str>, Vec<&str>) =
            lean.lines().partition(|line| line.starts_with("import "));
        groups.entry(imports).or_default().push_str(&format!(
            "\n-- {query}\nnamespace Q{i}\n{}\nend Q{i}\n",
            body.join("\n")
        ));
    }
    for (imports, body) in groups {
        verify_lean(&format!("{}\n{body}", imports.join("\n")), "a batch, named in the source below");
    }
}

/// The proof of a query that the engine must answer with yes.
fn positive_proof(engine: &QueryEngine, query: &str) -> tbe_query_core::proof::RenderedProof {
    let budget = SearchBudget {
        timeout_ms: 5000,
        ..Default::default()
    };
    match engine.run(query, budget, false).unwrap() {
        QueryResult::Yes { proof, .. } => proof,
        other => panic!("Expected a proof of {query}\n{other:?}"),
    }
}

fn yes_proof(query: &str) -> (String, String) {
    (query.to_string(), positive_proof(load_engine(), query).lean)
}

/// The proof of a query that the engine must answer with no.
fn no_proof(query: &str) -> (String, String) {
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    match load_engine().run(query, budget, false).unwrap() {
        QueryResult::No { proof, .. } => (query.to_string(), proof.lean),
        other => panic!("Expected a refutation of {query}\n{other:?}"),
    }
}

fn verify_result_lean(res: &QueryResult, query: &str) {
    match res {
        QueryResult::Yes { proof, .. } | QueryResult::No { proof, .. } => {
            verify_lean(&proof.lean, query);
        }
        QueryResult::Independent {
            yes_branch,
            no_branch,
            ..
        } => {
            verify_lean(&yes_branch.proof.lean, query);
            verify_lean(&no_branch.proof.lean, query);
        }
        QueryResult::Unknown { conditional, .. } => {
            for c in conditional {
                verify_lean(&c.proof.lean, query);
            }
        }
    }
}

fn format_lit(prop: &str, pos: bool, var: &str) -> String {
    if pos {
        format!("{prop}({var})")
    } else {
        format!("~{prop}({var})")
    }
}

/// Core well-populated properties for generating rich arbitrary queries.
fn core_props(engine: &QueryEngine) -> Vec<String> {
    let preferred = [
        "compact",
        "t0",
        "t1",
        "t2",
        "regular",
        "normal",
        "metrizable",
        "connected",
        "path-connected",
        "separable",
        "lindelof",
        "first-countable",
        "second-countable",
        "countable",
        "finite",
        "discrete",
        "totally-disconnected",
        "zero-dimensional",
        "sigma-compact",
        "countably-compact",
        "sequentially-compact",
        "paracompact",
        "locally-connected",
        "countable-chain-condition",
    ];
    preferred
        .iter()
        .filter(|&&p| engine.index.prop_idx.contains_key(p))
        .map(|s| (*s).to_string())
        .collect()
}

/// Draw an arbitrary well-typed atomic predicate over `vars` (`["x"]` or `["x", "y"]`).
fn draw_atom(tc: &TestCase, vars: &[&str], props: &[String]) -> String {
    let pick = tc.draw(gs::integers::<u8>().min_value(0).max_value(7));
    if vars.len() == 2 && pick == 0 {
        let rel_kind = tc.draw(gs::integers::<u8>().min_value(0).max_value(5));
        let (a, b) = if tc.draw(gs::booleans()) {
            (vars[0], vars[1])
        } else {
            (vars[1], vars[0])
        };
        match rel_kind {
            0 => format!("embeds({a}, {b})"),
            1 => format!("embeds(closed, {a}, {b})"),
            2 => format!("embeds(open, {a}, {b})"),
            3 => format!("surjects({a}, {b})"),
            4 => format!("surjects(open, {a}, {b})"),
            _ => format!("homeo({a}, {b})"),
        }
    } else if pick == 1 {
        let v_idx = tc.draw(gs::integers::<usize>().min_value(0).max_value(vars.len() - 1));
        let v = vars[v_idx];
        let fn_kind = tc.draw(gs::integers::<u8>().min_value(0).max_value(2));
        let func = match fn_kind {
            0 => format!("weight({v})"),
            1 => format!("density({v})"),
            _ => format!("|{v}|"),
        };
        let op = match tc.draw(gs::integers::<u8>().min_value(0).max_value(3)) {
            0 => "<=",
            1 => "<",
            2 => ">=",
            _ => ">",
        };
        let bound = match tc.draw(gs::integers::<u8>().min_value(0).max_value(3)) {
            0 => "aleph_0",
            1 => "aleph_1",
            2 => "c",
            _ => "2^aleph_0",
        };
        format!("{func} {op} {bound}")
    } else {
        let v_idx = tc.draw(gs::integers::<usize>().min_value(0).max_value(vars.len() - 1));
        let p_idx = tc.draw(gs::integers::<usize>().min_value(0).max_value(props.len() - 1));
        let pos = tc.draw(gs::booleans());
        format_lit(&props[p_idx], pos, vars[v_idx])
    }
}

/// Draw an arbitrary quantifier-free formula of bounded depth.
fn draw_qf_formula(tc: &TestCase, vars: &[&str], props: &[String], depth: u8) -> String {
    if depth == 0 || tc.draw(gs::integers::<u8>().min_value(0).max_value(2)) == 0 {
        return draw_atom(tc, vars, props);
    }
    let kind = tc.draw(gs::integers::<u8>().min_value(0).max_value(3));
    match kind {
        0 => {
            let a = draw_qf_formula(tc, vars, props, depth - 1);
            let b = draw_qf_formula(tc, vars, props, depth - 1);
            format!("({a} & {b})")
        }
        1 => {
            let a = draw_qf_formula(tc, vars, props, depth - 1);
            let b = draw_qf_formula(tc, vars, props, depth - 1);
            format!("({a} | {b})")
        }
        2 => {
            let a = draw_qf_formula(tc, vars, props, depth - 1);
            let b = draw_qf_formula(tc, vars, props, depth - 1);
            format!("({a} -> {b})")
        }
        _ => {
            let a = draw_qf_formula(tc, vars, props, depth - 1);
            format!("~({a})")
        }
    }
}

/// Every arithmetic law of the cardinal calculus is emitted as a proof that compiles.
#[test]
fn arithmetic_laws_lean_compiles() {
    let source = tbe_query_core::proof::arithmetic_law_examples(&load_engine().index);
    verify_lean(&source, "arithmetic laws");
}

/// Refuting this needs `2^ℵ₁ ≤ 2^𝔠`, an arithmetic edge derived from `ℵ₁ ≤ 𝔠` (issue 1570).
#[test]
fn derived_power_monotonicity_lean_compiles() {
    let query = "forall(x, density(x) <= aleph_1)";
    let res = load_engine().run(query, SearchBudget::default(), false).unwrap();
    assert!(matches!(res, QueryResult::No { .. }), "{query}: {res:?}");
    verify_result_lean(&res, query);
}

/// Every general cardinal rule is emitted with its guards and required bounds discharged.
#[test]
fn cardinal_rules_lean_compiles() {
    let source = tbe_query_core::proof::cardinal_rule_examples(&load_engine().index);
    verify_lean(&source, "cardinal rules");
}

/// Here the discrete topology of an empty function space follows from
/// emptiness of the whole power. No empty factor is given.
#[test]
fn nonempty_literal_on_a_countable_power_compiles() {
    let query = "forall(x, dense-isolated-points(countable-power(x)) -> dense-isolated-points(x))";
    let proof = positive_proof(load_engine(), query);
    verify_lean(&proof.lean, query);
}

/// Compare the same two terms in either introduction order and retain
/// the nonemptiness hypotheses in the proof, even for nested factors.
#[test]
fn selection_product_sum_comparisons_compile() {
    for query in [
        "forall(x, y, ~empty(x) & ~empty(y) & omega-hurewicz(x * y) -> omega-hurewicz(x + y))",
        "forall(x, y, ~empty(x) & ~empty(y) & powerfully-lindelof(x + y) -> powerfully-lindelof(x * y))",
        "forall(x, y, ~empty(x) & ~empty(y) & delta-space(x + y) -> delta-space(x * y))",
        "forall(x, ~empty(x) & gamma-space(x * (x + x)) -> gamma-space(x + (x + x)))",
    ] {
        let proof = positive_proof(load_engine(), query);
        assert!(proof.lean.contains("prod_iff_sum"), "{query}: {}", proof.lean);
        verify_lean(&proof.lean, query);
    }
}

/// Both equalities must elaborate together, including their different separation guards.
#[test]
fn compact_diagonal_and_iweight_compile_together() {
    let query = "forall(x, compact(x) & t2(x) -> w(x) = delta(x) & iw(x) = w(x))";
    let proof = positive_proof(load_engine(), query);
    verify_lean(&proof.lean, query);
}

/// Symbolic powers use the chosen representative of the cardinal. The exponent can
/// enter a bound directly, through a maximum, or as a proof that a coordinate exists.
#[test]
fn symbolic_power_and_reversed_product_bounds_compile() {
    for query in [
        "forall(x, k : card, t1(x) & k >= 1 -> delta(x) <= delta(x^k))",
        "forall(x, k : card, compact(x) -> clop(x^k) <= max(k, clop(x)))",
        "forall(x, k : card, ~connected(x) -> k <= clop(x^k))",
        "forall(x, k : card, k >= 1 -> clop(x) <= clop(x^k))",
        "forall(x, k : card, k > 0 -> clop(x) <= clop(x^k))",
        "forall(x, y, aHL(x * y) <= max(aHL(y), nw(x)))",
    ] {
        let proof = positive_proof(load_engine(), query);
        verify_lean(&proof.lean, query);
    }
}

/// Both witnesses need `card ≤ cellularity`, which holds because the space is almost discrete.
#[test]
fn guarded_cardinal_rules_are_stated_with_their_guards() {
    let rule = "TopologyByExample.Cardinals.Standard.card_le_cellularity_of_almostDiscrete";
    for query in [
        "forall(x, compact(x) & density(x) > 2^aleph_1 -> weight(x) <= c)",
        "forall(x, compact(x) & cellularity(x) >= 2^aleph_1 -> weight(x) <= c)",
    ] {
        let (_, lean) = no_proof(query);
        assert!(lean.contains(&format!("  apply {rule}")), "{lean}");
        verify_lean(&lean, query);
    }
}

/// These proofs pass between properties and comparisons of cardinals: a failed property gives
/// a strict bound, which gives the next step of the cardinal argument.
#[test]
fn mixed_propositional_and_cardinal_steps_lean_compiles() {
    let query = "forall(x, density(x) != aleph_1)";
    let res = load_engine().run(query, SearchBudget::default(), false).unwrap();
    assert!(matches!(res, QueryResult::No { .. }), "{query}: {res:?}");
    verify_result_lean(&res, query);

    let query = "forall(x, compact(x) & |x| < max(density(x), aleph_1) -> weight(x) <= c)";
    let res = load_engine().run(query, SearchBudget::default(), false).unwrap();
    assert!(matches!(res, QueryResult::Yes { .. }), "{query}: {res:?}");
    verify_result_lean(&res, query);
}

/// Test 1: Generate arbitrary well-typed queries in the language.
/// Assert parsing succeeds, evaluation completes cleanly, and any emitted Lean 4 compiles!
#[hegel::test(test_cases = 15, suppress_health_check = [hegel::HealthCheck::TooSlow])]
fn hegel_arbitrary_queries_lean_compiles(tc: TestCase) {
    let engine = load_engine();
    let props = core_props(engine);

    let two_vars = tc.draw(gs::booleans());
    let q1 = if tc.draw(gs::booleans()) { "exists" } else { "forall" };
    let query = if two_vars {
        let q2 = if tc.draw(gs::booleans()) { "exists" } else { "forall" };
        let body = draw_qf_formula(&tc, &["x", "y"], &props, 2);
        format!("{q1}(x, {q2}(y, {body}))")
    } else {
        let body = draw_qf_formula(&tc, &["x"], &props, 2);
        format!("{q1}(x, {body})")
    };

    let parsed = engine.parse(&query);
    assert!(parsed.is_ok(), "Generated query failed to parse: {query}: {parsed:?}");

    let budget = SearchBudget {
        max_construction_depth: 1,
        max_construction_nodes: 32,
        max_candidates_per_var: 24,
        max_prover_nodes: 250,
        timeout_ms: if cfg!(debug_assertions) { 5000 } else { 1000 },
        ..Default::default()
    };
    let res = engine
        .run(&query, budget, false)
        .unwrap_or_else(|e| panic!("Engine error on `{query}`: {e}"));

    verify_result_lean(&res, &query);
}

/// Test 2: Generate queries that BY CONSTRUCTION must have a solution (picking a real
/// Type-0 ZFC verified space `S` and sampling verified facts / reflexive relations on `S`).
/// Assert the engine finds a `Yes` answer AND the emitted Lean 4 proof compiles!
#[hegel::test(test_cases = 15, suppress_health_check = [hegel::HealthCheck::TooSlow])]
fn hegel_satisfiable_queries_found_and_lean_compiles(tc: TestCase) {
    let engine = load_engine();
    let kb = &engine.index.kb;

    // Collect ZFC, Type-0 (`!needs_shrink`) spaces with at least 2 direct verified Lean facts.
    let usable_spaces: Vec<usize> = kb
        .spaces
        .iter()
        .enumerate()
        .filter(|(_, s)| {
            s.requires.is_empty()
                && s.lean_type.is_some()
                && !s.needs_shrink
                && s.facts.iter().filter(|f| f.lean_expr.is_some()).count() >= 2
        })
        .map(|(i, _)| i)
        .collect();
    assert!(!usable_spaces.is_empty(), "expected ZFC Type-0 spaces with direct facts");

    let sp_idx = usable_spaces[tc.draw(
        gs::integers::<usize>()
            .min_value(0)
            .max_value(usable_spaces.len() - 1),
    )];
    let sp = &kb.spaces[sp_idx];

    // Sample 1..=3 verified direct facts of `sp` (guaranteed satisfiable by `sp`!).
    let direct_facts: Vec<(String, bool)> = sp
        .facts
        .iter()
        .filter(|f| f.lean_expr.is_some())
        .map(|f| (f.property.clone(), f.value))
        .collect();

    let count = tc.draw(
        gs::integers::<usize>()
            .min_value(1)
            .max_value(direct_facts.len().min(3)),
    );
    let mut chosen = Vec::new();
    for _ in 0..count {
        let fi = tc.draw(
            gs::integers::<usize>()
                .min_value(0)
                .max_value(direct_facts.len() - 1),
        );
        let item = direct_facts[fi].clone();
        if !chosen.contains(&item) {
            chosen.push(item);
        }
    }

    let mode = tc.draw(gs::integers::<u8>().min_value(0).max_value(4));
    let query = match mode {
        // Single-space satisfiable query: `exists(x, lit1(x) & ...)`
        0 => {
            let conj = chosen
                .iter()
                .map(|(p, v)| format_lit(p, *v, "x"))
                .collect::<Vec<_>>()
                .join(" & ");
            format!("exists(x, {conj})")
        }
        // Two-space embedding query satisfied by `x = y = sp`!
        1 => {
            let (p1, v1) = &chosen[0];
            let (p2, v2) = chosen.last().unwrap();
            let qual = tc.draw(gs::integers::<u8>().min_value(0).max_value(3));
            let rel = match qual {
                0 => "embeds(x, y)",
                1 => "embeds(closed, x, y)",
                2 => "embeds(open, x, y)",
                _ => "embeds(dense, x, y)",
            };
            format!(
                "exists(x, y, {} & {} & {rel})",
                format_lit(p1, *v1, "x"),
                format_lit(p2, *v2, "y")
            )
        }
        // Two-space surjection or homeomorphism query satisfied by `x = y = sp`!
        2 => {
            let (p1, v1) = &chosen[0];
            let (p2, v2) = chosen.last().unwrap();
            let rel = if tc.draw(gs::booleans()) {
                "surjects(x, y)"
            } else {
                "homeo(x, y)"
            };
            format!(
                "exists(x, y, {} & {} & {rel})",
                format_lit(p1, *v1, "x"),
                format_lit(p2, *v2, "y")
            )
        }
        // By-construction satisfiable universality embedding query (`exists(x, forall(y, ... -> embeds(y, x)))`)!
        3 => {
            let extra_prop = match tc.draw(gs::integers::<u8>().min_value(0).max_value(3)) {
                0 => "",
                1 => " & compact(y)",
                2 => " & connected(y)",
                _ => " & separable(y)",
            };
            let cmp = if tc.draw(gs::booleans()) { "<=" } else { "<" };
            let bound = match tc.draw(gs::integers::<u8>().min_value(0).max_value(2)) {
                0 => "aleph_1",
                1 => "c",
                _ => "2^aleph_0",
            };
            match tc.draw(gs::integers::<u8>().min_value(0).max_value(4)) {
                0 => format!(
                    "exists(x, compact(x) & t0(x) & forall(y, (t0(y) & weight(y) {cmp} {bound}{extra_prop}) -> embeds(y, x)))"
                ),
                1 => format!(
                    "exists(x, compact(x) & t2(x) & forall(y, (tychonoff-space(y) & weight(y) {cmp} {bound}{extra_prop}) -> embeds(y, x)))"
                ),
                2 => format!(
                    "exists(x, compact(x) & metrizable(x) & forall(y, (tychonoff-space(y) & second-countable(y){extra_prop}) -> embeds(y, x)))"
                ),
                3 => format!(
                    "exists(x, compact(x) & t2(x) & forall(y, (zero-dimensional(y) & t0(y) & weight(y) {cmp} {bound}{extra_prop}) -> embeds(y, x)))"
                ),
                _ => format!(
                    "forall(k : card, exists(x, compact(x) & t0(x) & forall(y, (t0(y) & weight(y) <= k{extra_prop}) -> embeds(y, x))))"
                ),
            }
        }
        // By-construction satisfiable universality surjection query (`exists(x, forall(y, ... -> surjects(x, y)))`)!
        _ => {
            let extra_prop = match tc.draw(gs::integers::<u8>().min_value(0).max_value(2)) {
                0 => "",
                1 => " & connected(y)",
                _ => " & t2(y)",
            };
            match tc.draw(gs::integers::<u8>().min_value(0).max_value(3)) {
                0 => format!(
                    "exists(x, compact(x) & metrizable(x) & forall(y, (compact(y) & metrizable(y) & ~empty-space-property(y){extra_prop}) -> surjects(x, y)))"
                ),
                1 => format!(
                    "exists(x, compact(x) & t2(x) & forall(y, (compact(y) & t2(y) & separable(y) & ~empty-space-property(y){extra_prop}) -> surjects(x, y)))"
                ),
                2 => format!(
                    "exists(x, polish(x) & forall(y, (polish(y) & ~empty-space-property(y){extra_prop}) -> surjects(x, y)))"
                ),
                _ => format!(
                    "forall(k : card, exists(x, forall(y, (|y| <= k & ~empty-space-property(y){extra_prop}) -> surjects(x, y))))"
                ),
            }
        }
    };

    let budget = SearchBudget {
        max_construction_depth: 1,
        max_construction_nodes: 32,
        max_candidates_per_var: 120,
        max_prover_nodes: 1500,
        timeout_ms: if cfg!(debug_assertions) { 5000 } else { 1000 },
        ..Default::default()
    };
    let res = engine
        .run(&query, budget, false)
        .unwrap_or_else(|e| panic!("Engine error on satisfiable `{query}` (seed space `{}`): {e}", sp.id));

    match &res {
        QueryResult::Yes { proof, .. } => {
            verify_lean(&proof.lean, &query);
        }
        other => {
            panic!(
                "Satisfiable query (guaranteed witnessed by `{}`) was NOT answered YES!\nQuery: {query}\nResult: {other:?}",
                sp.id
            );
        }
    }
}

/// Test 3: Generate queries that BY CONSTRUCTION cannot have a solution
/// (from verified unconditional ZFC implications, relational transfers, or contradictions
/// plus arbitrary extra conjuncts). Assert the engine answers `No` AND the emitted Lean 4 compiles!
#[hegel::test(test_cases = 15, suppress_health_check = [hegel::HealthCheck::TooSlow])]
fn hegel_unsatisfiable_queries_refuted_and_lean_compiles(tc: TestCase) {
    let engine = load_engine();
    let kb = &engine.index.kb;
    let props = core_props(engine);

    // Unconditional ZFC implications with verified Lean proof terms.
    let zfc_imps: Vec<usize> = kb
        .implications
        .iter()
        .enumerate()
        .filter(|(_, t)| t.axioms.is_empty() && t.conditions.is_empty() && t.lean_expr.is_some())
        .map(|(i, _)| i)
        .collect();
    assert!(!zfc_imps.is_empty(), "expected unconditional ZFC implications");

    // Relational transfers whose guards are empty (pure hereditary / closed-hereditary / image rules).
    let simple_rels: Vec<usize> = kb
        .relational_transfers
        .iter()
        .enumerate()
        .filter(|(_, r)| r.guards.is_empty())
        .map(|(i, _)| i)
        .collect();

    let mode = tc.draw(gs::integers::<u8>().min_value(0).max_value(3));
    let query = match mode {
        // Kind A: Negate a verified ZFC implication `H1 & ... & Hk & ~C` + 0..=2 random extra literals!
        0 => {
            let ti = zfc_imps[tc.draw(
                gs::integers::<usize>()
                    .min_value(0)
                    .max_value(zfc_imps.len() - 1),
            )];
            let th = &kb.implications[ti];
            let mut lits: Vec<String> = th
                .hypotheses
                .iter()
                .map(|(p, v)| format_lit(p, *v, "x"))
                .collect();
            if let Some((cp, cv)) = &th.conclusion {
                lits.push(format_lit(cp, !*cv, "x"));
            }
            // Add 0..=2 random extra conjuncts (still guaranteed unsatisfiable!).
            let extra = tc.draw(gs::integers::<usize>().min_value(0).max_value(2));
            for _ in 0..extra {
                let pi = tc.draw(gs::integers::<usize>().min_value(0).max_value(props.len() - 1));
                let pv = tc.draw(gs::booleans());
                lits.push(format_lit(&props[pi], pv, "x"));
            }
            format!("exists(x, {})", lits.join(" & "))
        }
        // Kind B: Multi-space relational contradiction (`embeds` / `surjects` violating a transfer rule)!
        1 if !simple_rels.is_empty() => {
            let ri = simple_rels[tc.draw(
                gs::integers::<usize>()
                    .min_value(0)
                    .max_value(simple_rels.len() - 1),
            )];
            let rel = &kb.relational_transfers[ri];
            let (premise, conclusion) = rel.endpoints("x", "y");
            if rel.relation == "embeds" {
                let q = rel.embed_quals.label();
                let rel_atom = if q.is_empty() {
                    "embeds(x, y)".to_string()
                } else {
                    format!("embeds({q}, x, y)")
                };
                format!(
                    "exists(x, y, {rel_atom} & {} & {})",
                    format_lit(&rel.premise_prop, true, premise),
                    format_lit(&rel.conclusion_prop, false, conclusion)
                )
            } else {
                let q = rel.map_quals.label();
                let rel_atom = if q == "continuous" {
                    "surjects(x, y)".to_string()
                } else {
                    format!("surjects({q}, x, y)")
                };
                format!(
                    "exists(x, y, {rel_atom} & {} & {})",
                    format_lit(&rel.premise_prop, true, "x"),
                    format_lit(&rel.conclusion_prop, false, "y")
                )
            }
        }
        // Kind C: Negated universal theorem `~forall(x, H1 & ... -> C)`!
        2 => {
            let ti = zfc_imps[tc.draw(
                gs::integers::<usize>()
                    .min_value(0)
                    .max_value(zfc_imps.len() - 1),
            )];
            let th = &kb.implications[ti];
            let hyps = th
                .hypotheses
                .iter()
                .map(|(p, v)| format_lit(p, *v, "x"))
                .collect::<Vec<_>>()
                .join(" & ");
            let concl = match &th.conclusion {
                Some((cp, cv)) => format_lit(cp, *cv, "x"),
                None => "false".to_string(),
            };
            format!("~forall(x, ({hyps}) -> {concl})")
        }
        // Kind D: Impossible constrained universality claim (hereditary property or cardinal bound on `x` violated by a space in `y`'s class)!
        _ => {
            let bound = match tc.draw(gs::integers::<u8>().min_value(0).max_value(2)) {
                0 => "aleph_1",
                1 => "c",
                _ => "2^aleph_0",
            };
            match tc.draw(gs::integers::<u8>().min_value(0).max_value(5)) {
                0 => format!(
                    "exists(x, second-countable(x) & forall(y, (t0(y) & weight(y) <= {bound}) -> embeds(y, x)))"
                ),
                1 => format!(
                    "exists(x, countable(x) & forall(y, (t0(y) & weight(y) <= {bound}) -> embeds(y, x)))"
                ),
                2 => format!(
                    "exists(x, t2(x) & forall(y, (t0(y) & weight(y) <= {bound}) -> embeds(y, x)))"
                ),
                3 => format!(
                    "exists(x, metrizable(x) & forall(y, (t0(y) & weight(y) <= {bound}) -> embeds(y, x)))"
                ),
                4 => format!(
                    "exists(x, weight(x) < {bound} & forall(y, (t0(y) & weight(y) <= {bound}) -> embeds(y, x)))"
                ),
                _ => "exists(x, weight(x) <= aleph_0 & forall(y, (t0(y) & weight(y) <= aleph_1) -> embeds(y, x)))"
                    .to_string(),
            }
        }
    };

    let budget = SearchBudget {
        max_construction_depth: 1,
        max_construction_nodes: 32,
        max_candidates_per_var: 24,
        max_prover_nodes: 250,
        timeout_ms: if cfg!(debug_assertions) { 5000 } else { 1000 },
        ..Default::default()
    };
    let res = engine
        .run(&query, budget, false)
        .unwrap_or_else(|e| panic!("Engine error on unsatisfiable `{query}`: {e}"));

    match &res {
        QueryResult::No { proof, .. } => {
            verify_lean(&proof.lean, &query);
        }
        other => {
            panic!("Unsatisfiable query was NOT answered NO!\nQuery: {query}\nResult: {other:?}");
        }
    }
}

#[test]
fn empty_space_embeddings_compile_with_each_qualifier() {
    let proofs: Vec<_> = ["embeds", "open_embeds", "closed_embeds", "clopen_embeds"]
        .into_iter()
        .map(|relation| yes_proof(&format!("forall(x, {relation}(empty-space, x))")))
        .collect();
    verify_batch(&proofs);
}

/// Check that direct proof search does not accept an invalid implication. Finding
/// counterexamples is optional here, so keep witness search small.
fn assert_not_proved(query: &str) {
    let budget = SearchBudget {
        timeout_ms: 5000,
        max_construction_depth: 0,
        max_candidates_per_var: 2,
        max_prover_nodes: 40,
        ..SearchBudget::default()
    };
    let result = load_engine().run(query, budget, false).unwrap();
    assert!(
        !matches!(result, QueryResult::Yes { .. }),
        "{query}\n{result:?}"
    );
}

/// Instances bound in the surrounding Lean section still constrain the image theorem.
#[test]
fn image_transfers_require_section_instances() {
    let proofs = [
        yes_proof("forall(x, y, (surjects(x, y) & compact(x) & scattered(x) & t2(y)) -> scattered(y))"),
        yes_proof(
            "forall(x, y, (surjects(x, y) & almost-lindelof(x) & weakly-locally-compact(x) & t2(y)) -> sigma-compact(y))",
        ),
        yes_proof(
            "forall(x, y, (surjects(x, y) & strongly-star-compact(x) & sigma-locally-finite-network(x) & t2(y)) -> countable-network(y))",
        ),
    ];
    verify_batch(&proofs);
    for query in [
        "forall(x, y, (surjects(x, y) & scattered(x) & t2(y)) -> scattered(y))",
        "forall(x, y, (surjects(x, y) & almost-lindelof(x) & t2(y)) -> sigma-compact(y))",
        "forall(x, y, (surjects(x, y) & strongly-star-compact(x) & t2(y)) -> countable-network(y))",
        "forall(x, y, (surjects(x, y) & strongly-star-compact(x) & sigma-locally-finite-network(x)) -> countable-network(y))",
    ] {
        assert_not_proved(query);
    }
}

/// A tilde in the list concerns this copy. Outside, it rules out every such copy.
#[test]
fn signed_image_placements() {
    let engine = load_engine();
    let a = "embeds(open dense proper ~closed ~nowhere-dense locally-closed compact-closure, one-point-space, sierpinski-space)";
    let b = "contains(closed nowhere-dense proper ~open ~dense locally-closed compact-closure, sierpinski-space, one-point-space)";
    let proofs = [
        yes_proof(a),
        yes_proof(b),
        yes_proof(&format!("{a} & {b}")),
        no_proof("~embeds(open, one-point-space, sierpinski-space)"),
        no_proof("embeds(open nowhere-dense, one-point-space, sierpinski-space)"),
        no_proof("contains(closed dense, sierpinski-space, one-point-space)"),
        yes_proof("exists(x, y, embeds(dense ~closed, x, y))"),
        yes_proof("exists(x, y, contains(nowhere-dense ~open, x, y))"),
        yes_proof(
            "exists(x, y, embeds(closed nowhere-dense ~open ~dense proper compact-closure, x, y))",
        ),
        yes_proof("embeds(rationals, real-line)"),
        yes_proof("embeds(locally-closed compact-closure, unit-interval, real-line)"),
    ];
    for field in [
        "Topology.IsOpenEmbedding f",
        "DenseRange f",
        "¬ Function.Surjective f",
        "¬ IsClosed (Set.range f)",
        "¬ IsNowhereDense (Set.range f)",
        "IsLocallyClosed (Set.range f)",
        "IsCompact (closure (Set.range f))",
    ] {
        assert!(
            proofs[0].1.contains(field),
            "{field} absent from {}",
            proofs[0].1
        );
    }
    assert_eq!(engine.parse(a).unwrap(), engine.parse(
        "one-point-space embeds proper open dense ~closed locally-closed ~nowhere-dense compact-closure in sierpinski-space"
    ).unwrap());
    assert_eq!(engine.parse(b).unwrap(), engine.parse(
        "sierpinski-space contains compact-closure locally-closed closed nowhere-dense ~dense ~open proper one-point-space"
    ).unwrap());
    assert!(engine
        .parse("embeds(~clopen, one-point-space, sierpinski-space)")
        .is_err());
    for query in [
        "embeds(clopen, one-point-space, sierpinski-space)",
        "forall(x, y, (embeds(~open, x, y) & embeds(~closed, x, y)) -> embeds(~open ~closed, x, y))",
    ] {
        assert_not_proved(query);
    }
    verify_batch(&proofs);
}

#[test]
fn weak_lindelof_product_witness_uses_projection() {
    // Without the projection shortcut a long derivation via cardinality, weight
    // and paracompactness exhausts Lean's heartbeat budget on this witness.
    let query = "~weakly-lindelof(product(hawaiian-earring,discrete-reals))";
    let proof = positive_proof(load_engine(), query);
    assert!(
        proof.cited_theorems.iter().any(|t| t == "weakly-lindelof-product-factors"),
        "{}",
        proof.english
    );
    verify_lean(&proof.lean, query);
}

#[test]
fn signed_image_endpoint_hypotheses() {
    let proofs = [
        ("embeds(y,x) & discrete(x)", "clopen"),
        ("embeds(y,x) & t1(x) & finite(y)", "closed"),
        ("embeds(y,x) & countable-sets-closed(x) & countable(y)", "closed"),
        ("embeds(y,x) & compact(y) & kc-space(x)", "closed"),
        ("embeds(y,x) & countably-compact(y) & strongly-kc(x)", "closed"),
        ("embeds(y,x) & compact(y) & t2(y) & weak-hausdorff(x)", "closed"),
        ("embeds(y,x) & compact(y) & r1(x)", "compact-closure"),
        ("embeds(y,x) & discrete(y) & t-d(x)", "locally-closed"),
        ("embeds(y,x) & discrete(y) & t1(x)", "locally-closed"),
        ("embeds(y,x) & weakly-locally-compact(y) & kc-space(x)", "locally-closed"),
        ("embeds(proper,y,x) & discrete(y) & connected(x) & t1(x)", "nowhere-dense"),
        ("embeds(clopen,y,x) & ~empty-space-property(y) & connected(x)", "~proper"),
        ("embeds(y,x) & ~empty-space-property(y) & indiscrete(x)", "dense"),
        ("embeds(~nowhere-dense,y,x) & hyperconnected(x)", "dense"),
        ("embeds(open,y,x) & partition-topology(x)", "closed"),
        ("embeds(closed,y,x) & partition-topology(x)", "open"),
        ("embeds(~open,y,x) & door(x)", "closed"),
        ("embeds(~closed,y,x) & door(x)", "open"),
        ("embeds(y,x) & door(x)", "locally-closed"),
        ("embeds(y,x) & ~empty-space-property(y) & subsingleton(x)", "~proper"),
        ("embeds(proper closed,y,x) & discrete(y) & connected(x)", "nowhere-dense"),
        ("embeds(locally-closed ~open,y,x) & subsingleton(y)", "nowhere-dense"),
        ("embeds(locally-closed ~nowhere-dense,y,x) & subsingleton(y)", "open"),
    ]
    .map(|(given, goal)| yes_proof(&format!("forall(x,y, ({given}) -> embeds({goal},y,x))")));
    verify_batch(&proofs);
}

#[test]
fn signed_image_classical_subspaces() {
    let proofs = [
        "embeds(dense proper ~open ~closed ~locally-closed ~compact-closure, rationals, real-line)",
        "embeds(closed proper ~open ~dense, unit-interval, real-line)",
        "embeds(open dense proper ~closed, discrete-naturals, stone-cech-naturals)",
        "exists(x, y, contains(~locally-closed ~compact-closure, x, y))",
    ]
    .map(yes_proof);
    verify_batch(&proofs);
}

#[test]
fn signed_image_mixed_composition() {
    let engine = load_engine();
    let mut proofs = Vec::new();
    for (query, citation) in [
        (
            "embeds(open dense proper ~closed, one-point-space, open-extension(sierpinski-space))",
            "sierpinski-open-point",
        ),
        (
            "embeds(nowhere-dense proper ~locally-closed, rationals, closed-extension(real-line))",
            "rationals-dense-in-reals",
        ),
        (
            "forall(x, embeds(x, rationals) -> embeds(proper, x, real-line))",
            "rationals-dense-in-reals",
        ),
    ] {
        let proof = positive_proof(engine, query);
        assert!(
            proof.cited_theorems.iter().any(|id| id == citation),
            "{query}"
        );
        proofs.push((query.to_string(), proof.lean));
    }
    verify_batch(&proofs);
}

#[test]
fn signed_image_identity_and_empty() {
    let proofs = [
        yes_proof("forall(x, embeds(clopen dense locally-closed ~proper, x, x))"),
        yes_proof("forall(x, compact(x) -> embeds(compact-closure, x, x))"),
        yes_proof("forall(x, ~compact(x) -> embeds(~compact-closure, x, x))"),
        yes_proof("forall(x, embeds(clopen nowhere-dense compact-closure locally-closed, empty-space, x))"),
        yes_proof("forall(x, y, empty-space-property(x) -> embeds(clopen nowhere-dense compact-closure, x, y))"),
        yes_proof("embeds(nowhere-dense ~proper dense compact-closure, empty-space, empty-space)"),
        yes_proof("embeds(nowhere-dense proper ~dense, empty-space, one-point-space)"),
        no_proof("embeds(proper, empty-space, empty-space)"),
        no_proof("embeds(~compact-closure, one-point-space, one-point-space)"),
    ];
    verify_batch(&proofs);
    for q in [
        "proper",
        "nowhere-dense",
        "compact-closure",
        "~open",
        "~closed",
        "~dense",
    ] {
        let query = format!("forall(x, embeds({q}, x, x))");
        assert_not_proved(&query);
    }
}

#[test]
fn signed_image_operators() {
    let proofs = [
        "forall(x, embeds(closed proper nowhere-dense ~dense, x, closed-extension(x)))",
        "forall(x, contains(open proper, open-extension(x), x))",
        "forall(x, ~empty-space-property(x) -> embeds(open dense proper ~closed, x, open-extension(x)))",
        "forall(x, embeds(open proper, x, one-point-compactification(x)))",
        "forall(x, embeds(open proper compact-closure, x, one-point-compactification(x)))",
        "forall(x, ~compact(x) -> embeds(dense open proper ~closed, x, one-point-compactification(x)))",
        "forall(x, compact(x) -> embeds(clopen proper ~dense, x, one-point-compactification(x)))",
        "forall(x, embeds(closed proper, x, uniform-cone(x)))",
        "forall(x, y, ~empty-space-property(y) -> embeds(clopen proper, x, sum(x, y)))",
        "forall(x, y, ~empty-space-property(y) -> embeds(clopen proper, x, sum(y, x)))",
        "forall(x, embeds(nowhere-dense proper locally-closed, x, open-extension(closed-extension(x))))",
    ].map(yes_proof);
    verify_batch(&proofs);
    for query in [
        "forall(x, embeds(dense, x, open-extension(x)))",
        "forall(x, embeds(dense, x, one-point-compactification(x)))",
        "forall(x, embeds(closed, x, one-point-compactification(x)))",
        "forall(x, y, embeds(proper, x, sum(x, y)))",
    ] {
        assert_not_proved(query);
    }
}

#[test]
fn signed_image_consequences() {
    let mut proofs = Vec::new();
    for body in [
        "embeds(closed, x, y) -> embeds(locally-closed, x, y)",
        "embeds(open, x, y) -> embeds(locally-closed, x, y)",
        "embeds(~proper, x, y) -> embeds(clopen dense, x, y)",
        "embeds(~proper, x, y) -> homeo(x, y)",
        "embeds(locally-closed dense, x, y) -> embeds(open, x, y)",
        "embeds(dense ~open, x, y) -> embeds(~locally-closed, x, y)",
        "embeds(~locally-closed, x, y) -> embeds(~open ~closed proper, x, y)",
        "embeds(closed proper, x, y) -> embeds(~dense, x, y)",
        "embeds(open nowhere-dense, x, y) -> embeds(closed compact-closure, x, y)",
        "embeds(~closed nowhere-dense, x, y) -> embeds(~open, x, y)",
        "embeds(open ~closed, x, y) -> embeds(~nowhere-dense, x, y)",
        "embeds(~compact-closure nowhere-dense, x, y) -> embeds(~open ~dense proper, x, y)",
        "embeds(open ~compact-closure, x, y) -> embeds(~nowhere-dense, x, y)",
        "embeds(dense ~compact-closure, x, y) -> embeds(~nowhere-dense, x, y)",
        "embeds(dense nowhere-dense, x, y) -> embeds(~proper, x, y)",
        "embeds(dense proper, x, y) -> embeds(~nowhere-dense, x, y)",
        "embeds(nowhere-dense proper, x, y) -> embeds(~dense, x, y)",
        "(embeds(proper, x, y) & embeds(y, x)) -> embeds(proper, x, x)",
        "(compact(y) & embeds(x, y)) -> embeds(compact-closure, x, y)",
        "(compact(x) & embeds(closed, x, y)) -> embeds(compact-closure, x, y)",
        "(~compact(x) & embeds(compact-closure, x, y)) -> embeds(~closed proper, x, y)",
        "(compact(x) & embeds(~compact-closure, x, y)) -> embeds(~closed, x, y)",
        "(~compact(y) & embeds(compact-closure, x, y)) -> embeds(~dense, x, y)",
        "embeds(dense compact-closure, x, y) -> compact(y)",
        "embeds(closed compact-closure, x, y) -> compact(x)",
        "embeds(open nowhere-dense, x, y) -> empty-space-property(x)",
        "embeds(dense nowhere-dense, x, y) -> empty-space-property(y)",
        "embeds(~compact-closure, x, y) -> ~compact(y)",
        "embeds(proper, x, y) -> ~empty-space-property(y)",
        "(embeds(locally-closed dense, x, y) & separable(y)) -> separable(x)",
    ] {
        proofs.push(yes_proof(&format!("forall(x, y, {body})")));
    }
    for q in [
        "closed dense proper",
        "locally-closed dense ~open",
        "closed ~locally-closed",
        "nowhere-dense ~nowhere-dense",
        "proper ~proper",
        "compact-closure ~compact-closure",
    ] {
        proofs.push(no_proof(&format!("exists(x, y, embeds({q}, x, y))")));
    }
    verify_batch(&proofs);
}

#[test]
fn signed_image_universality() {
    let proofs = [
        // The concrete closed inclusions in this KB must not displace
        // constructions depending on an arbitrary parameter.
        "forall(x, exists(y, embeds(clopen, x, y) & |y| > |x|))",
        "forall(x, exists(y, contractible(y) & embeds(closed, x, y)))",
        "forall(x, (embeddable-in-real-line(x) & compact(x)) -> embeds(closed compact-closure, x, real-line))",
        "forall(x, (zero-dimensional(x) & t0(x) & second-countable(x)) -> embeds(compact-closure, x, cantor-set))",
        "forall(x, (zero-dimensional(x) & t0(x) & second-countable(x) & ~compact(x)) -> embeds(compact-closure ~closed proper, x, cantor-set))",
        "forall(x, (completely-regular(x) & t0(x) & second-countable(x) & compact(x)) -> embeds(closed locally-closed compact-closure, x, hilbert-cube))",
    ].map(yes_proof);
    verify_batch(&proofs);
}

#[test]
fn signed_image_composition() {
    let compose = |a: &str, b: &str, c: &str| {
        format!("forall(x, y, z, (embeds({a}, x, y) & embeds({b}, y, z)) -> embeds({c}, x, z))")
    };
    let mut proofs = Vec::new();
    for (a, b, c) in [
        ("locally-closed", "locally-closed", "locally-closed"),
        ("nowhere-dense", "dense", "nowhere-dense"),
        ("dense", "nowhere-dense", "nowhere-dense"),
        ("proper", "open", "proper"),
        ("open", "proper", "proper"),
        ("open", "compact-closure", "compact-closure"),
        ("compact-closure", "closed", "compact-closure"),
        ("~compact-closure", "closed", "~compact-closure"),
        ("~nowhere-dense", "open", "~nowhere-dense"),
        ("~nowhere-dense", "dense", "~nowhere-dense"),
        ("dense", "~nowhere-dense", "~nowhere-dense"),
        ("dense", "~compact-closure", "~compact-closure"),
        ("~dense", "closed", "~dense"),
        ("closed", "~dense", "~dense"),
        ("~open", "closed", "~open"),
        ("~closed", "open", "~closed"),
        ("~locally-closed", "dense", "~locally-closed"),
    ] {
        proofs.push(yes_proof(&compose(a, b, c)));
    }
    for q in [
        "~open",
        "~closed",
        "~dense",
        "~locally-closed",
        "~nowhere-dense",
        "~compact-closure",
        "proper",
        "nowhere-dense",
        "compact-closure",
    ] {
        proofs.push(yes_proof(&compose("~proper", q, q)));
        proofs.push(yes_proof(&compose(q, "~proper", q)));
    }
    verify_batch(&proofs);
    for query in [
        compose("compact-closure", "open", "compact-closure"),
        compose("~compact-closure", "open", "~compact-closure"),
        compose("~nowhere-dense", "closed", "~nowhere-dense"),
    ] {
        assert_not_proved(&query);
    }
}

#[test]
fn implication_queries_bind_the_catalogue_topology() {
    let query = "~forall(x, (dim-at-most-one(x) & semilocally-contractible(x) & r0(x) & \
                 finitely-generated-fundamental-group(x) & trivial-first-homology(x)) -> \
                 finite-fundamental-group(x))";
    let result = load_engine().run(query, SearchBudget::default(), false).unwrap();
    let QueryResult::No { proof, .. } = result else {
        panic!("Expected a refutation of {query}");
    };
    assert!(proof.lean.contains("intro X t "), "{}", proof.lean);
    verify_lean(&proof.lean, query);
}

#[test]
fn implication_queries_preserve_bound_point_names() {
    let engine = load_engine();
    for query in [
        "~forall(x, gdelta-points(x) -> t1(x))",
        "~forall(x, empty-space-property(x) -> nontrivial-point-stabilizers(x))",
    ] {
        let result = engine.run(query, SearchBudget::default(), false).unwrap();
        assert!(matches!(result, QueryResult::No { .. }), "{result:?}");
        verify_result_lean(&result, query);
    }
}

#[test]
fn cocountable_weight_uses_the_separation_lower_bound() {
    let query = "weight(cocountable-reals) >= aleph_1";
    let result = load_engine().run(query, SearchBudget::default(), false).unwrap();
    let QueryResult::Yes { proof, .. } = result else {
        panic!("Expected the weight lower bound for {query}");
    };
    verify_lean(&proof.lean, query);
}

#[test]
fn separation_implications_use_their_instance_module() {
    let engine = load_engine();
    for query in [
        "exists(x, functionally-hausdorff(x) & ~urysohn(x))",
        "exists(x, totally-separated(x) & ~functionally-hausdorff(x))",
        "exists(x, completely-regular(x) & t0(x) & ~functionally-hausdorff(x))",
        "exists(x, regular(x) & ~semiregular(x))",
    ] {
        let result = engine.run(query, SearchBudget::default(), false).unwrap();
        assert!(matches!(result, QueryResult::No { .. }), "{result:?}");
        verify_result_lean(&result, query);
    }
}

#[test]
fn compactness_refutation_imports_the_instance_module() {
    let query = "exists(x, compact(x) & ~locally-relatively-compact(x))";
    let result = load_engine().run(query, SearchBudget::default(), false).unwrap();
    let QueryResult::No { proof, .. } = result else {
        panic!("Expected a refutation of {query}");
    };
    assert!(proof.lean.contains("import TopologyByExample.Theorems.CompactnessVariants"));
    verify_lean(&proof.lean, query);
}

#[test]
fn cardinal_computation_imports_its_own_module() {
    let engine = load_engine();
    let query = "|discrete-supercontinuum| > c";
    let result = engine.run(query, SearchBudget::default(), false).unwrap();
    let QueryResult::Yes { proof, .. } = result else {
        panic!("Expected a proof of {query}");
    };
    let space = &engine.index.kb.spaces[engine.index.space_idx["discrete-supercontinuum"]];
    let size = space.cardinals.iter().find(|f| f.left == "size").unwrap();
    assert!(proof.lean.contains(&size.lean));
    assert!(!size.lean_modules.is_empty());
    for module in &size.lean_modules {
        assert!(proof.lean.lines().any(|line| line == format!("import {module}")));
    }
    verify_lean(&proof.lean, query);
}

#[test]
fn cardinal_witness_uses_guarded_pseudocharacter_bound() {
    let query = "exists(x, (weight(x) <= aleph_1 -> (density(x) < c & ~paracompact(x))))";
    let budget = SearchBudget {
        max_construction_depth: 1,
        max_construction_nodes: 32,
        max_candidates_per_var: 24,
        max_prover_nodes: 250,
        timeout_ms: 5000,
        ..Default::default()
    };
    let result = load_engine().run(query, budget, false).unwrap();
    let QueryResult::Yes { proof, .. } = result else {
        panic!("Expected a witness for {query}");
    };
    verify_lean(&proof.lean, query);
}

#[test]
fn disconnected_witness_with_paths_compiles() {
    let query = "exists(x, ~connected(x) & ~totally-path-disconnected(x))";
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    let result = load_engine().run(query, budget, false).unwrap();
    let QueryResult::Yes { proof, .. } = result else {
        panic!("Expected a witness for {query}");
    };
    verify_lean(&proof.lean, query);
}

#[test]
fn strict_weight_bound_and_empty_source_compile() {
    let engine = load_engine();
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    let universal = "exists(x, compact(x) & t2(x) & forall(y, (tychonoff-space(y) & weight(y) < aleph_1) -> embeds(y, x)))";
    let result = engine.run(universal, budget, false).unwrap();
    assert!(matches!(result, QueryResult::Yes { .. }), "{result:?}");
    verify_result_lean(&result, universal);
    let surjection = "forall(x, forall(y, (~totally-disconnected(x) | (surjects(y, x) | ~discrete(x)))))";
    let result = engine.run(surjection, budget, false).unwrap();
    assert!(matches!(result, QueryResult::No { .. }), "{result:?}");
    verify_result_lean(&result, surjection);
}

#[test]
fn universal_power_candidates_filtered_and_ranked_compile() {
    let engine = load_engine();
    let budget = SearchBudget {
        max_construction_depth: 1,
        max_construction_nodes: 32,
        max_candidates_per_var: 120,
        max_prover_nodes: 1500,
        timeout_ms: 5000,
        ..Default::default()
    };
    let queries = [
        "exists(x, compact(x) & t2(x) & forall(y, (tychonoff-space(y) & weight(y) < aleph_1) -> embeds(y, x)))",
        "exists(x, compact(x) & t2(x) & ~metrizable(x) & forall(y, (tychonoff-space(y) & weight(y) < aleph_1) -> embeds(y, x)))",
        "exists(x, compact(x) & t2(x) & forall(y, (tychonoff-space(y) & weight(y) <= aleph_1 & weight(y) <= c & weight(y) <= 2^c) -> embeds(y, x)))",
        "forall(k : card, exists(x, compact(x) & t2(x) & zero-dimensional(x) & forall(y, (zero-dimensional(y) & t0(y) & weight(y) <= k & weight(y) <= 2^k) -> embeds(y, x))))",
    ];
    for query in queries {
        let result = engine.run(query, budget, false).unwrap();
        assert!(matches!(result, QueryResult::Yes { .. }), "Query: {query}\nResult: {result:?}");
        verify_result_lean(&result, query);
    }
}

/// The compact-to-Hausdorff upgrade makes the asserted open surjection perfect as well. The
/// emitted steps must still take the surjection in the form in which the query states it.
/// The first query also needs the step showing that the one-point space has nonzero size.
#[test]
fn upgraded_surjection_steps_use_the_asserted_qualifiers() {
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    let query = "exists(x, exists(y, ((sigma-compact(x) | t0(x)) -> ~(surjects(open, y, x)))))";
    let result = load_engine().run(query, budget, false).unwrap();
    let QueryResult::Yes { proof, .. } = result else {
        panic!("Expected a witness for {query}");
    };
    verify_lean(&proof.lean, query);
    for relation in ["surjects(x, y)", "surjects(open, x, y)"] {
        let query =
            format!("exists(x, exists(y, compact(x) & t2(x) & t2(y) & {relation} & density(y) > density(x)))");
        let result = load_engine().run(&query, budget, false).unwrap();
        let QueryResult::No { proof, .. } = result else {
            panic!("Expected a refutation of {query}");
        };
        assert!(!proof.lean.contains("IsClosedMap"), "{}", proof.lean);
        verify_lean(&proof.lean, &query);
    }
}

/// When a rule needs a closed map and only the compact-to-Hausdorff upgrade supplies it, the
/// step takes compactness and the Hausdorff property as hypotheses and derives closedness.
#[test]
fn rules_for_closed_maps_derive_closedness_from_compactness() {
    let proofs: Vec<_> = [
        "surjects(x, y) & tightness(y) > tightness(x)",
        "surjects(x, y) & p-space(x) & ~p-space(y)",
        "embeds(x, y) & lindelofDegree(x) > lindelofDegree(y)",
        "embeds(x, y) & sequential(y) & ~sequential(x)",
        "open_embeds(x, y) & sequential(y) & ~sequential(x)",
    ]
    .into_iter()
    .map(|body| no_proof(&format!("exists(x, exists(y, compact(x) & t2(y) & {body}))")))
    .collect();
    verify_batch(&proofs);
}

/// `embeds` and `surjects` are existential, so qualifiers asserted by separate relations on one
/// pair may hold of different maps and must not be combined.
#[test]
fn separate_relations_are_not_assumed_to_share_a_map() {
    let engine = load_engine();
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };

    // Satisfied by a one-point space and an infinite particular-point space: the particular point
    // is dense, every other point is closed, and the target is not compact.
    let query = "exists(x, exists(y, closed_embeds(x, y) & dense_embeds(x, y) & compact(x) & ~compact(y)))";
    let first = SearchBudget { max_candidates_per_var: 1, ..budget };
    let result = engine.run(query, first, false).unwrap();
    let QueryResult::Yes { proof, .. } = result else {
        panic!("{query}\n{result:?}");
    };
    verify_lean(&proof.lean, query);

    for query in [
        "forall(x, forall(y, (closed_embeds(x, y) & dense_embeds(x, y)) -> embeds(closed dense, x, y)))",
        "forall(x, forall(y, (open_surjects(x, y) & closed_surjects(x, y)) -> surjects(open closed, x, y)))",
    ] {
        let result = engine.run(query, budget, false).unwrap();
        assert!(!matches!(result, QueryResult::Yes { .. }), "{query}\n{result:?}");
    }
}

/// Qualifiers of one map still combine, including those gained by an upgrade that applies to every
/// map (compact source and Hausdorff target), and separate maps can each contribute a transfer.
#[test]
fn qualifiers_of_one_map_still_combine() {
    verify_batch(&[
        no_proof("exists(x, exists(y, embeds(closed dense, x, y) & compact(x) & ~compact(y)))"),
        no_proof("exists(x, exists(y, dense_embeds(x, y) & compact(x) & t2(y) & ~compact(y)))"),
        no_proof("exists(x, exists(y, closed_embeds(x, y) & open_embeds(x, y) & compact(y) & ~compact(x)))"),
        yes_proof("forall(x, forall(y, (open_surjects(x, y) & compact(x) & t2(y)) -> surjects(open closed, x, y)))"),
    ]);
}

/// Whether a product is nonempty is settled by its factors, and the proof says so.
#[test]
fn nonemptiness_of_products_is_a_stated_step() {
    let proofs = [
        "(d-space(x * y) & ~empty-space-property(x * y)) -> d-space(y)",
        "(compact(x * y) & connected(x * y) & ~empty-space-property(x * y)) -> compact(y)",
    ]
    .map(|body| yes_proof(&format!("forall(x, forall(y, {body}))")));
    verify_batch(&proofs);
}

/// Facts a space inherits from its family compile, whatever tactics prove its hypotheses.
#[test]
fn inherited_facts_compile() {
    let proofs = [
        "~countably-compact(right-order-reverse-naturals)",
        "~countably-metacompact(right-order-reverse-naturals)",
        "completely-normal(fan-wedge-cocountable-large)",
        "~cardinality-at-most-2-to-c(fan-wedge-cocountable-large)",
        "~countable-tightness(fan-wedge-cocountable-large)",
        // The witness is the right order topology on the natural numbers.
        "exists(x, abelian-homeomorphism-group(x) & ~finitely-many-orbits(x))",
        // The proofs of these members' hypotheses use the `let` in their goals.
        "~abelian-homeomorphism-group(rigid-slots-growing)",
        "~separable(rational-bouquet-cocountable-large)",
    ]
    .map(yes_proof);
    verify_batch(&proofs);
}

/// An implication may be proved by its contrapositive, and a negated equivalence by either side.
#[test]
fn guarded_steps_prove_either_side() {
    let proofs = [
        "(density(x) > c -> separable(x)) -> (path-connected(x) & sigma-compact(x))",
        "(cellularity(x) > c -> compact(x)) -> (discrete(x) & finite(x) & ~t0(x))",
        "~((density(x) > c -> separable(x)) & (path-connected(x) -> ~sigma-compact(x)))",
        "~((density(x) > c) <-> separable(x))",
    ]
    .map(|body| yes_proof(&format!("exists(x, {body})")));
    verify_batch(&proofs);
}

/// Connected fibres compose only when the first map is open or closed, and compact connected
/// fibres only when it is closed. The two-point discrete space maps bijectively onto the two-point
/// indiscrete space, which maps to a point: both maps are cell-like, but the composite is not even
/// monotone.
#[test]
fn connected_fibres_compose_only_over_open_or_closed_maps() {
    let engine = load_engine();
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    let compose = |first: &str, second: &str, composite: &str| {
        format!(
            "forall(x, forall(y, forall(z, (surjects({first}, x, y) & surjects({second}, y, z)) -> surjects({composite}, x, z))))"
        )
    };
    for (first, second, composite) in [
        ("monotone", "monotone", "monotone"),
        ("cell-like", "cell-like", "monotone"),
        ("cell-like", "cell-like", "cell-like"),
        ("open cell-like", "cell-like", "cell-like"),
        ("monotone", "closed monotone", "monotone"),
    ] {
        let query = compose(first, second, composite);
        let result = engine.run(&query, budget, false).unwrap();
        assert!(!matches!(result, QueryResult::Yes { .. }), "{query}\n{result:?}");
    }
    let proofs: Vec<_> = [
        ("open monotone", "monotone", "monotone"),
        ("closed monotone", "monotone", "monotone"),
        ("closed monotone", "closed monotone", "closed monotone"),
        ("monotone", "monotone light", "monotone"),
        ("closed cell-like", "cell-like", "cell-like"),
        ("light", "light", "light"),
        ("open light", "open light", "open light"),
        ("finite-to-one", "finite-to-one", "finite-to-one"),
        ("proper", "proper", "proper"),
        ("proper", "proper", "closed"),
        ("proper light", "proper light", "proper light"),
        ("perfect", "perfect", "perfect"),
    ]
    .into_iter()
    .map(|(first, second, composite)| yes_proof(&compose(first, second, composite)))
    .collect();
    verify_batch(&proofs);
}

/// Two indiscrete points mapped to one point have a finite fibre that is not totally disconnected.
#[test]
fn finite_fibres_are_not_assumed_totally_disconnected() {
    let engine = load_engine();
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    for query in [
        "forall(x, forall(y, finite_to_one_surjects(x, y) -> light_surjects(x, y)))",
        "exists(x, exists(y, finite_to_one_surjects(x, y) & ~light_surjects(x, y)))",
        "forall(x, forall(y, forall(z, (surjects(finite-to-one, x, y) & surjects(light, y, z)) -> surjects(light, x, z))))",
        // True, since a finite T₁ fibre is discrete, but the engine has no rule for it.
        "forall(x, forall(y, (t1(x) & finite_to_one_surjects(x, y)) -> light_surjects(x, y)))",
    ] {
        let result = engine.run(query, budget, false).unwrap();
        assert!(matches!(result, QueryResult::Unknown { .. }), "{query}\n{result:?}");
    }
}

/// Composing a map with a homeomorphism on either side does not change its qualifiers.
#[test]
fn qualifiers_survive_a_homeomorphism() {
    let mut proofs = Vec::new();
    for quals in ["monotone", "cell-like", "light", "finite-to-one", "proper", "quotient", "open", "closed"] {
        for guard in [
            format!("surjects({quals}, x, y) & homeo(y, z)"),
            format!("homeo(x, y) & surjects({quals}, y, z)"),
        ] {
            proofs.push(yes_proof(&format!(
                "forall(x, forall(y, forall(z, ({guard}) -> surjects({quals}, x, z))))"
            )));
        }
    }
    for quals in ["open", "closed", "dense", "clopen"] {
        proofs.push(yes_proof(&format!(
            "forall(x, forall(y, forall(z, (embeds({quals}, x, y) & homeo(z, y)) -> embeds({quals}, x, z))))"
        )));
    }
    verify_batch(&proofs);
}

/// Steps that use a homeomorphism prove it from the hypothesis that gives it: a homeomorphism in
/// either direction, a closed dense embedding, or a dense embedding of a compact space in a
/// Hausdorff one.
#[test]
fn homeomorphism_steps_compile() {
    let mut proofs: Vec<_> = [
        "homeo(x, y) -> embeds(closed dense, y, x)",
        "homeo(x, y) -> surjects(perfect, y, x)",
        "homeo(x, y) -> weight(x) <= weight(y)",
        "homeo(x, y) -> density(x) <= density(y)",
        "embeds(closed dense, x, y) -> surjects(open closed, y, x)",
        "embeds(closed dense, x, y) -> density(x) <= density(y)",
        "(embeds(closed dense, x, y) & compact(x)) -> compact(y)",
        "(embeds(closed dense, x, y) & sequential(x)) -> sequential(y)",
        "(embeds(dense, x, y) & compact(x) & t2(y)) -> |y| <= |x|",
        "(embeds(dense, x, y) & compact(x) & metrizable(y) & sequential(x)) -> surjects(open, y, x)",
    ]
    .into_iter()
    .map(|body| yes_proof(&format!("forall(x, forall(y, {body}))")))
    .collect();
    proofs.push(no_proof("exists(x, exists(y, homeo(x, y) & separable(y) & ~separable(x)))"));
    proofs.push(no_proof("exists(x, exists(y, embeds(closed dense, x, y) & compact(y) & ~compact(x)))"));
    verify_batch(&proofs);
}

/// A closed map from a compact space needs a Hausdorff target, which may be known only through
/// another property.
#[test]
fn closedness_uses_an_implied_hausdorff_property() {
    let proofs: Vec<_> = [
        "(surjects(x, y) & compact(x) & metrizable(y)) -> closed_surjects(x, y)",
        "(open_surjects(x, y) & compact(x) & metrizable(y)) -> surjects(open closed, x, y)",
        "(embeds(x, y) & compact(x) & metrizable(y)) -> closed_embeds(x, y)",
        "(surjects(x, y) & compact(x) & metrizable(x) & metrizable(y)) -> perfect_surjects(x, y)",
        "(surjects(x, y) & finite(x) & metrizable(y)) -> closed_surjects(x, y)",
        "(surjects(x, y) & compact(x) & metrizable(y)) -> tightness(y) <= tightness(x)",
        "(surjects(x, y) & compact(x) & metrizable(y) & p-space(x)) -> p-space(y)",
    ]
    .into_iter()
    .map(|body| yes_proof(&format!("forall(x, forall(y, {body}))")))
    .collect();
    verify_batch(&proofs);
}

/// In these composites one map is closed only because it goes from a compact space to a Hausdorff
/// one, while the other is given as closed.
#[test]
fn composites_upgrade_only_the_map_that_needs_it() {
    let proofs: Vec<_> = [
        "(surjects(x, y) & closed_surjects(y, z) & compact(x) & t2(y)) -> closed_surjects(x, z)",
        "(closed_surjects(x, y) & surjects(y, z) & compact(y) & t2(z)) -> closed_surjects(x, z)",
        "(embeds(x, y) & closed_embeds(y, z) & compact(x) & t2(y)) -> closed_embeds(x, z)",
        "(closed_embeds(x, y) & embeds(y, z) & compact(y) & t2(z)) -> closed_embeds(x, z)",
        "(surjects(monotone, x, y) & surjects(monotone, y, z) & compact(x) & t2(y)) -> surjects(monotone, x, z)",
        "(surjects(x, y) & closed_surjects(y, z) & compact(x) & t2(y) & p-space(x)) -> p-space(z)",
        "(surjects(x, y) & closed_surjects(y, z) & compact(x) & t2(y)) -> tightness(z) <= tightness(x)",
        "(embeds(x, y) & closed_embeds(y, z) & compact(x) & t2(y) & sequential(z)) -> sequential(x)",
        "(embeds(x, y) & closed_embeds(y, z) & compact(x) & metrizable(y)) -> lindelofDegree(x) <= lindelofDegree(z)",
    ]
    .into_iter()
    .map(|body| yes_proof(&format!("forall(x, forall(y, forall(z, {body})))")))
    .collect();
    verify_batch(&proofs);
}

/// Every qualifier in a query is stated in Lean.
#[test]
fn every_map_qualifier_is_stated() {
    let mut proofs = Vec::new();
    for (quals, stated) in [
        ("closed monotone", &["IsClosedMap f", "IsConnected"][..]),
        ("open light", &["IsOpenMap f", "IsTotallyDisconnected"]),
        ("quotient monotone", &["IsQuotientMap f", "IsConnected"]),
        ("open finite-to-one", &["IsOpenMap f", "Finite"]),
        ("proper light", &["IsClosedMap f", "IsCompact", "IsTotallyDisconnected"]),
        ("open closed cell-like", &["IsOpenMap f", "IsClosedMap f", "IsCompact", "IsConnected"]),
    ] {
        let (query, lean) = yes_proof(&format!("forall(x, surjects({quals}, x, x))"));
        let statement = lean.split(":= by").next().unwrap();
        for part in stated {
            assert!(statement.contains(part), "{query} does not state {part}:\n{lean}");
        }
        proofs.push((query, lean));
    }
    for body in [
        "surjects(closed monotone, x, y) -> closed_surjects(x, y)",
        "surjects(closed monotone, x, y) -> surjects(monotone, x, y)",
        "surjects(open light, x, y) -> open_surjects(x, y)",
        "surjects(open proper, x, y) -> surjects(open closed, x, y)",
        "surjects(closed monotone, x, y) -> tightness(y) <= tightness(x)",
        "(surjects(closed monotone, x, y) & p-space(x)) -> p-space(y)",
    ] {
        proofs.push(yes_proof(&format!("forall(x, forall(y, {body}))")));
    }
    verify_batch(&proofs);
}

/// A refutation by an implication that instance search proves imports the module of the instance.
#[test]
fn instance_implications_import_their_instances() {
    verify_batch(&[no_proof("~forall(x, countably-compact(x) -> countably-paracompact(x))")]);
    for source in tbe_query_core::proof::instance_implication_examples(&load_engine().index) {
        verify_lean(&source, "implications proved by instance search");
    }
}

/// Every law for a cardinal function along an embedding or a surjection names a lemma that exists,
/// in a module that the proof imports.
#[test]
fn relational_cardinal_laws_compile() {
    let mut proofs = Vec::new();
    for law in &load_engine().index.kb.relational_cardinal_laws {
        let quals = match law.relation.as_str() {
            "embeds" => law.embed_quals.label(),
            _ if law.map_quals == tbe_query_core::ast::MapQuals::CONTINUOUS => String::new(),
            _ => law.map_quals.label(),
        };
        let quals = if quals.is_empty() { quals } else { quals + ", " };
        let value = |v: &str| {
            if law.func == "size" { format!("|{v}|") } else { format!("{}({v})", law.func) }
        };
        let conclusion = match law.direction.as_str() {
            "source_le_target" => format!("{} <= {}", value("x"), value("y")),
            "target_le_source" => format!("{} <= {}", value("y"), value("x")),
            _ => format!("{} = {}", value("x"), value("y")),
        };
        let guards: String = law
            .guards
            .iter()
            .map(|(role, prop, positive)| {
                let var = if role == "source" { "x" } else { "y" };
                format!(" & {}", format_lit(prop, *positive, var))
            })
            .collect();
        proofs.push(yes_proof(&format!(
            "forall(x, forall(y, ({}({quals}x, y){guards}) -> {conclusion}))",
            law.relation
        )));
    }
    assert!(!proofs.is_empty());
    verify_batch(&proofs);
}

/// The compact-to-Hausdorff upgrade strengthens each map separately and keeps its other qualifiers.
#[test]
fn upgraded_maps_keep_their_own_qualifiers() {
    let query = |guard: &str, goal: &str| {
        format!("forall(x, forall(y, ({guard} & compact(x) & t2(y)) -> {goal}))")
    };
    let light = "open_surjects(x, y) & surjects(light, x, y)";
    // This negative check can exhaust the entire witness search. Keep the
    // default search limits and allow time for debug builds on shared runners.
    let budget = SearchBudget { timeout_ms: 20000, ..Default::default() };
    let unprovable = query(light, "surjects(open light, x, y)");
    let result = load_engine().run(&unprovable, budget, false).unwrap();
    assert!(!matches!(result, QueryResult::Yes { .. }), "{unprovable}\n{result:?}");
    verify_batch(&[
        yes_proof(&query(light, "surjects(open closed, x, y)")),
        yes_proof(&query("open_embeds(x, y) & embeds(x, y)", "embeds(clopen, x, y)")),
        no_proof("exists(x, exists(y, compact(x) & t2(y) & open_embeds(x, y) & embeds(dense, x, y) & sequential(y) & ~sequential(x)))"),
    ]);
}

/// The compact-to-Hausdorff upgrade can apply to a composite but to neither map. The rule is then
/// preceded by a step that builds the composite from the maps that the query gives.
#[test]
fn composites_are_built_from_the_given_maps() {
    let engine = load_engine();
    let budget = SearchBudget { timeout_ms: 5000, ..Default::default() };
    for body in [
        "compact(x) & t2(z) & surjects(x, y) & surjects(y, z) & tightness(z) > tightness(x)",
        "compact(x) & t2(z) & embeds(x, y) & embeds(y, z) & sequential(z) & ~sequential(x)",
    ] {
        let query = format!("exists(x, exists(y, exists(z, {body})))");
        let result = engine.run(&query, budget, false).unwrap();
        let QueryResult::No { proof, .. } = &result else {
            panic!("Expected a refutation of {query}\n{result:?}");
        };
        assert!(proof.lean.contains("have _comp"), "{}", proof.lean);
        verify_lean(&proof.lean, &query);
    }
    // Given maps are used before composites, whatever the hash order.
    let query = "exists(x, exists(y, exists(z, surjects(x, y) & surjects(y, z) & density(z) > density(x))))";
    let proofs: std::collections::HashSet<String> = (0..20)
        .map(|_| match engine.run(query, budget, false).unwrap() {
            QueryResult::No { proof, .. } => proof.lean,
            other => panic!("Expected a refutation of {query}\n{other:?}"),
        })
        .collect();
    assert_eq!(proofs.len(), 1, "{proofs:?}");
    let proof = proofs.iter().next().unwrap();
    assert!(!proof.contains("have _comp"), "{proof}");
    verify_lean(proof, query);
}

/// Relations that follow from several given maps, or from an upgrade of one, are proved from the
/// matching hypotheses.
#[test]
fn relations_derived_from_given_maps_compile() {
    let mut proofs = Vec::new();
    for (guard, goal) in [
        ("open_surjects(x, y) & open_surjects(y, z)", "open_surjects(x, z)"),
        ("closed_surjects(x, y) & perfect_surjects(y, z)", "closed_surjects(x, z)"),
        ("quotient(x, y) & open_surjects(y, z)", "quotient(x, z)"),
        ("embeds(dense, x, y) & embeds(dense, y, z)", "embeds(dense, x, z)"),
        ("closed_embeds(x, y) & embeds(clopen, y, z)", "closed_embeds(x, z)"),
        ("surjects(x, y) & surjects(y, z) & compact(x) & t2(z)", "closed_surjects(x, z)"),
        ("embeds(x, y) & embeds(y, z) & compact(x) & t2(z)", "closed_embeds(x, z)"),
        ("open_surjects(x, y) & compact(x) & t2(y)", "surjects(open closed, x, y)"),
        ("open_embeds(x, y) & compact(x) & t2(y)", "embeds(clopen, x, y)"),
        ("open_surjects(x, y) & light_surjects(x, y)", "light_surjects(x, y)"),
    ] {
        proofs.push(yes_proof(&format!("forall(x, forall(y, forall(z, ({guard}) -> {goal})))")));
    }
    verify_batch(&proofs);
}

/// A property can be known only through bounds on cardinals and then be used in a propositional
/// step. The proof derives the bound, with the properties that it relies on, and then the property.
#[test]
fn properties_known_from_cardinal_bounds_are_proved() {
    let yes = |body: &str| yes_proof(&format!("forall(x, forall(y, ({body})))"));
    let no = |body: &str| no_proof(&format!("exists(x, exists(y, {body}))"));
    let proofs = [
        // The bound comes from a map: an embedding upgraded to a homeomorphism, or a given map.
        yes("(embeds(dense, x, y) & compact(x) & t2(y) & metrizable(x)) -> metrizable(y)"),
        yes("(density(x) < aleph_1 & surjects(x, y) & (metrizable(y) | discrete(y))) -> second-countable(y)"),
        yes("(homeo(x, y) & weight(y) <= aleph_0 & (regular(x) | compact(x)) & t2(x)) -> metrizable(x)"),
        // The bound comes from comparisons with another space.
        yes("(separable(y) & weight(x) <= density(y) & (regular(x) | compact(x)) & t2(x)) -> metrizable(x)"),
        yes("(separable(y) & cellularity(x) <= density(y) & (metrizable(x) | discrete(x))) -> second-countable(x)"),
        yes("(countable(y) & |x| <= |y| & (compact(x) | regular(x)) & t2(x)) -> zero-dimensional(x)"),
        // The bound shows that a property fails.
        yes("(~separable(y) & density(y) <= weight(x) & (metrizable(x) | discrete(x))) -> ~compact(x)"),
        yes("(separable(y) & weight(x) != density(y) & (metrizable(x) | discrete(x))) -> ~separable(x)"),
        // The equivalence holds only for T₁ spaces, and T₁ is itself derived.
        yes("(first-countable(y) & pseudocharacter(x) <= character(y) & (t2(x) | metrizable(x)) & (locally-compact(x) | compact(x))) -> first-countable(x)"),
        // The bound comes from a law for a construction, which assumes that the factors are nonempty.
        yes("(weight(product(x, y)) <= aleph_0 & ~empty-space-property(x) & ~empty-space-property(y) & (regular(x) | compact(x)) & t2(x)) -> metrizable(x)"),
        no("embeds(dense, x, y) & compact(x) & t2(y) & metrizable(x) & ~metrizable(y)"),
        no("lindelof(y) & lindelofDegree(x) <= lindelofDegree(y) & (metrizable(x) | discrete(x)) & ~separable(x)"),
    ];
    for (query, lean) in &proofs {
        assert!(lean.contains("-- Cardinal bounds imply"), "{query}\n{lean}");
    }
    verify_batch(&proofs);
}

/// The refutation of `query`, which must be the same each time the engine is asked afresh.
fn stable_no_proof(query: &str) -> (String, String) {
    let budget = SearchBudget { timeout_ms: 20000, ..Default::default() };
    let mut proofs = Vec::new();
    for _ in 0..4 {
        let result = load_engine().run(query, budget, false).unwrap();
        let QueryResult::No { proof, .. } = result else {
            panic!("Expected a refutation of {query}, got {result:?}");
        };
        proofs.push(proof.lean);
    }
    assert!(proofs.iter().all(|p| *p == proofs[0]), "the proof of {query} varies between runs");
    (query.to_string(), proofs.swap_remove(0))
}

/// Check that each query is refuted by the same proof each time, and compile the proofs.
fn assert_all_refuted(queries: &[String]) {
    let proofs: Vec<_> = queries.iter().map(|query| stable_no_proof(query)).collect();
    verify_batch(&proofs);
}

/// The composite of two surjections is not itself a hypothesis, so it must be avoided or derived.
#[test]
fn chained_relations_compile_deterministically() {
    let chain = "exists(x, exists(y, exists(z, ";
    assert_all_refuted(&[
        format!("{chain}surjects(x, y) & surjects(y, z) & density(z) > density(x))))"),
        format!("{chain}embeds(x, y) & embeds(y, z) & weight(x) > weight(z))))"),
        format!("{chain}surjects(x, y) & surjects(y, z) & compact(x) & ~compact(z))))"),
        format!("{chain}embeds(x, y) & embeds(y, z) & t2(z) & ~t2(x))))"),
        format!("{chain}embeds(closed, x, y) & homeo(y, z) & compact(z) & ~compact(x))))"),
    ]);
}

/// Laws that hold for the composite but not along each map: only `x` is assumed T₁, or `z` Hausdorff.
#[test]
fn laws_applied_to_a_composite_map_compile() {
    let extent = "exists(x, exists(y, exists(z, surjects(x, y) & surjects(y, z) & t1(x) & extent(z) > extent(x))))";
    let (query, lean) = stable_no_proof(extent);
    assert!(lean.contains(" ∘ "), "expected a composite map in\n{lean}");
    verify_batch(&[(query, lean)]);
    assert_all_refuted(&[
        "exists(x, exists(y, exists(z, surjects(closed, x, y) & surjects(closed, y, z) & t1(x) & extent(z) > extent(x))))".into(),
        "exists(x, exists(y, exists(z, embeds(x, y) & embeds(y, z) & compact(x) & t2(z) & extent(x) > extent(z))))".into(),
        "exists(x, exists(y, exists(z, homeo(x, y) & surjects(y, z) & t1(x) & extent(z) > extent(x))))".into(),
    ]);
}

#[test]
fn homeomorphisms_and_upgraded_embeddings_compile() {
    assert_all_refuted(&[
        "exists(x, exists(y, homeo(x, y) & density(y) > density(x)))".into(),
        "exists(x, exists(y, homeo(x, y) & density(x) > density(y)))".into(),
        "exists(x, exists(y, homeo(x, y) & tightness(x) > tightness(y)))".into(),
        "exists(x, exists(y, compact(x) & t2(y) & embeds(x, y) & extent(x) > extent(y)))".into(),
        "exists(x, exists(y, finite(x) & metrizable(y) & embeds(x, y) & lindelofDegree(x) > lindelofDegree(y)))".into(),
        "exists(x, exists(y, compact(x) & t2(y) & surjects(x, y) & tightness(y) > tightness(x)))".into(),
        "exists(x, exists(y, compact(x) & t2(y) & embeds(dense, x, y) & metrizable(x) & ~metrizable(y)))".into(),
    ]);
}

#[test]
fn product_factor_maps_compile() {
    assert_all_refuted(&[
        "exists(x, exists(y, ~empty-space-property(y) & weight(x) > weight(product(x, y))))".into(),
        "exists(x, exists(y, ~empty-space-property(x) & density(y) > density(product(x, y))))".into(),
        "exists(x, exists(y, ~empty-space-property(y) & t1(y) & extent(x) > extent(product(x, y))))".into(),
        "exists(x, weight(x) > weight(countable-power(x)))".into(),
        "exists(x, exists(y, extent(y) > extent(sum(x, y))))".into(),
    ]);
}

/// Every relational cardinal law names an existing theorem in the module it gives.
#[test]
fn every_relational_cardinal_law_compiles() {
    let laws = &load_engine().index.kb.relational_cardinal_laws;
    assert!(laws.len() > 20);
    let mut queries = Vec::new();
    for law in laws {
        let quals = if law.relation == "embeds" { law.embed_quals.label() } else { law.map_quals.label() };
        let quals = match quals.as_str() {
            "" | "continuous" => String::new(),
            q => format!("{q}, "),
        };
        let mut lits = vec![format!("{}({quals}x, y)", law.relation)];
        for (role, prop, positive) in &law.guards {
            lits.push(format_lit(prop, *positive, if role == "source" { "x" } else { "y" }));
        }
        let func = |v: &str| if law.func == "size" { format!("|{v}|") } else { format!("{}({v})", law.func) };
        let body = lits.join(" & ");
        let (fx, fy) = (func("x"), func("y"));
        if law.direction != "target_le_source" {
            queries.push(format!("exists(x, exists(y, {body} & {fx} > {fy}))"));
        }
        if law.direction != "source_le_target" {
            queries.push(format!("exists(x, exists(y, {body} & {fy} > {fx}))"));
        }
    }
    assert_all_refuted(&queries);
}

/// Every cardinal bridge names an existing theorem in the modules it gives.
#[test]
fn every_cardinal_bridge_compiles() {
    let queries: Vec<String> = load_engine()
        .index
        .kb
        .cardinal_bridges
        .iter()
        .filter(|b| b.right == "aleph0" && b.op == "=" && b.lean != "Iff.rfl")
        .map(|b| {
            let domain = b.domain.as_ref().map(|d| format!("{d}(x) & ")).unwrap_or_default();
            format!("exists(x, {domain}{}(x) & {}(x) > aleph_0)", b.property, b.left)
        })
        .collect();
    assert!(queries.len() > 10);
    assert_all_refuted(&queries);
}

/// Relations that hold because of a homeomorphism, an upgraded embedding or a product factor.
#[test]
fn relations_from_homeomorphisms_and_factors_are_proved() {
    let proofs = [
        "forall(x, forall(y, homeo(x, y) -> embeds(closed, y, x)))",
        "forall(x, forall(y, homeo(x, y) -> surjects(monotone, y, x)))",
        "forall(x, forall(y, homeo(x, y) -> surjects(open, x, y)))",
        "forall(x, forall(y, forall(z, (homeo(x, y) & surjects(open, y, z)) -> surjects(open, x, z))))",
        "forall(x, forall(y, (compact(x) & t2(y) & embeds(dense, x, y)) -> surjects(open, y, x)))",
        "forall(x, forall(y, ~empty-space-property(y) -> embeds(x, product(x, y))))",
    ]
    .map(yes_proof);
    verify_batch(&proofs);
}

/// Every qualifier asked for appears in the emitted statement, together with the others.
#[test]
fn statements_keep_every_map_qualifier() {
    let mut proofs = Vec::new();
    let quotient = "Topology.IsQuotientMap f";
    let (open, closed) = ("IsOpenMap f", "IsClosedMap f");
    let (compact, connected) = ("IsCompact (f ⁻¹' {y})", "IsConnected (f ⁻¹' {y})");
    let (light, finite) = ("IsTotallyDisconnected (f ⁻¹' {y})", "(f ⁻¹' {y}).Finite");
    for (quals, facts) in [
        ("closed monotone", vec![closed, connected]),
        ("open perfect", vec![open, closed, compact]),
        ("quotient light", vec![quotient, light]),
        ("closed cell-like", vec![closed, compact, connected]),
        ("open monotone light", vec![open, connected, light]),
        ("proper finite-to-one", vec![closed, compact, finite]),
        ("open closed cell-like light finite-to-one", vec![open, closed, compact, connected, light, finite]),
    ] {
        // The given map is the conclusion's, the identity is, and a transfer uses the given map.
        for query in [
            format!("forall(x, forall(y, surjects({quals}, x, y) -> surjects({quals}, x, y)))"),
            format!("forall(x, surjects({quals}, x, x))"),
            format!("forall(x, forall(y, (surjects({quals}, x, y) & compact(x)) -> compact(y)))"),
        ] {
            let (query, lean) = yes_proof(&query);
            let start = lean.find("theorem query_result").unwrap();
            let statement = lean[start..].split(":= by").next().unwrap();
            for fact in &facts {
                assert!(statement.contains(fact), "{fact} is missing for {query}\n{lean}");
            }
            proofs.push((query, lean));
        }
    }
    // Weaker qualifiers follow from the stated ones.
    for (guard, goal) in [
        ("closed monotone", "quotient monotone"),
        ("open perfect", "proper"),
        ("cell-like", "monotone"),
        ("closed cell-like light", "closed light"),
    ] {
        proofs.push(yes_proof(&format!("forall(x, forall(y, surjects({guard}, x, y) -> surjects({goal}, x, y)))")));
    }
    for query in [
        "forall(x, forall(y, (surjects(light, x, y) & compact(x) & t2(y)) -> surjects(closed light, x, y)))",
        "forall(x, forall(y, forall(z, (surjects(closed monotone, x, y) & closed_surjects(y, z)) -> closed_surjects(x, z))))",
    ] {
        proofs.push(yes_proof(query));
    }
    proofs.push(no_proof("exists(x, exists(y, surjects(closed monotone, x, y) & tightness(y) > tightness(x)))"));
    verify_batch(&proofs);
}

/// A closed embedding with dense range is a homeomorphism. Proofs that use this derive the
/// homeomorphism from the given embeddings, and closedness from compactness where necessary.
#[test]
fn homeomorphisms_from_closed_dense_embeddings_are_derived() {
    let mut proofs = Vec::new();
    for body in [
        "embeds(closed dense, x, y) & compact(x) & ~compact(y)",
        "dense_embeds(x, y) & compact(x) & t2(y) & ~compact(y)",
        // Compactness and the Hausdorff property are themselves derived.
        "dense_embeds(x, y) & compact(x) & metrizable(y) & connected(x) & ~connected(y)",
        "embeds(open dense, x, y) & compact(x) & t2(y) & connected(y) & ~connected(x)",
        "dense_embeds(x, y) & compact(x) & t2(y) & weight(y) > weight(x)",
        "homeo(x, y) & weight(y) > weight(x)",
        "homeo(x, y) & weight(x) > weight(y)",
        "homeo(x, y) & connected(y) & ~connected(x)",
    ] {
        proofs.push(no_proof(&format!("exists(x, exists(y, {body}))")));
    }
    for (guard, goal) in [
        ("embeds(closed dense, x, y)", "open_embeds(y, x)"),
        ("embeds(closed dense, x, y)", "perfect_surjects(x, y)"),
        ("homeo(x, y)", "surjects(open cell-like light finite-to-one, y, x)"),
        ("embeds(closed dense, x, y) & embeds(closed dense, y, z)", "open_embeds(z, x)"),
        ("dense_embeds(x, y) & compact(x) & t2(y)", "closed_embeds(y, x)"),
        ("homeo(x, y) & closed_embeds(y, z)", "closed_embeds(x, z)"),
        ("homeo(y, x) & open_surjects(y, z)", "open_surjects(x, z)"),
        ("homeo(x, y) & embeds(closed dense, y, z)", "clopen_embeds(z, x)"),
    ] {
        proofs.push(yes_proof(&format!("forall(x, forall(y, forall(z, ({guard}) -> {goal})))")));
    }
    // The homeomorphism of a composite follows from those of its factors.
    proofs.push(no_proof("exists(x, exists(y, exists(z, dense_embeds(x, y) & dense_embeds(y, z) & compact(x) & t2(y) & t2(z) & connected(x) & ~connected(z))))"));
    verify_batch(&proofs);
}

/// Search uses the consequences for both orders of a binary operator. The
/// original proof only supplies the stated order, with its own conditions.
#[test]
fn exchanged_transfers_replay_the_stated_law() {
    let mut kb = load_engine().index.kb.clone();
    kb.implications.clear();
    kb.cardinal_bridges.clear();
    let laws = [
        // The proof of this transfer lives under Slices/Dispersion.
        (
            "product-arc-connected",
            "arc-connected(x) & arc-connected(y)",
            "arc-connected(product(x,y))",
        ),
        (
            "sum-uncountable-connected-rigid",
            "connected(y) & rigid(y) & rigid(x) & countable(x) & ~countable(y)",
            "rigid(sum(x,y))",
        ),
        // This canonical law cites a declaration in a solution module.
        (
            "product-not-cdh-totally-disconnected-connected",
            "~countable(y) & totally-disconnected(y) & separable(y) & connected(x) & separable(x) & nondegenerate(x)",
            "~countable-dense-homogeneous(product(x,y))",
        ),
        (
            "product-baire-transfers",
            "~empty-space-property(x) & ~empty-space-property(y) & baire(y) & locally-compact(x) & well-filtered(x)",
            "baire(product(x,y))",
        ),
        (
            "p-space-lindelof-product",
            "lindelof(x) & lindelof(y) & p-space(y)",
            "lindelof(product(x,y))",
        ),
        (
            "product-connected-fibre-action",
            "~empty-space-property(x) & ~empty-space-property(y) & connected(x) & totally-disconnected(y) & homogeneous(product(x,y))",
            "homogeneous(y)",
        ),
        (
            "sum-connected-homogeneous-compact-not-linearly-orderable",
            "~empty-space-property(x) & connected(y) & homogeneous(y) & compact(x) & linearly-orderable(sum(x,y))",
            "compact(y)",
        ),
        (
            "sum-ctd-hfpp-left",
            "~empty-space-property(x) & ~subsingleton(y) & connected(y) & totally-disconnected(x) & homeomorphism-fixed-point-property(y)",
            "homeomorphism-fixed-point-property(sum(x,y))",
        ),
        (
            "wedge-locally-compact-summand",
            "has-closed-point(x) & has-closed-point(y) & locally-compact(y) & nondegenerate(y)",
            "~nowhere-locally-compact(wedge(x,y))",
        ),
    ];
    kb.transfers
        .retain(|t| laws.iter().any(|(id, _, _)| t.id == *id));
    let engine = QueryEngine::from_kb(kb);
    let mut proofs = Vec::new();
    for (id, premise, goal) in laws {
        let query = format!("forall(x,y, ({premise}) -> {goal})");
        let proof = positive_proof(&engine, &query);
        assert!(proof.cited_theorems.iter().any(|t| t == id), "{query}");
        assert!(proof.lean.contains("_tr_swap"), "{query}");
        proofs.push((query, proof.lean));
    }
    verify_batch(&proofs);
}

/// Every embedding transfer applies to its stated range and endpoint hypotheses.
#[test]
fn every_subspace_transfer_compiles() {
    // Isolate each rule. For example, the locally closed transfer for coherence
    // can otherwise conceal a broken proof for a closed embedding.
    let mut kb = load_engine().index.kb.clone();
    kb.implications.clear();
    kb.cardinal_bridges.clear();
    let rules = std::mem::take(&mut kb.relational_transfers);
    let mut engine = QueryEngine::from_kb(kb);
    let mut proofs = Vec::new();
    for rule in rules.iter().filter(|r| r.relation == "embeds") {
        engine.index.kb.relational_transfers = vec![rule.clone()];
        let quals = rule.embed_quals.label();
        let quals = if quals.is_empty() {
            quals
        } else {
            quals + ", "
        };
        let (premise, conclusion) = rule.endpoints("x", "y");
        let mut hypotheses = vec![
            format!("embeds({quals}x, y)"),
            format_lit(&rule.premise_prop, true, premise),
        ];
        for (role, prop, positive) in &rule.guards {
            let space = match role.as_str() {
                "source" => "x",
                "target" => "y",
                _ => panic!("Unknown guard role for {}: {role}", rule.id),
            };
            hypotheses.push(format_lit(prop, *positive, space));
        }
        let given = hypotheses.join(" & ");
        let goal = format_lit(&rule.conclusion_prop, true, conclusion);
        let query = format!("forall(x, y, ({given}) -> {goal})");
        let proof = positive_proof(&engine, &query);
        assert!(proof.lean.contains(&rule.lean_term), "{query}");
        proofs.push((query, proof.lean));
    }
    assert!(!proofs.is_empty());
    verify_batch(&proofs);
}

/// Each named placement supplies a single witness satisfying all its qualifications.
#[test]
fn every_concrete_embedding_compiles() {
    let engine = load_engine();
    let mut proofs = Vec::new();
    for rel in &engine.index.kb.concrete_relations {
        if rel.relation != "embeds" || !rel.axioms.is_empty() {
            continue;
        }
        let quals = rel.embed_quals.label();
        let quals = if quals.is_empty() {
            quals
        } else {
            quals + ", "
        };
        let query = format!("embeds({quals}{}, {})", rel.source, rel.target);
        let proof = positive_proof(engine, &query);
        assert!(proof.cited_theorems.contains(&rel.id), "{query}");
        proofs.push((query, proof.lean));
    }
    assert!(!proofs.is_empty());
    verify_batch(&proofs);
}

/// Every map between a construction and its argument that the engine assumes is proved in Lean.
#[test]
fn every_operator_relation_compiles() {
    use tbe_query_core::kb::OperatorEmbedGuard;
    let kb = &load_engine().index.kb;
    let mut proofs = Vec::new();
    for rel in &kb.operator_relations {
        let binary = kb
            .operators
            .iter()
            .any(|op| op.id == rel.operator && op.lean.as_deref().is_some_and(|lean| lean.contains("{arg2}")));
        let space = format!("{}({})", rel.operator, if binary { "x, y" } else { "x" });
        let arg = ["x", "y"][rel.arg_index];
        let body = if rel.relation == "embeds" {
            let quals = rel.embed_quals.label();
            let quals = if quals.is_empty() { quals } else { quals + ", " };
            format!("embeds({quals}{arg}, {space})")
        } else {
            format!("surjects({}, {space}, {arg})", rel.map_quals.label())
        };
        let body = match rel.embed_guard {
            None => body,
            Some(OperatorEmbedGuard::Nonempty(i)) => {
                format!("~empty-space-property({}) -> {body}", ["x", "y"][i])
            }
            Some(OperatorEmbedGuard::Compact(i)) => format!("compact({}) -> {body}", ["x", "y"][i]),
            Some(OperatorEmbedGuard::Noncompact(i)) => format!("~compact({}) -> {body}", ["x", "y"][i]),
        };
        proofs.push(yes_proof(&format!("forall(x, forall(y, {body}))")));
    }
    assert!(proofs.len() > 10);
    verify_batch(&proofs);
}

/// A map between a product and a factor needs the other factor to be nonempty, which may be given,
/// or known only through the product or through another property.
#[test]
fn product_maps_use_derived_nonemptiness() {
    let proofs = [
        "~empty-space-property(product(x, y)) -> embeds(x, product(x, y))",
        "~empty-space-property(product(x, y)) -> surjects(open, product(x, y), y)",
        "(~empty-space-property(product(x, y)) & metrizable(y)) -> embeds(closed, x, product(x, y))",
        "~compact(y) -> weight(x) <= weight(product(x, y))",
        "(~connected(x) & sequential(product(x, y))) -> sequential(y)",
        "(~empty-space-property(y) & lindelof(x) & t2(y) & first-countable(x)) -> embeds(x, product(x, y))",
        "(~empty-space-property(x) & ~empty-space-property(y) & metrizable(product(x, y))) -> embeds(y, product(x, y))",
        "(~empty-space-property(x) & ~empty-space-property(y) & connected(sum(x, y))) -> regular(x)",
    ]
    .map(|body| yes_proof(&format!("forall(x, forall(y, {body}))")));
    verify_batch(&proofs);
}

/// The equivalence of a property with a cardinal bound may hold only for T₁ spaces, and T₁ may
/// itself be derived.
#[test]
fn cardinal_conflicts_derive_the_domain_of_an_equivalence() {
    let proofs = [
        "metrizable(x) & first-countable(x) & pseudocharacter(x) > aleph_0",
        "t2(x) & compact(x) & pseudocharacter(x) <= aleph_0 & ~first-countable(x)",
    ]
    .map(|body| no_proof(&format!("exists(x, {body})")));
    verify_batch(&proofs);
}

/// Several given maps of one pair may have statements that begin alike.
#[test]
fn derivations_pick_the_right_one_of_several_given_maps() {
    verify_batch(&[
        yes_proof("forall(x, forall(y, (surjects(x, y) & surjects(open monotone, x, y) & t1(y)) -> surjects(open, x, y)))"),
        yes_proof("forall(x, forall(y, (surjects(x, y) & surjects(open monotone, x, y) & t1(y)) -> density(y) <= density(x)))"),
    ]);
}

/// The order of two finite cardinals is a step of its own when nothing else gives it.
#[test]
fn finite_cardinals_are_compared_in_lean() {
    verify_batch(&[no_proof("exists(x, exists(y, empty-space-property(x) & ~t0(y) & surjects(x, y)))")]);
}
