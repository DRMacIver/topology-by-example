//! Unit propagation over ground clauses with preferred derivations.
//!
//! This is the kernel of `content._combine`: the Python functions `_unit_propagate` and
//! `_preferred_derivations` in `src/topology_by_example/content.py` are the reference
//! implementation, and this module reproduces them exactly — which values are derived, in which
//! order, by which clause, with which status, and which clauses are violated, in which order.
//!
//! Everything is numbered by the caller. A *key* is a (subject role, property) pair; a clause is a
//! disjunction of literals (key, value). Statuses are ranks (`claimed` 0, `proved` 1, `lean` 2);
//! a negative rank is a status outside that list (it blocks every clause at every level, and
//! using it in a derivation is an error, as in the Python, whose `weakest` raises on it).
//!
//! # How it does less than the reference
//!
//! The reference keeps, per clause, how many of its literals have no value and whether one is
//! true, and so touches every occurrence of every key that gets a value: some hundred thousand
//! for a row of the real content, in each of its two functions. Three observations bring that
//! down to a few thousand, with the same visits to the clauses that matter and so the same
//! result.
//!
//! * **Blocks.** A characterisation induces one clause for each property it settles, all with
//!   the same hypotheses: runs of hundreds of consecutive clauses that differ in their last
//!   literal only, which are most clauses. Such a run is a *block*: the count of the literals not
//!   known false is kept once for the shared literals and once per clause for its own, so a
//!   value of a hypothesis is one step for the block, and the clauses of a block one of whose
//!   shared literals is true (nearly all blocks, for any one subject) are never looked at.
//! * **No walk of the true literals.** Only a clause with at most one literal not known false
//!   can give a value or be violated; whether such a clause has a true literal is found by
//!   reading it when it is visited, where the reference marks every clause a value satisfies.
//! * **Supporting clauses.** A preferred derivation assigns the values unit propagation found
//!   and no other. So a clause takes part in it only if, in the end, one of its literals is
//!   true, the value of a derived key, and all the others are false: the *supporting* clauses,
//!   read off the final counts. The reference looks at every clause and drops, as not giving a
//!   target its value, each step of any other. And the deferred ones among them (nearly all)
//!   are looked at only if a phase that uses them is reached.
//!
//! Among the supporting clauses the preferred derivation is found without rescanning them each
//! round: a clause whose premises do not all have a derivation yet waits on one of them, and is
//! looked at again when that one gets its derivation. The order in which candidates are compared
//! does not matter, the comparison being a total order that ends in the clause's index.

use std::cmp::Ordering;

/// The number of statuses (`content.STATUSES`).
pub const N_STATUS: usize = 3;

/// In a clause's state during propagation: the bit of a clause that is not there, or that is
/// blocked. The rest counts literals, so a clause has at most `COUNT` literals.
const GONE: u16 = 1 << 15;
const COUNT: u32 = (GONE - 1) as u32;

/// The status of a clause that is not there unless a propagation says so
/// ([`ClauseSet::propagate_with`]): one set of clauses then serves many theories that differ in
/// a few clauses (those of theorems with axioms or side conditions), which take one another's
/// place in the same order.
pub const ABSENT: i8 = i8::MIN;

/// A run of consecutive clauses equal but for their last literal: their first `n_shared`
/// literals are the block's *shared* literals, and the last of each is its *own*.
#[derive(Clone, Copy, Debug)]
struct Block {
    /// its clauses are `first..end`
    first: u32,
    end: u32,
    n_shared: u32,
    /// whether it has a clause that is not deferred
    plain: bool,
}

/// The fewest clauses that make a block.
const MIN_BLOCK: usize = 4;

/// The fewest shared literals of a block.
const MIN_SHARED: usize = 2;

/// The block of a clause that is in none.
const NO_BLOCK: u32 = u32::MAX;

/// A set of ground clauses, prepared once and propagated from many sets of facts.
#[derive(Clone, Debug)]
pub struct ClauseSet {
    n_keys: usize,
    /// per key: whether its property is secondary
    key_secondary: Vec<bool>,
    /// per key: the position of its property in the canonical order (unlisted: the list's length)
    key_pos: Vec<u32>,
    /// per key: the rank of its property's id among the properties of this set
    key_prop_rank: Vec<u32>,
    /// per key: its role (subject), an index into the caller's role ranks
    key_role: Vec<u32>,
    /// clause `j` has the literals `clause_start[j]..clause_start[j + 1]`
    clause_start: Vec<u32>,
    /// a literal (key, value) as `2 * key + value`
    lit: Vec<u32>,
    /// per clause: the rank of its theorem id among the theorem ids of this set
    clause_tid_rank: Vec<u32>,
    /// per clause: whether its theorem is deferred (induced by a characterisation)
    clause_deferred: Vec<bool>,
    /// whether the content has any deferred theorem at all (the second phase runs only then)
    has_deferred: bool,
    blocks: Vec<Block>,
    /// per clause: its block, or `NO_BLOCK`
    block_of: Vec<u32>,
    /// per block: the number of its shared literals
    shared_len: Vec<u16>,
    /// the blocks with a clause that is not deferred
    plain_blocks: Vec<u32>,
    /// per block, at the places of its clauses: each with its own literal, (literal, clause),
    /// in order of the literals
    by_own: Vec<(u32, u32)>,
    /// per literal: the clauses in no block where it occurs, in clause order, one per
    /// occurrence, at `own[own_start[literal]..own_start[literal + 1]]`
    own_start: Vec<u32>,
    own: Vec<u32>,
    /// the same for the blocks where it occurs among the shared literals
    shared_start: Vec<u32>,
    shared: Vec<u32>,
    /// the clauses as given: those with the status [`ABSENT`] are not there
    base: Present,
}

/// Which clauses of a [`ClauseSet`] are there, and with which statuses ([`ClauseSet::present`]):
/// what a propagation starts from.
#[derive(Clone, Debug)]
pub struct Present {
    /// per clause: the rank of its status (negative: not a known status; [`ABSENT`]: not there)
    status: Vec<i8>,
    /// per clause: the number of its literals (one for a clause of a block), with `GONE` if it
    /// is not there
    state: Vec<u16>,
    /// the clauses in no block that are there and have one literal at most
    short: Vec<u32>,
}

/// The result of [`ClauseSet::propagate`].
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct Propagation {
    /// Each derived value, in the order unit propagation assigns it: (key, value, status rank,
    /// clause). The status and clause are those of its preferred derivation where it has one.
    pub derived: Vec<(u32, bool, i8, u32)>,
    /// The clauses found violated, in the order found (a clause may repeat).
    pub violations: Vec<u32>,
}

/// An error: a derivation used a status outside the known statuses.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct UnknownStatus;

/// Reusable scratch buffers for [`ClauseSet::propagate_with_scratch`] and
/// [`ClauseSet::propagate_present_with_scratch`], eliminating per-row allocations in batch runs.
#[derive(Default)]
pub struct PropagateScratch {
    last_lit: Vec<u8>,
    last_status: Vec<i8>,
    val_lit: Vec<u8>,
    val_status: Vec<i8>,
    target: Vec<bool>,
    pending: Vec<u64>,
    later: Vec<u64>,
    own: Vec<u16>,
    shared: Vec<u16>,
    open: Vec<u32>,
    order: Vec<(u32, u32)>,
    violations: Vec<u32>,
    held: Vec<(u32, u32)>,
    plain: Vec<(u32, u32)>,
    result: Vec<Option<(bool, i8, u32)>>,
    depth: Vec<u32>,
    best: Vec<Option<Step>>,
    first: Vec<u32>,
    best_keys: Vec<u32>,
    chosen: Vec<(u32, u32)>,
    waiting: Vec<u32>,
    next: Vec<u32>,
    ready: Vec<u32>,
}

