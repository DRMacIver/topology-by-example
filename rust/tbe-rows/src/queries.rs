//! High-speed bitset query kernels over a `StudyTable` and active `BitSet` row mask.

use std::collections::{BTreeMap, HashMap, HashSet};

use serde::{Deserialize, Serialize};

use crate::bitset::BitSet;
use crate::table::{RowStatus, StudyTable};

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
pub struct StatusCounts {
    pub total: usize,
    pub zfc_witness: usize,
    pub independent: usize,
    pub cond_witness_only: usize,
    pub cond_refuted_only: usize,
    pub unresolved: usize,
    pub pending: usize,
    pub open_problem: usize,
}

impl StatusCounts {
    pub fn from_mask(table: &StudyTable, mask: &BitSet) -> Self {
        let zfc_witness = mask.and_count(&table.status_bits[RowStatus::ZfcWitness.as_index()]);
        let independent = mask.and_count(&table.status_bits[RowStatus::Independent.as_index()]);
        let cond_witness_only =
            mask.and_count(&table.status_bits[RowStatus::CondWitnessOnly.as_index()]);
        let cond_refuted_only =
            mask.and_count(&table.status_bits[RowStatus::CondRefutedOnly.as_index()]);
        let unresolved = mask.and_count(&table.status_bits[RowStatus::Unresolved.as_index()]);
        let pending = mask.and_count(&table.status_bits[RowStatus::Pending.as_index()]);
        let open_problem = mask.and_count(&table.open_problem_bits);
        Self {
            total: zfc_witness
                + independent
                + cond_witness_only
                + cond_refuted_only
                + unresolved
                + pending,
            zfc_witness,
            independent,
            cond_witness_only,
            cond_refuted_only,
            unresolved,
            pending,
            open_problem,
        }
    }
}

#[inline]
fn binary_entropy(count: usize, total: usize) -> f64 {
    if total == 0 || count == 0 || count == total {
        return 0.0;
    }
    let p = count as f64 / total as f64;
    let q = 1.0 - p;
    -(p * p.log2() + q * q.log2())
}

