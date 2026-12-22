//! Columnar bitset table representing a study's candidate rows and their resolution status.

use std::collections::{BTreeMap, HashMap};

use serde::{Deserialize, Serialize};

use crate::bitset::BitSet;

/// Mutually exclusive primary resolution status for every ZFC-consistent candidate row.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[repr(u8)]
pub enum RowStatus {
    /// Realised in ZFC by a Lean-verified witness (named space, operator recipe, or solution).
    ZfcWitness = 0,
    /// Both witnessed under a jointly consistent axiom context and refuted under a jointly
    /// consistent axiom context.
    Independent = 1,
    /// Witnessed under >= 1 consistent axiom context; no ZFC witness and no opposing refutation.
    CondWitnessOnly = 2,
    /// Refuted under >= 1 consistent axiom context; no ZFC witness and no opposing witness.
    CondRefutedOnly = 3,
    /// No ZFC witness, no conditional witness, no conditional refutation, and not pending.
    Unresolved = 4,
    /// None of the above, but proved equivalent to the existence of one of the T0 rows in
    /// `pending_on` (an empty list means that no T0 row is possible, so neither is this one).
    Pending = 5,
}

impl RowStatus {
    pub const ALL: [RowStatus; 6] = [
        RowStatus::ZfcWitness,
        RowStatus::Independent,
        RowStatus::CondWitnessOnly,
        RowStatus::CondRefutedOnly,
        RowStatus::Unresolved,
        RowStatus::Pending,
    ];

    #[inline]
    pub fn as_index(self) -> usize {
        self as usize
    }

    pub fn as_str(self) -> &'static str {
        match self {
            RowStatus::ZfcWitness => "zfc_witness",
            RowStatus::Independent => "independent",
            RowStatus::CondWitnessOnly => "cond_witness_only",
            RowStatus::CondRefutedOnly => "cond_refuted_only",
            RowStatus::Unresolved => "unresolved",
            RowStatus::Pending => "pending",
        }
    }

    pub fn from_u8(v: u8) -> Option<Self> {
        match v {
            0 => Some(RowStatus::ZfcWitness),
            1 => Some(RowStatus::Independent),
            2 => Some(RowStatus::CondWitnessOnly),
            3 => Some(RowStatus::CondRefutedOnly),
            4 => Some(RowStatus::Unresolved),
            5 => Some(RowStatus::Pending),
            _ => None,
        }
    }
}

/// Raw row record used when constructing a `StudyTable`.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct RowInput {
    /// Bit pattern string of length `n` (`'0'` / `'1'`), bit `i` = property `i`.
    pub pattern: String,
    pub status: RowStatus,
    pub open_problems: Vec<String>,
    pub witness_ctx_ids: Vec<u32>,
    pub refute_ctx_ids: Vec<u32>,
    pub zfc_recipe: Option<String>,
    pub cond_witnesses: Vec<(u32, String)>,
    pub cond_refutations: Vec<(u32, String)>,
    /// Patterns of the T0 rows a pending row waits for.
    pub pending_on: Vec<String>,
}

/// Serializable study table with precomputed columnar bitsets.
#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct StudyTable {
    pub id: String,
    pub name: String,
    pub mode: String,
    pub properties: Vec<String>,
    pub ambient: Vec<String>,
    pub order: i32,
    pub in_progress: bool,
    pub allow_unresolved: bool,
    pub num_rows: usize,
    /// Packed row bits: `words_per_row` u64 words per candidate row.
    pub words_per_row: usize,
    pub row_bits: Vec<u64>,
    /// Primary status per row (length `num_rows`).
    pub row_statuses: Vec<RowStatus>,
    /// Consistent axiom contexts referenced by this study.
    pub axiom_contexts: Vec<Vec<String>>,
    /// Sparse per-row metadata (only populated for rows that have it).
    pub open_problems: BTreeMap<usize, Vec<String>>,
    pub zfc_recipes: BTreeMap<usize, String>,
    pub cond_witnesses: BTreeMap<usize, Vec<(u32, String)>>,
    pub cond_refutations: BTreeMap<usize, Vec<(u32, String)>>,
    pub pending_on: BTreeMap<usize, Vec<String>>,

    // Columnar bitsets (length `num_rows` each)
    pub pos: Vec<BitSet>,
    pub neg: Vec<BitSet>,
    pub status_bits: [BitSet; 6],
    pub open_problem_bits: BitSet,
    pub witness_ctx_bits: Vec<BitSet>,
    pub refute_ctx_bits: Vec<BitSet>,

    // Lookup maps (rebuilt on load if needed; cheap to serialize too)
    pub prop_index: HashMap<String, usize>,
    pub axiom_to_ctxs: HashMap<String, Vec<usize>>,
    pub problem_to_bits: HashMap<String, BitSet>,
}

