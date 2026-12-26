//! Blinded audit sampling, Wilson confidence intervals, and arm-comparison reporting.

use crate::screen::format_query;
use crate::select::{shuffle_indices, SelectedPortfolio};
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, HashMap};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct BlindItem {
    pub blind_id: usize,
    pub query: String,
    pub lits: Vec<u16>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct BlindKeyEntry {
    pub blind_id: usize,
    pub arms: Vec<String>,
    pub reserve_index: usize,
    pub max_compat_cov: i16,
    pub compat_named_1miss: u32,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AuditDraw {
    pub blind_items: Vec<BlindItem>,
    pub key: Vec<BlindKeyEntry>,
}

/// Draw a blinded union sample across one or more named portfolios (masking arm labels & diagnostics).
pub fn draw_blind_sample(
    prop_ids: &[String],
    portfolios: &[(String, &SelectedPortfolio)],
    per_arm: usize,
    seed: u64,
) -> AuditDraw {
    let mut by_q: HashMap<String, (Vec<String>, usize, Vec<u16>, i16, u32)> = HashMap::new();
    for (arm_idx, (arm_name, pf)) in portfolios.iter().enumerate() {
        let mut idxs: Vec<usize> = (0..pf.items.len()).collect();
        shuffle_indices(&mut idxs, seed.wrapping_add((arm_idx as u64) * 7919));
        for &pos in idxs.iter().take(per_arm) {
            let it = &pf.items[pos];
            let q = format_query(prop_ids, &it.lits);
            let entry = by_q
                .entry(q)
                .or_insert_with(|| (Vec::new(), it.reserve_index, it.lits.clone(), it.max_compat_cov, it.compat_named_1miss));
            if !entry.0.contains(arm_name) {
                entry.0.push(arm_name.clone());
            }
        }
    }
    let mut entries: Vec<(String, Vec<String>, usize, Vec<u16>, i16, u32)> = by_q
        .into_iter()
        .map(|(q, (arms, ri, lits, mc, m1))| (q, arms, ri, lits, mc, m1))
        .collect();
    entries.sort_by(|a, b| a.0.cmp(&b.0));
    let mut order: Vec<usize> = (0..entries.len()).collect();
    shuffle_indices(&mut order, seed ^ 0xabcdef012345);

    let mut blind_items = Vec::with_capacity(entries.len());
    let mut key = Vec::with_capacity(entries.len());
    for (bid, &ei) in order.iter().enumerate() {
        let (ref q, ref arms, ri, ref lits, mc, m1) = entries[ei];
        blind_items.push(BlindItem {
            blind_id: bid + 1,
            query: q.clone(),
            lits: lits.clone(),
        });
        key.push(BlindKeyEntry {
            blind_id: bid + 1,
            arms: arms.clone(),
            reserve_index: ri,
            max_compat_cov: mc,
            compat_named_1miss: m1,
        });
    }
    AuditDraw { blind_items, key }
}

/// 95% Wilson score interval in percentages `[lo, hi]`.
pub fn wilson_95(k: usize, n: usize) -> (f64, f64) {
    if n == 0 {
        return (0.0, 0.0);
    }
    let z = 1.959_963_984_540_054;
    let z2 = z * z;
    let nf = n as f64;
    let p = k as f64 / nf;
    let denom = 1.0 + z2 / nf;
    let center = (p + z2 / (2.0 * nf)) / denom;
    let half = z * ((p * (1.0 - p) + z2 / (4.0 * nf)) / nf).sqrt() / denom;
    ((center - half).max(0.0) * 100.0, (center + half).min(1.0) * 100.0)
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AuditRating {
    pub blind_id: usize,
    /// e.g. `"existing-1fact"`, `"T"`, `"A"`, `"hard-open"`, `"refuted"`, `"literature"`, `"-"`
    pub rating: String,
    #[serde(default)]
    pub reason: String,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ArmAuditSummary {
    pub arm: String,
    pub total: usize,
    pub counts: BTreeMap<String, usize>,
    pub trivial_or_existing: usize,
    pub trivial_wilson_95: (f64, f64),
    pub accessible: usize,
    pub unresolved: usize,
    pub by_1miss_zero: BTreeMap<String, usize>,
    pub by_1miss_nonzero: BTreeMap<String, usize>,
}

pub fn summarize_audit(key: &[BlindKeyEntry], ratings: &[AuditRating]) -> Vec<ArmAuditSummary> {
    let rmap: HashMap<usize, &str> = ratings.iter().map(|r| (r.blind_id, r.rating.as_str())).collect();
    let mut arms_set: BTreeMap<String, Vec<&BlindKeyEntry>> = BTreeMap::new();
    for ke in key {
        for arm in &ke.arms {
            arms_set.entry(arm.clone()).or_default().push(ke);
        }
    }
    let mut out = Vec::new();
    for (arm, items) in arms_set {
        let mut counts = BTreeMap::new();
        let mut by0 = BTreeMap::new();
        let mut by1 = BTreeMap::new();
        let mut total = 0usize;
        let mut triv = 0usize;
        let mut acc = 0usize;
        let mut unres = 0usize;
        for ke in items {
            let Some(&label) = rmap.get(&ke.blind_id) else {
                continue;
            };
            total += 1;
            *counts.entry(label.to_string()).or_insert(0) += 1;
            if ke.compat_named_1miss == 0 {
                *by0.entry(label.to_string()).or_insert(0) += 1;
            } else {
                *by1.entry(label.to_string()).or_insert(0) += 1;
            }
            match label {
                "T" | "existing-1fact" | "refuted-trivial" => triv += 1,
                "A" => acc += 1,
                "-" | "hard-open" => unres += 1,
                _ => {}
            }
        }
        out.push(ArmAuditSummary {
            arm,
            total,
            counts,
            trivial_or_existing: triv,
            trivial_wilson_95: wilson_95(triv, total),
            accessible: acc,
            unresolved: unres,
            by_1miss_zero: by0,
            by_1miss_nonzero: by1,
        });
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn wilson_bounds_are_sane() {
        let (lo, hi) = wilson_95(8, 100);
        assert!(lo > 3.5 && lo < 4.5, "lo={lo}");
        assert!(hi > 14.5 && hi < 15.6, "hi={hi}");
        assert_eq!(wilson_95(0, 0), (0.0, 0.0));
    }
}