const TRUE: u8 = 1;
const FALSE: u8 = 2;

/// A candidate step of the preferred derivations: its scalar key and enough to rebuild the rest.
#[derive(Clone, Copy)]
struct Step {
    dp: u32,
    is_def: bool,
    n_sec: u32,
    n_prem: u32,
    tid: u32,
    clause: u32,
    /// the index (into the clause's literals) of the literal it assigns
    target_lit: u32,
    value: bool,
    status: i8,
}

impl ClauseSet {
    /// Prepare a clause set. `clause_start` has one more entry than there are clauses.
    #[allow(clippy::too_many_arguments)]
    pub fn new(
        n_keys: usize,
        key_secondary: Vec<bool>,
        key_pos: Vec<u32>,
        key_prop_rank: Vec<u32>,
        key_role: Vec<u32>,
        clause_start: Vec<u32>,
        lit_key: Vec<u32>,
        lit_val: Vec<bool>,
        clause_status: Vec<i8>,
        clause_tid_rank: Vec<u32>,
        clause_deferred: Vec<bool>,
        has_deferred: bool,
    ) -> Result<Self, String> {
        let n_clauses = clause_status.len();
        if clause_start.len() != n_clauses + 1
            || clause_tid_rank.len() != n_clauses
            || clause_deferred.len() != n_clauses
        {
            return Err("clause arrays have different lengths".into());
        }
        if key_secondary.len() != n_keys
            || key_pos.len() != n_keys
            || key_prop_rank.len() != n_keys
            || key_role.len() != n_keys
        {
            return Err("key arrays do not have one entry per key".into());
        }
        if lit_key.len() != lit_val.len() || *clause_start.last().unwrap() as usize != lit_key.len()
        {
            return Err("literal arrays do not match the clauses".into());
        }
        if clause_start.windows(2).any(|w| w[0] > w[1]) {
            return Err("clause starts are not increasing".into());
        }
        if lit_key.iter().any(|&k| k as usize >= n_keys) {
            return Err("a literal names a key out of range".into());
        }
        if n_clauses >= 1 << 31 || clause_start.windows(2).any(|w| w[1] - w[0] > COUNT) {
            return Err("too many clauses, or a clause with too many literals".into());
        }
        // the blocks: runs of clauses, long enough, each of which differs from the one before
        // it in its last literal at most (and has two literals at least)
        let lits = |j: usize| clause_start[j] as usize..clause_start[j + 1] as usize;
        let lit: Vec<u32> = lit_key.iter().zip(&lit_val).map(|(&k, &v)| 2 * k + v as u32).collect();
        let alike = |j: usize| {
            let (a, b) = (lits(j - 1), lits(j));
            a.len() == b.len() && a.len() > MIN_SHARED && a.zip(b).rev().skip(1).all(|(x, y)| lit[x] == lit[y])
        };
        let mut blocks: Vec<Block> = Vec::new();
        let mut block_of = vec![NO_BLOCK; n_clauses];
        let mut first = 0;
        while first < n_clauses {
            let mut end = first + 1;
            while end < n_clauses && alike(end) {
                end += 1;
            }
            if end - first >= MIN_BLOCK {
                block_of[first..end].fill(blocks.len() as u32);
                blocks.push(Block {
                    first: first as u32,
                    end: end as u32,
                    n_shared: lits(first).len() as u32 - 1,
                    plain: clause_deferred[first..end].iter().any(|&d| !d),
                });
            }
            first = end;
        }
        // occurrences, in clause order and literal order within a clause: a block's shared
        // literals for the block, the literals of a clause that is in no block for the clause
        let mut own_start = vec![0u32; 2 * n_keys + 1];
        let mut shared_start = vec![0u32; 2 * n_keys + 1];
        let mut occurrences = |own: &mut [u32], shared: &mut [u32], count: bool| {
            let put = |to: &mut [u32], start: &mut [u32], c: u32, x: usize| {
                if !count {
                    to[start[c as usize] as usize] = x as u32;
                }
                start[c as usize + count as usize] += 1;
            };
            for j in 0..n_clauses {
                match blocks.get(block_of[j] as usize) {
                    None => lits(j).for_each(|l| put(own, &mut own_start, lit[l], j)),
                    Some(b) if b.first as usize == j => {
                        lits(j).take(b.n_shared as usize).for_each(|l| put(shared, &mut shared_start, lit[l], block_of[j] as usize))
                    }
                    Some(_) => {}
                }
            }
            if count {
                for c in 0..2 * n_keys {
                    own_start[c + 1] += own_start[c];
                    shared_start[c + 1] += shared_start[c];
                }
            } else {
                // (filling moved each start to the next: move them back)
                own_start.rotate_right(1);
                shared_start.rotate_right(1);
                own_start[0] = 0;
                shared_start[0] = 0;
            }
        };
        occurrences(&mut [], &mut [], true);
        let mut own = vec![0u32; lit.len()];
        let mut shared = vec![0u32; lit.len()];
        occurrences(&mut own, &mut shared, false);
        own.truncate(own_start[2 * n_keys] as usize);
        shared.truncate(shared_start[2 * n_keys] as usize);
        // a block's clauses by their own literals
        let mut by_own: Vec<(u32, u32)> = (0..n_clauses)
            .map(|j| (lits(j).last().map_or(0, |l| lit[l]), j as u32))
            .collect();
        for b in &blocks {
            by_own[b.first as usize..b.end as usize].sort_unstable();
        }
        let state: Vec<u16> = (0..n_clauses)
            .map(|j| {
                (if block_of[j] == NO_BLOCK { lits(j).len() as u16 } else { 1 })
                    | if clause_status[j] == ABSENT { GONE } else { 0 }
            })
            .collect();
        let shared_len = blocks.iter().map(|b| b.n_shared as u16).collect();
        let plain_blocks = (0..blocks.len() as u32).filter(|&b| blocks[b as usize].plain).collect();
        let mut set = Self {
            n_keys,
            key_secondary,
            key_pos,
            key_prop_rank,
            key_role,
            clause_start,
            lit,
            clause_tid_rank,
            clause_deferred,
            has_deferred,
            blocks,
            block_of,
            shared_len,
            plain_blocks,
            by_own,
            own_start,
            own,
            shared_start,
            shared,
            base: Present { status: clause_status, state, short: Vec::new() },
        };
        set.base.short = set.short(&set.base.state);
        Ok(set)
    }

    /// The packed literals (`2 * key + val`) of clause `j`.
    #[inline]
    pub fn clause_lits_raw(&self, j: usize) -> &[u32] {
        &self.lit[self.clause_start[j] as usize..self.clause_start[j + 1] as usize]
    }