impl StudyTable {
    #[allow(clippy::too_many_arguments)]
    pub fn build(
        id: String,
        name: String,
        mode: String,
        properties: Vec<String>,
        ambient: Vec<String>,
        order: i32,
        in_progress: bool,
        allow_unresolved: bool,
        axiom_contexts: Vec<Vec<String>>,
        rows: Vec<RowInput>,
    ) -> Result<Self, String> {
        let n = properties.len();
        let num_rows = rows.len();
        let words_per_row = (n + 63) / 64;

        let mut prop_index = HashMap::with_capacity(n);
        for (i, p) in properties.iter().enumerate() {
            if prop_index.insert(p.clone(), i).is_some() {
                return Err(format!("duplicate property {p:?} in study {id:?}"));
            }
        }

        let mut row_bits = vec![0u64; num_rows * words_per_row];
        let mut row_statuses = Vec::with_capacity(num_rows);
        let mut pos = vec![BitSet::empty(num_rows); n];
        let mut neg = vec![BitSet::empty(num_rows); n];
        let mut status_bits = [
            BitSet::empty(num_rows),
            BitSet::empty(num_rows),
            BitSet::empty(num_rows),
            BitSet::empty(num_rows),
            BitSet::empty(num_rows),
            BitSet::empty(num_rows),
        ];
        let mut open_problem_bits = BitSet::empty(num_rows);
        let mut witness_ctx_bits = vec![BitSet::empty(num_rows); axiom_contexts.len()];
        let mut refute_ctx_bits = vec![BitSet::empty(num_rows); axiom_contexts.len()];
        let mut open_problems = BTreeMap::new();
        let mut zfc_recipes = BTreeMap::new();
        let mut cond_witnesses = BTreeMap::new();
        let mut cond_refutations = BTreeMap::new();
        let mut pending_on = BTreeMap::new();
        let mut problem_to_bits: HashMap<String, BitSet> = HashMap::new();

        for (r_idx, r) in rows.into_iter().enumerate() {
            let bytes = r.pattern.as_bytes();
            if bytes.len() != n {
                return Err(format!(
                    "row {r_idx} in study {id:?} has length {}, expected {n}",
                    bytes.len()
                ));
            }
            let base = r_idx * words_per_row;
            for (p_idx, &b) in bytes.iter().enumerate() {
                match b {
                    b'1' => {
                        row_bits[base + (p_idx >> 6)] |= 1u64 << (p_idx & 63);
                        pos[p_idx].set(r_idx);
                    }
                    b'0' => {
                        neg[p_idx].set(r_idx);
                    }
                    _ => {
                        return Err(format!(
                            "invalid pattern char {:?} in study {id:?} row {r_idx}",
                            b as char
                        ));
                    }
                }
            }
            row_statuses.push(r.status);
            status_bits[r.status.as_index()].set(r_idx);

            if !r.open_problems.is_empty() {
                open_problem_bits.set(r_idx);
                for pid in &r.open_problems {
                    problem_to_bits
                        .entry(pid.clone())
                        .or_insert_with(|| BitSet::empty(num_rows))
                        .set(r_idx);
                }
                open_problems.insert(r_idx, r.open_problems);
            }
            for &cid in &r.witness_ctx_ids {
                if let Some(bs) = witness_ctx_bits.get_mut(cid as usize) {
                    bs.set(r_idx);
                }
            }
            for &cid in &r.refute_ctx_ids {
                if let Some(bs) = refute_ctx_bits.get_mut(cid as usize) {
                    bs.set(r_idx);
                }
            }
            if let Some(rec) = r.zfc_recipe {
                zfc_recipes.insert(r_idx, rec);
            }
            if !r.cond_witnesses.is_empty() {
                cond_witnesses.insert(r_idx, r.cond_witnesses);
            }
            if !r.cond_refutations.is_empty() {
                cond_refutations.insert(r_idx, r.cond_refutations);
            }
            if !r.pending_on.is_empty() {
                pending_on.insert(r_idx, r.pending_on);
            }
        }

        let mut axiom_to_ctxs: HashMap<String, Vec<usize>> = HashMap::new();
        for (cid, ctx) in axiom_contexts.iter().enumerate() {
            for ax in ctx {
                axiom_to_ctxs.entry(ax.clone()).or_default().push(cid);
            }
        }

        Ok(Self {
            id,
            name,
            mode,
            properties,
            ambient,
            order,
            in_progress,
            allow_unresolved,
            num_rows,
            words_per_row,
            row_bits,
            row_statuses,
            axiom_contexts,
            open_problems,
            zfc_recipes,
            cond_witnesses,
            cond_refutations,
            pending_on,
            pos,
            neg,
            status_bits,
            open_problem_bits,
            witness_ctx_bits,
            refute_ctx_bits,
            prop_index,
            axiom_to_ctxs,
            problem_to_bits,
        })
    }

