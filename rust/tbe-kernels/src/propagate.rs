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

/// The values of the keys: per literal (`2 * key + value`), whether it has no value (zero), is
/// true or is false; per key, the rank of the status of its value.
#[derive(Clone)]
struct Values {
    lit: Vec<u8>,
    status: Vec<i8>,
}

const TRUE: u8 = 1;
const FALSE: u8 = 2;

impl Values {
    #[inline]
    fn set(&mut self, k: usize, value: bool, status: i8) {
        self.lit[2 * k + value as usize] = TRUE;
        self.lit[2 * k + !value as usize] = FALSE;
        self.status[k] = status;
    }
}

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

/// The state unit propagation ends in.
struct Units {
    /// the derived keys in order, with their clauses
    order: Vec<(u32, u32)>,
    violations: Vec<u32>,
    /// the clauses visited that had, or were given, a true literal: (clause, literal), each
    /// once. Their other literals are false.
    held: Vec<(u32, u32)>,
    /// per clause in no block: how many of its literals are not false; with `GONE` on a clause
    /// (in a block or not) that is not there
    own: Vec<u16>,
    /// per block: how many of its shared literals are not false, with `GONE` if one is true
    shared: Vec<u16>,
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

    /// Which clauses are there when the clauses `present` (clause, status rank) take these
    /// statuses and the others are as given to [`ClauseSet::new`]: the [`ABSENT`] clauses that
    /// are there this time. A clause may be given once only. To be made once for the many
    /// propagations that share it ([`ClauseSet::propagate_present`]).
    pub fn present(&self, present: &[(u32, i8)]) -> Present {
        let mut out = self.base.clone();
        for &(j, st) in present {
            let j = j as usize;
            out.status[j] = st;
            out.state[j] &= !GONE;
        }
        out.short = self.short(&out.state);
        out
    }

    /// Propagate from the given facts (key, value, status rank); a key may be given once only.
    /// `role_rank[r]` orders the subjects of the roles as their ids sort (it breaks the last ties
    /// between derivations, by their premises).
    pub fn propagate(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
    ) -> Result<Propagation, UnknownStatus> {
        self.propagate_from(facts, role_rank, &self.base)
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
        self.propagate_from(facts, role_rank, &self.present(present))
    }

    /// [`ClauseSet::propagate_with`], given what [`ClauseSet::present`] made of this set.
    pub fn propagate_present(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &Present,
    ) -> Result<Propagation, UnknownStatus> {
        assert_eq!(present.state.len(), self.n_clauses(), "present is of another clause set");
        self.propagate_from(facts, role_rank, present)
    }

    fn propagate_from(
        &self,
        facts: &[(u32, bool, i8)],
        role_rank: &[u32],
        present: &Present,
    ) -> Result<Propagation, UnknownStatus> {
        let mut last = Values { lit: vec![0; 2 * self.n_keys], status: vec![0; self.n_keys] };
        for &(k, value, status) in facts {
            last.set(k as usize, value, status);
        }
        let mut values = last.clone();
        let units = self.unit_propagate(&mut last, present)?;
        if units.order.is_empty() {
            return Ok(Propagation { derived: Vec::new(), violations: units.violations });
        }
        // the keys unit propagation gave a value (the facts aside): the preferred derivations'
        // targets
        let mut target = vec![false; self.n_keys];
        for &(k, _) in &units.order {
            target[k as usize] = true;
        }
        let best = self.preferred(&mut values, &last, &target, role_rank, &present.status, &units);
        let derived = units
            .order
            .iter()
            .map(|&(k, j)| match best[k as usize] {
                Some((value, status, bj)) => (k, value, status, bj),
                None => (k, last.lit[2 * k as usize + 1] == TRUE, last.status[k as usize], j),
            })
            .collect();
        Ok(Propagation {
            derived,
            violations: units.violations,
        })
    }

