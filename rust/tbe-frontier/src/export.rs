//! Clean published evaluation dataset exporter & verifier.
//!
//! Outputs ONLY the minimal standalone evaluation bundle (no internal diagnostics,
//! certificates, or audit spoilers inside the tarball):
//!   README.md, LICENSE, CITATION.bib, CANARY.txt, manifest.json,
//!   properties.json, questions.jsonl, questions.csv

use crate::screen::{format_lit, format_query};
use crate::select::SelectedPortfolio;
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet};
use std::fs;
use std::path::Path;

pub const CANARY_UUID: &str = "7a9f3e21-4c8b-4d1a-9e6f-2b5c8d0a1f3e";

pub fn canary_for_slug(slug: &str) -> String {
    format!("tbe-eval-{slug}-canary:{CANARY_UUID}\n")
}

#[derive(Debug, Clone, Serialize, Deserialize)]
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
    #[serde(default)]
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

#[derive(Debug, Clone, Serialize, Deserialize)]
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

fn sha256_bytes(bytes: &[u8]) -> String {
    // Use blake3? No, manifest field is named files_sha256, so compute SHA-256 cleanly in pure Rust!
    // Actually we want zero extra deps, so use a clean tiny pure-Rust SHA-256 implementation right here.
    sha256_hex(bytes)
}

/// Pure-Rust FIPS 180-4 SHA-256 (zero external dependencies).
pub fn sha256_hex(data: &[u8]) -> String {
    const K: [u32; 64] = [
        0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
        0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
        0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
        0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
        0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
        0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
        0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
        0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
    ];
    let mut h: [u32; 8] = [
        0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a,
        0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
    ];
    let bit_len = (data.len() as u64) * 8;
    let mut msg = data.to_vec();
    msg.push(0x80);
    while (msg.len() % 64) != 56 {
        msg.push(0);
    }
    msg.extend_from_slice(&bit_len.to_be_bytes());
    for chunk in msg.chunks_exact(64) {
        let mut w = [0u32; 64];
        for i in 0..16 {
            w[i] = u32::from_be_bytes([chunk[4 * i], chunk[4 * i + 1], chunk[4 * i + 2], chunk[4 * i + 3]]);
        }
        for i in 16..64 {
            let s0 = w[i - 15].rotate_right(7) ^ w[i - 15].rotate_right(18) ^ (w[i - 15] >> 3);
            let s1 = w[i - 2].rotate_right(17) ^ w[i - 2].rotate_right(19) ^ (w[i - 2] >> 10);
            w[i] = w[i - 16].wrapping_add(s0).wrapping_add(w[i - 7]).wrapping_add(s1);
        }
        let [mut a, mut b, mut c, mut d, mut e, mut f, mut g, mut hh] = h;
        for i in 0..64 {
            let s1 = e.rotate_right(6) ^ e.rotate_right(11) ^ e.rotate_right(25);
            let ch = (e & f) ^ ((!e) & g);
            let t1 = hh.wrapping_add(s1).wrapping_add(ch).wrapping_add(K[i]).wrapping_add(w[i]);
            let s0 = a.rotate_right(2) ^ a.rotate_right(13) ^ a.rotate_right(22);
            let maj = (a & b) ^ (a & c) ^ (b & c);
            let t2 = s0.wrapping_add(maj);
            hh = g; g = f; f = e; e = d.wrapping_add(t1);
            d = c; c = b; b = a; a = t1.wrapping_add(t2);
        }
        h[0] = h[0].wrapping_add(a); h[1] = h[1].wrapping_add(b);
        h[2] = h[2].wrapping_add(c); h[3] = h[3].wrapping_add(d);
        h[4] = h[4].wrapping_add(e); h[5] = h[5].wrapping_add(f);
        h[6] = h[6].wrapping_add(g); h[7] = h[7].wrapping_add(hh);
    }
    let mut out = String::with_capacity(64);
    for word in h {
        use std::fmt::Write;
        let _ = write!(&mut out, "{word:08x}");
    }
    out
}

