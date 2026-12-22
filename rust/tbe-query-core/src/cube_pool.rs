//! Exact bitset + CDCL SAT branch-and-bound for `full_cubes.Pool._grow`.
//!
//! Operates over flat multi-word `u64` bitsets (one bit per row in the ternary matrix)
//! and `crate::sat::SatSolver` with Sinz sequential-counter cardinality constraints so
//! `Pool.grow()`, `Pool.maxima()`, and `Pool.layer()` run without Python↔SAT boundary
//! crossings or arbitrary-precision Python integer churn.

use std::collections::BTreeSet;

use crate::sat::{Lit, SatSolver, SolveResult};

#[derive(Clone)]
struct BitSet {
    words: Vec<u64>,
}

impl BitSet {
    #[inline]
    fn from_le_bytes(bytes: &[u8], n_words: usize) -> Self {
        let mut words = vec![0u64; n_words];
        for (i, chunk) in bytes.chunks(8).enumerate() {
            if i >= n_words {
                break;
            }
            let mut arr = [0u8; 8];
            arr[..chunk.len()].copy_from_slice(chunk);
            words[i] = u64::from_le_bytes(arr);
        }
        Self { words }
    }

    #[inline]
    fn all_ones(n_bits: usize, n_words: usize) -> Self {
        let mut words = vec![0u64; n_words];
        let full = n_bits / 64;
        for w in &mut words[..full] {
            *w = !0u64;
        }
        let rem = n_bits % 64;
        if rem > 0 && full < n_words {
            words[full] = (1u64 << rem) - 1;
        }
        Self { words }
    }

    #[inline]
    fn is_nonempty(&self) -> bool {
        self.words.iter().any(|&w| w != 0)
    }

    #[inline]
    fn intersects(&self, other: &Self) -> bool {
        self.words
            .iter()
            .zip(&other.words)
            .any(|(&a, &b)| (a & b) != 0)
    }

    #[inline]
    fn and_into(&self, other: &Self, out: &mut Self) {
        for ((&a, &b), o) in self.words.iter().zip(&other.words).zip(&mut out.words) {
            *o = a & b;
        }
    }

    #[inline]
    fn bitand(&self, other: &Self) -> Self {
        Self {
            words: self
                .words
                .iter()
                .zip(&other.words)
                .map(|(&a, &b)| a & b)
                .collect(),
        }
    }

    #[inline]
    fn bitand_assign(&mut self, other: &Self) {
        for (a, &b) in self.words.iter_mut().zip(&other.words) {
            *a &= b;
        }
    }
}

/// Add Sinz sequential counter encoding `sum(lits) >= bound` to `sat`.
fn add_atleast(sat: &mut SatSolver, lits: &[Lit], bound: usize) {
    let m = lits.len();
    if bound == 0 {
        return;
    }
    if bound > m {
        sat.add_clause(Vec::new());
        return;
    }
    let u = m - bound; // at most `u` of `!lits[i]` may be true
    if u == 0 {
        for &l in lits {
            sat.add_clause(vec![l]);
        }
        return;
    }
    // x_i = !lits[i]; constrain sum(x_i) <= u.
    let xs: Vec<Lit> = lits.iter().map(|l| l.not()).collect();
    // Allocate s[i][j] for 0 <= i < m - 1, 0 <= j < u.
    let base = sat.num_vars();
    sat.reserve_vars((m - 1) * u);
    let s = |i: usize, j: usize| -> usize { base + i * u + j };

    // i = 0
    sat.add_clause(vec![xs[0].not(), Lit::pos(s(0, 0))]);
    for j in 1..u {
        sat.add_clause(vec![Lit::neg(s(0, j))]);
    }
    // 1 <= i < m - 1
    for i in 1..(m - 1) {
        sat.add_clause(vec![xs[i].not(), Lit::pos(s(i, 0))]);
        sat.add_clause(vec![Lit::neg(s(i - 1, 0)), Lit::pos(s(i, 0))]);
        for j in 1..u {
            sat.add_clause(vec![
                xs[i].not(),
                Lit::neg(s(i - 1, j - 1)),
                Lit::pos(s(i, j)),
            ]);
            sat.add_clause(vec![Lit::neg(s(i - 1, j)), Lit::pos(s(i, j))]);
        }
        sat.add_clause(vec![xs[i].not(), Lit::neg(s(i - 1, u - 1))]);
    }
    // i = m - 1
    sat.add_clause(vec![xs[m - 1].not(), Lit::neg(s(m - 2, u - 1))]);
}