    /// `_unit_propagate`: the derived keys in order with their clauses, the violations, and
    /// what it ends with.
    ///
    /// A clause is visited, as in the Python, whenever the number of its literals not known
    /// false becomes one or zero (and it is there): from then on it can give a value or be
    /// violated. The Python also keeps whether a literal of the clause is known true, and does
    /// not visit such a clause; here a visit reads the clause's literals, and does nothing
    /// where one is true, as the sweep's would.
    ///
    /// For a clause of a block that number is the block's, for the shared literals, and one
    /// more unless the clause's own literal is false. So it becomes one or zero when the
    /// block's does, for the clauses that then have so few, and afterwards for a clause whose
    /// own literal becomes false: the blocks with one shared literal not known false at most,
    /// and none true, are kept (`open`: few at any time, of hundreds), and a value is looked
    /// up among the own literals of those alone. No clause of a block with a shared literal
    /// true is visited at all.
    fn unit_propagate(&self, values: &mut Values, present: &Present) -> Result<Units, UnknownStatus> {
        let n = self.n_clauses();
        let clause_status = &present.status;
        // This sweep's clauses still to visit and those of the next sweep, as bit sets: a sweep
        // visits its clauses in increasing order, and only clauses after the one being visited
        // join it, so the next to visit is the next bit set.
        let words = n.div_ceil(64);
        let mut pending = vec![0u64; words];
        let mut later = vec![0u64; words];
        let mut own = present.state.clone();
        let mut shared = self.shared_len.clone();
        for &j in &present.short {
            pending[j as usize / 64] |= 1 << (j % 64);
        }
        for c in 0..2 * self.n_keys {
            match values.lit[c] {
                TRUE => {
                    for &b in self.sharing(c) {
                        shared[b as usize] |= GONE;
                    }
                }
                FALSE => {
                    for &j in self.owned(c) {
                        let j = j as usize;
                        own[j] -= 1;
                        if own[j] <= 1 {
                            pending[j / 64] |= 1 << (j % 64);
                        }
                    }
                    for &b in self.sharing(c) {
                        shared[b as usize] -= 1;
                    }
                }
                _ => {}
            }
        }
        // the clauses of a block that have one literal not known false at most, the block
        // having `left` among the shared ones
        let few = |b: usize, left: u16, own: &[u16], values: &Values, queue: &mut dyn FnMut(usize)| {
            for &(c, q) in &self.by_own[self.blocks[b].first as usize..self.blocks[b].end as usize] {
                if own[q as usize] & GONE == 0 && left + (values.lit[c as usize] != FALSE) as u16 <= 1 {
                    queue(q as usize);
                }
            }
        };
        let mut open: Vec<u32> = Vec::new();
        for b in 0..self.blocks.len() {
            if shared[b] <= 1 {
                open.push(b as u32);
                few(b, shared[b], &own, values, &mut |q| pending[q / 64] |= 1 << (q % 64));
            }
        }
        let mut order = Vec::new();
        let mut violations = Vec::new();
        let mut held = Vec::new();
        let mut any = pending.iter().any(|&w| w != 0);
        let mut any_later = false;
        while any {
            let mut word = 0;
            while word < words {
                if pending[word] == 0 {
                    word += 1;
                    continue;
                }
                let bit = pending[word].trailing_zeros() as usize;
                pending[word] &= pending[word] - 1;
                let j = word * 64 + bit;
                let mut n_open = 0;
                let mut at = 0usize;
                let mut sat = usize::MAX;
                for l in self.lits(j) {
                    let t = values.lit[self.lit[l] as usize];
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
                    held.push((j as u32, sat as u32));
                    continue;
                }
                if n_open == 0 {
                    violations.push(j as u32);
                } else if n_open == 1 {
                    let target = self.lit[at];
                    let mut st = clause_status[j];
                    for l in self.lits(j) {
                        if self.lit[l] != target {
                            st = st.min(values.status[(self.lit[l] >> 1) as usize]);
                        }
                    }
                    if st < 0 {
                        return Err(UnknownStatus);
                    }
                    values.set((target >> 1) as usize, target & 1 != 0, st);
                    order.push((target >> 1, j as u32));
                    held.push((j as u32, at as u32));
                    let mut queue = |q: usize| {
                        if q <= j {
                            later[q / 64] |= 1 << (q % 64);
                            any_later = true;
                        } else {
                            pending[q / 64] |= 1 << (q % 64);
                        }
                    };
                    for &b in self.sharing(target as usize) {
                        shared[b as usize] |= GONE;
                    }
                    // (a clause that is there, or a block none of whose shared literals is
                    // true, has a literal left to lose, this one; where a clause loses several
                    // at once, it is to be visited if it is after the last)
                    let lost = target ^ 1;
                    for &q in self.owned(lost as usize) {
                        let q = q as usize;
                        own[q] -= 1;
                        if own[q] <= 1 {
                            queue(q);
                        }
                    }
                    // the open blocks, as they were, where it is the own literal of a clause
                    open.retain(|&b| shared[b as usize] & GONE == 0);
                    for &b in &open {
                        let block = &self.by_own[self.blocks[b as usize].first as usize..self.blocks[b as usize].end as usize];
                        let from = block.partition_point(|&(c, _)| c < lost);
                        for &(_, q) in block[from..].iter().take_while(|&&(c, _)| c == lost) {
                            if own[q as usize] & GONE == 0 {
                                queue(q as usize);
                            }
                        }
                    }
                    for &b in self.sharing(lost as usize) {
                        let b = b as usize;
                        shared[b] -= 1;
                        if shared[b] <= 1 {
                            if shared[b] == 1 {
                                open.push(b as u32);
                            }
                            few(b, shared[b], &own, values, &mut queue);
                        }
                    }
                }
            }
            // (every bit of this sweep is cleared: each clause was visited)
            std::mem::swap(&mut pending, &mut later);
            any = any_later;
            any_later = false;
        }
        Ok(Units { order, violations, held, own, shared })
    }