    /// Extend a pre-built base [`ClauseSet`] with additional keys (appended after `self.n_keys`)
    /// and additional clauses (appended after `self.base.status.len()`), matching [`ClauseSet::new`]
    /// identically while reusing the base blocks and occurrence slices via contiguous copies.
    #[allow(clippy::too_many_arguments)]
    pub fn extend_clauses(
        &self,
        extra_key_secondary: &[bool],
        extra_key_pos: &[u32],
        extra_key_prop_rank: &[u32],
        extra_key_role: &[u32],
        extra_clause_lens: &[u32],
        extra_lit: &[u32],
        extra_status: &[i8],
        extra_tid_rank: &[u32],
        extra_deferred: &[bool],
    ) -> Result<Self, String> {
        let base_keys = self.n_keys;
        let n_keys = base_keys + extra_key_secondary.len();
        let base_clauses = self.base.status.len();
        let n_extra = extra_status.len();
        let n_clauses = base_clauses + n_extra;

        if n_extra == 0 && extra_key_secondary.is_empty() {
            return Ok(self.clone());
        }

        // Check boundary: if the last base clause and first extra clause share a prefix long enough
        // to merge into a block, fall back to a full rebuild to preserve exact block boundaries.
        if base_clauses > 0 && n_extra > 0 {
            let last_base = self.clause_lits_raw(base_clauses - 1);
            let first_len = extra_clause_lens[0] as usize;
            if last_base.len() == first_len
                && first_len > MIN_SHARED
                && last_base[..first_len - 1] == extra_lit[..first_len - 1]
            {
                let mut key_secondary = self.key_secondary.clone();
                key_secondary.extend_from_slice(extra_key_secondary);
                let mut key_pos = self.key_pos.clone();
                key_pos.extend_from_slice(extra_key_pos);
                let mut key_prop_rank = self.key_prop_rank.clone();
                key_prop_rank.extend_from_slice(extra_key_prop_rank);
                let mut key_role = self.key_role.clone();
                key_role.extend_from_slice(extra_key_role);
                let mut clause_start = self.clause_start.clone();
                let mut cur = *clause_start.last().unwrap();
                for &len in extra_clause_lens {
                    cur += len;
                    clause_start.push(cur);
                }
                let mut lit_key: Vec<u32> = Vec::with_capacity(self.lit.len() + extra_lit.len());
                let mut lit_val: Vec<bool> = Vec::with_capacity(self.lit.len() + extra_lit.len());
                for &l in self.lit.iter().chain(extra_lit.iter()) {
                    lit_key.push(l >> 1);
                    lit_val.push(l & 1 != 0);
                }
                let mut clause_status = self.base.status.clone();
                clause_status.extend_from_slice(extra_status);
                let mut clause_tid_rank = self.clause_tid_rank.clone();
                clause_tid_rank.extend_from_slice(extra_tid_rank);
                let mut clause_deferred = self.clause_deferred.clone();
                clause_deferred.extend_from_slice(extra_deferred);
                return Self::new(
                    n_keys,
                    key_secondary,
                    key_pos,
                    key_prop_rank,
                    key_role,
                    clause_start,
                    lit_key,
                    lit_val,
                    clause_status,
                    clause_tid_rank,
                    clause_deferred,
                    self.has_deferred,
                );
            }
        }

        if n_clauses >= 1 << 31 || extra_clause_lens.iter().any(|&l| l > COUNT) {
            return Err("too many clauses, or a clause with too many literals".into());
        }

        let mut key_secondary = Vec::with_capacity(n_keys);
        key_secondary.extend_from_slice(&self.key_secondary);
        key_secondary.extend_from_slice(extra_key_secondary);
        let mut key_pos = Vec::with_capacity(n_keys);
        key_pos.extend_from_slice(&self.key_pos);
        key_pos.extend_from_slice(extra_key_pos);
        let mut key_prop_rank = Vec::with_capacity(n_keys);
        key_prop_rank.extend_from_slice(&self.key_prop_rank);
        key_prop_rank.extend_from_slice(extra_key_prop_rank);
        let mut key_role = Vec::with_capacity(n_keys);
        key_role.extend_from_slice(&self.key_role);
        key_role.extend_from_slice(extra_key_role);

        let mut clause_start = Vec::with_capacity(n_clauses + 1);
        clause_start.extend_from_slice(&self.clause_start);
        let mut cur = *clause_start.last().unwrap();
        for &len in extra_clause_lens {
            cur += len;
            clause_start.push(cur);
        }

        let mut lit = Vec::with_capacity(self.lit.len() + extra_lit.len());
        lit.extend_from_slice(&self.lit);
        lit.extend_from_slice(extra_lit);

        let mut clause_tid_rank = Vec::with_capacity(n_clauses);
        clause_tid_rank.extend_from_slice(&self.clause_tid_rank);
        clause_tid_rank.extend_from_slice(extra_tid_rank);

        let mut clause_deferred = Vec::with_capacity(n_clauses);
        clause_deferred.extend_from_slice(&self.clause_deferred);
        clause_deferred.extend_from_slice(extra_deferred);

        let mut blocks = self.blocks.clone();
        let base_blocks = blocks.len();
        let mut block_of = Vec::with_capacity(n_clauses);
        block_of.extend_from_slice(&self.block_of);
        block_of.resize(n_clauses, NO_BLOCK);

        // Detect blocks ONLY within the newly appended range `base_clauses..n_clauses`.
        let lits = |j: usize| clause_start[j] as usize..clause_start[j + 1] as usize;
        let alike = |j: usize| {
            let (a, b) = (lits(j - 1), lits(j));
            a.len() == b.len() && a.len() > MIN_SHARED && a.zip(b).rev().skip(1).all(|(x, y)| lit[x] == lit[y])
        };
        let mut first = base_clauses;
        while first < n_clauses {
            let mut end = first + 1;
            while end < n_clauses && alike(end) {
                end += 1;
            }
            if end - first >= MIN_BLOCK {
                block_of[first..end].fill(blocks.len() as u32);
                blocks.push(Block {
                    first: first as u32,
                    end: end as u32,
                    n_shared: lits(first).len() as u32 - 1,
                    plain: clause_deferred[first..end].iter().any(|&d| !d),
                });
            }
            first = end;
        }

        let n_lits2 = 2 * n_keys;
        let base_lits2 = 2 * base_keys;

        // Count extra occurrences per literal.
        let mut extra_own_cnt = vec![0u32; n_lits2];
        let mut extra_shared_cnt = vec![0u32; n_lits2];
        let mut extra_own_total = 0usize;
        let mut extra_shared_total = 0usize;
        for j in base_clauses..n_clauses {
            let b_idx = block_of[j];
            if b_idx == NO_BLOCK {
                for l in lits(j) {
                    extra_own_cnt[lit[l] as usize] += 1;
                    extra_own_total += 1;
                }
            } else {
                let b = &blocks[b_idx as usize];
                if b.first as usize == j {
                    for l in lits(j).take(b.n_shared as usize) {
                        extra_shared_cnt[lit[l] as usize] += 1;
                        extra_shared_total += 1;
                    }
                }
            }
        }

        // Build merged `own_start` and `own` by copying each literal's base slice then appending extras.
        let mut own_start = vec![0u32; n_lits2 + 1];
        let mut own_cursor = vec![0u32; n_lits2];
        let mut own = vec![0u32; self.own.len() + extra_own_total];
        let mut pos = 0u32;
        for c in 0..n_lits2 {
            own_start[c] = pos;
            if c < base_lits2 {
                let bs = self.own_start[c] as usize;
                let be = self.own_start[c + 1] as usize;
                let blen = be - bs;
                if blen > 0 {
                    own[pos as usize..pos as usize + blen].copy_from_slice(&self.own[bs..be]);
                    pos += blen as u32;
                }
            }
            own_cursor[c] = pos;
            pos += extra_own_cnt[c];
        }
        own_start[n_lits2] = pos;

        // Same for `shared_start` and `shared`.
        let mut shared_start = vec![0u32; n_lits2 + 1];
        let mut shared_cursor = vec![0u32; n_lits2];
        let mut shared = vec![0u32; self.shared.len() + extra_shared_total];
        let mut spos = 0u32;
        for c in 0..n_lits2 {
            shared_start[c] = spos;
            if c < base_lits2 {
                let bs = self.shared_start[c] as usize;
                let be = self.shared_start[c + 1] as usize;
                let blen = be - bs;
                if blen > 0 {
                    shared[spos as usize..spos as usize + blen].copy_from_slice(&self.shared[bs..be]);
                    spos += blen as u32;
                }
            }
            shared_cursor[c] = spos;
            spos += extra_shared_cnt[c];
        }
        shared_start[n_lits2] = spos;

        // Fill only the newly appended occurrences.
        for j in base_clauses..n_clauses {
            let b_idx = block_of[j];
            if b_idx == NO_BLOCK {
                for l in lits(j) {
                    let c = lit[l] as usize;
                    own[own_cursor[c] as usize] = j as u32;
                    own_cursor[c] += 1;
                }
            } else {
                let b = &blocks[b_idx as usize];
                if b.first as usize == j {
                    for l in lits(j).take(b.n_shared as usize) {
                        let c = lit[l] as usize;
                        shared[shared_cursor[c] as usize] = b_idx;
                        shared_cursor[c] += 1;
                    }
                }
            }
        }

        let mut by_own = Vec::with_capacity(n_clauses);
        by_own.extend_from_slice(&self.by_own);
        for j in base_clauses..n_clauses {
            by_own.push((lits(j).last().map_or(0, |l| lit[l]), j as u32));
        }
        for b in &blocks[base_blocks..] {
            by_own[b.first as usize..b.end as usize].sort_unstable();
        }

        let mut status = Vec::with_capacity(n_clauses);
        status.extend_from_slice(&self.base.status);
        status.extend_from_slice(extra_status);

        let mut state = Vec::with_capacity(n_clauses);
        state.extend_from_slice(&self.base.state);
        let mut short = self.base.short.clone();
        for j in base_clauses..n_clauses {
            let st = (if block_of[j] == NO_BLOCK { lits(j).len() as u16 } else { 1 })
                | if status[j] == ABSENT { GONE } else { 0 };
            state.push(st);
            if block_of[j] == NO_BLOCK && st & GONE == 0 && st <= 1 {
                short.push(j as u32);
            }
        }

        let mut shared_len = self.shared_len.clone();
        let mut plain_blocks = self.plain_blocks.clone();
        for b_idx in base_blocks..blocks.len() {
            shared_len.push(blocks[b_idx].n_shared as u16);
            if blocks[b_idx].plain {
                plain_blocks.push(b_idx as u32);
            }
        }

        Ok(Self {
            n_keys,
            key_secondary,
            key_pos,
            key_prop_rank,
            key_role,
            clause_start,
            lit,
            clause_tid_rank,
            clause_deferred,
            has_deferred: self.has_deferred,
            blocks,
            block_of,
            shared_len,
            plain_blocks,
            by_own,
            own_start,
            own,
            shared_start,
            shared,
            base: Present { status, state, short },
        })
    }

