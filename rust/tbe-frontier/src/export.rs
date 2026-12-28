//! Clean published evaluation dataset exporter & verifier.
//!
//! Outputs ONLY the minimal standalone evaluation bundle (no internal diagnostics,
//! certificates, or audit spoilers inside the tarball):
//!   README.md, LICENSE, CITATION.bib, CANARY.txt, manifest.json,
//!   properties.json, questions.jsonl, questions.csv

use crate::bitset::ProfileColumns;
use crate::pool::{checked_gap_closure, solver_from_clauses, BuiltPool};
use crate::score::CompiledScorer;
use crate::screen::format_lit;
use crate::select::{Holdout, SelectedPortfolio};
use rayon::prelude::*;
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use std::collections::{BTreeMap, BTreeSet};
use std::fs;
use std::path::Path;

pub const CANARY_UUID: &str = "7a9f3e21-4c8b-4d1a-9e6f-2b5c8d0a1f3e";

pub fn canary_for_slug(slug: &str) -> String {
    format!("tbe-eval-{slug}-canary:{CANARY_UUID}\n")
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct PropertyExportMeta {
    pub id: String,
    pub name: String,
    #[serde(default)]
    pub definition_prose: String,
    #[serde(default)]
    pub lean_expr: String,
    #[serde(default)]
    pub lean_pos: String,
    #[serde(default)]
    pub lean_neg: String,
    #[serde(default)]
    pub lean_modules: Vec<String>,
    #[serde(default)]
    pub phrase_pos: String,
    #[serde(default)]
    pub phrase_neg: String,
    // Accept earlier input files, but leave the site's main/secondary
    // classification out of the mathematical glossary.
    #[serde(default, skip_serializing)]
    pub role: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ExportConfig {
    pub dataset_id: String,
    pub slug: String,
    pub version: String,
    pub title: String,
    pub git_commit: String,
    pub mathlib_rev: String,
    pub require_zero_shadow: bool,
}

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
#[serde(deny_unknown_fields)]
pub struct QuestionRow {
    pub id: String,
    pub order_rank: usize,
    pub literals: Vec<String>,
    pub query: String,
    pub statement_prose: String,
    pub lean_statement: String,
    pub lean_imports: Vec<String>,
    pub topics: Vec<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct ReleaseManifest {
    pub dataset_id: String,
    pub slug: String,
    pub version: String,
    pub title: String,
    pub question_count: usize,
    pub property_count: usize,
    pub git_commit: String,
    pub mathlib_rev: String,
    pub kb_fingerprint: String,
    pub pool_blake3: String,
    pub zero_shadow: bool,
    pub files_sha256: BTreeMap<String, String>,
}

fn csv_escape(s: &str) -> String {
    if s.contains([',', '"', '\n', '\r']) {
        format!("\"{}\"", s.replace('"', "\"\""))
    } else {
        s.to_string()
    }
}

fn join_and(parts: &[String]) -> String {
    match parts.len() {
        0 => String::new(),
        1 => parts[0].clone(),
        2 => format!("{} and {}", parts[0], parts[1]),
        _ => {
            let head = parts[..parts.len() - 1].join(", ");
            format!("{head}, and {}", parts[parts.len() - 1])
        }
    }
}

const PAYLOAD: [&str; 7] = [
    "CANARY.txt",
    "CITATION.bib",
    "LICENSE",
    "README.md",
    "properties.json",
    "questions.csv",
    "questions.jsonl",
];
const CSV_HEADER: &str = "id,order_rank,query,statement_prose\n";

pub fn sha256_hex(data: &[u8]) -> String {
    Sha256::digest(data)
        .iter()
        .map(|byte| format!("{byte:02x}"))
        .collect()
}

fn render_question(
    dataset_id: &str,
    size: usize,
    rank: usize,
    literals: Vec<String>,
    props: &BTreeMap<String, PropertyExportMeta>,
) -> Result<QuestionRow, String> {
    if !(2..=6).contains(&literals.len()) {
        return Err(format!("invalid arity at row {rank}"));
    }
    let mut ids = BTreeSet::new();
    let mut phrases = Vec::new();
    let mut terms = Vec::new();
    let mut imports = BTreeSet::new();
    for lit in &literals {
        let id = lit.strip_prefix('~').unwrap_or(lit);
        let pm = props
            .get(id)
            .ok_or_else(|| format!("no metadata for {id}"))?;
        if !ids.insert(id)
            || pm.id != id
            || pm.lean_modules.is_empty()
            || [
                &pm.name,
                &pm.definition_prose,
                &pm.lean_expr,
                &pm.lean_pos,
                &pm.lean_neg,
                &pm.phrase_pos,
                &pm.phrase_neg,
            ]
            .iter()
            .any(|v| v.trim().is_empty())
        {
            return Err(format!("invalid property {id} at row {rank}"));
        }
        let neg = lit.starts_with('~');
        phrases.push(if neg { &pm.phrase_neg } else { &pm.phrase_pos }.clone());
        terms.push(if neg { &pm.lean_neg } else { &pm.lean_pos }.as_str());
        imports.extend(pm.lean_modules.iter().cloned());
    }
    let width = size.to_string().len().max(4);
    let body = literals
        .iter()
        .map(|s| format!("{s}(x)"))
        .collect::<Vec<_>>()
        .join(" & ");
    Ok(QuestionRow {
        id: format!("{dataset_id}-{rank:0width$}"),
        order_rank: rank,
        literals,
        query: format!("exists(x, {body})"),
        statement_prose: format!(
            "Does there exist a topological space that {}?",
            join_and(&phrases)
        ),
        lean_statement: format!(
            "∃ (X : Type) (_ : TopologicalSpace X), {}",
            terms.join(" ∧ ")
        ),
        lean_imports: imports.into_iter().collect(),
        topics: vec![],
    })
}

fn csv_line(row: &QuestionRow) -> String {
    format!(
        "{},{},{},{}\n",
        csv_escape(&row.id),
        row.order_rank,
        csv_escape(&row.query),
        csv_escape(&row.statement_prose)
    )
}

fn full_revision(s: &str) -> bool {
    s.len() == 40 && s.bytes().all(|b| b.is_ascii_hexdigit())
}

/// Export to a fresh directory. Never delete existing data to prepare an export.
pub fn export_bundle(
    portfolio: &SelectedPortfolio,
    prop_ids: &[String],
    prop_meta: &BTreeMap<String, PropertyExportMeta>,
    cfg: &ExportConfig,
    out_dir: &Path,
) -> Result<ReleaseManifest, String> {
    if cfg.require_zero_shadow && !portfolio.zero_shadow {
        return Err(
            "Refusing strict export: portfolio was built with a shadow overlay!".to_string(),
        );
    }
    if !full_revision(&cfg.git_commit) || !full_revision(&cfg.mathlib_rev) {
        return Err("export requires full --git-commit and --mathlib-rev revisions".into());
    }
    if out_dir.is_symlink()
        || (out_dir.exists()
            && fs::read_dir(out_dir)
                .map_err(|e| e.to_string())?
                .next()
                .is_some())
    {
        return Err("export requires a new or empty directory".into());
    }
    let size = portfolio.items.len();
    if size == 0
        || size != portfolio.config.target_n
        || portfolio.metrics.selected != size
        || portfolio.metrics.comparable_pairs != 0
    {
        return Err("incomplete or comparable portfolio".into());
    }
    let mut used_props = BTreeSet::new();
    let mut seen = BTreeSet::new();
    let mut q_jsonl = String::new();
    let mut q_csv = String::from(CSV_HEADER);
    for (i, item) in portfolio.items.iter().enumerate() {
        if item.order_rank != i + 1
            || item.lits.iter().any(|&l| l as usize >= 2 * prop_ids.len())
            || item.lits.windows(2).any(|w| w[0] >= w[1])
            || !seen.insert(&item.lits)
        {
            return Err(format!("invalid or duplicate row {}", i + 1));
        }
        let literals = item.lits.iter().map(|&l| format_lit(prop_ids, l)).collect();
        let row = render_question(&cfg.dataset_id, size, i + 1, literals, prop_meta)?;
        used_props.extend(item.lits.iter().map(|&l| prop_ids[l as usize >> 1].clone()));
        q_jsonl.push_str(&serde_json::to_string(&row).map_err(|e| e.to_string())?);
        q_jsonl.push('\n');
        q_csv.push_str(&csv_line(&row));
    }

    let props_out: Vec<&PropertyExportMeta> = used_props
        .iter()
        .filter_map(|pid| prop_meta.get(pid))
        .collect();
    let props_json = serde_json::to_string_pretty(&props_out).map_err(|e| e.to_string())? + "\n";

    let readme = format!(
        r#"# {title} ({id} v{ver})

Does a topological space exist with all the listed properties at once?
Each of the {size} questions concerns a space in Lean's `Type 0`. The empty
space is allowed. Assume no separation axioms beyond those implied by
the conditions.

## Using the questions

Read one object per line in `questions.jsonl`. Each entry in `literals`
names one of the {np} properties in `properties.json` by its `id`.
A leading `~` negates the whole property, even when its definition
has several parts. Use the conventions in `definition_prose`.
In `query`, the variable `x` denotes the space itself.

`questions.csv` gives the same identifiers, queries and English statements
in the same order. To specify a reproducible sample, give the version
and a range of `order_rank`, the one-based position in the release.

For Lean 4, use the repository revision below. Start with a `module`
header, import the modules in `lean_imports`, open
`Cardinal Topology Filter Set`, and use `lean_statement` as the target
proposition. The [verification guide](https://github.com/DRMacIver/topology-by-example/blob/{commit}/docs/verification.md)
explains how to check the printed statements against the signed predicates.

A YES answer requires a construction in ZFC with proofs of all the
conditions. A NO answer requires a contradiction in ZFC. An INDEPENDENT
answer requires relative consistency in both directions. Record UNSOLVED
when an attempt yields no such argument. The archive contains no answer key.

For a question `P`, the repository's `verify-answers` checks a Lean proof
of `P` for YES, `¬ P` for NO, or
`Nonempty (TopologyByExample.Forcing.IndependentOfZFC P)` for INDEPENDENT.
The last certificate gives a sentence equivalent to `P` in the ambient
universe of sets and countable transitive models of ZFC in which that
sentence holds and fails. A proof in Lean's type theory is distinct
from a derivation in the formal calculus of ZFC.

## Scope

These are gaps in a particular library and bounded search. Other arguments
may already settle them. Minimality means that the pool has a witness
after any one condition is dropped. Incomparability refers only to the
computed graph of implications and space constructions. Checking the type
of a proposition does not resolve it.

* Repository revision [{commit}](https://github.com/DRMacIver/topology-by-example/tree/{commit})
* Mathlib revision `{mathlib}`
* Shadow overlay used — {shadow}

`manifest.json` records provenance, the BLAKE3 digest of the compiled
pool and SHA-256 checksums for the seven other files.
The [search procedure](https://github.com/DRMacIver/topology-by-example/tree/{commit}/notes/frontier-questions)
describes how to rebuild the pool and repeat the checks.
See `LICENSE` and `CITATION.bib` for reuse. Keep `CANARY.txt`
with the dataset to help detect training contamination.

Gemini (Google) and Codex (OpenAI) contributed to this dataset under the
direction of David R. MacIver.
"#,
        title = cfg.title,
        id = cfg.dataset_id,
        ver = cfg.version,
        np = props_out.len(),
        commit = cfg.git_commit,
        mathlib = cfg.mathlib_rev,
        shadow = if portfolio.zero_shadow { "no" } else { "yes" },
    );

    let license = "Data and prose: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).\n\
                   Verification scripts and code: Apache-2.0 (https://www.apache.org/licenses/LICENSE-2.0).\n\
                   Copyright (c) 2026 David R. MacIver.\n";

    let citation = format!(
        r#"@misc{{tbe-eval-{slug}-v{ver},
  title = {{{{{title}}} (v{ver})}},
  author = {{MacIver, David R. and {{Topology by Example contributors}}}},
  year = {{2026}},
  version = {{{ver}}},
  url = {{https://topologybyexample.com/evaluations/{slug}/}},
  note = {{Repository revision {commit}.}}
}}
"#,
        slug = cfg.slug,
        ver = cfg.version,
        title = cfg.title,
        commit = cfg.git_commit,
    );

    let canary = canary_for_slug(&cfg.slug);
    let files: Vec<(&str, Vec<u8>)> = vec![
        ("CANARY.txt", canary.into_bytes()),
        ("CITATION.bib", citation.into_bytes()),
        ("LICENSE", license.as_bytes().to_vec()),
        ("README.md", readme.into_bytes()),
        ("properties.json", props_json.into_bytes()),
        ("questions.csv", q_csv.into_bytes()),
        ("questions.jsonl", q_jsonl.into_bytes()),
    ];

    fs::create_dir_all(out_dir).map_err(|e| e.to_string())?;
    let mut files_sha256 = BTreeMap::new();
    for (name, bytes) in &files {
        fs::write(out_dir.join(name), bytes).map_err(|e| e.to_string())?;
        files_sha256.insert((*name).to_string(), sha256_hex(bytes));
    }

    let manifest = ReleaseManifest {
        dataset_id: cfg.dataset_id.clone(),
        slug: cfg.slug.clone(),
        version: cfg.version.clone(),
        title: cfg.title.clone(),
        question_count: portfolio.items.len(),
        property_count: props_out.len(),
        git_commit: cfg.git_commit.clone(),
        mathlib_rev: cfg.mathlib_rev.clone(),
        kb_fingerprint: portfolio.kb_fingerprint.clone(),
        pool_blake3: portfolio.pool_digest.clone(),
        zero_shadow: portfolio.zero_shadow,
        files_sha256,
    };
    let man_json = serde_json::to_string_pretty(&manifest).map_err(|e| e.to_string())? + "\n";
    fs::write(out_dir.join("manifest.json"), man_json).map_err(|e| e.to_string())?;
    Ok(manifest)
}

/// Verify an exported bundle directory: check manifest checksums, uniqueness, and zero-shadow flag.
pub fn verify_bundle(dir: &Path, require_zero_shadow: bool) -> Result<ReleaseManifest, String> {
    read_bundle(dir, require_zero_shadow).map(|(manifest, _)| manifest)
}

fn read_bundle(
    dir: &Path,
    require_zero_shadow: bool,
) -> Result<(ReleaseManifest, Vec<QuestionRow>), String> {
    let expected: BTreeSet<_> = PAYLOAD.into_iter().chain(["manifest.json"]).collect();
    let mut names = BTreeSet::new();
    for entry in fs::read_dir(dir).map_err(|e| e.to_string())? {
        let entry = entry.map_err(|e| e.to_string())?;
        if !entry.file_type().map_err(|e| e.to_string())?.is_file() {
            return Err("bundle must contain only regular files".into());
        }
        names.insert(
            entry
                .file_name()
                .into_string()
                .map_err(|_| "invalid file name")?,
        );
    }
    if !names.iter().map(String::as_str).eq(expected) {
        return Err("expected exactly the eight release files".into());
    }
    let man_text = fs::read_to_string(dir.join("manifest.json"))
        .map_err(|e| format!("missing manifest.json: {e}"))?;
    let man: ReleaseManifest =
        serde_json::from_str(&man_text).map_err(|e| format!("invalid manifest.json: {e}"))?;
    if require_zero_shadow && !man.zero_shadow {
        return Err("manifest.zero_shadow is false".to_string());
    }
    if !man.files_sha256.keys().map(String::as_str).eq(PAYLOAD)
        || !full_revision(&man.git_commit)
        || !full_revision(&man.mathlib_rev)
        || man.pool_blake3.len() != 64
        || !man.pool_blake3.bytes().all(|b| b.is_ascii_hexdigit())
    {
        return Err("invalid manifest file list or source revisions".into());
    }
    for (name, expected) in &man.files_sha256 {
        let bytes = fs::read(dir.join(name)).map_err(|e| format!("missing {name}: {e}"))?;
        if sha256_hex(&bytes) != *expected {
            return Err(format!("checksum mismatch for {name}"));
        }
    }
    let read = |name: &str| fs::read_to_string(dir.join(name)).map_err(|e| e.to_string());
    if read("CANARY.txt")? != canary_for_slug(&man.slug) {
        return Err("canary does not match dataset".into());
    }
    let meta: Vec<PropertyExportMeta> = serde_json::from_str(&read("properties.json")?)
        .map_err(|e| format!("invalid properties: {e}"))?;
    if meta.len() != man.property_count {
        return Err("property count mismatch".into());
    }
    let props: BTreeMap<_, _> = meta.into_iter().map(|p| (p.id.clone(), p)).collect();
    let mut used = BTreeSet::new();
    let mut queries = BTreeSet::new();
    let mut csv = String::from(CSV_HEADER);
    let mut rows = Vec::new();
    for (i, line) in read("questions.jsonl")?.lines().enumerate() {
        let row: QuestionRow = serde_json::from_str(line).map_err(|e| format!("bad JSONL: {e}"))?;
        let expected = render_question(
            &man.dataset_id,
            man.question_count,
            i + 1,
            row.literals.clone(),
            &props,
        )?;
        let mut key = row.literals.clone();
        key.sort_unstable();
        if row != expected || !queries.insert(key) {
            return Err(format!("invalid or duplicate question at row {}", i + 1));
        }
        used.extend(
            row.literals
                .iter()
                .map(|lit| lit.trim_start_matches('~').to_string()),
        );
        csv.push_str(&csv_line(&row));
        rows.push(row);
    }
    if queries.is_empty() || queries.len() != man.question_count || read("questions.csv")? != csv {
        return Err("question count or CSV mismatch".into());
    }
    if props.len() != man.property_count || used.len() != props.len() {
        return Err("property count mismatch".into());
    }
    Ok((man, rows))
}

/// Public inputs suffice to reconstruct the stratified draw. Scores and
/// training labels are deliberately absent from the eight release files.
#[derive(Serialize)]
pub struct ScoredQuestion {
    order_rank: usize,
    lits: Vec<u16>,
    p_strict_unsolved: f64,
}

/// Check minimality, holdout disjointness and same-space implications. Paths
/// through other candidates still require the original full reserve graph.
pub fn score_release(
    dir: &Path,
    pool: &BuiltPool,
    scorer: &CompiledScorer,
    holdout: &Holdout,
) -> Result<Vec<ScoredQuestion>, String> {
    let (man, rows) = read_bundle(dir, true)?;
    if !pool.zero_shadow
        || man.kb_fingerprint != pool.kb_fingerprint
        || man.pool_blake3 != pool.digest()
    {
        return Err("release and pool do not match".into());
    }
    let n = pool.prop_ids.len();
    let codes: BTreeMap<_, _> = (0..2 * n)
        .map(|l| (format_lit(&pool.prop_ids, l as u16), l as u16))
        .collect();
    let cols = ProfileColumns::from_bitsets(2 * n, pool.profiles.iter().map(|p| &p.bits));
    let checked: Vec<_> = rows
        .par_iter()
        .map_init(
            || solver_from_clauses(n, &pool.zfc_clauses),
            |sat, row| {
                let lits: Vec<_> = row
                    .literals
                    .iter()
                    .map(|p| {
                        codes
                            .get(p)
                            .copied()
                            .ok_or_else(|| format!("unknown literal {p}"))
                    })
                    .collect::<Result<_, _>>()?;
                let closure = checked_gap_closure(pool, &cols, sat, &lits)
                    .ok_or_else(|| format!("failed minimal gap check for {}", row.id))?;
                let p_strict_unsolved = scorer.p_unsolved(&lits, &closure);
                Ok((
                    ScoredQuestion {
                        order_rank: row.order_rank,
                        lits,
                        p_strict_unsolved,
                    },
                    closure,
                ))
            },
        )
        .collect::<Result<_, String>>()?;
    let mask = holdout.mask(pool, checked.iter().map(|(q, c)| (q.lits.as_slice(), c)))?;
    if let Some(i) = mask.iter().position(|&excluded| excluded) {
        return Err(format!("holdout overlap at {}", rows[i].id));
    }
    let closures = ProfileColumns::from_bitsets(2 * n, checked.iter().map(|(_, c)| c));
    for (i, (item, _)) in checked.iter().enumerate() {
        if closures.matching_indices(&item.lits) != [i as u32] {
            return Err(format!("same-space implication to {}", rows[i].id));
        }
    }
    Ok(checked.into_iter().map(|(row, _)| row).collect())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sha256_matches_standard_vector() {
        assert_eq!(
            sha256_hex(b"abc"),
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
        );
        assert_eq!(
            sha256_hex(b""),
            "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        );
    }

    #[test]
    fn canary_uses_slug() {
        assert_eq!(
            canary_for_slug("frontier-questions"),
            "tbe-eval-frontier-questions-canary:7a9f3e21-4c8b-4d1a-9e6f-2b5c8d0a1f3e\n"
        );
    }
}