/// Partition axes into cliques of pairwise incompatibility (same greedy rule as `full_cubes._partition`).
fn partition_conflicts(conflicts: &[Vec<bool>]) -> Vec<Vec<usize>> {
    let n = conflicts.len();
    let mut left: Vec<bool> = vec![true; n];
    let mut remaining_left = n;
    let mut groups: Vec<Vec<usize>> = Vec::new();
    let mut choices: Vec<usize> = Vec::with_capacity(n);
    while remaining_left > 0 {
        choices.clear();
        for (i, &avail) in left.iter().enumerate() {
            if avail {
                choices.push(i);
            }
        }
        let mut group = Vec::new();
        while !choices.is_empty() {
            let mut best_i = choices[0];
            let mut best_deg = usize::MAX;
            for &j in &choices {
                let row = &conflicts[j];
                let deg = choices.iter().filter(|&&c| row[c]).count();
                if deg < best_deg {
                    best_deg = deg;
                    best_i = j;
                }
            }
            group.push(best_i);
            left[best_i] = false;
            remaining_left -= 1;
            let row = &conflicts[best_i];
            choices.retain(|&c| row[c]);
        }
        groups.push(group);
    }
    groups
}

/// Shrink an empty intersection `source & AND_{i in indices} neutral[i] == 0` by deletion.
fn empty_intersection(source: &BitSet, indices: &[usize], neutral: &[BitSet]) -> Vec<usize> {
    let mut prefixes: Vec<BitSet> = Vec::with_capacity(indices.len() + 1);
    prefixes.push(source.clone());
    for &i in indices {
        let next = prefixes.last().unwrap().bitand(&neutral[i]);
        prefixes.push(next);
    }
    let mut kept = Vec::new();
    let mut suffix = source.clone();
    for (&i, before) in indices.iter().rev().zip(prefixes[..indices.len()].iter().rev()) {
        if before.intersects(&suffix) {
            kept.push(i);
            suffix.bitand_assign(&neutral[i]);
        }
    }
    kept
}

/// Minimal failures of size two and three.
fn small_conflicts(
    bases: &[BitSet],
    neutral: &[BitSet],
    changes: &[BitSet],
) -> (Vec<Vec<usize>>, Vec<Vec<bool>>) {
    let n = neutral.len();
    let mut conflicts = vec![vec![false; n]; n];
    let mut cuts: Vec<Vec<usize>> = Vec::new();
    let mut neighbours: Vec<Vec<usize>> = vec![Vec::new(); n];
    let mut common = BitSet {
        words: vec![0u64; neutral.first().map_or(0, |b| b.words.len())],
    };
    let mut left = common.clone();
    let mut right = common.clone();
    for i in 0..n {
        for j in (i + 1)..n {
            neutral[i].and_into(&neutral[j], &mut common);
            if changes[i].intersects(&neutral[j])
                && changes[j].intersects(&neutral[i])
                && bases.iter().all(|w| common.intersects(w))
            {
                neighbours[i].push(j);
            } else {
                conflicts[i][j] = true;
                conflicts[j][i] = true;
                cuts.push(vec![i, j]);
            }
        }
    }
    let mut old: Vec<BitSet> = Vec::with_capacity(bases.len());
    for i in 0..n {
        let later = &neighbours[i];
        if later.len() < 2 {
            continue;
        }
        for (pos_j, &j) in later.iter().enumerate() {
            neutral[i].and_into(&neutral[j], &mut common);
            changes[i].and_into(&neutral[j], &mut left);
            changes[j].and_into(&neutral[i], &mut right);
            old.clear();
            for w in bases {
                old.push(common.bitand(w));
            }
            let nb_j = &neighbours[j];
            for &k in &later[pos_j + 1..] {
                if nb_j.binary_search(&k).is_err() {
                    continue;
                }
                let nk = &neutral[k];
                if !(common.intersects(&changes[k])
                    && left.intersects(nk)
                    && right.intersects(nk)
                    && old.iter().all(|w| nk.intersects(w)))
                {
                    cuts.push(vec![i, j, k]);
                }
            }
        }
    }
    (cuts, conflicts)
}