    /// The arguments [`ClauseSet::new`] was given (to rebuild it, e.g. after pickling).
    #[allow(clippy::type_complexity)]
    pub fn parts(
        &self,
    ) -> (
        usize,
        Vec<bool>,
        Vec<u32>,
        Vec<u32>,
        Vec<u32>,
        Vec<u32>,
        Vec<u32>,
        Vec<bool>,
        Vec<i8>,
        Vec<u32>,
        Vec<bool>,
        bool,
    ) {
        (
            self.n_keys,
            self.key_secondary.clone(),
            self.key_pos.clone(),
            self.key_prop_rank.clone(),
            self.key_role.clone(),
            self.clause_start.clone(),
            self.lit.iter().map(|&c| c >> 1).collect(),
            self.lit.iter().map(|&c| c & 1 != 0).collect(),
            self.base.status.clone(),
            self.clause_tid_rank.clone(),
            self.clause_deferred.clone(),
            self.has_deferred,
        )
    }

    pub fn n_keys(&self) -> usize {
        self.n_keys
    }

    pub fn n_clauses(&self) -> usize {
        self.clause_tid_rank.len()
    }

    #[inline]
    fn lits(&self, j: usize) -> std::ops::Range<usize> {
        self.clause_start[j] as usize..self.clause_start[j + 1] as usize
    }

    /// The clauses in no block where the literal `c` occurs.
    #[inline]
    fn owned(&self, c: usize) -> &[u32] {
        &self.own[self.own_start[c] as usize..self.own_start[c + 1] as usize]
    }

    /// The blocks where the literal `c` is among the shared ones.
    #[inline]
    fn sharing(&self, c: usize) -> &[u32] {
        &self.shared[self.shared_start[c] as usize..self.shared_start[c + 1] as usize]
    }

    /// The clauses in no block that are there and have one literal at most.
    fn short(&self, state: &[u16]) -> Vec<u32> {
        (0..self.n_clauses() as u32)
            .filter(|&j| state[j as usize] <= 1 && self.block_of[j as usize] == NO_BLOCK)
            .collect()
    }

    /// The base `Present` of this `ClauseSet` (all unconditional clauses active, conditional absent).
    #[inline]
    pub fn base_present(&self) -> &Present {
        &self.base
    }

    /// Extend a `Present` created for a prefix `ClauseSet` to this extended `ClauseSet` (whose
    /// first `prev.status.len()` clauses are unchanged and whose remaining clauses start at
    /// `self.base`).
    pub fn extend_present(&self, prev: &Present) -> Present {
        let prev_n = prev.status.len();
        let n = self.n_clauses();
        let mut status = Vec::with_capacity(n);
        status.extend_from_slice(&prev.status);
        status.extend_from_slice(&self.base.status[prev_n..]);
        let mut state = Vec::with_capacity(n);
        state.extend_from_slice(&prev.state);
        state.extend_from_slice(&self.base.state[prev_n..]);
        let mut short = prev.short.clone();
        for &j in &self.base.short {
            if (j as usize) >= prev_n {
                short.push(j);
            }
        }
        Present { status, state, short }
    }

    /// Like [`ClauseSet::present`], starting from a pre-built `base` [`Present`], turning off the
    /// clauses in `excluded` (setting them [`ABSENT`]/`GONE`) and turning on `present`.
    pub fn present_from(&self, base: &Present, present: &[(u32, i8)], excluded: &[u32]) -> Present {
        let mut out = base.clone();
        if !excluded.is_empty() {
            let mut removed_short = false;
            for &j in excluded {
                let ju = j as usize;
                if out.state[ju] & GONE == 0 {
                    if self.block_of[ju] == NO_BLOCK && out.state[ju] <= 1 {
                        removed_short = true;
                    }
                    out.state[ju] |= GONE;
                    out.status[ju] = ABSENT;
                }
            }
            if removed_short {
                out.short.retain(|&j| out.state[j as usize] & GONE == 0);
            }
        }
        let mut added_short = false;
        for &(j, st) in present {
            let ju = j as usize;
            let was_gone = out.state[ju] & GONE != 0;
            out.status[ju] = st;
            out.state[ju] &= !GONE;
            if was_gone && self.block_of[ju] == NO_BLOCK && out.state[ju] <= 1 {
                out.short.push(j);
                added_short = true;
            }
        }
        if added_short {
            out.short.sort_unstable();
        }
        out
    }

