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
        let open_problem = mask.and_count(&table.open_problem_bits);
        Self {
            total: zfc_witness + independent + cond_witness_only + cond_refuted_only + unresolved,
            zfc_witness,
            independent,
            cond_witness_only,
            cond_refuted_only,
            unresolved,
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
}

pub fn pairs(
    table: &StudyTable,
    mask: &BitSet,
    ref_mask: Option<&BitSet>,
    prop_indices: Option<&[usize]>,
    sort: &str,
    only_missing_witness: bool,
    top: Option<usize>,
) -> Result<Vec<PairRow>, String> {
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
                (true, true, tt, rtt),
                (true, false, tf, rtf),
                (false, true, ft, rft),
                (false, false, ff, rff),
            ];
            let mut max_miss = 0usize;
            let mut max_miss_cell = None;
            let mut zero_cells = 0u8;
            for (va, vb, cnt, rcnt) in cells {
                if cnt == 0 {
                    zero_cells += 1;
                }
                if rcnt == 0 && cnt > max_miss {
                    max_miss = cnt;
                    max_miss_cell = Some((va, vb));
                }
            }

            if only_missing_witness && max_miss == 0 {
                continue;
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
        _ => {
            return Err(format!(
                "unknown pairs sort {sort:?}; expected index, impact, mi, entropy, imbalance, or max_cell"
            ));
        }
    }

    if let Some(limit) = top {
        out.truncate(limit);
    }
    Ok(out)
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
    let mut groups: BTreeMap<Vec<bool>, (usize, [usize; 6])> = BTreeMap::new();

    // Visit every row in `scope_mask | selected_mask` once.
    let union = scope_mask.or(selected_mask);
    for r in union.iter_ones() {
        let key: Vec<bool> = prop_indices.iter().map(|&p| table.row_prop(r, p)).collect();
        let entry = groups.entry(key).or_insert((0, [0; 6]));
        if selected_mask.get(r) {
            entry.0 += 1;
        }
        if scope_mask.get(r) {
            entry.1[table.row_statuses[r].as_index()] += 1;
            if table.open_problem_bits.get(r) {
                entry.1[5] += 1;
            }
        }
    }

    let mut out: Vec<GroupRow> = groups
        .into_iter()
        .map(|(assignment, (sel, st))| {
            let breakdown = StatusCounts {
                total: st[0] + st[1] + st[2] + st[3] + st[4],
                zfc_witness: st[0],
                independent: st[1],
                cond_witness_only: st[2],
                cond_refuted_only: st[3],
                unresolved: st[4],
                open_problem: st[5],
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
    pub target_count: usize,
    pub target_frac: f64,
    pub size: usize,
    /// True if consistent with all ZFC witnesses (zero ZFC witnesses have this combination).
    pub zfc_safe: bool,
    /// True if consistent with all witnesses (ZFC, independent, and conditional).
    pub all_witnesses_safe: bool,
}

/// Enumerate minimal combinations of size `1..=max_size` present in `target_mask` with zero rows
/// in `witness_mask`, where every proper subset IS present in `witness_mask`.
pub fn minimal_gaps(
    table: &StudyTable,
    target_mask: &BitSet,
    witness_mask: &BitSet,
    max_size: usize,
    rank_by_impact: bool,
    top: Option<usize>,
) -> Vec<MinimalGap> {
    let total_target = target_mask.count();
    if total_target == 0 || max_size == 0 {
        return Vec::new();
    }

    let zfc_mask = &table.status_bits[RowStatus::ZfcWitness.as_index()];
    let all_wit_mask = table.status_preset("witnessed").unwrap();
    let n = table.num_props();

    // Literal encoding: `lit = 2 * prop_idx + (if val { 1 } else { 0 })`.
    let lit_bs = |lit: usize| -> &BitSet {
        let p = lit >> 1;
        if lit & 1 == 1 {
            &table.pos[p]
        } else {
            &table.neg[p]
        }
    };

    // Keep track of all discovered minimal gaps (as sorted literal tuples) for fast subset pruning.
    let mut found_sets: Vec<HashSet<Vec<usize>>> = vec![HashSet::new(); max_size + 1];
    let mut raw_gaps: Vec<(Vec<usize>, usize)> = Vec::new();

    // Level-wise BFS/DFS over sizes 1..=max_size so all smaller gaps are known when checking minimality.
    // Carry `(lits, t_mask, w_mask)` for witnessed prefixes that still intersect `target_mask`.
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
                        // Check minimality: no (sz-1)-subset may already be a gap (i.e. unwitnessed).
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
                                // Check directly whether `sub` is unwitnessed (equivalent to containing
                                // a smaller gap, and O(sz * words) with zero false negatives).
                                if found_sets[sz - 1].contains(&sub) {
                                    minimal = false;
                                    break 'check;
                                }
                                // Even if `sub` wasn't minimal itself, it could contain a smaller gap.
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
                            raw_gaps.push((cand, t_cnt));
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

    let mut out: Vec<MinimalGap> = raw_gaps
        .into_iter()
        .map(|(lits, t_cnt)| {
            let mut z_m = zfc_mask.clone();
            let mut a_m = all_wit_mask.clone();
            for &l in &lits {
                let bs = lit_bs(l);
                z_m.and_assign(bs);
                a_m.and_assign(bs);
            }
            let named = lits
                .iter()
                .map(|&l| (table.properties[l >> 1].clone(), (l & 1) == 1))
                .collect::<Vec<_>>();
            MinimalGap {
                size: named.len(),
                literals: named,
                target_count: t_cnt,
                target_frac: t_cnt as f64 / total_target as f64,
                zfc_safe: z_m.is_empty(),
                all_witnesses_safe: a_m.is_empty(),
            }
        })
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

    if let Some(limit) = top {
        out.truncate(limit);
    }
    out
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

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RowDetail {
    pub index: usize,
    pub pattern: String,
    pub status: String,
    pub open_problems: Vec<String>,
    pub zfc_recipe: Option<String>,
    pub cond_witnesses: Vec<(Vec<String>, String)>,
    pub cond_refutations: Vec<(Vec<String>, String)>,
}

pub fn list_rows(
    table: &StudyTable,
    mask: &BitSet,
    limit: Option<usize>,
    offset: usize,
) -> Vec<RowDetail> {
    let iter = mask.iter_ones().skip(offset);
    let indices: Vec<usize> = match limit {
        Some(l) => iter.take(l).collect(),
        None => iter.collect(),
    };
    indices
        .into_iter()
        .map(|r| {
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
            RowDetail {
                index: r,
                pattern: table.row_pattern(r),
                status: table.row_statuses[r].as_str().to_string(),
                open_problems: table.open_problems.get(&r).cloned().unwrap_or_default(),
                zfc_recipe: table.zfc_recipes.get(&r).cloned(),
                cond_witnesses,
                cond_refutations,
            }
        })
        .collect()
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
        let ps = pairs(&t, &u, None, None, "index", false, None).unwrap();
        assert_eq!(ps.len(), 3);
        // p0, p1 on unresolved rows: {001, 011, 110} -> TT=1(110), TF=0, FT=1(011), FF=1(001)
        assert_eq!((ps[0].tt, ps[0].tf, ps[0].ft, ps[0].ff), (1, 0, 1, 1));
        assert_eq!(ps[0].zero_cells, 1);
        // p0, p2 on unresolved rows: {001, 011, 110} -> TT=0, TF=1(110), FT=2(001,011), FF=0
        assert_eq!((ps[1].tt, ps[1].tf, ps[1].ft, ps[1].ff), (0, 1, 2, 0));
        // Witnessed rows: {000, 010, 100, 111}. For (p0, p2), FT=(0,1) has 0 witnesses!
        assert_eq!(ps[1].ref_ft, 0);
        assert_eq!(ps[1].max_missing_witness_count, 2);
        assert_eq!(ps[1].max_missing_witness_cell, Some((false, true)));
    }

    #[test]
    fn test_minimal_gaps() {
        let t = make_study(&[
            ("000", RowStatus::ZfcWitness),
            ("010", RowStatus::ZfcWitness),
            ("100", RowStatus::ZfcWitness),
            ("111", RowStatus::Unresolved),
            ("011", RowStatus::Unresolved),
        ]);
        let u = t.status_preset("unresolved").unwrap();
        let w = t.status_preset("zfc_witness").unwrap();
        let gaps = minimal_gaps(&t, &u, &w, 3, false, None);
        // Singletons: p2=true never occurs in witnesses -> size-1 gap (p2=true) covering both unresolved rows!
        // Size-2: (p0=true, p1=true) occurs in 111, never in witnesses, and both p0=true and p1=true are witnessed!
        assert_eq!(gaps.len(), 2);
        assert_eq!(gaps[0].literals, vec![("p2".into(), true)]);
        assert_eq!(gaps[0].target_count, 2);
        assert_eq!(gaps[1].literals, vec![("p0".into(), true), ("p1".into(), true)]);
        assert_eq!(gaps[1].target_count, 1);
    }
}