#[inline]
fn multiset_entropy(counts: &[usize], total: usize) -> f64 {
    if total == 0 {
        return 0.0;
    }
    let tf = total as f64;
    let mut h = 0.0;
    for &c in counts {
        if c > 0 {
            let p = c as f64 / tf;
            h -= p * p.log2();
        }
    }
    h
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct MarginalRow {
    pub property: String,
    pub index: usize,
    pub true_count: usize,
    pub false_count: usize,
    pub total: usize,
    pub true_frac: f64,
    pub false_frac: f64,
    pub entropy: f64,
    pub forced: Option<bool>,
    pub ref_true_count: usize,
    pub ref_total: usize,
    pub ref_true_frac: f64,
}

pub fn marginals(
    table: &StudyTable,
    mask: &BitSet,
    ref_mask: Option<&BitSet>,
    sort: &str,
) -> Result<Vec<MarginalRow>, String> {
    let total = mask.count();
    let default_ref;
    let rmask = match ref_mask {
        Some(m) => m,
        None => {
            default_ref = &table.status_bits[RowStatus::ZfcWitness.as_index()];
            default_ref
        }
    };
    let ref_total = rmask.count();

    let mut out = Vec::with_capacity(table.num_props());
    for i in 0..table.num_props() {
        let tc = mask.and_count(&table.pos[i]);
        let fc = total - tc;
        let tf = if total > 0 { tc as f64 / total as f64 } else { 0.0 };
        let ff = if total > 0 { fc as f64 / total as f64 } else { 0.0 };
        let forced = if total == 0 {
            None
        } else if fc == 0 {
            Some(true)
        } else if tc == 0 {
            Some(false)
        } else {
            None
        };
        let rtc = rmask.and_count(&table.pos[i]);
        let rtf = if ref_total > 0 {
            rtc as f64 / ref_total as f64
        } else {
            0.0
        };
        out.push(MarginalRow {
            property: table.properties[i].clone(),
            index: i,
            true_count: tc,
            false_count: fc,
            total,
            true_frac: tf,
            false_frac: ff,
            entropy: binary_entropy(tc, total),
            forced,
            ref_true_count: rtc,
            ref_total,
            ref_true_frac: rtf,
        });
    }

    match sort {
        "index" | "order" => {}
        "true_frac" | "frac" => {
            out.sort_by(|a, b| {
                b.true_frac
                    .total_cmp(&a.true_frac)
                    .then_with(|| a.index.cmp(&b.index))
            });
        }
        "true_frac_asc" | "false_frac" => {
            out.sort_by(|a, b| {
                a.true_frac
                    .total_cmp(&b.true_frac)
                    .then_with(|| a.index.cmp(&b.index))
            });
        }
        "entropy" | "balance" => {
            out.sort_by(|a, b| {
                b.entropy
                    .total_cmp(&a.entropy)
                    .then_with(|| a.index.cmp(&b.index))
            });
        }
        "imbalance" | "skew" => {
            out.sort_by(|a, b| {
                a.entropy
                    .total_cmp(&b.entropy)
                    .then_with(|| a.index.cmp(&b.index))
            });
        }
        "diff" | "contrast" => {
            out.sort_by(|a, b| {
                let da = (a.true_frac - a.ref_true_frac).abs();
                let db = (b.true_frac - b.ref_true_frac).abs();
                db.total_cmp(&da).then_with(|| a.index.cmp(&b.index))
            });
        }
        _ => {
            return Err(format!(
                "unknown marginals sort {sort:?}; expected index, true_frac, true_frac_asc, \
                 entropy, imbalance, or diff"
            ));
        }
    }

    Ok(out)
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PairRow {
    pub prop_a: String,
    pub prop_b: String,
    pub idx_a: usize,
    pub idx_b: usize,
    pub total: usize,
    pub tt: usize,
    pub tf: usize,
    pub ft: usize,
    pub ff: usize,
    pub tt_frac: f64,
    pub tf_frac: f64,
    pub ft_frac: f64,
    pub ff_frac: f64,
    pub ref_tt: usize,
    pub ref_tf: usize,
    pub ref_ft: usize,
    pub ref_ff: usize,
    pub entropy: f64,
    pub mutual_info: f64,
    pub zero_cells: u8,
    /// Largest target cell count whose corresponding reference (witness) cell count is 0.
    pub max_missing_witness_count: usize,
    /// Which `(va, vb)` cell achieves `max_missing_witness_count` (None if 0).
    pub max_missing_witness_cell: Option<(bool, bool)>,
    /// Smallest strictly positive target cell count among (TT, TF, FT, FF) (0 if empty).
    pub min_nonzero_count: usize,
    /// Which `(va, vb)` cell achieves `min_nonzero_count` (None if 0).
    pub min_nonzero_cell: Option<(bool, bool)>,
    /// Ratio `min_nonzero_count / min(marginal_a, marginal_b)` for that rare cell (1.0 if inherited).
    pub min_nonzero_ratio: f64,
}

#[allow(clippy::too_many_arguments)]
pub fn pairs(
    table: &StudyTable,
    mask: &BitSet,
    ref_mask: Option<&BitSet>,
    prop_indices: Option<&[usize]>,
    with_indices: Option<&[usize]>,
    sort: &str,
    only_missing_witness: bool,
    max_cell_count: Option<usize>,
    top: Option<usize>,
) -> Result<(Vec<PairRow>, usize), String> {
    let total = mask.count();
    let default_ref;
    let rmask = match ref_mask {
        Some(m) => m,
        None => {
            // Default reference for theorem-impact screening: any witnessed row (ZFC, independent, or conditional).
            default_ref = table.status_preset("witnessed").unwrap();
            &default_ref
        }
    };
    let ref_total = rmask.count();

    let indices: Vec<usize> = match prop_indices {
        Some(s) => s.to_vec(),
        None => (0..table.num_props()).collect(),
    };
    let with_set: Option<HashSet<usize>> = with_indices.map(|s| s.iter().copied().collect());

    // Precompute single-property counts once: O(n) popcounts.
    let mut c_target = vec![0usize; table.num_props()];
    let mut c_ref = vec![0usize; table.num_props()];
    let mut h_target = vec![0.0f64; table.num_props()];
    for &i in &indices {
        c_target[i] = mask.and_count(&table.pos[i]);
        c_ref[i] = rmask.and_count(&table.pos[i]);
        h_target[i] = binary_entropy(c_target[i], total);
    }

    let mut out = Vec::with_capacity(indices.len() * indices.len().saturating_sub(1) / 2);
    let tf_denom = if total > 0 { total as f64 } else { 1.0 };

    for pos_a in 0..indices.len() {
        let i = indices[pos_a];
        let ci = c_target[i];
        let rci = c_ref[i];
        let hi = h_target[i];
        for &j in &indices[(pos_a + 1)..] {
            if let Some(ref ws) = with_set {
                if !ws.contains(&i) && !ws.contains(&j) {
                    continue;
                }
            }
            let cj = c_target[j];
            let rcj = c_ref[j];

            // ONE zero-allocation 3-way intersection popcount yields all 4 cells!
            let tt = mask.and3_count(&table.pos[i], &table.pos[j]);
            let tf = ci - tt;
            let ft = cj - tt;
            let ff = (total - ci) - ft;

            let rtt = rmask.and3_count(&table.pos[i], &table.pos[j]);
            let rtf = rci - rtt;
            let rft = rcj - rtt;
            let rff = (ref_total - rci) - rft;

            let cells = [
                (true, true, tt, rtt, ci, cj),
                (true, false, tf, rtf, ci, total - cj),
                (false, true, ft, rft, total - ci, cj),
                (false, false, ff, rff, total - ci, total - cj),
            ];
            let mut max_miss = 0usize;
            let mut max_miss_cell = None;
            let mut min_nz = usize::MAX;
            let mut min_nz_cell = None;
            let mut min_nz_ratio = 1.0f64;
            let mut zero_cells = 0u8;
            for (va, vb, cnt, rcnt, ca, cb) in cells {
                if cnt == 0 {
                    zero_cells += 1;
                } else {
                    let mm = ca.min(cb);
                    let ratio = if mm > 0 { cnt as f64 / mm as f64 } else { 1.0 };
                    if cnt < min_nz || (cnt == min_nz && ratio < min_nz_ratio) {
                        min_nz = cnt;
                        min_nz_cell = Some((va, vb));
                        min_nz_ratio = ratio;
                    }
                }
                if rcnt == 0 && cnt > max_miss {
                    max_miss = cnt;
                    max_miss_cell = Some((va, vb));
                }
            }
            if min_nz == usize::MAX {
                min_nz = 0;
                min_nz_ratio = 1.0;
            }

            if only_missing_witness && max_miss == 0 {
                continue;
            }
            if let Some(cap) = max_cell_count {
                if min_nz == 0 || min_nz > cap {
                    continue;
                }
            }

            let h_joint = multiset_entropy(&[tt, tf, ft, ff], total);
            let mi = (hi + h_target[j] - h_joint).max(0.0);

            out.push(PairRow {
                prop_a: table.properties[i].clone(),
                prop_b: table.properties[j].clone(),
                idx_a: i,
                idx_b: j,
                total,
                tt,
                tf,
                ft,
                ff,
                tt_frac: if total > 0 { tt as f64 / tf_denom } else { 0.0 },
                tf_frac: if total > 0 { tf as f64 / tf_denom } else { 0.0 },
                ft_frac: if total > 0 { ft as f64 / tf_denom } else { 0.0 },
                ff_frac: if total > 0 { ff as f64 / tf_denom } else { 0.0 },
                ref_tt: rtt,
                ref_tf: rtf,
                ref_ft: rft,
                ref_ff: rff,
                entropy: h_joint,
                mutual_info: mi,
                zero_cells,
                max_missing_witness_count: max_miss,
                max_missing_witness_cell: max_miss_cell,
                min_nonzero_count: min_nz,
                min_nonzero_cell: min_nz_cell,
                min_nonzero_ratio: min_nz_ratio,
            });
        }
    }

    match sort {
        "index" | "order" => {}
        "impact" | "missing" => {
            out.sort_by(|a, b| {
                b.max_missing_witness_count
                    .cmp(&a.max_missing_witness_count)
                    .then_with(|| b.mutual_info.total_cmp(&a.mutual_info))
                    .then_with(|| (a.idx_a, a.idx_b).cmp(&(b.idx_a, b.idx_b)))
            });
        }
        "mi" | "mutual_info" => {
            out.sort_by(|a, b| {
                b.mutual_info
                    .total_cmp(&a.mutual_info)
                    .then_with(|| (a.idx_a, a.idx_b).cmp(&(b.idx_a, b.idx_b)))
            });
        }
        "entropy" | "balance" => {
            out.sort_by(|a, b| {
                b.entropy
                    .total_cmp(&a.entropy)
                    .then_with(|| (a.idx_a, a.idx_b).cmp(&(b.idx_a, b.idx_b)))
            });
        }
        "imbalance" | "skew" => {
            out.sort_by(|a, b| {
                a.entropy
                    .total_cmp(&b.entropy)
                    .then_with(|| (a.idx_a, a.idx_b).cmp(&(b.idx_a, b.idx_b)))
            });
        }
        "max_cell" => {
            let max_c = |p: &PairRow| p.tt.max(p.tf).max(p.ft).max(p.ff);
            out.sort_by(|a, b| {
                max_c(b)
                    .cmp(&max_c(a))
                    .then_with(|| (a.idx_a, a.idx_b).cmp(&(b.idx_a, b.idx_b)))
            });
        }
        "min_cell" | "almost_clause" => {
            // Put genuinely interacting pairs (min_nonzero_ratio < 1.0, i.e., strictly smaller than
            // both 1-literal marginals) before trivial/inherited pairs, then smallest positive cell.
            out.sort_by(|a, b| {
                let a_triv = a.min_nonzero_count == 0 || a.min_nonzero_ratio >= 0.999_999;
                let b_triv = b.min_nonzero_count == 0 || b.min_nonzero_ratio >= 0.999_999;
                a_triv
                    .cmp(&b_triv)
                    .then_with(|| a.min_nonzero_count.cmp(&b.min_nonzero_count))
                    .then_with(|| a.min_nonzero_ratio.total_cmp(&b.min_nonzero_ratio))
                    .then_with(|| (a.idx_a, a.idx_b).cmp(&(b.idx_a, b.idx_b)))
            });
        }
        _ => {
            return Err(format!(
                "unknown pairs sort {sort:?}; expected index, impact, mi, entropy, imbalance, max_cell, or min_cell"
            ));
        }
    }

    let total_matching = out.len();
    if let Some(limit) = top {
        out.truncate(limit);
    }
    Ok((out, total_matching))
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct GroupRow {
    pub assignment: Vec<bool>,
    pub selected_count: usize,
    pub selected_frac: f64,
    /// Full 5-status breakdown over ALL candidates in the study having this assignment
    /// (or restricted to `scope_mask` if provided).
    pub breakdown: StatusCounts,
}

pub fn group_by(
    table: &StudyTable,
    selected_mask: &BitSet,
    scope_mask: &BitSet,
    prop_indices: &[usize],
) -> Vec<GroupRow> {
    let total_selected = selected_mask.count();
    let mut groups: BTreeMap<Vec<bool>, (usize, [usize; 7])> = BTreeMap::new();

    // Visit every row in `scope_mask | selected_mask` once.
    let union = scope_mask.or(selected_mask);
    for r in union.iter_ones() {
        let key: Vec<bool> = prop_indices.iter().map(|&p| table.row_prop(r, p)).collect();
        let entry = groups.entry(key).or_insert((0, [0; 7]));
        if selected_mask.get(r) {
            entry.0 += 1;
        }
        if scope_mask.get(r) {
            entry.1[table.row_statuses[r].as_index()] += 1;
            if table.open_problem_bits.get(r) {
                entry.1[6] += 1;
            }
        }
    }

    let mut out: Vec<GroupRow> = groups
        .into_iter()
        .map(|(assignment, (sel, st))| {
            let breakdown = StatusCounts {
                total: st[..6].iter().sum(),
                zfc_witness: st[0],
                independent: st[1],
                cond_witness_only: st[2],
                cond_refuted_only: st[3],
                unresolved: st[4],
                pending: st[5],
                open_problem: st[6],
            };
            let selected_frac = if total_selected > 0 {
                sel as f64 / total_selected as f64
            } else {
                0.0
            };
            GroupRow {
                assignment,
                selected_count: sel,
                selected_frac,
                breakdown,
            }
        })
        .collect();

    out.sort_by(|a, b| {
        b.selected_count
            .cmp(&a.selected_count)
            .then_with(|| b.breakdown.total.cmp(&a.breakdown.total))
            .then_with(|| a.assignment.cmp(&b.assignment))
    });
    out
}

pub fn forced_literals(table: &StudyTable, mask: &BitSet) -> Vec<(String, bool)> {
    let total = mask.count();
    if total == 0 {
        return Vec::new();
    }
    let mut out = Vec::new();
    for i in 0..table.num_props() {
        let tc = mask.and_count(&table.pos[i]);
        if tc == total {
            out.push((table.properties[i].clone(), true));
        } else if tc == 0 {
            out.push((table.properties[i].clone(), false));
        }
    }
    out
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct SplitCandidate {
    pub properties: Vec<String>,
    pub branch_counts: Vec<usize>,
    /// Weighted average number of *additional* forced properties gained across non-empty branches.
    pub forced_gain: f64,
    pub entropy: f64,
    pub max_branch: usize,
    pub score: f64,
}

fn count_forced_in(table: &StudyTable, mask: &BitSet) -> usize {
    let total = mask.count();
    if total == 0 {
        return 0;
    }
    let mut forced = 0;
    for i in 0..table.num_props() {
        let tc = mask.and_count(&table.pos[i]);
        if tc == 0 || tc == total {
            forced += 1;
        }
    }
    forced
}

pub fn best_splits(
    table: &StudyTable,
    mask: &BitSet,
    k: usize,
    metric: &str,
    top: usize,
) -> Result<Vec<SplitCandidate>, String> {
    if k != 1 && k != 2 {
        return Err(format!("splits k must be 1 or 2, got {k}"));
    }
    let total = mask.count();
    if total == 0 {
        return Ok(Vec::new());
    }
    let base_forced = count_forced_in(table, mask);
    let need_forced = metric == "forced";

    // Only consider non-constant properties in `mask`.
    let active: Vec<usize> = (0..table.num_props())
        .filter(|&i| {
            let c = mask.and_count(&table.pos[i]);
            c > 0 && c < total
        })
        .collect();

    let mut out = Vec::new();

    if k == 1 {
        for &i in &active {
            let m_t = mask.and(&table.pos[i]);
            let m_f = mask.and(&table.neg[i]);
            let ct = m_t.count();
            let cf = total - ct;
            let ent = binary_entropy(ct, total);
            let max_b = ct.max(cf);
            let forced_gain = if need_forced {
                let ft = count_forced_in(table, &m_t).saturating_sub(base_forced + 1);
                let ff = count_forced_in(table, &m_f).saturating_sub(base_forced + 1);
                (ct * ft + cf * ff) as f64 / total as f64
            } else {
                0.0
            };
            let score = match metric {
                "entropy" => ent,
                "balance" => -(max_b as f64),
                "forced" => forced_gain,
                _ => {
                    return Err(format!(
                        "unknown split metric {metric:?}; expected entropy, balance, or forced"
                    ));
                }
            };
            out.push(SplitCandidate {
                properties: vec![table.properties[i].clone()],
                branch_counts: vec![ct, cf],
                forced_gain,
                entropy: ent,
                max_branch: max_b,
                score,
            });
        }
    } else {
        for pos_a in 0..active.len() {
            let i = active[pos_a];
            let m_ti = mask.and(&table.pos[i]);
            let m_fi = mask.and(&table.neg[i]);
            let cti = m_ti.count();
            let cfi = total - cti;
            for &j in &active[(pos_a + 1)..] {
                let tt = m_ti.and_count(&table.pos[j]);
                let tf = cti - tt;
                let ft = m_fi.and_count(&table.pos[j]);
                let ff = cfi - ft;
                let counts = [tt, tf, ft, ff];
                let ent = multiset_entropy(&counts, total);
                let max_b = tt.max(tf).max(ft).max(ff);
                let forced_gain = if need_forced {
                    let mut weighted = 0usize;
                    let branches = [
                        (tt, &m_ti, &table.pos[j]),
                        (tf, &m_ti, &table.neg[j]),
                        (ft, &m_fi, &table.pos[j]),
                        (ff, &m_fi, &table.neg[j]),
                    ];
                    for (cnt, m_a, b_bs) in branches {
                        if cnt > 0 {
                            let sub = m_a.and(b_bs);
                            let g = count_forced_in(table, &sub).saturating_sub(base_forced + 2);
                            weighted += cnt * g;
                        }
                    }
                    weighted as f64 / total as f64
                } else {
                    0.0
                };
                let score = match metric {
                    "entropy" => ent,
                    "balance" => -(max_b as f64),
                    "forced" => forced_gain,
                    _ => {
                        return Err(format!(
                            "unknown split metric {metric:?}; expected entropy, balance, or forced"
                        ));
                    }
                };
                out.push(SplitCandidate {
                    properties: vec![table.properties[i].clone(), table.properties[j].clone()],
                    branch_counts: vec![tt, tf, ft, ff],
                    forced_gain,
                    entropy: ent,
                    max_branch: max_b,
                    score,
                });
            }
        }
    }

    out.sort_by(|a, b| {
        b.score
            .total_cmp(&a.score)
            .then_with(|| b.entropy.total_cmp(&a.entropy))
            .then_with(|| a.properties.cmp(&b.properties))
    });
    out.truncate(top);
    // Populate forced_gain for returned top entries if it wasn't computed during ranking.
    if !need_forced {
        for cand in &mut out {
            if cand.properties.len() == 1 {
                let i = table.prop_index[&cand.properties[0]];
                let m_t = mask.and(&table.pos[i]);
                let m_f = mask.and(&table.neg[i]);
                let ct = m_t.count();
                let cf = total - ct;
                let ft = if ct > 0 {
                    count_forced_in(table, &m_t).saturating_sub(base_forced + 1)
                } else {
                    0
                };
                let ff = if cf > 0 {
                    count_forced_in(table, &m_f).saturating_sub(base_forced + 1)
                } else {
                    0
                };
                cand.forced_gain = (ct * ft + cf * ff) as f64 / total as f64;
            } else {
                let i = table.prop_index[&cand.properties[0]];
                let j = table.prop_index[&cand.properties[1]];
                let m_ti = mask.and(&table.pos[i]);
                let m_fi = mask.and(&table.neg[i]);
                let mut weighted = 0usize;
                for (m_a, b_bs) in [
                    (&m_ti, &table.pos[j]),
                    (&m_ti, &table.neg[j]),
                    (&m_fi, &table.pos[j]),
                    (&m_fi, &table.neg[j]),
                ] {
                    let sub = m_a.and(b_bs);
                    let cnt = sub.count();
                    if cnt > 0 {
                        let g = count_forced_in(table, &sub).saturating_sub(base_forced + 2);
                        weighted += cnt * g;
                    }
                }
                cand.forced_gain = weighted as f64 / total as f64;
            }
        }
    }
    Ok(out)
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct MinimalGap {
    pub literals: Vec<(String, bool)>,
    pub aliases: Vec<Vec<(String, bool)>>,
    pub target_count: usize,
    pub target_frac: f64,
    pub marginal_count: usize,
    pub cumulative_count: usize,
    pub cumulative_frac: f64,
    pub size: usize,
    /// True if consistent with all ZFC witnesses (zero ZFC witnesses have this combination).
    pub zfc_safe: bool,
    /// True if consistent with all witnesses (ZFC, independent, and conditional).
    pub all_witnesses_safe: bool,
}

#[derive(Debug, Clone)]
struct RawGap {
    lits: Vec<usize>,
    aliases: Vec<Vec<usize>>,
    mask: BitSet,
    target_count: usize,
}

fn find_raw_gaps(
    table: &StudyTable,
    target_mask: &BitSet,
    witness_mask: &BitSet,
    max_size: usize,
    dedup: bool,
) -> Vec<RawGap> {
    let n = table.num_props();
    let lit_bs = |lit: usize| -> &BitSet {
        let p = lit >> 1;
        if lit & 1 == 1 {
            &table.pos[p]
        } else {
            &table.neg[p]
        }
    };

    let mut found_sets: Vec<HashSet<Vec<usize>>> = vec![HashSet::new(); max_size + 1];
    let mut raw: Vec<(Vec<usize>, BitSet, usize)> = Vec::new();
    let mut frontier: Vec<(Vec<usize>, BitSet, BitSet)> =
        vec![(Vec::new(), target_mask.clone(), witness_mask.clone())];

    for sz in 1..=max_size {
        let mut next_frontier = Vec::new();
        for (prefix, t_m, w_m) in &frontier {
            let start_prop = prefix.last().map(|&l| (l >> 1) + 1).unwrap_or(0);
            for p in start_prop..n {
                for val in [false, true] {
                    let lit = (p << 1) | usize::from(val);
                    let lbs = lit_bs(lit);
                    let nt = t_m.and(lbs);
                    let t_cnt = nt.count();
                    if t_cnt == 0 {
                        continue;
                    }
                    let nw = w_m.and(lbs);
                    let mut cand = Vec::with_capacity(sz);
                    cand.extend_from_slice(prefix);
                    cand.push(lit);

                    if nw.is_empty() {
                        let mut minimal = true;
                        if sz > 1 {
                            let mut sub = Vec::with_capacity(sz - 1);
                            'check: for skip in 0..sz {
                                sub.clear();
                                for (k, &x) in cand.iter().enumerate() {
                                    if k != skip {
                                        sub.push(x);
                                    }
                                }
                                if found_sets[sz - 1].contains(&sub) {
                                    minimal = false;
                                    break 'check;
                                }
                                let mut sub_w = witness_mask.clone();
                                for &sl in &sub {
                                    sub_w.and_assign(lit_bs(sl));
                                    if sub_w.is_empty() {
                                        minimal = false;
                                        break 'check;
                                    }
                                }
                            }
                        }
                        if minimal {
                            found_sets[sz].insert(cand.clone());
                            raw.push((cand, nt, t_cnt));
                        }
                    } else if sz < max_size {
                        next_frontier.push((cand, nt, nw));
                    }
                }
            }
        }
        frontier = next_frontier;
        if frontier.is_empty() {
            break;
        }
    }

    if !dedup {
        return raw
            .into_iter()
            .map(|(lits, mask, target_count)| RawGap {
                lits,
                aliases: Vec::new(),
                mask,
                target_count,
            })
            .collect();
    }

    // Deduplicate by identical eliminated row BitSet: shortest/lexicographically-first representative.
    let mut groups: HashMap<BitSet, Vec<Vec<usize>>> = HashMap::new();
    for (lits, mask, _) in raw {
        groups.entry(mask).or_default().push(lits);
    }
    groups
        .into_iter()
        .map(|(mask, mut members)| {
            members.sort_by(|a, b| a.len().cmp(&b.len()).then_with(|| a.cmp(b)));
            let rep = members.remove(0);
            let target_count = mask.count();
            RawGap {
                lits: rep,
                aliases: members,
                mask,
                target_count,
            }
        })
        .collect()
}

/// Enumerate minimal combinations of size `1..=max_size` present in `target_mask` with zero rows
/// in `witness_mask`, where every proper subset IS present in `witness_mask`.
///
/// Supports:
/// - `dedup`: cluster equivalent combinations that eliminate the exact same `target_mask` subset
/// - `cover`: greedy set-cover ordering by marginal newly covered rows
/// - `auto_size`: if 0 gaps exist at `max_size`, step up to `min(max_size + 2, 5)` automatically
///
/// Returns `(gaps, effective_max_size, total_before_top)`.
#[allow(clippy::too_many_arguments)]
pub fn minimal_gaps(
    table: &StudyTable,
    target_mask: &BitSet,
    witness_mask: &BitSet,
    max_size: usize,
    rank_by_impact: bool,
    dedup: bool,
    cover: bool,
    auto_size: bool,
    top: Option<usize>,
) -> (Vec<MinimalGap>, usize, usize) {
    let total_target = target_mask.count();
    if total_target == 0 || max_size == 0 {
        return (Vec::new(), max_size, 0);
    }

    let mut eff_size = max_size;
    let mut raw_gaps = find_raw_gaps(table, target_mask, witness_mask, eff_size, dedup);
    if raw_gaps.is_empty() && auto_size {
        let cap = (max_size + 2).min(5).min(table.num_props());
        while raw_gaps.is_empty() && eff_size < cap {
            eff_size += 1;
            raw_gaps = find_raw_gaps(table, target_mask, witness_mask, eff_size, dedup);
        }
    }

    let zfc_mask = &table.status_bits[RowStatus::ZfcWitness.as_index()];
    let all_wit_mask = table.status_preset("witnessed").unwrap();
    let lit_bs = |lit: usize| -> &BitSet {
        let p = lit >> 1;
        if lit & 1 == 1 {
            &table.pos[p]
        } else {
            &table.neg[p]
        }
    };
    let name_lits = |lits: &[usize]| -> Vec<(String, bool)> {
        lits.iter()
            .map(|&l| (table.properties[l >> 1].clone(), (l & 1) == 1))
            .collect()
    };

    let build_gap = |rg: &RawGap, marginal: usize, cumulative: usize| -> MinimalGap {
        let mut z_m = zfc_mask.clone();
        let mut a_m = all_wit_mask.clone();
        for &l in &rg.lits {
            let bs = lit_bs(l);
            z_m.and_assign(bs);
            a_m.and_assign(bs);
        }
        let named = name_lits(&rg.lits);
        let aliases = rg.aliases.iter().map(|a| name_lits(a)).collect();
        MinimalGap {
            size: named.len(),
            literals: named,
            aliases,
            target_count: rg.target_count,
            target_frac: rg.target_count as f64 / total_target as f64,
            marginal_count: marginal,
            cumulative_count: cumulative,
            cumulative_frac: cumulative as f64 / total_target as f64,
            zfc_safe: z_m.is_empty(),
            all_witnesses_safe: a_m.is_empty(),
        }
    };

    if cover {
        let mut uncovered = target_mask.clone();
        let mut used = vec![false; raw_gaps.len()];
        let mut out = Vec::new();
        let mut cum = 0usize;
        let limit = top.unwrap_or(raw_gaps.len());
        while out.len() < limit && !uncovered.is_empty() {
            let mut best_idx: Option<usize> = None;
            let mut best_gain = 0usize;
            for (idx, rg) in raw_gaps.iter().enumerate() {
                if used[idx] {
                    continue;
                }
                let gain = rg.mask.and_count(&uncovered);
                if gain == 0 {
                    continue;
                }
                let better = match best_idx {
                    None => true,
                    Some(bi) => {
                        let b = &raw_gaps[bi];
                        (gain, std::cmp::Reverse(rg.lits.len()), rg.target_count, std::cmp::Reverse(&rg.lits))
                            > (best_gain, std::cmp::Reverse(b.lits.len()), b.target_count, std::cmp::Reverse(&b.lits))
                    }
                };
                if better {
                    best_idx = Some(idx);
                    best_gain = gain;
                }
            }
            let Some(bi) = best_idx else { break };
            used[bi] = true;
            cum += best_gain;
            uncovered = uncovered.and_not(&raw_gaps[bi].mask);
            out.push(build_gap(&raw_gaps[bi], best_gain, cum));
        }
        let total_before = raw_gaps.len();
        return (out, eff_size, total_before);
    }

    let mut out: Vec<MinimalGap> = raw_gaps
        .iter()
        .map(|rg| build_gap(rg, rg.target_count, rg.target_count))
        .collect();

    if rank_by_impact {
        out.sort_by(|a, b| {
            b.target_count
                .cmp(&a.target_count)
                .then_with(|| a.size.cmp(&b.size))
                .then_with(|| a.literals.cmp(&b.literals))
        });
    } else {
        out.sort_by(|a, b| {
            a.size
                .cmp(&b.size)
                .then_with(|| b.target_count.cmp(&a.target_count))
                .then_with(|| a.literals.cmp(&b.literals))
        });
    }

    let total_before = out.len();
    if let Some(limit) = top {
        out.truncate(limit);
    }
    (out, eff_size, total_before)
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct ProjectedPattern {
    pub assignment: Vec<bool>,
    pub target_count: usize,
    pub witness_count: usize,
    pub all_candidates_count: usize,
}

pub fn project_onto(
    table: &StudyTable,
    target_mask: &BitSet,
    witness_mask: &BitSet,
    prop_indices: &[usize],
) -> Vec<ProjectedPattern> {
    let mut map: HashMap<Vec<bool>, (usize, usize, usize)> = HashMap::new();
    for r in 0..table.num_rows {
        let key: Vec<bool> = prop_indices.iter().map(|&p| table.row_prop(r, p)).collect();
        let e = map.entry(key).or_insert((0, 0, 0));
        if target_mask.get(r) {
            e.0 += 1;
        }
        if witness_mask.get(r) {
            e.1 += 1;
        }
        e.2 += 1;
    }
    let mut out: Vec<ProjectedPattern> = map
        .into_iter()
        .filter(|(_, (tc, _, _))| *tc > 0)
        .map(|(assignment, (target_count, witness_count, all_candidates_count))| {
            ProjectedPattern {
                assignment,
                target_count,
                witness_count,
                all_candidates_count,
            }
        })
        .collect();
    out.sort_by(|a, b| {
        (a.witness_count > 0)
            .cmp(&(b.witness_count > 0))
            .then_with(|| b.target_count.cmp(&a.target_count))
            .then_with(|| a.assignment.cmp(&b.assignment))
    });
    out
}

#[inline]
fn hamming_distance(table: &StudyTable, row_a: usize, row_b: usize) -> usize {
    let w = table.words_per_row;
    let a = &table.row_bits[row_a * w..(row_a + 1) * w];
    let b = &table.row_bits[row_b * w..(row_b + 1) * w];
    a.iter()
        .zip(b.iter())
        .map(|(&x, &y)| (x ^ y).count_ones() as usize)
        .sum()
}

fn flipped_properties(table: &StudyTable, from_row: usize, to_row: usize) -> Vec<(String, bool)> {
    let w = table.words_per_row;
    let a = &table.row_bits[from_row * w..(from_row + 1) * w];
    let b = &table.row_bits[to_row * w..(to_row + 1) * w];
    let mut out = Vec::new();
    for (wi, (&x, &y)) in a.iter().zip(b.iter()).enumerate() {
        let mut diff = x ^ y;
        while diff != 0 {
            let tz = diff.trailing_zeros() as usize;
            let p = (wi << 6) + tz;
            if p < table.num_props() {
                let to_val = ((y >> tz) & 1) != 0;
                out.push((table.properties[p].clone(), to_val));
            }
            diff &= diff - 1;
        }
    }
    out
}

fn best_recipe_label(table: &StudyTable, r: usize) -> Option<String> {
    if let Some(rec) = table.zfc_recipes.get(&r) {
        return Some(rec.clone());
    }
    if let Some(cw) = table.cond_witnesses.get(&r) {
        if let Some((cid, rec)) = cw.first() {
            return Some(format!(
                "{rec} [{}]",
                table.axiom_contexts[*cid as usize].join(", ")
            ));
        }
    }
    None
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RowDetail {
    pub index: usize,
    pub pattern: String,
    pub status: String,
    pub true_props: Vec<String>,
    pub diff_props: Vec<(String, bool)>,
    pub open_problems: Vec<String>,
    pub zfc_recipe: Option<String>,
    pub cond_witnesses: Vec<(Vec<String>, String)>,
    pub cond_refutations: Vec<(Vec<String>, String)>,
    pub pending_on: Vec<String>,
    pub nearest_witness_dist: Option<usize>,
    pub nearest_witness_recipe: Option<String>,
    pub nearest_witness_flips: Vec<(String, bool)>,
}

pub fn list_rows(
    table: &StudyTable,
    mask: &BitSet,
    limit: Option<usize>,
    offset: usize,
    with_nearest: Option<&BitSet>,
) -> Vec<RowDetail> {
    let total = mask.count();
    let varying: Vec<usize> = if total == 0 {
        Vec::new()
    } else {
        (0..table.num_props())
            .filter(|&i| {
                let c = mask.and_count(&table.pos[i]);
                c > 0 && c < total
            })
            .collect()
    };
    let ref_rows: Vec<usize> = match with_nearest {
        Some(rm) => rm.iter_ones().collect(),
        None => Vec::new(),
    };

    let iter = mask.iter_ones().skip(offset);
    let indices: Vec<usize> = match limit {
        Some(l) => iter.take(l).collect(),
        None => iter.collect(),
    };
    indices
        .into_iter()
        .map(|r| {
            let true_props = (0..table.num_props())
                .filter(|&p| table.row_prop(r, p))
                .map(|p| table.properties[p].clone())
                .collect();
            let diff_props = varying
                .iter()
                .map(|&p| (table.properties[p].clone(), table.row_prop(r, p)))
                .collect();
            let cond_witnesses = table
                .cond_witnesses
                .get(&r)
                .map(|v| {
                    v.iter()
                        .map(|(cid, rec)| (table.axiom_contexts[*cid as usize].clone(), rec.clone()))
                        .collect()
                })
                .unwrap_or_default();
            let cond_refutations = table
                .cond_refutations
                .get(&r)
                .map(|v| {
                    v.iter()
                        .map(|(cid, thm)| (table.axiom_contexts[*cid as usize].clone(), thm.clone()))
                        .collect()
                })
                .unwrap_or_default();

            let (nearest_witness_dist, nearest_witness_recipe, nearest_witness_flips) =
                if !ref_rows.is_empty() {
                    let mut best_d = usize::MAX;
                    let mut best_r = None;
                    for &rr in &ref_rows {
                        let d = hamming_distance(table, r, rr);
                        if d < best_d {
                            best_d = d;
                            best_r = Some(rr);
                            if d == 1 {
                                break;
                            }
                        }
                    }
                    if let Some(br) = best_r {
                        (
                            Some(best_d),
                            best_recipe_label(table, br),
                            flipped_properties(table, br, r),
                        )
                    } else {
                        (None, None, Vec::new())
                    }
                } else {
                    (None, None, Vec::new())
                };

            RowDetail {
                index: r,
                pattern: table.row_pattern(r),
                status: table.row_statuses[r].as_str().to_string(),
                true_props,
                diff_props,
                open_problems: table.open_problems.get(&r).cloned().unwrap_or_default(),
                zfc_recipe: table.zfc_recipes.get(&r).cloned(),
                cond_witnesses,
                cond_refutations,
                pending_on: table.pending_on.get(&r).cloned().unwrap_or_default(),
                nearest_witness_dist,
                nearest_witness_recipe,
                nearest_witness_flips,
            }
        })
        .collect()
}

/// Exact per-axiom-context breakdown with zero double-counting of composite contexts.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct AxiomContextRow {
    pub axioms: Vec<String>,
    pub witness_total: usize,
    pub witness_only: usize,
    pub witness_independent: usize,
    pub witness_exclusive: usize,
    pub refute_total: usize,
    pub refute_only: usize,
    pub refute_independent: usize,
    pub refute_exclusive: usize,
}

pub fn axiom_breakdown(table: &StudyTable, mask: &BitSet) -> Vec<AxiomContextRow> {
    let n_ctx = table.axiom_contexts.len();
    if n_ctx == 0 {
        return Vec::new();
    }

    // Count how many witness contexts / refute contexts cover each row to compute exact exclusivity.
    let mut wit_deg = vec![0u32; table.num_rows];
    let mut ref_deg = vec![0u32; table.num_rows];
    for cid in 0..n_ctx {
        for r in table.witness_ctx_bits[cid].iter_ones() {
            wit_deg[r] += 1;
        }
        for r in table.refute_ctx_bits[cid].iter_ones() {
            ref_deg[r] += 1;
        }
    }
    let wit_excl_mask = BitSet::from_indices(
        table.num_rows,
        (0..table.num_rows).filter(|&r| wit_deg[r] == 1),
    );
    let ref_excl_mask = BitSet::from_indices(
        table.num_rows,
        (0..table.num_rows).filter(|&r| ref_deg[r] == 1),
    );

    let cw_status = &table.status_bits[RowStatus::CondWitnessOnly.as_index()];
    let cr_status = &table.status_bits[RowStatus::CondRefutedOnly.as_index()];
    let ind_status = &table.status_bits[RowStatus::Independent.as_index()];

    let mut out = Vec::with_capacity(n_ctx);
    for cid in 0..n_ctx {
        let wb = mask.and(&table.witness_ctx_bits[cid]);
        let rb = mask.and(&table.refute_ctx_bits[cid]);
        let witness_total = wb.count();
        let refute_total = rb.count();
        if witness_total == 0 && refute_total == 0 {
            continue;
        }
        out.push(AxiomContextRow {
            axioms: table.axiom_contexts[cid].clone(),
            witness_total,
            witness_only: wb.and_count(cw_status),
            witness_independent: wb.and_count(ind_status),
            witness_exclusive: wb.and_count(&wit_excl_mask),
            refute_total,
            refute_only: rb.and_count(cr_status),
            refute_independent: rb.and_count(ind_status),
            refute_exclusive: rb.and_count(&ref_excl_mask),
        });
    }
    out.sort_by(|a, b| {
        (b.witness_total + b.refute_total)
            .cmp(&(a.witness_total + a.refute_total))
            .then_with(|| b.witness_total.cmp(&a.witness_total))
            .then_with(|| a.axioms.cmp(&b.axioms))
    });
    out
}

/// Summary of Hamming-distance neighbors from target rows to reference (witness) rows.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct FlipExample {
    pub target_pattern: String,
    pub witness_pattern: String,
    pub witness_recipe: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct FlipSummary {
    pub property: String,
    pub target_value: bool,
    pub target_rows: usize,
    pub edges: usize,
    pub examples: Vec<FlipExample>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct NeighborsReport {
    pub total_target: usize,
    pub total_ref: usize,
    pub within_max_dist: usize,
    pub distance_histogram: Vec<(usize, usize)>,
    pub by_flip: Vec<FlipSummary>,
}

pub fn neighbors(
    table: &StudyTable,
    target_mask: &BitSet,
    ref_mask: &BitSet,
    max_dist: usize,
    top_flips: usize,
    examples_per_flip: usize,
) -> NeighborsReport {
    let target_rows: Vec<usize> = target_mask.iter_ones().collect();
    let ref_rows: Vec<usize> = ref_mask.iter_ones().collect();
    let mut hist: BTreeMap<usize, usize> = BTreeMap::new();
    let mut within_max_dist = 0usize;

    // For Hamming-1 flips: map (prop_idx, target_val) -> (distinct target rows, edges, examples).
    let mut flips: HashMap<(usize, bool), (HashSet<usize>, usize, Vec<FlipExample>)> =
        HashMap::new();
    let w = table.words_per_row;

    for &tr in &target_rows {
        let mut min_d = usize::MAX;
        for &rr in &ref_rows {
            let d = hamming_distance(table, tr, rr);
            if d < min_d {
                min_d = d;
            }
            if d == 1 {
                // Find the unique flipped bit directly on packed u64 words.
                let a = &table.row_bits[rr * w..(rr + 1) * w];
                let b = &table.row_bits[tr * w..(tr + 1) * w];
                for (wi, (&x, &y)) in a.iter().zip(b.iter()).enumerate() {
                    let diff = x ^ y;
                    if diff != 0 {
                        let tz = diff.trailing_zeros() as usize;
                        let p = (wi << 6) + tz;
                        let target_val = ((y >> tz) & 1) != 0;
                        let entry = flips.entry((p, target_val)).or_insert_with(|| {
                            (HashSet::new(), 0, Vec::with_capacity(examples_per_flip))
                        });
                        let is_new = entry.0.insert(tr);
                        entry.1 += 1;
                        if is_new && entry.2.len() < examples_per_flip {
                            entry.2.push(FlipExample {
                                target_pattern: table.row_pattern(tr),
                                witness_pattern: table.row_pattern(rr),
                                witness_recipe: best_recipe_label(table, rr),
                            });
                        }
                        break;
                    }
                }
            }
        }
        if min_d != usize::MAX {
            *hist.entry(min_d).or_insert(0) += 1;
            if min_d <= max_dist {
                within_max_dist += 1;
            }
        }
    }

    let mut by_flip: Vec<FlipSummary> = flips
        .into_iter()
        .map(|((p, val), (tset, edges, examples))| FlipSummary {
            property: table.properties[p].clone(),
            target_value: val,
            target_rows: tset.len(),
            edges,
            examples,
        })
        .collect();
    by_flip.sort_by(|a, b| {
        b.target_rows
            .cmp(&a.target_rows)
            .then_with(|| b.edges.cmp(&a.edges))
            .then_with(|| a.property.cmp(&b.property))
            .then_with(|| b.target_value.cmp(&a.target_value))
    });
    by_flip.truncate(top_flips);

    NeighborsReport {
        total_target: target_rows.len(),
        total_ref: ref_rows.len(),
        within_max_dist,
        distance_histogram: hist.into_iter().collect(),
        by_flip,
    }
}

/// Rank unresolved rows by how many minimal gaps a single witness realizing that row would close.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct WitnessTargetRow {
    pub index: usize,
    pub pattern: String,
    pub true_props: Vec<String>,
    pub diff_props: Vec<(String, bool)>,
    pub gaps_closed: usize,
    pub marginal_gaps_closed: usize,
    pub cumulative_gaps_closed: usize,
    pub total_gaps: usize,
    pub nearest_witness_dist: Option<usize>,
    pub nearest_witness_recipe: Option<String>,
    pub nearest_witness_flips: Vec<(String, bool)>,
}

pub fn witness_targets(
    table: &StudyTable,
    target_mask: &BitSet,
    witness_mask: &BitSet,
    max_gap_size: usize,
    cover: bool,
    top: usize,
) -> (Vec<WitnessTargetRow>, usize, usize) {
    let total_target = target_mask.count();
    if total_target == 0 || max_gap_size == 0 {
        return (Vec::new(), max_gap_size, 0);
    }

    // Find deduplicated minimal gaps (auto-stepping size if empty).
    let mut eff_size = max_gap_size;
    let mut raw_gaps = find_raw_gaps(table, target_mask, witness_mask, eff_size, true);
    let cap = (max_gap_size + 2).min(5).min(table.num_props());
    while raw_gaps.is_empty() && eff_size < cap {
        eff_size += 1;
        raw_gaps = find_raw_gaps(table, target_mask, witness_mask, eff_size, true);
    }
    let total_gaps = raw_gaps.len();
    if total_gaps == 0 {
        return (Vec::new(), eff_size, 0);
    }

    // For each row in target_mask, collect indices of minimal gaps it satisfies.
    let target_rows: Vec<usize> = target_mask.iter_ones().collect();
    let mut row_to_gaps: Vec<(usize, Vec<usize>)> = target_rows
        .iter()
        .map(|&r| {
            let hits: Vec<usize> = raw_gaps
                .iter()
                .enumerate()
                .filter_map(|(gi, rg)| if rg.mask.get(r) { Some(gi) } else { None })
                .collect();
            (r, hits)
        })
        .filter(|(_, hits)| !hits.is_empty())
        .collect();

    let varying: Vec<usize> = (0..table.num_props())
        .filter(|&i| {
            let c = target_mask.and_count(&table.pos[i]);
            c > 0 && c < total_target
        })
        .collect();
    let ref_rows: Vec<usize> = witness_mask.iter_ones().collect();

    let build_row = |r: usize, gaps_closed: usize, marginal: usize, cum: usize| -> WitnessTargetRow {
        let true_props = (0..table.num_props())
            .filter(|&p| table.row_prop(r, p))
            .map(|p| table.properties[p].clone())
            .collect();
        let diff_props = varying
            .iter()
            .map(|&p| (table.properties[p].clone(), table.row_prop(r, p)))
            .collect();
        let mut best_d = usize::MAX;
        let mut best_r = None;
        for &rr in &ref_rows {
            let d = hamming_distance(table, r, rr);
            if d < best_d {
                best_d = d;
                best_r = Some(rr);
                if d == 1 {
                    break;
                }
            }
        }
        let (nd, nr, nf) = if let Some(br) = best_r {
            (
                Some(best_d),
                best_recipe_label(table, br),
                flipped_properties(table, br, r),
            )
        } else {
            (None, None, Vec::new())
        };
        WitnessTargetRow {
            index: r,
            pattern: table.row_pattern(r),
            true_props,
            diff_props,
            gaps_closed,
            marginal_gaps_closed: marginal,
            cumulative_gaps_closed: cum,
            total_gaps,
            nearest_witness_dist: nd,
            nearest_witness_recipe: nr,
            nearest_witness_flips: nf,
        }
    };

    if cover {
        let mut open_gap = vec![true; total_gaps];
        let mut open_count = total_gaps;
        let mut used = vec![false; row_to_gaps.len()];
        let mut out = Vec::new();
        let mut cum = 0usize;
        while out.len() < top && open_count > 0 {
            let mut best_pos: Option<usize> = None;
            let mut best_gain = 0usize;
            for (pos, &(r, ref hits)) in row_to_gaps.iter().enumerate() {
                if used[pos] {
                    continue;
                }
                let gain = hits.iter().filter(|&&gi| open_gap[gi]).count();
                if gain == 0 {
                    continue;
                }
                let better = match best_pos {
                    None => true,
                    Some(bp) => {
                        let (br, ref bhits) = row_to_gaps[bp];
                        (gain, hits.len(), std::cmp::Reverse(r))
                            > (best_gain, bhits.len(), std::cmp::Reverse(br))
                    }
                };
                if better {
                    best_pos = Some(pos);
                    best_gain = gain;
                }
            }
            let Some(bp) = best_pos else { break };
            used[bp] = true;
            let (r, ref hits) = row_to_gaps[bp];
            for &gi in hits {
                if open_gap[gi] {
                    open_gap[gi] = false;
                    open_count -= 1;
                }
            }
            cum += best_gain;
            out.push(build_row(r, hits.len(), best_gain, cum));
        }
        return (out, eff_size, total_gaps);
    }

    row_to_gaps.sort_by(|(ra, ha), (rb, hb)| hb.len().cmp(&ha.len()).then_with(|| ra.cmp(rb)));
    row_to_gaps.truncate(top);
    let out = row_to_gaps
        .into_iter()
        .map(|(r, hits)| build_row(r, hits.len(), hits.len(), hits.len()))
        .collect();
    (out, eff_size, total_gaps)
}

/// Bitwise meet (`AND`) or join (`OR`) generator analysis over unresolved rows + existing witnesses.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct GeneratorRow {
    pub index: usize,
    pub pattern: String,
    pub true_props: Vec<String>,
    pub diff_props: Vec<(String, bool)>,
    pub irreducible: bool,
    /// Unresolved rows unlocked by `{r} ∪ {r op b : b in base_mask}` (including `r` itself).
    pub direct_unlock: usize,
    /// Marginal additional unresolved rows unlocked in greedy cover mode.
    pub marginal_unlock: usize,
    pub cumulative_unlock: usize,
    pub cumulative_frac: f64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct GeneratorsReport {
    pub op: String,
    pub total_target: usize,
    pub total_base: usize,
    pub irreducible_count: usize,
    pub rows: Vec<GeneratorRow>,
}

pub fn generators(
    table: &StudyTable,
    target_mask: &BitSet,
    base_mask: &BitSet,
    op: &str,
    cover: bool,
    top: usize,
) -> Result<GeneratorsReport, String> {
    let use_and = match op {
        "and" | "meet" | "sum" | "product" => true,
        "or" | "join" => false,
        _ => {
            return Err(format!(
                "unknown generator op {op:?}; expected 'and' (meet/sum/product) or 'or' (join)"
            ));
        }
    };
    let w = table.words_per_row;
    let row_vec = |r: usize| -> Vec<u64> { table.row_bits[r * w..(r + 1) * w].to_vec() };
    let combine = |a: &[u64], b: &[u64]| -> Vec<u64> {
        if use_and {
            a.iter().zip(b.iter()).map(|(&x, &y)| x & y).collect()
        } else {
            a.iter().zip(b.iter()).map(|(&x, &y)| x | y).collect()
        }
    };
    // `a` strictly above `b` in the meet semilattice (`a & b == b` and `a != b`), or below for join.
    let strictly_above = |a: &[u64], b: &[u64]| -> bool {
        if a == b {
            return false;
        }
        if use_and {
            a.iter().zip(b.iter()).all(|(&x, &y)| (x & y) == y)
        } else {
            a.iter().zip(b.iter()).all(|(&x, &y)| (x | y) == y)
        }
    };

    let target_rows: Vec<usize> = target_mask.iter_ones().collect();
    let base_rows: Vec<usize> = base_mask.iter_ones().collect();
    let total_target = target_rows.len();
    if total_target == 0 {
        return Ok(GeneratorsReport {
            op: if use_and { "and" } else { "or" }.into(),
            total_target: 0,
            total_base: base_rows.len(),
            irreducible_count: 0,
            rows: Vec::new(),
        });
    }

    let mut target_bits_to_idx: HashMap<Vec<u64>, usize> = HashMap::with_capacity(total_target);
    let mut target_vecs: Vec<Vec<u64>> = Vec::with_capacity(total_target);
    for &r in &target_rows {
        let v = row_vec(r);
        target_bits_to_idx.insert(v.clone(), r);
        target_vecs.push(v);
    }
    let base_vecs: Vec<Vec<u64>> = base_rows.iter().map(|&r| row_vec(r)).collect();

    // Pool = base_mask ∪ target_mask for irreducibility check.
    let mut pool_vecs: Vec<&Vec<u64>> = Vec::with_capacity(base_vecs.len() + target_vecs.len());
    pool_vecs.extend(base_vecs.iter());
    pool_vecs.extend(target_vecs.iter());

    let mut irreducibles = vec![false; total_target];
    let mut irred_count = 0usize;
    for (ti, tv) in target_vecs.iter().enumerate() {
        // Compute meet (or join) of all pool elements strictly above `tv`.
        let mut acc: Option<Vec<u64>> = None;
        for pv in &pool_vecs {
            if strictly_above(pv, tv) {
                acc = Some(match acc {
                    None => (*pv).clone(),
                    Some(prev) => combine(&prev, pv),
                });
            }
        }
        let is_irred = acc.as_ref() != Some(tv);
        irreducibles[ti] = is_irred;
        if is_irred {
            irred_count += 1;
        }
    }

    // For each target row `r`, compute the BitSet of target rows unlocked directly by `r` + `base_mask`.
    let mut direct_masks: Vec<BitSet> = Vec::with_capacity(total_target);
    for (ti, &r) in target_rows.iter().enumerate() {
        let mut m = BitSet::empty(table.num_rows);
        m.set(r);
        let tv = &target_vecs[ti];
        for bv in &base_vecs {
            let comb = combine(tv, bv);
            if let Some(&hit_r) = target_bits_to_idx.get(&comb) {
                m.set(hit_r);
            }
        }
        direct_masks.push(m);
    }

    let varying: Vec<usize> = (0..table.num_props())
        .filter(|&i| {
            let c = target_mask.and_count(&table.pos[i]);
            c > 0 && c < total_target
        })
        .collect();

    let build_row = |ti: usize, marginal: usize, cum: usize| -> GeneratorRow {
        let r = target_rows[ti];
        let true_props = (0..table.num_props())
            .filter(|&p| table.row_prop(r, p))
            .map(|p| table.properties[p].clone())
            .collect();
        let diff_props = varying
            .iter()
            .map(|&p| (table.properties[p].clone(), table.row_prop(r, p)))
            .collect();
        GeneratorRow {
            index: r,
            pattern: table.row_pattern(r),
            true_props,
            diff_props,
            irreducible: irreducibles[ti],
            direct_unlock: direct_masks[ti].count(),
            marginal_unlock: marginal,
            cumulative_unlock: cum,
            cumulative_frac: cum as f64 / total_target as f64,
        }
    };

    let rows_out = if cover {
        // Greedy cover with full closure: each chosen seed joins `covered_vecs`, so subsequent
        // seeds can also combine with previously unlocked rows!
        let mut covered_target = BitSet::empty(table.num_rows);
        let mut covered_vecs: Vec<Vec<u64>> = base_vecs.clone();
        let mut out = Vec::new();
        while out.len() < top && covered_target.count() < total_target {
            let mut best_ti: Option<usize> = None;
            let mut best_gain = 0usize;
            let mut best_newly: Vec<usize> = Vec::new();
            for (ti, &r) in target_rows.iter().enumerate() {
                if covered_target.get(r) {
                    continue;
                }
                let tv = &target_vecs[ti];
                let mut newly: Vec<usize> = vec![r];
                let mut seen: HashSet<usize> = HashSet::new();
                seen.insert(r);
                for cv in &covered_vecs {
                    let comb = combine(tv, cv);
                    if let Some(&hit_r) = target_bits_to_idx.get(&comb) {
                        if !covered_target.get(hit_r) && seen.insert(hit_r) {
                            newly.push(hit_r);
                        }
                    }
                }
                let gain = newly.len();
                let better = match best_ti {
                    None => true,
                    Some(bti) => {
                        (gain, irreducibles[ti], std::cmp::Reverse(r))
                            > (best_gain, irreducibles[bti], std::cmp::Reverse(target_rows[bti]))
                    }
                };
                if better {
                    best_ti = Some(ti);
                    best_gain = gain;
                    best_newly = newly;
                }
            }
            let Some(bti) = best_ti else { break };
            for &nr in &best_newly {
                covered_target.set(nr);
                covered_vecs.push(row_vec(nr));
            }
            out.push(build_row(bti, best_gain, covered_target.count()));
        }
        out
    } else {
        let mut order: Vec<usize> = (0..total_target).collect();
        order.sort_by(|&a, &b| {
            irreducibles[b]
                .cmp(&irreducibles[a])
                .then_with(|| direct_masks[b].count().cmp(&direct_masks[a].count()))
                .then_with(|| target_rows[a].cmp(&target_rows[b]))
        });
        order.truncate(top);
        order
            .into_iter()
            .map(|ti| {
                let d = direct_masks[ti].count();
                build_row(ti, d, d)
            })
            .collect()
    };

    Ok(GeneratorsReport {
        op: if use_and { "and" } else { "or" }.into(),
        total_target,
        total_base: base_rows.len(),
        irreducible_count: irred_count,
        rows: rows_out,
    })
}

/// Evaluate a hypothetical forbidden combination / filter expression against a study.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct CheckClauseReport {
    pub study: String,
    pub study_unresolved: usize,
    pub counts: StatusCounts,
    pub unresolved_frac: f64,
    pub zfc_safe: bool,
    pub all_witnesses_safe: bool,
    pub zfc_counterexamples: Vec<RowDetail>,
    pub cond_counterexamples: Vec<RowDetail>,
}

pub fn check_clause(
    table: &StudyTable,
    matched_mask: &BitSet,
    witness_limit: usize,
) -> CheckClauseReport {
    let counts = StatusCounts::from_mask(table, matched_mask);
    let study_unresolved = table.status_bits[RowStatus::Unresolved.as_index()].count();
    let unresolved_frac = if study_unresolved > 0 {
        counts.unresolved as f64 / study_unresolved as f64
    } else {
        0.0
    };
    let zfc_hit = matched_mask.and(&table.status_bits[RowStatus::ZfcWitness.as_index()]);
    let mut cond_hit = table.status_bits[RowStatus::Independent.as_index()].clone();
    cond_hit.or_assign(&table.status_bits[RowStatus::CondWitnessOnly.as_index()]);
    cond_hit.and_assign(matched_mask);

    CheckClauseReport {
        study: table.id.clone(),
        study_unresolved,
        counts,
        unresolved_frac,
        zfc_safe: counts.zfc_witness == 0,
        all_witnesses_safe: counts.zfc_witness == 0
            && counts.independent == 0
            && counts.cond_witness_only == 0,
        zfc_counterexamples: list_rows(table, &zfc_hit, Some(witness_limit), 0, None),
        cond_counterexamples: list_rows(table, &cond_hit, Some(witness_limit), 0, None),
    }
}

/// A small combination of 1 or 2 properties whose elimination simplifies the remaining SAT theory
/// (forcing new unit clauses / variables, or adding new binary implications / zero pair cells).
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct PocketRow {
    pub study: String,
    pub study_target_total: usize,
    pub literals: Vec<(String, bool)>,
    pub aliases: Vec<Vec<(String, bool)>>,
    pub size: usize,
    pub target_count: usize,
    pub target_frac: f64,
    pub min_marginal: usize,
    pub new_forced: Vec<(String, bool)>,
    pub new_zero_pairs: usize,
    pub d1_count: usize,
    pub open_problem_count: usize,
    pub zfc_witness_count: usize,
    pub all_witness_count: usize,
    pub zfc_safe: bool,
    pub all_witnesses_safe: bool,
    pub score: f64,
}

/// Find low-count 1- and 2-literal pockets in `target_mask` whose resolution simplifies the
/// remaining unresolved set `target_mask \ pocket` (dropping variables or adding 2-clauses).
#[allow(clippy::too_many_arguments)]
pub fn pockets(
    table: &StudyTable,
    target_mask: &BitSet,
    ref_witness_mask: &BitSet,
    max_size: usize,
    max_rows: usize,
    max_ratio: f64,
    sort: &str,
    top: Option<usize>,
) -> Result<(Vec<PocketRow>, usize), String> {
    let total = target_mask.count();
    if total <= 1 || max_size == 0 {
        return Ok((Vec::new(), 0));
    }
    let eff_max_rows = if max_rows == 0 {
        (total / 10).clamp(10, 25)
    } else {
        max_rows
    };
    let eff_size = max_size.min(2);
    let n_props = table.num_props();

    // Active (non-constant) properties on target_mask.
    let mut pos_counts = vec![0usize; n_props];
    let mut active = Vec::new();
    for i in 0..n_props {
        let c = target_mask.and_count(&table.pos[i]);
        pos_counts[i] = c;
        if c > 0 && c < total {
            active.push(i);
        }
    }
    if active.is_empty() {
        return Ok((Vec::new(), 0));
    }

    let zfc_mask = &table.status_bits[RowStatus::ZfcWitness.as_index()];
    let all_wit_mask = table.status_preset("witnessed").unwrap();

    // Helper: literal code = (prop_idx << 1) | val.
    let lit_bs = |lit: usize| -> &BitSet {
        let p = lit >> 1;
        if lit & 1 == 1 {
            &table.pos[p]
        } else {
            &table.neg[p]
        }
    };
    let name_lits = |lits: &[usize]| -> Vec<(String, bool)> {
        lits.iter()
            .map(|&l| (table.properties[l >> 1].clone(), (l & 1) == 1))
            .collect()
    };

    // Collect candidate pockets (lits, sub_mask, min_marginal) and deduplicate by sub_mask.
    let mut groups: HashMap<BitSet, (Vec<Vec<usize>>, usize)> = HashMap::new();

    // Size 1: rare side (or both sides if both <= eff_max_rows) of each active property.
    for &i in &active {
        let ct = pos_counts[i];
        let cf = total - ct;
        if ct <= eff_max_rows {
            let sub = target_mask.and(&table.pos[i]);
            let entry = groups.entry(sub).or_insert_with(|| (Vec::new(), ct));
            entry.0.push(vec![(i << 1) | 1]);
            entry.1 = entry.1.min(ct);
        }
        if cf <= eff_max_rows {
            let sub = target_mask.and(&table.neg[i]);
            let entry = groups.entry(sub).or_insert_with(|| (Vec::new(), cf));
            entry.0.push(vec![i << 1]);
            entry.1 = entry.1.min(cf);
        }
    }

    // Size 2: non-inherited rare cells among active property pairs.
    if eff_size >= 2 {
        for pos_a in 0..active.len() {
            let i = active[pos_a];
            let ci = pos_counts[i];
            for &j in &active[(pos_a + 1)..] {
                let cj = pos_counts[j];
                let tt = target_mask.and3_count(&table.pos[i], &table.pos[j]);
                let tf = ci - tt;
                let ft = cj - tt;
                let ff = (total - ci) - ft;
                let cells = [
                    (true, true, tt, ci, cj),
                    (true, false, tf, ci, total - cj),
                    (false, true, ft, total - ci, cj),
                    (false, false, ff, total - ci, total - cj),
                ];
                for (va, vb, cnt, ca, cb) in cells {
                    if cnt == 0 || cnt > eff_max_rows {
                        continue;
                    }
                    let mm = ca.min(cb);
                    // Must strictly refine both 1-literals (otherwise it's just a 1-literal!).
                    if cnt >= mm {
                        continue;
                    }
                    let ratio = cnt as f64 / mm as f64;
                    let la = (i << 1) | usize::from(va);
                    let lb = (j << 1) | usize::from(vb);
                    // Keep if genuinely rare relative to marginals, OR if it has 0 witnesses.
                    let all_wit_zero =
                        all_wit_mask.and3_count(lit_bs(la), lit_bs(lb)) == 0;
                    if ratio > max_ratio && !all_wit_zero {
                        continue;
                    }
                    let mut sub = target_mask.and(lit_bs(la));
                    sub.and_assign(lit_bs(lb));
                    let entry = groups.entry(sub).or_insert_with(|| (Vec::new(), mm));
                    entry.0.push(vec![la, lb]);
                    // Prefer larger min_marginal for size-2 context if same mask via size-2.
                    if entry.0.iter().all(|v| v.len() == 2) {
                        entry.1 = entry.1.max(mm);
                    }
                }
            }
        }
    }

    if groups.is_empty() {
        return Ok((Vec::new(), 0));
    }

    // Precompute baseline zero-cell bitmask (4 bits: TT/TF/FT/FF) for all active pairs on target_mask.
    let na = active.len();
    let mut base_zero_bits: Vec<u8> = Vec::with_capacity(na * na.saturating_sub(1) / 2);
    for pa in 0..na {
        let i = active[pa];
        let ci = pos_counts[i];
        for &j in &active[(pa + 1)..] {
            let cj = pos_counts[j];
            let tt = target_mask.and3_count(&table.pos[i], &table.pos[j]);
            let tf = ci - tt;
            let ft = cj - tt;
            let ff = (total - ci) - ft;
            let mut zb = 0u8;
            if tt == 0 {
                zb |= 1;
            }
            if tf == 0 {
                zb |= 2;
            }
            if ft == 0 {
                zb |= 4;
            }
            if ff == 0 {
                zb |= 8;
            }
            base_zero_bits.push(zb);
        }
    }

    // Cache Hamming-distance-1 check against ref_witness_mask for any row appearing in a pocket.
    let ref_rows: Vec<usize> = ref_witness_mask.iter_ones().collect();
    let mut d1_cache: HashMap<usize, bool> = HashMap::new();
    let mut is_row_d1 = |r: usize| -> bool {
        if let Some(&cached) = d1_cache.get(&r) {
            return cached;
        }
        let mut found = false;
        for &w in &ref_rows {
            if hamming_distance(table, r, w) == 1 {
                found = true;
                break;
            }
        }
        d1_cache.insert(r, found);
        found
    };

    let mut out = Vec::with_capacity(groups.len());
    for (sub_mask, (mut members, min_marginal)) in groups {
        members.sort_by(|a, b| a.len().cmp(&b.len()).then_with(|| a.cmp(b)));
        let rep = members.remove(0);
        let target_count = sub_mask.count();
        let rem = target_mask.and_not(&sub_mask);
        let rem_cnt = rem.count();

        // Newly forced literals on `rem` (relative to `target_mask`).
        let mut rem_pos = vec![0usize; na];
        let mut rem_forced_flags = vec![false; na];
        let mut new_forced = Vec::new();
        for (idx_a, &p) in active.iter().enumerate() {
            let c = rem.and_count(&table.pos[p]);
            rem_pos[idx_a] = c;
            if c == rem_cnt {
                rem_forced_flags[idx_a] = true;
                new_forced.push((table.properties[p].clone(), true));
            } else if c == 0 {
                rem_forced_flags[idx_a] = true;
                new_forced.push((table.properties[p].clone(), false));
            }
        }

        // Newly zeroed pair cells on `rem` among properties that remain non-forced in `rem`.
        let mut new_zero_pairs = 0usize;
        let mut pair_idx = 0usize;
        for pa in 0..na {
            let i = active[pa];
            let ci = rem_pos[pa];
            for pb in (pa + 1)..na {
                let base_zb = base_zero_bits[pair_idx];
                pair_idx += 1;
                if rem_forced_flags[pa] || rem_forced_flags[pb] {
                    continue;
                }
                let j = active[pb];
                let cj = rem_pos[pb];
                let tt = rem.and3_count(&table.pos[i], &table.pos[j]);
                let tf = ci - tt;
                let ft = cj - tt;
                let ff = (rem_cnt - ci) - ft;
                let mut zb = 0u8;
                if tt == 0 {
                    zb |= 1;
                }
                if tf == 0 {
                    zb |= 2;
                }
                if ft == 0 {
                    zb |= 4;
                }
                if ff == 0 {
                    zb |= 8;
                }
                if (zb & !base_zb) != 0 {
                    new_zero_pairs += 1;
                }
            }
        }

        // Count d=1 rows in pocket.
        let mut d1_count = 0usize;
        for r in sub_mask.iter_ones() {
            if is_row_d1(r) {
                d1_count += 1;
            }
        }

        // Witness counts for the representative clause.
        let mut z_m = zfc_mask.clone();
        let mut a_m = all_wit_mask.clone();
        for &l in &rep {
            let bs = lit_bs(l);
            z_m.and_assign(bs);
            a_m.and_assign(bs);
        }
        let zfc_witness_count = z_m.count();
        let all_witness_count = a_m.count();
        let zfc_safe = zfc_witness_count == 0;
        let all_witnesses_safe = all_witness_count == 0;
        let open_problem_count = sub_mask.and_count(&table.open_problem_bits);

        let payoff = 3.0 * (new_forced.len() as f64) + (new_zero_pairs as f64);
        let action_bonus = if all_witnesses_safe {
            1.5
        } else if zfc_safe {
            1.3
        } else if d1_count == target_count {
            1.2
        } else {
            1.0
        };
        let open_factor = if open_problem_count == target_count {
            0.3
        } else if open_problem_count > 0 {
            0.7
        } else {
            1.0
        };
        let score = (payoff * action_bonus * open_factor) / (target_count as f64);

        let named_rep = name_lits(&rep);
        let named_aliases = members.iter().map(|m| name_lits(m)).collect();
        let sz = named_rep.len();
        out.push(PocketRow {
            study: table.id.clone(),
            study_target_total: total,
            literals: named_rep,
            aliases: named_aliases,
            size: sz,
            target_count,
            target_frac: target_count as f64 / total as f64,
            min_marginal,
            new_forced,
            new_zero_pairs,
            d1_count,
            open_problem_count,
            zfc_witness_count,
            all_witness_count,
            zfc_safe,
            all_witnesses_safe,
            score,
        });
    }

    match sort {
        "score" => {
            out.sort_by(|a, b| {
                b.score
                    .total_cmp(&a.score)
                    .then_with(|| a.target_count.cmp(&b.target_count))
                    .then_with(|| a.size.cmp(&b.size))
                    .then_with(|| a.literals.cmp(&b.literals))
            });
        }
        "rows" => {
            out.sort_by(|a, b| {
                a.target_count
                    .cmp(&b.target_count)
                    .then_with(|| b.score.total_cmp(&a.score))
                    .then_with(|| a.literals.cmp(&b.literals))
            });
        }
        "forced" => {
            out.sort_by(|a, b| {
                b.new_forced
                    .len()
                    .cmp(&a.new_forced.len())
                    .then_with(|| a.target_count.cmp(&b.target_count))
                    .then_with(|| b.new_zero_pairs.cmp(&a.new_zero_pairs))
                    .then_with(|| a.literals.cmp(&b.literals))
            });
        }
        "clauses" => {
            out.sort_by(|a, b| {
                b.new_zero_pairs
                    .cmp(&a.new_zero_pairs)
                    .then_with(|| a.target_count.cmp(&b.target_count))
                    .then_with(|| a.literals.cmp(&b.literals))
            });
        }
        "d1" => {
            out.sort_by(|a, b| {
                let da = a.d1_count as f64 / a.target_count as f64;
                let db = b.d1_count as f64 / b.target_count as f64;
                db.total_cmp(&da)
                    .then_with(|| a.target_count.cmp(&b.target_count))
                    .then_with(|| b.score.total_cmp(&a.score))
                    .then_with(|| a.literals.cmp(&b.literals))
            });
        }
        "safe" => {
            out.sort_by(|a, b| {
                b.all_witnesses_safe
                    .cmp(&a.all_witnesses_safe)
                    .then_with(|| b.zfc_safe.cmp(&a.zfc_safe))
                    .then_with(|| a.target_count.cmp(&b.target_count))
                    .then_with(|| b.score.total_cmp(&a.score))
                    .then_with(|| a.literals.cmp(&b.literals))
            });
        }
        _ => {
            return Err(format!(
                "unknown pockets sort {sort:?}; expected score, rows, forced, clauses, d1, or safe"
            ));
        }
    }

    let total_matching = out.len();
    if let Some(limit) = top {
        out.truncate(limit);
    }
    Ok((out, total_matching))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::table::RowInput;

    fn make_study(patterns: &[(&str, RowStatus)]) -> StudyTable {
        let n = patterns[0].0.len();
        let props: Vec<String> = (0..n).map(|i| format!("p{i}")).collect();
        let rows = patterns
            .iter()
            .map(|(pat, st)| RowInput {
                pattern: (*pat).to_string(),
                status: *st,
                open_problems: vec![],
                witness_ctx_ids: vec![],
                refute_ctx_ids: vec![],
                zfc_recipe: None,
                cond_witnesses: vec![],
                cond_refutations: vec![],
                pending_on: vec![],
            })
            .collect();
        StudyTable::build(
            "t".into(),
            "T".into(),
            "sparse".into(),
            props,
            vec![],
            1,
            false,
            true,
            vec![],
            rows,
        )
        .unwrap()
    }

    #[test]
    fn test_pairs_match_bruteforce() {
        let t = make_study(&[
            ("000", RowStatus::ZfcWitness),
            ("001", RowStatus::Unresolved),
            ("010", RowStatus::ZfcWitness),
            ("011", RowStatus::Unresolved),
            ("100", RowStatus::Independent),
            ("110", RowStatus::Unresolved),
            ("111", RowStatus::CondWitnessOnly),
        ]);
        let u = t.status_preset("unresolved").unwrap();
        let (ps, total_pairs) =
            pairs(&t, &u, None, None, None, "index", false, None, None).unwrap();
        assert_eq!(total_pairs, 3);
        assert_eq!(ps.len(), 3);
        // p0, p1 on unresolved rows: {001, 011, 110} -> TT=1(110), TF=0, FT=1(011), FF=1(001)
        assert_eq!((ps[0].tt, ps[0].tf, ps[0].ft, ps[0].ff), (1, 0, 1, 1));
        assert_eq!(ps[0].zero_cells, 1);
        assert_eq!(ps[0].min_nonzero_count, 1);
        // p0, p2 on unresolved rows: {001, 011, 110} -> TT=0, TF=1(110), FT=2(001,011), FF=0
        assert_eq!((ps[1].tt, ps[1].tf, ps[1].ft, ps[1].ff), (0, 1, 2, 0));
        // Witnessed rows: {000, 010, 100, 111}. For (p0, p2), FT=(0,1) has 0 witnesses!
        assert_eq!(ps[1].ref_ft, 0);
        assert_eq!(ps[1].max_missing_witness_count, 2);
        assert_eq!(ps[1].max_missing_witness_cell, Some((false, true)));

        // --with filter: only pairs involving p2 -> (p0, p2) and (p1, p2)
        let (ps_w, total_w) =
            pairs(&t, &u, None, None, Some(&[2]), "index", false, None, None).unwrap();
        assert_eq!(total_w, 2);
        assert_eq!(ps_w.len(), 2);
        assert!(ps_w.iter().all(|p| p.idx_a == 2 || p.idx_b == 2));

        // min_cell sort & max_cell_count filter
        let (ps_m, _) = pairs(&t, &u, None, None, None, "min_cell", false, Some(1), None).unwrap();
        assert_eq!(ps_m.len(), 3);
        assert_eq!(ps_m[0].min_nonzero_count, 1);
    }

    #[test]
    fn test_pockets_cascade_and_binary_clauses() {
        // 4 unresolved rows: 000, 001, 011, 110 (wait: make p0=1 force p1=1 & p2=0 on a 1-row pocket!)
        // Better: unresolved = {110, 000, 001, 011, 010}:
        //  - p0=1 occurs in ONLY 1 row (110) -> removing it forces ~p0!
        //  - Suppose unresolved = {111, 000, 001, 000? no unique}:
        //    use 4 props: {1100, 0000, 0001, 0010, 0011} (5 unresolved) + ZFC witness {0100}.
        //    Removing p0=1 (1 row: 1100) forces BOTH ~p0 AND ~p1 (2 forced literals)!
        //    And 1100 is Hamming distance 1 from ZFC witness 0100!
        let t = make_study(&[
            ("0100", RowStatus::ZfcWitness),
            ("1100", RowStatus::Unresolved),
            ("0000", RowStatus::Unresolved),
            ("0001", RowStatus::Unresolved),
            ("0010", RowStatus::Unresolved),
            ("0011", RowStatus::Unresolved),
        ]);
        let u = t.status_preset("unresolved").unwrap();
        let w = t.status_preset("zfc_witness").unwrap();
        let (pks, total) = pockets(&t, &u, &w, 2, 10, 0.5, "score", None).unwrap();
        assert!(total >= 1);
        // Top pocket should be p0 (with alias p1) hitting 1100, forcing 2 vars (~p0, ~p1), d1=1!
        let top = &pks[0];
        assert_eq!(top.target_count, 1);
        assert_eq!(top.new_forced.len(), 2);
        assert_eq!(top.d1_count, 1);
        assert_eq!(top.aliases.len(), 1);
    }

    #[test]
    fn test_minimal_gaps_dedup_cover_and_witness_targets() {
        let t = make_study(&[
            ("000", RowStatus::ZfcWitness),
            ("010", RowStatus::ZfcWitness),
            ("100", RowStatus::ZfcWitness),
            ("111", RowStatus::Unresolved),
            ("011", RowStatus::Unresolved),
        ]);
        let u = t.status_preset("unresolved").unwrap();
        let w = t.status_preset("zfc_witness").unwrap();
        let (gaps, eff, total) = minimal_gaps(&t, &u, &w, 3, false, true, false, false, None);
        assert_eq!(eff, 3);
        assert_eq!(total, 2);
        assert_eq!(gaps.len(), 2);
        assert_eq!(gaps[0].literals, vec![("p2".into(), true)]);
        assert_eq!(gaps[0].target_count, 2);
        assert_eq!(gaps[1].literals, vec![("p0".into(), true), ("p1".into(), true)]);
        assert_eq!(gaps[1].target_count, 1);

        // Cover mode: single gap (p2=true) covers BOTH unresolved rows!
        let (cov, _, _) = minimal_gaps(&t, &u, &w, 3, true, true, true, false, None);
        assert_eq!(cov.len(), 1);
        assert_eq!(cov[0].marginal_count, 2);
        assert_eq!(cov[0].cumulative_count, 2);

        // Witness targets: 111 closes BOTH minimal gaps (p2=true AND p0=true,p1=true)!
        let (wts, _, tg) = witness_targets(&t, &u, &w, 3, true, 10);
        assert_eq!(tg, 2);
        assert_eq!(wts.len(), 1);
        assert_eq!(wts[0].pattern, "111");
        assert_eq!(wts[0].gaps_closed, 2);
    }

    #[test]
    fn test_neighbors_and_generators() {
        // ZFC witnesses: 100, 010. Unresolved: 110 (meet-irreducible!), 000 (= 100 & 010? Wait: 100 & 010 = 000 -> reducible!).
        // Better: ZFC witnesses 101, 011; unresolved 111 (irreducible) and 110 (irreducible) and 001 (= 101 & 011 -> reducible).
        let t = make_study(&[
            ("101", RowStatus::ZfcWitness),
            ("011", RowStatus::ZfcWitness),
            ("111", RowStatus::Unresolved),
            ("001", RowStatus::Unresolved),
        ]);
        let u = t.status_preset("unresolved").unwrap();
        let w = t.status_preset("zfc_witness").unwrap();

        let nb = neighbors(&t, &u, &w, 1, 10, 2);
        assert_eq!(nb.total_target, 2);
        assert_eq!(nb.within_max_dist, 2);
        assert_eq!(nb.distance_histogram, vec![(1, 2)]);

        // Under AND: 001 = 101 & 011 is reducible (not irreducible); 111 is irreducible!
        let gen = generators(&t, &u, &w, "and", false, 10).unwrap();
        assert_eq!(gen.irreducible_count, 1);
        assert_eq!(gen.rows[0].pattern, "111");
        assert!(gen.rows[0].irreducible);
    }
}