pub struct GrowResult {
    /// Selected axis indices (in `0..n_axes`, sorted) of the best found cube (empty if none beat `init_best_len`).
    pub best: Option<Vec<usize>>,
    /// All tied/layer axis-index tuples (each sorted) if `collect_ties` was true.
    pub ties: Vec<Vec<usize>>,
    /// Number of search tree nodes visited.
    pub visited: usize,
}

/// Exhaustive branch-and-bound equivalent to `full_cubes.Pool._grow(..., nodes=None)` over `axes`.
///
/// `n_rows`: number of rows in the pool (for `all_ones` initial `chosen_neutral`).
/// `root_witnesses`: little-endian byte masks of `root.witnesses`.
/// `neutral`, `changes`: little-endian byte masks of `neutral[i]` and `changes[i]` for each axis `i`.
/// `n_required`: `len(required)`.
/// `init_best_extra`: initial `len(best.properties) - len(required)` (0 when `layer.is_some()`).
/// `layer`: `Some(target_extra)` where `target_extra = layer - len(required)`, or `None`.
/// `collect_ties`: whether `ties` set is being collected (`maxima` / `layer`).
#[allow(clippy::too_many_arguments)]
pub fn grow_exhaustive(
    n_rows: usize,
    root_witnesses_bytes: &[&[u8]],
    neutral_bytes: &[&[u8]],
    changes_bytes: &[&[u8]],
    init_best_extra: usize,
    layer_extra: Option<usize>,
    collect_ties: bool,
) -> GrowResult {
    let n_axes = neutral_bytes.len();
    let n_words = n_rows.div_ceil(64).max(1);
    let root_witnesses: Vec<BitSet> = root_witnesses_bytes
        .iter()
        .map(|b| BitSet::from_le_bytes(b, n_words))
        .collect();
    let neutral: Vec<BitSet> = neutral_bytes
        .iter()
        .map(|b| BitSet::from_le_bytes(b, n_words))
        .collect();
    let changes: Vec<BitSet> = changes_bytes
        .iter()
        .map(|b| BitSet::from_le_bytes(b, n_words))
        .collect();

    let (cuts, conflicts) = small_conflicts(&root_witnesses, &neutral, &changes);
    let bins = partition_conflicts(&conflicts);

    let mut sat = SatSolver::new();
    // Variables 0..n_axes are axes; n_axes..n_axes + bins.len() are bin indicators.
    sat.ensure_vars(n_axes + bins.len());
    for cut in cuts {
        sat.add_clause(cut.into_iter().map(Lit::neg).collect());
    }
    let indicators: Vec<Lit> = (0..bins.len()).map(|b| Lit::pos(n_axes + b)).collect();
    for (b, group) in bins.iter().enumerate() {
        let mut clause = Vec::with_capacity(group.len() + 1);
        clause.push(Lit::neg(n_axes + b));
        for &i in group {
            clause.push(Lit::pos(i));
        }
        sat.add_clause(clause);
    }

    struct State<'a> {
        n_axes: usize,
        n_words: usize,
        root_witnesses: &'a [BitSet],
        neutral: &'a [BitSet],
        changes: &'a [BitSet],
        indicators: &'a [Lit],
        layer_extra: Option<usize>,
        collect_ties: bool,
        sat: SatSolver,
        best_extra: usize,
        best_chosen: Option<Vec<usize>>,
        ties: BTreeSet<Vec<usize>>,
        visited: usize,
        last_bound: usize,
    }

    impl State<'_> {
        #[inline]
        fn target_extra(&self) -> usize {
            match self.layer_extra {
                Some(l) => l,
                None => self.best_extra + usize::from(!self.collect_ties),
            }
        }

        fn improve(&mut self) {
            let need = self.target_extra();
            if need <= self.last_bound {
                return;
            }
            self.last_bound = need;
            add_atleast(&mut self.sat, self.indicators, need);
        }

        fn learn(&mut self, indices: &[usize], witnesses: &[BitSet]) {
            let n_root = self.root_witnesses.len();
            for (j, mask) in witnesses.iter().enumerate() {
                if mask.is_nonempty() {
                    continue;
                }
                let cut = if j < n_root {
                    empty_intersection(&self.root_witnesses[j], indices, self.neutral)
                } else {
                    let pos = j - n_root;
                    let i = indices[pos];
                    let mut others = Vec::with_capacity(indices.len() - 1);
                    others.extend_from_slice(&indices[..pos]);
                    others.extend_from_slice(&indices[pos + 1..]);
                    let mut c = vec![i];
                    c.extend(empty_intersection(&self.changes[i], &others, self.neutral));
                    c
                };
                self.sat.add_clause(cut.into_iter().map(Lit::neg).collect());
            }
        }

        fn visit(
            &mut self,
            witnesses: &[BitSet],
            chosen: &mut Vec<usize>,
            remaining: &[usize],
            chosen_neutral: &BitSet,
        ) {
            let size = chosen.len();
            if self.layer_extra == Some(size) {
                let mut key = chosen.clone();
                key.sort_unstable();
                self.ties.insert(key);
                return;
            }
            if self.layer_extra.is_none() && size > self.best_extra {
                self.best_extra = size;
                let mut key = chosen.clone();
                key.sort_unstable();
                self.best_chosen = Some(key);
                self.improve();
                if self.collect_ties {
                    self.ties.clear();
                }
            }
            if self.layer_extra.is_none() && self.collect_ties && size == self.best_extra && size > 0 {
                let mut key = chosen.clone();
                key.sort_unstable();
                self.ties.insert(key);
            }
            if remaining.is_empty() || size + remaining.len() < self.target_extra() {
                return;
            }
            self.visited += 1;

            let mut children: Vec<usize> = Vec::with_capacity(remaining.len());
            let mut child_witnesses: Vec<Vec<BitSet>> = Vec::with_capacity(remaining.len());
            let mut failed_indices: Vec<usize> = Vec::with_capacity(chosen.len() + 1);
            let mut nw: Vec<BitSet> = Vec::with_capacity(witnesses.len() + 1);
            for &i in remaining {
                let ni = &self.neutral[i];
                let chg = self.changes[i].bitand(chosen_neutral);
                if chg.is_nonempty() {
                    nw.clear();
                    let mut all_ok = true;
                    for w in witnesses {
                        let m = w.bitand(ni);
                        if !m.is_nonempty() {
                            all_ok = false;
                        }
                        nw.push(m);
                    }
                    nw.push(chg);
                    if all_ok {
                        children.push(i);
                        child_witnesses.push(std::mem::take(&mut nw));
                    } else {
                        failed_indices.clear();
                        failed_indices.extend_from_slice(chosen);
                        failed_indices.push(i);
                        self.learn(&failed_indices, &nw);
                    }
                } else {
                    nw.clear();
                    for w in witnesses {
                        nw.push(w.bitand(ni));
                    }
                    nw.push(BitSet {
                        words: vec![0u64; self.n_words],
                    });
                    failed_indices.clear();
                    failed_indices.extend_from_slice(chosen);
                    failed_indices.push(i);
                    self.learn(&failed_indices, &nw);
                }
            }

            if children.is_empty() || size + children.len() < self.target_extra() {
                return;
            }

            let mut in_chosen_or_child = vec![false; self.n_axes];
            for &i in chosen.iter() {
                in_chosen_or_child[i] = true;
            }
            for &i in &children {
                in_chosen_or_child[i] = true;
            }
            let mut assumptions: Vec<Lit> = Vec::with_capacity(self.n_axes);
            for &i in chosen.iter() {
                assumptions.push(Lit::pos(i));
            }
            for (i, &keep) in in_chosen_or_child.iter().enumerate() {
                if !keep {
                    assumptions.push(Lit::neg(i));
                }
            }

            while !children.is_empty() && size + children.len() >= self.target_extra() {
                if !matches!(self.sat.solve(&assumptions), SolveResult::Sat) {
                    break;
                }
                let i = children.pop().unwrap();
                let cw = child_witnesses.pop().unwrap();
                chosen.push(i);
                let next_neutral = chosen_neutral.bitand(&self.neutral[i]);
                self.visit(&cw, chosen, &children, &next_neutral);
                chosen.pop();
                assumptions.push(Lit::neg(i));
            }
        }
    }

    let mut state = State {
        n_axes,
        n_words,
        root_witnesses: &root_witnesses,
        neutral: &neutral,
        changes: &changes,
        indicators: &indicators,
        layer_extra,
        collect_ties,
        sat,
        best_extra: init_best_extra,
        best_chosen: None,
        ties: BTreeSet::new(),
        visited: 0,
        last_bound: 0,
    };
    state.improve();
    let mut order: Vec<usize> = (0..n_axes).collect();
    // Same ordering as Python: sorted by -len(conflicts[i]) then reversed.
    order.sort_by_key(|&i| {
        let deg = conflicts[i].iter().filter(|&&c| c).count();
        std::cmp::Reverse(deg)
    });
    order.reverse();
    let all_rows = BitSet::all_ones(n_rows, n_words);
    let mut chosen = Vec::with_capacity(n_axes);
    state.visit(&root_witnesses, &mut chosen, &order, &all_rows);

    GrowResult {
        best: state.best_chosen,
        ties: state.ties.into_iter().collect(),
        visited: state.visited,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn mask_bytes(bits: u64) -> Vec<u8> {
        bits.to_le_bytes().to_vec()
    }

    #[test]
    fn exhaustive_matches_brute_force_small() {
        // 4 axes, 6 rows:
        // row 0: 0000 (neutral for all 4)
        // row 1: 1000 (changes axis 0, neutral 1,2,3)
        // row 2: 0100 (changes axis 1, neutral 0,2,3)
        // row 3: 0010 (changes axis 2, neutral 0,1,3)
        // row 4: 0001 (changes axis 3, neutral 0,1,2) -> drop neutral on 0 so {0,3} incompatible
        // row 4: ?001
        // neutral masks (bit r = 1 iff row r has '0'):
        // axis 0: rows 0,2,3 -> 0b001101
        // axis 1: rows 0,1,3,4 -> 0b011011
        // axis 2: rows 0,1,2,4 -> 0b010111
        // axis 3: rows 0,1,2,3 -> 0b001111
        // changed masks:
        // axis 0: row 1 -> 0b000010
        // axis 1: row 2 -> 0b000100
        // axis 2: row 3 -> 0b001000
        // axis 3: row 4 -> 0b010000
        let root_b = mask_bytes(0b011111);
        let n0 = mask_bytes(0b001101);
        let n1 = mask_bytes(0b011011);
        let n2 = mask_bytes(0b010111);
        let n3 = mask_bytes(0b001111);
        let c0 = mask_bytes(0b000010);
        let c1 = mask_bytes(0b000100);
        let c2 = mask_bytes(0b001000);
        let c3 = mask_bytes(0b010000);
        let r = grow_exhaustive(
            5,
            &[root_b.as_slice()],
            &[n0.as_slice(), n1.as_slice(), n2.as_slice(), n3.as_slice()],
            &[c0.as_slice(), c1.as_slice(), c2.as_slice(), c3.as_slice()],
            0,
            None,
            true,
        );
        // Maximum sets of size 3: {0,1,2} and {1,2,3}
        assert_eq!(r.ties, vec![vec![0, 1, 2], vec![1, 2, 3]]);
        assert!(r.visited > 0);

        let l2 = grow_exhaustive(
            5,
            &[root_b.as_slice()],
            &[n0.as_slice(), n1.as_slice(), n2.as_slice(), n3.as_slice()],
            &[c0.as_slice(), c1.as_slice(), c2.as_slice(), c3.as_slice()],
            0,
            Some(2),
            true,
        );
        // All compatible pairs except {0,3}: 5 pairs
        assert_eq!(
            l2.ties,
            vec![vec![0, 1], vec![0, 2], vec![1, 2], vec![1, 3], vec![2, 3]]
        );
    }
}