    /// Which clauses are there when the clauses `present` (clause, status rank) take these
    /// statuses and the others are as given to [`ClauseSet::new`]: the [`ABSENT`] clauses that
    /// are there this time. A clause may be given once only. To be made once for the many
    /// propagations that share it ([`ClauseSet::propagate_present`]).
    pub fn present(&self, present: &[(u32, i8)]) -> Present {
        self.present_from(&self.base, present, &[])
    }

    /// Propagate from the given facts (key, value, status rank); a key may be given once only.
    /// `role_rank[r]` orders the subjects of the roles as their ids sort (it breaks the last ties
    /// between derivations, by their premises).
    pub fn propagate(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
    ) -> Result<Propagation, UnknownStatus> {
        let mut scratch = PropagateScratch::default();
        self.propagate_from_scratch(facts, role_rank, &self.base, &mut scratch)
    }

    /// [`ClauseSet::propagate`] reusing `scratch` buffers across calls.
    pub fn propagate_with_scratch(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        scratch: &mut PropagateScratch,
    ) -> Result<Propagation, UnknownStatus> {
        self.propagate_from_scratch(facts, role_rank, &self.base, scratch)
    }

    /// [`ClauseSet::propagate`] with the clauses `present` (see [`ClauseSet::present`]). The
    /// result is that of a set with the clauses that are there alone, its clauses numbered as
    /// here.
    pub fn propagate_with(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &[(u32, i8)],
    ) -> Result<Propagation, UnknownStatus> {
        if present.is_empty() {
            return self.propagate(facts, role_rank);
        }
        let mut scratch = PropagateScratch::default();
        self.propagate_from_scratch(facts, role_rank, &self.present(present), &mut scratch)
    }

    /// [`ClauseSet::propagate_with`], given what [`ClauseSet::present`] made of this set.
    pub fn propagate_present(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &Present,
    ) -> Result<Propagation, UnknownStatus> {
        let mut scratch = PropagateScratch::default();
        self.propagate_present_with_scratch(facts, role_rank, present, &mut scratch)
    }

    /// [`ClauseSet::propagate_present`] reusing `scratch` buffers across calls.
    pub fn propagate_present_with_scratch(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &Present,
        scratch: &mut PropagateScratch,
    ) -> Result<Propagation, UnknownStatus> {
        assert_eq!(present.state.len(), self.n_clauses(), "present is of another clause set");
        self.propagate_from_scratch(facts, role_rank, present, scratch)
    }

    fn propagate_from_scratch(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &Present,
        sc: &mut PropagateScratch,
    ) -> Result<Propagation, UnknownStatus> {
        let nk = self.n_keys;
        sc.last_lit.clear();
        sc.last_lit.resize(2 * nk, 0);
        sc.last_status.clear();
        sc.last_status.resize(nk, 0);
        for &(k, value, status) in facts {
            let ku = k as usize;
            sc.last_lit[2 * ku + value as usize] = TRUE;
            sc.last_lit[2 * ku + !value as usize] = FALSE;
            sc.last_status[ku] = status;
        }
        sc.val_lit.clear();
        sc.val_lit.extend_from_slice(&sc.last_lit);
        sc.val_status.clear();
        sc.val_status.extend_from_slice(&sc.last_status);

        self.unit_propagate_scratch(facts, present, sc)?;
        if sc.order.is_empty() {
            return Ok(Propagation { derived: Vec::new(), violations: sc.violations.clone() });
        }
        sc.target.clear();
        sc.target.resize(nk, false);
        for &(k, _) in &sc.order {
            sc.target[k as usize] = true;
        }
        self.preferred_scratch(role_rank, &present.status, sc);
        let derived = sc
            .order
            .iter()
            .map(|&(k, j)| match sc.result[k as usize] {
                Some((value, status, bj)) => (k, value, status, bj),
                None => (k, sc.last_lit[2 * k as usize + 1] == TRUE, sc.last_status[k as usize], j),
            })
            .collect();
        Ok(Propagation {
            derived,
            violations: sc.violations.clone(),
        })
    }