/// Export the clean published bundle to `out_dir`.
pub fn export_bundle(
    portfolio: &SelectedPortfolio,
    prop_ids: &[String],
    prop_meta: &BTreeMap<String, PropertyExportMeta>,
    cfg: &ExportConfig,
    out_dir: &Path,
) -> Result<ReleaseManifest, String> {
    if cfg.require_zero_shadow && !portfolio.zero_shadow {
        return Err("Refusing strict export: portfolio was built with a shadow overlay!".to_string());
    }
    if out_dir.exists() {
        fs::remove_dir_all(out_dir).map_err(|e| e.to_string())?;
    }
    fs::create_dir_all(out_dir).map_err(|e| e.to_string())?;

    let mut used_props = BTreeSet::new();
    let mut q_jsonl = String::new();
    let mut q_csv = String::from("id,order_rank,query,statement_prose\n");

    let width = if portfolio.items.len() >= 10_000 { 5 } else { 4 };
    for item in &portfolio.items {
        let mut lits = Vec::with_capacity(3);
        let mut phrases = Vec::with_capacity(3);
        let mut lean_terms = Vec::with_capacity(3);
        let mut imports = BTreeSet::new();
        for &lc in &item.lits {
            let pid = &prop_ids[(lc >> 1) as usize];
            let pos = (lc & 1) == 0;
            used_props.insert(pid.clone());
            lits.push(format_lit(prop_ids, lc));
            if let Some(pm) = prop_meta.get(pid) {
                let ph = if pos { &pm.phrase_pos } else { &pm.phrase_neg };
                phrases.push(if ph.is_empty() {
                    if pos { format!("is {pid}") } else { format!("is not {pid}") }
                } else {
                    ph.clone()
                });
                let lt = if pos { &pm.lean_pos } else { &pm.lean_neg };
                lean_terms.push(if lt.is_empty() {
                    format!("TODO_{pid}")
                } else {
                    lt.clone()
                });
                for m in &pm.lean_modules {
                    imports.insert(m.clone());
                }
            } else {
                phrases.push(if pos { format!("is {pid}") } else { format!("is not {pid}") });
                lean_terms.push(format!("TODO_{pid}"));
            }
        }
        let qid = format!("{}-{:0width$}", cfg.dataset_id, item.order_rank, width = width);
        let query = format_query(prop_ids, &item.lits);
        let prose = format!("Does there exist a topological space that {}?", join_and(&phrases));
        let lean_stmt = format!(
            "∃ (X : Type) (_ : TopologicalSpace X), {}",
            lean_terms.join(" ∧ ")
        );
        let row = QuestionRow {
            id: qid.clone(),
            order_rank: item.order_rank,
            literals: lits,
            query: query.clone(),
            statement_prose: prose.clone(),
            lean_statement: lean_stmt,
            lean_imports: imports.into_iter().collect(),
            topics: Vec::new(),
        };
        q_jsonl.push_str(&serde_json::to_string(&row).map_err(|e| e.to_string())?);
        q_jsonl.push('\n');
        q_csv.push_str(&format!(
            "{},{},{},{}\n",
            csv_escape(&qid),
            item.order_rank,
            csv_escape(&query),
            csv_escape(&prose)
        ));
    }

    let props_out: Vec<&PropertyExportMeta> = used_props
        .iter()
        .filter_map(|pid| prop_meta.get(pid))
        .collect();
    let props_json = serde_json::to_string_pretty(&props_out).map_err(|e| e.to_string())? + "\n";

    let readme = format!(
        "# {title} ({id} v{ver})\n\n\
         A curated, zero-shadow evaluation set of {n} minimal unresolved property-combination\n\
         existence questions from *Topology by Example*, pinned to commit `{commit}`.\n\n\
         ## Files\n\n\
         - `questions.jsonl`: {n} questions with exact prose, query, and Lean 4 statements.\n\
         - `questions.csv`: compact tabular view (`id`, `order_rank`, `query`, `statement_prose`).\n\
         - `properties.json`: self-contained glossary of all {np} referenced properties.\n\
         - `manifest.json`: provenance metadata and SHA-256 checksums for every file.\n\
         - `CITATION.bib`, `LICENSE`, `CANARY.txt`: citation, licence, and benchmark canary.\n\n\
         ## Evaluation Semantics\n\n\
         Each question asks whether there exists a topological space (in `Type 0` with\n\
         a `TopologicalSpace` instance) satisfying all listed signed properties simultaneously.\n\
         A complete resolution is one of:\n\n\
         1. **YES** — a ZFC construction of a witnessing space.\n\
         2. **NO** — a ZFC proof that no such space exists.\n\
         3. **INDEPENDENT** — a proof of ZFC independence (consistent both ways).\n\n\
         Rows are ordered deterministically by `order_rank` so prefixes (100, 500, 1,000, ...)\n\
         provide standardized nested subsets.\n",
        title = cfg.title,
        id = cfg.dataset_id,
        ver = cfg.version,
        n = portfolio.items.len(),
        np = props_out.len(),
        commit = cfg.git_commit,
    );

    let license = "Data and prose: CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).\n\
                   Verification scripts and code: Apache-2.0 (https://www.apache.org/licenses/LICENSE-2.0).\n\
                   Copyright (c) 2026 David R. MacIver.\n";

    let citation = format!(
        "@misc{{{id}-v{ver},\n  title = {{{title} (v{ver})}},\n  author = {{MacIver, David R. and {{Topology by Example}}}},\n  year = {{2026}},\n  note = {{Pinned to commit {commit}; generated with zero shadow theory.}}\n}}\n",
        id = cfg.dataset_id,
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

    let mut files_sha256 = BTreeMap::new();
    for (name, bytes) in &files {
        fs::write(out_dir.join(name), bytes).map_err(|e| e.to_string())?;
        files_sha256.insert((*name).to_string(), sha256_bytes(bytes));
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
        zero_shadow: portfolio.zero_shadow,
        files_sha256,
    };
    let man_json = serde_json::to_string_pretty(&manifest).map_err(|e| e.to_string())? + "\n";
    fs::write(out_dir.join("manifest.json"), man_json).map_err(|e| e.to_string())?;
    Ok(manifest)
}

/// Verify an exported bundle directory: check manifest checksums, uniqueness, and zero-shadow flag.
pub fn verify_bundle(dir: &Path, require_zero_shadow: bool) -> Result<ReleaseManifest, String> {
    let man_text = fs::read_to_string(dir.join("manifest.json"))
        .map_err(|e| format!("missing manifest.json: {e}"))?;
    let man: ReleaseManifest =
        serde_json::from_str(&man_text).map_err(|e| format!("invalid manifest.json: {e}"))?;
    if require_zero_shadow && !man.zero_shadow {
        return Err("manifest.zero_shadow is false".to_string());
    }
    for (name, expected) in &man.files_sha256 {
        let bytes = fs::read(dir.join(name)).map_err(|e| format!("missing {name}: {e}"))?;
        let got = sha256_hex(&bytes);
        if &got != expected {
            return Err(format!("checksum mismatch for {name}: got {got}, expected {expected}"));
        }
    }
    // Check questions.jsonl rows and uniqueness.
    let qtext = fs::read_to_string(dir.join("questions.jsonl")).map_err(|e| e.to_string())?;
    let mut seen_ids = BTreeSet::new();
    let mut seen_q = BTreeSet::new();
    let mut count = 0usize;
    for line in qtext.lines() {
        if line.trim().is_empty() {
            continue;
        }
        let row: QuestionRow = serde_json::from_str(line).map_err(|e| format!("bad JSONL: {e}"))?;
        if !seen_ids.insert(row.id.clone()) {
            return Err(format!("duplicate id {}", row.id));
        }
        if !seen_q.insert(row.query.clone()) {
            return Err(format!("duplicate query {}", row.query));
        }
        if row.order_rank != count + 1 {
            return Err(format!("non-contiguous order_rank {} at row {}", row.order_rank, count + 1));
        }
        count += 1;
    }
    if count != man.question_count {
        return Err(format!("question_count mismatch: {count} vs {}", man.question_count));
    }
    Ok(man)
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