    /// The supporting clauses, each with its true literal, in clause order: the clauses that
    /// are there with, in the end (`last`, with the counts of `units`), one literal true, the
    /// value of a target, and the others false.
    fn support(&self, last: &Values, target: &[bool], units: &Units) -> Vec<(u32, u32)> {
        let mut out = Vec::new();
        let mut j = 0;
        while j < self.n_clauses() {
            match self.blocks.get(self.block_of[j] as usize) {
                Some(block) => {
                    self.support_of(last, target, units, self.block_of[j] as usize, &mut out);
                    j = block.end as usize;
                }
                None => {
                    // one literal is not false, and it is true: a clause with a single
                    // literal without a value has given it
                    if units.own[j] == 1 {
                        let l = self.lits(j).find(|&l| last.lit[self.lit[l] as usize] != FALSE);
                        if let Some(l) = l.filter(|&l| self.supports(last, target, l)) {
                            out.push((j as u32, l as u32));
                        }
                    }
                    j += 1;
                }
            }
        }
        out
    }

    /// Whether a literal is true and its key a target.
    #[inline]
    fn supports(&self, last: &Values, target: &[bool], l: usize) -> bool {
        last.lit[self.lit[l] as usize] == TRUE && target[(self.lit[l] >> 1) as usize]
    }