    #[inline]
    pub fn num_props(&self) -> usize {
        self.properties.len()
    }

    #[inline]
    pub fn all_mask(&self) -> BitSet {
        BitSet::full(self.num_rows)
    }

    #[inline]
    pub fn row_prop(&self, row_idx: usize, prop_idx: usize) -> bool {
        let w = self.row_bits[row_idx * self.words_per_row + (prop_idx >> 6)];
        ((w >> (prop_idx & 63)) & 1) != 0
    }

    pub fn row_pattern(&self, row_idx: usize) -> String {
        let mut s = String::with_capacity(self.num_props());
        for p in 0..self.num_props() {
            s.push(if self.row_prop(row_idx, p) { '1' } else { '0' });
        }
        s
    }

    /// Resolve a named status preset (single status or composite preset) into a `BitSet`.
    pub fn status_preset(&self, name: &str) -> Result<BitSet, String> {
        let key = name.trim().to_ascii_lowercase().replace('-', "_");
        match key.as_str() {
            "unresolved" | "truly_unresolved" | "without_checked_resolution" => {
                Ok(self.status_bits[RowStatus::Unresolved.as_index()].clone())
            }
            "pending" => Ok(self.status_bits[RowStatus::Pending.as_index()].clone()),
            "zfc_witness" | "witness" | "zfc" => {
                Ok(self.status_bits[RowStatus::ZfcWitness.as_index()].clone())
            }
            "independent" | "ind" => {
                Ok(self.status_bits[RowStatus::Independent.as_index()].clone())
            }
            "cond_witness_only" | "cond_witness" | "conditional_only" => {
                Ok(self.status_bits[RowStatus::CondWitnessOnly.as_index()].clone())
            }
            "cond_refuted_only" | "cond_refuted" | "conditional_refuted_only" => {
                Ok(self.status_bits[RowStatus::CondRefutedOnly.as_index()].clone())
            }
            "zfc_open" | "not_zfc_settled" => {
                let mut bs = self.status_bits[RowStatus::Unresolved.as_index()].clone();
                bs.or_assign(&self.status_bits[RowStatus::CondWitnessOnly.as_index()]);
                bs.or_assign(&self.status_bits[RowStatus::CondRefutedOnly.as_index()]);
                Ok(bs)
            }
            "one_sided" | "conditional" => {
                let mut bs = self.status_bits[RowStatus::CondWitnessOnly.as_index()].clone();
                bs.or_assign(&self.status_bits[RowStatus::CondRefutedOnly.as_index()]);
                Ok(bs)
            }
            "unwitnessed" => {
                let mut bs = self.status_bits[RowStatus::Unresolved.as_index()].clone();
                bs.or_assign(&self.status_bits[RowStatus::Pending.as_index()]);
                bs.or_assign(&self.status_bits[RowStatus::CondRefutedOnly.as_index()]);
                Ok(bs)
            }
            "unrefuted" => {
                let mut bs = self.status_bits[RowStatus::Unresolved.as_index()].clone();
                bs.or_assign(&self.status_bits[RowStatus::Pending.as_index()]);
                bs.or_assign(&self.status_bits[RowStatus::CondWitnessOnly.as_index()]);
                Ok(bs)
            }
            "witnessed" | "any_witness" => {
                let mut bs = self.status_bits[RowStatus::ZfcWitness.as_index()].clone();
                bs.or_assign(&self.status_bits[RowStatus::Independent.as_index()]);
                bs.or_assign(&self.status_bits[RowStatus::CondWitnessOnly.as_index()]);
                Ok(bs)
            }
            "resolved" | "checked_resolved" => {
                Ok(self.status_bits[RowStatus::Unresolved.as_index()].not())
            }
            "candidates" | "all" => Ok(self.all_mask()),
            "open_problem" | "open" => Ok(self.open_problem_bits.clone()),
            _ => Err(format!(
                "unknown status preset {name:?}; expected one of: unresolved, pending, zfc_open, one_sided, \
                 unwitnessed, unrefuted, zfc_witness, independent, cond_witness_only, \
                 cond_refuted_only, witnessed, resolved, candidates, open_problem"
            )),
        }
    }