    fn unit_propagate_scratch(
        &self,
        facts: &[(u32, bool, i8)],
        present: &Present,
        sc: &mut PropagateScratch,
    ) -> Result<(), UnknownStatus> {
        let n = self.n_clauses();
        let clause_status = &present.status;
        let words = n.div_ceil(64);
        sc.pending.clear();
        sc.pending.resize(words, 0);
        sc.later.clear();
        sc.later.resize(words, 0);
        sc.own.clear();
        sc.own.extend_from_slice(&present.state);
        sc.shared.clear();
        sc.shared.extend_from_slice(&self.shared_len);
        for &j in &present.short {
            sc.pending[j as usize / 64] |= 1 << (j % 64);
        }
        let mut any = !present.short.is_empty();
        if facts.len() * 4 < self.n_keys {
            for &(k, _, _) in facts {
                let c0 = 2 * k as usize;
                let (ct, cf) = if sc.last_lit[c0] == TRUE { (c0, c0 + 1) } else { (c0 + 1, c0) };
                for &b in self.sharing(ct) {
                    sc.shared[b as usize] |= GONE;
                }
                for &j in self.owned(cf) {
                    let j = j as usize;
                    sc.own[j] -= 1;
                    if sc.own[j] <= 1 {
                        sc.pending[j / 64] |= 1 << (j % 64);
                        any = true;
                    }
                }
                for &b in self.sharing(cf) {
                    sc.shared[b as usize] -= 1;
                }
            }
        } else {
            for c in 0..2 * self.n_keys {
                match sc.last_lit[c] {
                    TRUE => {
                        for &b in self.sharing(c) {
                            sc.shared[b as usize] |= GONE;
                        }
                    }
                    FALSE => {
                        for &j in self.owned(c) {
                            let j = j as usize;
                            sc.own[j] -= 1;
                            if sc.own[j] <= 1 {
                                sc.pending[j / 64] |= 1 << (j % 64);
                                any = true;
                            }
                        }
                        for &b in self.sharing(c) {
                            sc.shared[b as usize] -= 1;
                        }
                    }
                    _ => {}
                }
            }
        }
        let few = |b: usize, left: u16, own: &[u16], lit_vals: &[u8], queue: &mut dyn FnMut(usize)| {
            for &(c, q) in &self.by_own[self.blocks[b].first as usize..self.blocks[b].end as usize] {
                if own[q as usize] & GONE == 0 && left + (lit_vals[c as usize] != FALSE) as u16 <= 1 {
                    queue(q as usize);
                }
            }
        };
        sc.open.clear();
        for b in 0..self.blocks.len() {
            if sc.shared[b] <= 1 {
                sc.open.push(b as u32);
                few(b, sc.shared[b], &sc.own, &sc.last_lit, &mut |q| {
                    sc.pending[q / 64] |= 1 << (q % 64);
                    any = true;
                });
            }
        }
        sc.order.clear();
        sc.violations.clear();
        sc.held.clear();
        let mut any_later = false;
        while any {
            let mut word = 0;
            while word < words {
                if sc.pending[word] == 0 {
                    word += 1;
                    continue;
                }
                let bit = sc.pending[word].trailing_zeros() as usize;
                sc.pending[word] &= sc.pending[word] - 1;
                let j = word * 64 + bit;
                let mut n_open = 0;
                let mut at = 0usize;
                let mut sat = usize::MAX;
                for l in self.lits(j) {
                    let t = sc.last_lit[self.lit[l] as usize];
                    if t == TRUE {
                        sat = l;
                        break;
                    }
                    if t == 0 {
                        n_open += 1;
                        at = l;
                    }
                }
                if sat != usize::MAX {
                    sc.held.push((j as u32, sat as u32));
                    continue;
                }
                if n_open == 0 {
                    sc.violations.push(j as u32);
                } else if n_open == 1 {
                    let target = self.lit[at];
                    let mut st = clause_status[j];
                    for l in self.lits(j) {
                        if self.lit[l] != target {
                            st = st.min(sc.last_status[(self.lit[l] >> 1) as usize]);
                        }
                    }
                    if st < 0 {
                        return Err(UnknownStatus);
                    }
                    let tk = (target >> 1) as usize;
                    let tv = target & 1 != 0;
                    sc.last_lit[2 * tk + tv as usize] = TRUE;
                    sc.last_lit[2 * tk + !tv as usize] = FALSE;
                    sc.last_status[tk] = st;
                    sc.order.push((target >> 1, j as u32));
                    sc.held.push((j as u32, at as u32));
                    let pending_ref = &mut sc.pending;
                    let later_ref = &mut sc.later;
                    let mut queue = |q: usize| {
                        if q <= j {
                            later_ref[q / 64] |= 1 << (q % 64);
                            any_later = true;
                        } else {
                            pending_ref[q / 64] |= 1 << (q % 64);
                        }
                    };
                    for &b in self.sharing(target as usize) {
                        sc.shared[b as usize] |= GONE;
                    }
                    let lost = target ^ 1;
                    for &q in self.owned(lost as usize) {
                        let q = q as usize;
                        sc.own[q] -= 1;
                        if sc.own[q] <= 1 {
                            queue(q);
                        }
                    }
                    sc.open.retain(|&b| sc.shared[b as usize] & GONE == 0);
                    for &b in &sc.open {
                        let block = &self.by_own[self.blocks[b as usize].first as usize..self.blocks[b as usize].end as usize];
                        let from = block.partition_point(|&(c, _)| c < lost);
                        for &(_, q) in block[from..].iter().take_while(|&&(c, _)| c == lost) {
                            if sc.own[q as usize] & GONE == 0 {
                                queue(q as usize);
                            }
                        }
                    }
                    for &b in self.sharing(lost as usize) {
                        let b = b as usize;
                        sc.shared[b] -= 1;
                        if sc.shared[b] <= 1 {
                            if sc.shared[b] == 1 {
                                sc.open.push(b as u32);
                            }
                            few(b, sc.shared[b], &sc.own, &sc.last_lit, &mut queue);
                        }
                    }
                }
            }
            std::mem::swap(&mut sc.pending, &mut sc.later);
            any = any_later;
            any_later = false;
        }
        Ok(())
    }

    fn support_scratch(&self, sc: &PropagateScratch) -> Vec<(u32, u32)> {
        let mut out = Vec::new();
        let mut j = 0;
        while j < self.n_clauses() {
            match self.blocks.get(self.block_of[j] as usize) {
                Some(block) => {
                    self.support_of_slices(&sc.last_lit, &sc.target, &sc.own, &sc.shared, self.block_of[j] as usize, &mut out);
                    j = block.end as usize;
                }
                None => {
                    if sc.own[j] == 1 {
                        let l = self.lits(j).find(|&l| sc.last_lit[self.lit[l] as usize] != FALSE);
                        if let Some(l) = l.filter(|&l| self.supports_slices(&sc.last_lit, &sc.target, l)) {
                            out.push((j as u32, l as u32));
                        }
                    }
                    j += 1;
                }
            }
        }
        out
    }

    #[inline]
    fn supports_slices(&self, last_lit: &[u8], target: &[bool], l: usize) -> bool {
        last_lit[self.lit[l] as usize] == TRUE && target[(self.lit[l] >> 1) as usize]
    }

    fn support_of_slices(
        &self,
        last_lit: &[u8],
        target: &[bool],
        own_arr: &[u16],
        shared_arr: &[u16],
        b: usize,
        out: &mut Vec<(u32, u32)>,
    ) {
        let block = &self.blocks[b];
        let s = shared_arr[b];
        let there = |j: &usize| own_arr[*j] & GONE == 0;
        let own = |j: usize| self.clause_start[j + 1] as usize - 1;
        if s == 0 {
            for j in (block.first as usize..block.end as usize).filter(there) {
                if self.supports_slices(last_lit, target, own(j)) {
                    out.push((j as u32, own(j) as u32));
                }
            }
        } else if s == GONE | 1 {
            let first = self.clause_start[block.first as usize] as usize;
            let live = (first..first + block.n_shared as usize).find(|&l| last_lit[self.lit[l] as usize] != FALSE);
            if let Some(l) = live.filter(|&l| self.supports_slices(last_lit, target, l)) {
                for j in (block.first as usize..block.end as usize).filter(there) {
                    if last_lit[self.lit[own(j)] as usize] == FALSE {
                        out.push((j as u32, (self.clause_start[j] as usize + l - first) as u32));
                    }
                }
            }
        }
    }

    /// The sorted positions of a step's premises (the clause's literals but the one it assigns),
    /// in `buf` if they fit.
    fn positions<'a>(&self, s: &Step, buf: &'a mut [u32; 16], long: &'a mut Vec<u32>) -> &'a [u32] {
        let target = self.target_literal(s);
        let lits = self
            .lits(s.clause as usize)
            .filter(|&l| self.lit[l] != target)
            .map(|l| self.key_pos[(self.lit[l] >> 1) as usize]);
        let out: &mut [u32] = if self.lits(s.clause as usize).len() <= buf.len() {
            let mut n = 0;
            for p in lits {
                buf[n] = p;
                n += 1;
            }
            &mut buf[..n]
        } else {
            long.extend(lits);
            long
        };
        out.sort_unstable();
        out
    }

    fn target_literal(&self, s: &Step) -> u32 {
        self.lit[self.clause_start[s.clause as usize] as usize + s.target_lit as usize]
    }

    /// Compare a step's premises, as tuples (subject, property, value), with another's.
    fn cmp_premises(&self, a: &Step, b: &Step, role_rank: &[u32]) -> Ordering {
        let (ta, tb) = (self.target_literal(a), self.target_literal(b));
        let key = |l: usize| {
            let k = (self.lit[l] >> 1) as usize;
            (
                role_rank[self.key_role[k] as usize],
                self.key_prop_rank[k],
                self.lit[l] & 1 == 0,
            )
        };
        let pa = self.lits(a.clause as usize).filter(|&l| self.lit[l] != ta).map(key);
        let pb = self.lits(b.clause as usize).filter(|&l| self.lit[l] != tb).map(key);
        pa.cmp(pb)
    }