    /// The supporting clauses of a block ([`ClauseSet::support`]), in clause order, added to
    /// `out`.
    fn support_of(&self, last: &Values, target: &[bool], units: &Units, b: usize, out: &mut Vec<(u32, u32)>) {
        let block = &self.blocks[b];
        let s = units.shared[b];
        let there = |j: &usize| units.own[*j] & GONE == 0;
        let own = |j: usize| self.clause_start[j + 1] as usize - 1;
        if s == 0 {
            // the shared literals are false: the clauses whose own literal is true
            for j in (block.first as usize..block.end as usize).filter(there) {
                if self.supports(last, target, own(j)) {
                    out.push((j as u32, own(j) as u32));
                }
            }
        } else if s == GONE | 1 {
            // one shared literal is true and the others false: the clauses whose own literal
            // is false
            let first = self.clause_start[block.first as usize] as usize;
            let live = (first..first + block.n_shared as usize).find(|&l| last.lit[self.lit[l] as usize] != FALSE);
            if let Some(l) = live.filter(|&l| self.supports(last, target, l)) {
                for j in (block.first as usize..block.end as usize).filter(there) {
                    if last.lit[self.lit[own(j)] as usize] == FALSE {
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
    fn preferred(
        &self,
        values: &mut Values,
        last: &Values,
        target: &[bool],
        role_rank: &[u32],
        clause_status: &[i8],
        units: &Units,
    ) -> Vec<Option<(bool, i8, u32)>> {
        let mut result: Vec<Option<(bool, i8, u32)>> = vec![None; self.n_keys];
        let mut depth = vec![0u32; self.n_keys];
        let mut remaining = units.order.len();
        let mut best: Vec<Option<Step>> = vec![None; self.n_keys];
        let mut first: Vec<u32> = vec![u32::MAX; self.n_keys];
        let mut best_keys: Vec<u32> = Vec::new();
        // the supporting clauses that are not deferred: those unit propagation visited, but
        // for the clauses of blocks with a shared literal true, which it did not look at
        let dead = |b: u32| b != NO_BLOCK && units.shared[b as usize] & GONE != 0;
        let mut plain: Vec<(u32, u32)> = units
            .held
            .iter()
            .copied()
            .filter(|&(j, l)| {
                !self.clause_deferred[j as usize] && self.supports(last, target, l as usize) && !dead(self.block_of[j as usize])
            })
            .collect();
        for &b in &self.plain_blocks {
            if dead(b) {
                let from = plain.len();
                self.support_of(last, target, units, b as usize, &mut plain);
                let mut at = from;
                for i in from..plain.len() {
                    if !self.clause_deferred[plain[i].0 as usize] {
                        plain[at] = plain[i];
                        at += 1;
                    }
                }
                plain.truncate(at);
            }
        }
        #[cfg(debug_assertions)]
        {
            let mut held: Vec<u32> = plain.iter().map(|x| x.0).collect();
            held.sort_unstable();
            let mut counted = self.support(last, target, units);
            counted.retain(|&(j, _)| !self.clause_deferred[j as usize]);
            let counted: Vec<u32> = counted.iter().map(|x| x.0).collect();
            assert_eq!(held, counted, "the supporting clauses visited are those the counts give");
        }
        let mut all: Option<Vec<(u32, u32)>> = None;
        // per key: the first of the clauses (indices into the phase's clauses) that wait for
        // its value; per clause: the next that waits for the same
        const NONE: u32 = u32::MAX;
        let mut waiting = vec![NONE; self.n_keys];
        let mut next: Vec<u32> = Vec::new();
        let mut ready: Vec<u32> = Vec::new();
        for level in (0..N_STATUS).rev() {
            for phase in 0..2 {
                if remaining == 0 {
                    return result;
                }
                if phase == 1 && !self.has_deferred {
                    continue;
                }
                let clauses: &[(u32, u32)] = if phase == 0 {
                    &plain
                } else {
                    all.get_or_insert_with(|| self.support(last, target, units))
                };
                let threshold = level as i8;
                // `best` and `first` are empty here: every phase starts afresh
                debug_assert!(best_keys.is_empty());
                // The step of a clause whose premises all have values, unless its literal has
                // one too or the step's status is too weak.
                let consider = |(j, at): (u32, u32),
                                best: &mut Vec<Option<Step>>,
                                first: &mut Vec<u32>,
                                best_keys: &mut Vec<u32>,
                                values: &Values,
                                depth: &[u32]| {
                    let j = j as usize;
                    let code = self.lit[at as usize];
                    if values.lit[code as usize] != 0 {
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
                            status = status.min(values.status[k]);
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
                // Make a clause wait for a premise without a value, if it has one.
                let wait = |i: usize, waiting: &mut [u32], next: &mut [u32], values: &Values| -> bool {
                    let (j, at) = clauses[i];
                    let premise = self.lits(j as usize).find(|&l| l != at as usize && values.lit[self.lit[l] as usize] == 0);
                    if let Some(l) = premise {
                        let k = (self.lit[l] >> 1) as usize;
                        next[i] = waiting[k];
                        waiting[k] = i as u32;
                    }
                    premise.is_some()
                };
                waiting.fill(NONE);
                next.clear();
                next.resize(clauses.len(), NONE);
                for (i, &(j, at)) in clauses.iter().enumerate() {
                    let j = j as usize;
                    // (a clause this phase does not use; one whose literal has its value)
                    if clause_status[j] < threshold
                        || (phase == 0 && self.clause_deferred[j])
                        || values.lit[self.lit[at as usize] as usize] != 0
                    {
                        continue;
                    }
                    if !wait(i, &mut waiting, &mut next, values) {
                        consider(clauses[i], &mut best, &mut first, &mut best_keys, values, &depth);
                    }
                }
                loop {
                    if remaining == 0 {
                        return result;
                    }
                    if best_keys.is_empty() {
                        break;
                    }
                    let least = best_keys
                        .iter()
                        .map(|&k| best[k as usize].unwrap().dp)
                        .min()
                        .unwrap();
                    // in the order a scan of the clauses would first meet each value
                    let mut chosen: Vec<(u32, u32)> = best_keys
                        .iter()
                        .filter(|&&k| best[k as usize].unwrap().dp == least)
                        .map(|&k| (first[k as usize], k))
                        .collect();
                    chosen.sort_unstable();
                    best_keys.retain(|&k| best[k as usize].unwrap().dp != least);
                    ready.clear();
                    for &(_, k) in &chosen {
                        let k = k as usize;
                        let s = best[k].take().unwrap();
                        first[k] = u32::MAX;
                        values.set(k, s.value, s.status);
                        depth[k] = least;
                        result[k] = Some((s.value, s.status, s.clause));
                        remaining -= 1;
                        let mut i = std::mem::replace(&mut waiting[k], NONE);
                        while i != NONE {
                            let after = next[i as usize];
                            if !wait(i as usize, &mut waiting, &mut next, values) {
                                ready.push(i);
                            }
                            i = after;
                        }
                    }
                    for &i in &ready {
                        consider(clauses[i as usize], &mut best, &mut first, &mut best_keys, values, &depth);
                    }
                }
                // leftover candidates of this phase are dropped, as the Python's are
                for &k in &best_keys {
                    best[k as usize] = None;
                    first[k as usize] = u32::MAX;
                }
                best_keys.clear();
            }
        }
        result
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