    pub fn prop_idx(&self, name: &str) -> Result<usize, String> {
        self.prop_index.get(name).copied().ok_or_else(|| {
            let mut close: Vec<&str> = self
                .properties
                .iter()
                .filter(|p| p.contains(name) || name.contains(p.as_str()))
                .map(|p| p.as_str())
                .take(5)
                .collect();
            close.sort();
            if close.is_empty() {
                format!(
                    "unknown property {name:?} in study {:?} (available: {})",
                    self.id,
                    self.properties.join(", ")
                )
            } else {
                format!(
                    "unknown property {name:?} in study {:?} (did you mean: {}?)",
                    self.id,
                    close.join(", ")
                )
            }
        })
    }

    /// Bitset of rows whose witness contexts include `axiom_lit`.
    pub fn witness_axiom_mask(&self, axiom_lit: &str) -> BitSet {
        let mut bs = BitSet::empty(self.num_rows);
        if let Some(cids) = self.axiom_to_ctxs.get(axiom_lit) {
            for &cid in cids {
                bs.or_assign(&self.witness_ctx_bits[cid]);
            }
        }
        bs
    }

    /// Bitset of rows whose refutation contexts include `axiom_lit`.
    pub fn refute_axiom_mask(&self, axiom_lit: &str) -> BitSet {
        let mut bs = BitSet::empty(self.num_rows);
        if let Some(cids) = self.axiom_to_ctxs.get(axiom_lit) {
            for &cid in cids {
                bs.or_assign(&self.refute_ctx_bits[cid]);
            }
        }
        bs
    }

    /// Bitset of rows with either witness or refutation context containing `axiom_lit`.
    pub fn axiom_mask(&self, axiom_lit: &str) -> BitSet {
        let mut bs = self.witness_axiom_mask(axiom_lit);
        bs.or_assign(&self.refute_axiom_mask(axiom_lit));
        bs
    }
}