    /// The order of the full keys of two steps (the Python `(key, j)` comparison).
    fn cmp_steps(&self, a: &Step, b: &Step, role_rank: &[u32]) -> Ordering {
        (a.dp, a.is_def, a.n_sec, a.n_prem)
            .cmp(&(b.dp, b.is_def, b.n_sec, b.n_prem))
            .then_with(|| {
                let (mut ba, mut bb, mut la, mut lb) = ([0u32; 16], [0u32; 16], Vec::new(), Vec::new());
                self.positions(a, &mut ba, &mut la).cmp(self.positions(b, &mut bb, &mut lb))
            })
            .then_with(|| a.tid.cmp(&b.tid))
            .then_with(|| self.cmp_premises(a, b, role_rank))
            .then_with(|| a.clause.cmp(&b.clause))
    }

    /// `_preferred_derivations`: for each target key, the value, status and clause of its
    /// preferred derivation (facts are not listed). `values` holds the facts and `last` what
    /// unit propagation ended with (`units`).
    ///
    /// The Python counts, for every clause, the literals without a value, looks at each clause
    /// with one left and drops the step if it would not give a target its value. A step gives
    /// a target its value only if the clause's other literals are false with the values unit
    /// propagation found (no other value is ever assigned here) and that literal is true with
    /// them: only a supporting clause ([`ClauseSet::support`]) passes, so only those are
    /// looked at. Unit propagation visited each of them that is not in a block with a shared
    /// literal true (`Units::held`); a phase without the deferred clauses looks at those that
    /// are not deferred alone.
    ///
    /// A supporting clause gives a step once its other literals, the premises, all have
    /// values, if its true literal has none yet; a clause the Python has blocked by then (by
    /// its own status, or by a premise whose value has too weak a status) is one whose step
    /// would have too weak a status. So instead of counting, each clause waits for one of its
    /// premises without a value, and when that one gets its value, for another, or gives its
    /// step. Nothing depends on the order in which the steps are met: a value takes the least
    /// step in an order that ends with the clause's number, and the values of a round are
    /// assigned in the order of the first clause of each.
    fn preferred_scratch(
        &self,
        role_rank: &[u32],
        clause_status: &[i8],
        sc: &mut PropagateScratch,
    ) {
        let nk = self.n_keys;
        sc.result.clear();
        sc.result.resize(nk, None);
        sc.depth.clear();
        sc.depth.resize(nk, 0);
        let mut remaining = sc.order.len();
        sc.best.clear();
        sc.best.resize(nk, None);
        sc.first.clear();
        sc.first.resize(nk, u32::MAX);
        sc.best_keys.clear();
        let dead = |b: u32, shared: &[u16]| b != NO_BLOCK && shared[b as usize] & GONE != 0;
        sc.plain.clear();
        for &(j, l) in &sc.held {
            if !self.clause_deferred[j as usize]
                && self.supports_slices(&sc.last_lit, &sc.target, l as usize)
                && !dead(self.block_of[j as usize], &sc.shared)
            {
                sc.plain.push((j, l));
            }
        }
        for &b in &self.plain_blocks {
            if dead(b, &sc.shared) {
                let from = sc.plain.len();
                self.support_of_slices(&sc.last_lit, &sc.target, &sc.own, &sc.shared, b as usize, &mut sc.plain);
                let mut at = from;
                for i in from..sc.plain.len() {
                    if !self.clause_deferred[sc.plain[i].0 as usize] {
                        sc.plain[at] = sc.plain[i];
                        at += 1;
                    }
                }
                sc.plain.truncate(at);
            }
        }
        #[cfg(debug_assertions)]
        {
            let mut held: Vec<u32> = sc.plain.iter().map(|x| x.0).collect();
            held.sort_unstable();
            let mut counted = self.support_scratch(sc);
            counted.retain(|&(j, _)| !self.clause_deferred[j as usize]);
            let counted: Vec<u32> = counted.iter().map(|x| x.0).collect();
            assert_eq!(held, counted, "the supporting clauses visited are those the counts give");
        }
        let mut all: Option<Vec<(u32, u32)>> = None;
        const NONE: u32 = u32::MAX;
        sc.waiting.clear();
        sc.waiting.resize(nk, NONE);
        sc.ready.clear();
        for level in (0..N_STATUS).rev() {
            for phase in 0..2 {
                if remaining == 0 {
                    return;
                }
                if phase == 1 && !self.has_deferred {
                    continue;
                }
                let clauses: &[(u32, u32)] = if phase == 0 {
                    &sc.plain
                } else {
                    if all.is_none() {
                        all = Some(self.support_scratch(sc));
                    }
                    all.as_deref().unwrap()
                };
                let threshold = level as i8;
                debug_assert!(sc.best_keys.is_empty());
                let consider = |(j, at): (u32, u32),
                                best: &mut Vec<Option<Step>>,
                                first: &mut Vec<u32>,
                                best_keys: &mut Vec<u32>,
                                val_lit: &[u8],
                                val_status: &[i8],
                                depth: &[u32]| {
                    let j = j as usize;
                    let code = self.lit[at as usize];
                    if val_lit[code as usize] != 0 {
                        return;
                    }
                    let mut max_dp = 0u32;
                    let mut n_sec = 0u32;
                    let mut status = clause_status[j];
                    for l in self.lits(j) {
                        if l != at as usize {
                            let k = (self.lit[l] >> 1) as usize;
                            max_dp = max_dp.max(depth[k]);
                            n_sec += self.key_secondary[k] as u32;
                            status = status.min(val_status[k]);
                        }
                    }
                    if status < threshold {
                        return;
                    }
                    let tk = (code >> 1) as usize;
                    if first[tk] == u32::MAX || (j as u32) < first[tk] {
                        first[tk] = j as u32;
                    }
                    let n_lits = self.clause_start[j + 1] - self.clause_start[j];
                    let step = Step {
                        dp: 1 + max_dp,
                        is_def: self.clause_deferred[j],
                        n_sec,
                        n_prem: n_lits - 1,
                        tid: self.clause_tid_rank[j],
                        clause: j as u32,
                        target_lit: at - self.clause_start[j],
                        value: code & 1 != 0,
                        status,
                    };
                    match &best[tk] {
                        None => best_keys.push(tk as u32),
                        Some(old) if self.cmp_steps(&step, old, role_rank) == Ordering::Less => {}
                        Some(_) => return,
                    }
                    best[tk] = Some(step);
                };
                let wait = |i: usize, waiting: &mut [u32], next: &mut [u32], val_lit: &[u8]| -> bool {
                    let (j, at) = clauses[i];
                    let premise = self.lits(j as usize).find(|&l| l != at as usize && val_lit[self.lit[l] as usize] == 0);
                    if let Some(l) = premise {
                        let k = (self.lit[l] >> 1) as usize;
                        next[i] = waiting[k];
                        waiting[k] = i as u32;
                    }
                    premise.is_some()
                };
                sc.waiting.fill(NONE);
                sc.next.clear();
                sc.next.resize(clauses.len(), NONE);
                for (i, &(j, at)) in clauses.iter().enumerate() {
                    let j = j as usize;
                    if clause_status[j] < threshold
                        || (phase == 0 && self.clause_deferred[j])
                        || sc.val_lit[self.lit[at as usize] as usize] != 0
                    {
                        continue;
                    }
                    if !wait(i, &mut sc.waiting, &mut sc.next, &sc.val_lit) {
                        consider(clauses[i], &mut sc.best, &mut sc.first, &mut sc.best_keys, &sc.val_lit, &sc.val_status, &sc.depth);
                    }
                }
                loop {
                    if remaining == 0 {
                        return;
                    }
                    if sc.best_keys.is_empty() {
                        break;
                    }
                    let least = sc.best_keys
                        .iter()
                        .map(|&k| sc.best[k as usize].unwrap().dp)
                        .min()
                        .unwrap();
                    sc.chosen.clear();
                    for &k in &sc.best_keys {
                        if sc.best[k as usize].unwrap().dp == least {
                            sc.chosen.push((sc.first[k as usize], k));
                        }
                    }
                    sc.chosen.sort_unstable();
                    let best_ref = &sc.best;
                    sc.best_keys.retain(|&k| best_ref[k as usize].unwrap().dp != least);
                    sc.ready.clear();
                    for idx in 0..sc.chosen.len() {
                        let k = sc.chosen[idx].1 as usize;
                        let s = sc.best[k].take().unwrap();
                        sc.first[k] = u32::MAX;
                        sc.val_lit[2 * k + s.value as usize] = TRUE;
                        sc.val_lit[2 * k + !s.value as usize] = FALSE;
                        sc.val_status[k] = s.status;
                        sc.depth[k] = least;
                        sc.result[k] = Some((s.value, s.status, s.clause));
                        remaining -= 1;
                        let mut i = std::mem::replace(&mut sc.waiting[k], NONE);
                        while i != NONE {
                            let after = sc.next[i as usize];
                            if !wait(i as usize, &mut sc.waiting, &mut sc.next, &sc.val_lit) {
                                sc.ready.push(i);
                            }
                            i = after;
                        }
                    }
                    for ri in 0..sc.ready.len() {
                        let i = sc.ready[ri] as usize;
                        consider(clauses[i], &mut sc.best, &mut sc.first, &mut sc.best_keys, &sc.val_lit, &sc.val_status, &sc.depth);
                    }
                }
                for &k in &sc.best_keys {
                    sc.best[k as usize] = None;
                    sc.first[k as usize] = u32::MAX;
                }
                sc.best_keys.clear();
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// a -> b, b -> c over one role; keys a=0, b=1, c=2
    fn chain() -> ClauseSet {
        ClauseSet::new(
            3,
            vec![false; 3],
            vec![0, 1, 2],
            vec![0, 1, 2],
            vec![0; 3],
            vec![0, 2, 4],
            vec![0, 1, 1, 2],
            vec![false, true, false, true],
            vec![2, 1],
            vec![0, 1],
            vec![false, false],
            false,
        )
        .unwrap()
    }

    #[test]
    fn chain_derives_in_order_with_weakest_status() {
        let p = chain().propagate(&[(0, true, 2)], &[0]).unwrap();
        assert_eq!(p.derived, vec![(1, true, 2, 0), (2, true, 1, 1)]);
        assert!(p.violations.is_empty());
    }

    #[test]
    fn violation_is_reported() {
        let p = chain()
            .propagate(&[(0, true, 2), (1, false, 2)], &[0])
            .unwrap();
        assert_eq!(p.violations, vec![0]);
    }

    #[test]
    fn an_absent_clause_takes_no_part_unless_present() {
        // a -> b (absent), b -> c
        let set = ClauseSet::new(
            3,
            vec![false; 3],
            vec![0, 1, 2],
            vec![0, 1, 2],
            vec![0; 3],
            vec![0, 2, 4],
            vec![0, 1, 1, 2],
            vec![false, true, false, true],
            vec![ABSENT, 1],
            vec![0, 1],
            vec![false, false],
            false,
        )
        .unwrap();
        let p = set.propagate(&[(0, true, 2)], &[0]).unwrap();
        assert!(p.derived.is_empty() && p.violations.is_empty());
        // (not violated either, with both its literals false)
        let p = set.propagate(&[(0, true, 2), (1, false, 2)], &[0]).unwrap();
        assert!(p.violations.is_empty());
        // present, it is the clause of `chain`, with the status given
        let p = set.propagate_with(&[(0, true, 2)], &[0], &[(0, 2)]).unwrap();
        assert_eq!(p, chain().propagate(&[(0, true, 2)], &[0]).unwrap());
        let p = set.propagate_with(&[(0, true, 2)], &[0], &[(0, 0)]).unwrap();
        assert_eq!(p.derived, vec![(1, true, 0, 0), (2, true, 0, 1)]);
        let p = set.propagate_with(&[(0, true, 2), (1, false, 2)], &[0], &[(0, 2)]).unwrap();
        assert_eq!(p.violations, vec![0]);
    }

    /// a & b -> c_i for five i, one block: keys a=0, b=1, c_i=2+i; then c_0 -> d (key 7)
    fn block(deferred: bool) -> ClauseSet {
        let mut start = vec![0];
        let (mut keys, mut values) = (Vec::new(), Vec::new());
        for i in 0..5 {
            keys.extend([0, 1, 2 + i]);
            values.extend([false, false, true]);
            start.push(keys.len() as u32);
        }
        keys.extend([2, 7]);
        values.extend([false, true]);
        start.push(keys.len() as u32);
        ClauseSet::new(
            8,
            vec![false; 8],
            (0..8).collect(),
            (0..8).collect(),
            vec![0; 8],
            start,
            keys,
            values,
            vec![2, 2, 1, 2, 2, 2],
            vec![0, 0, 0, 0, 0, 1],
            vec![deferred, deferred, deferred, deferred, deferred, false],
            deferred,
        )
        .unwrap()
    }

    #[test]
    fn a_block_gives_each_of_its_clauses_its_value() {
        for deferred in [false, true] {
            let set = block(deferred);
            assert_eq!(set.blocks.len(), 1);
            // one hypothesis is not enough
            let p = set.propagate(&[(0, true, 2)], &[0]).unwrap();
            assert!(p.derived.is_empty() && p.violations.is_empty());
            let p = set.propagate(&[(1, true, 2), (0, true, 2)], &[0]).unwrap();
            assert_eq!(
                p.derived,
                vec![(2, true, 2, 0), (3, true, 2, 1), (4, true, 1, 2), (5, true, 2, 3), (6, true, 2, 4), (7, true, 2, 5)]
            );
            assert!(p.violations.is_empty());
            // a conclusion known false: the other hypothesis is false, by that clause
            let p = set.propagate(&[(0, true, 2), (4, false, 2)], &[0]).unwrap();
            assert_eq!(p.derived, vec![(1, false, 1, 2)]);
            // and with both hypotheses, that clause is violated
            let p = set.propagate(&[(0, true, 2), (1, true, 2), (4, false, 2)], &[0]).unwrap();
            assert_eq!(p.violations, vec![2]);
            // a false hypothesis: nothing follows
            let p = set.propagate(&[(0, false, 2), (1, true, 2), (4, false, 2)], &[0]).unwrap();
            assert!(p.derived.is_empty() && p.violations.is_empty());
        }
    }

    #[test]
    fn unknown_status_is_an_error() {
        assert_eq!(
            chain().propagate(&[(0, true, -1)], &[0]),
            Err(UnknownStatus)
        );
    }
}
