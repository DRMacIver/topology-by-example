//! Shared unconditional ZFC operator-transfer compiler, zero-allocation event-driven
//! forward propagator, and pre-built SAT template image contradiction checker.

use crate::bitset::{lit_code, lit_neg, LitBits};
use crate::pool::{close_cond_bits, BuiltPool};
use tbe_query_core::kb::KbIndex;
use tbe_query_core::sat::{Lit, SatSolver, SolveResult};

/// One compiled transfer clause: disjunctive literals `(role, lit_code)` where role is `0=result, 1=arg1, 2=arg2`,
/// plus required side conditions `(role, cond_idx)`.
#[derive(Debug, Clone)]
pub struct OpClause {
    pub literals: Vec<(u8, u16)>,
    pub conditions: Vec<(u8, usize)>,
}

/// Pre-split single-result-literal rule: fires `res_lit` when `arg1` has all `arg1_req`,
/// `arg2` has all `arg2_req`, arg conditions hold, and `out_cond` has `need_res_cond`.
#[derive(Debug, Clone)]
pub struct DirectRule {
    pub res_lit: u16,
    pub need_res_cond: u64,
    pub arg1_cond: u64,
    pub arg2_cond: u64,
    /// Negated arg1 literals that must all be present in `arg1`.
    pub arg1_req: Vec<u16>,
    /// Negated arg2 literals that must all be present in `arg2`.
    pub arg2_req: Vec<u16>,
}

/// Pre-split residual clause (0 or >=2 result literals).
#[derive(Debug, Clone)]
pub struct ResidualClause {
    pub res_lits: Vec<u16>,
    pub need_res_cond: u64,
    pub arg1_cond: u64,
    pub arg2_cond: u64,
    pub arg1_req: Vec<u16>,
    pub arg2_req: Vec<u16>,
}

/// Reusable scratch buffers for zero-allocation `forward_unit_into`.
#[derive(Debug, Clone)]
pub struct ForwardScratch {
    pub out: LitBits,
    queue: Vec<u16>,
    remaining: Vec<u16>,
    base_remaining: Vec<u16>,
    active_res: Vec<usize>,
}

/// One compiled ZFC operator (arity 1 or 2).
#[derive(Debug, Clone)]
pub struct CompiledOp {
    pub id: String,
    pub arity: usize,
    pub clauses: Vec<OpClause>,
    pub direct_rules: Vec<DirectRule>,
    pub residual_clauses: Vec<ResidualClause>,
    /// Both signs of every input variable read by each argument. Index 0
    /// is the union, used when both arguments are the same variable.
    input_masks: [LitBits; 3],
    /// Condition mask per role (`0=result, 1=arg1, 2=arg2`).
    pub cond_masks: [u64; 3],
    /// Exact sound condition preservation rules `(cond_idx, mode)` where `0=always, 1=all, 2=any`.
    pub cond_transfers: Vec<(usize, u8)>,
}

impl CompiledOp {
    /// Restrict to the variables of this argument. A missing literal is
    /// different from a known negation, which can fire a transfer rule.
    pub fn project(&self, bits: &LitBits, role: usize) -> Vec<u64> {
        bits.words
            .iter()
            .zip(&self.input_masks[role].words)
            .map(|(word, mask)| word & mask)
            .collect()
    }
}

/// Pre-compiled bank of all unconditional ZFC operators with usable transfer clauses,
/// plus indexed event-driven ZFC unit propagation tables.
#[derive(Debug, Clone)]
pub struct OperatorBank {
    pub n_props: usize,
    pub ops: Vec<CompiledOp>,
    pub zfc_clauses: Vec<Vec<u16>>,
    pub zfc_units: Vec<u16>,
    /// For binary clause `a v b`: `zfc_binary[a^1]` contains `b`, `zfc_binary[b^1]` contains `a`.
    pub zfc_binary: Vec<Vec<u16>>,
    /// Long clauses (length >= 3).
    pub zfc_long_clauses: Vec<Vec<u16>>,
    /// For each literal `l`, indices of long clauses containing `l^1` (so setting `l` falsifies one lit).
    pub zfc_long_triggers: Vec<Vec<usize>>,
    pub cond_triggers: Vec<(usize, u16)>,
    pub nontrivial_cond_idx: Option<usize>,
    pub nonempty_cond_idx: Option<usize>,
    pub fixed_base_indices: Vec<usize>,
}

impl OperatorBank {
    pub fn build(kb_index: &KbIndex, pool: &BuiltPool, fixed_base_spaces: &[String]) -> Self {
        let n_props = pool.prop_ids.len();
        let n_lits = 2 * n_props;

        let mut ct_map: std::collections::HashMap<&str, Vec<(usize, u8)>> =
            std::collections::HashMap::new();
        for (op_id, ci, mode) in &pool.op_cond_transfers {
            ct_map.entry(op_id.as_str()).or_default().push((*ci, *mode));
        }

        let mut zfc_units = Vec::new();
        let mut zfc_binary = vec![Vec::new(); n_lits];
        let mut zfc_long_clauses = Vec::new();
        let mut zfc_long_triggers = vec![Vec::new(); n_lits];
        for c in &pool.zfc_clauses {
            match c.len() {
                0 => {}
                1 => zfc_units.push(c[0]),
                2 => {
                    let (a, b) = (c[0], c[1]);
                    if (a as usize) < n_lits && (b as usize) < n_lits {
                        zfc_binary[lit_neg(a) as usize].push(b);
                        zfc_binary[lit_neg(b) as usize].push(a);
                    }
                }
                _ => {
                    let cid = zfc_long_clauses.len();
                    for &lc in c {
                        if (lc as usize) < n_lits {
                            zfc_long_triggers[lit_neg(lc) as usize].push(cid);
                        }
                    }
                    zfc_long_clauses.push(c.clone());
                }
            }
        }

        let mut ops = Vec::new();
        for op_def in &kb_index.kb.operators {
            if op_def.stub || (op_def.arity != 1 && op_def.arity != 2) {
                continue;
            }
            let Some(tcs) = kb_index.transfers_by_op.get(&op_def.id) else {
                continue;
            };
            let mut clauses = Vec::new();
            let mut direct_rules = Vec::new();
            let mut residual_clauses = Vec::new();
            let mut input_masks = std::array::from_fn(|_| LitBits::new(n_lits));
            let mut cond_masks = [0u64; 3];
            for tc in tcs {
                if !tc.axioms.is_empty() || tc.hypothetical {
                    continue;
                }
                let mut lits = Vec::with_capacity(tc.literals.len());
                let mut ok = true;
                for &(role, pi, pos) in &tc.literals {
                    if pi >= n_props || role > op_def.arity as u8 {
                        ok = false;
                        break;
                    }
                    let lc = lit_code(pi, pos);
                    if role > 0 {
                        for r in [0, role as usize] {
                            input_masks[r].set(lc as usize);
                            input_masks[r].set(lit_neg(lc) as usize);
                        }
                    }
                    lits.push((role, lc));
                }
                if !ok || lits.is_empty() {
                    continue;
                }
                let mut conds = Vec::with_capacity(tc.conditions.len());
                let mut need_res_cond = 0u64;
                let mut arg1_cond = 0u64;
                let mut arg2_cond = 0u64;
                for &(role, ci) in &tc.conditions {
                    if role <= 2 && ci < 64 {
                        let mask = 1u64 << ci;
                        cond_masks[role as usize] |= mask;
                        match role {
                            0 => need_res_cond |= mask,
                            1 => arg1_cond |= mask,
                            _ => arg2_cond |= mask,
                        }
                        conds.push((role, ci));
                    } else {
                        ok = false;
                        break;
                    }
                }
                if !ok {
                    continue;
                }
                let mut res_lits = Vec::new();
                let mut arg1_req = Vec::new();
                let mut arg2_req = Vec::new();
                for &(role, lc) in &lits {
                    match role {
                        0 => res_lits.push(lc),
                        1 => arg1_req.push(lit_neg(lc)),
                        _ => arg2_req.push(lit_neg(lc)),
                    }
                }
                if res_lits.len() == 1 {
                    direct_rules.push(DirectRule {
                        res_lit: res_lits[0],
                        need_res_cond,
                        arg1_cond,
                        arg2_cond,
                        arg1_req,
                        arg2_req,
                    });
                } else {
                    residual_clauses.push(ResidualClause {
                        res_lits,
                        need_res_cond,
                        arg1_cond,
                        arg2_cond,
                        arg1_req,
                        arg2_req,
                    });
                }
                clauses.push(OpClause {
                    literals: lits,
                    conditions: conds,
                });
            }
            if clauses.is_empty() {
                continue;
            }
            let cond_transfers = ct_map.remove(op_def.id.as_str()).unwrap_or_default();
            // A clause may test a condition on the result which in turn
            // depends on an input condition, even if no clause tests the
            // latter explicitly. The cache and SAT template need that bit.
            let mut result_needs = cond_masks[0];
            if let (Some(nt), Some(ne)) = (pool.nontrivial_cond_idx, pool.nonempty_cond_idx) {
                if nt < 64 && ne < 64 && result_needs & (1 << ne) != 0 {
                    result_needs |= 1 << nt;
                }
            }
            for &(ci, mode) in &cond_transfers {
                if ci < 64 && mode != 0 && result_needs & (1 << ci) != 0 {
                    cond_masks[1] |= 1 << ci;
                    if op_def.arity == 2 {
                        cond_masks[2] |= 1 << ci;
                    }
                }
            }
            ops.push(CompiledOp {
                id: op_def.id.clone(),
                arity: op_def.arity,
                clauses,
                direct_rules,
                residual_clauses,
                input_masks,
                cond_masks,
                cond_transfers,
            });
        }
        ops.sort_by(|a, b| a.id.cmp(&b.id));

        let mut fixed_base_indices = Vec::new();
        for sid in fixed_base_spaces {
            let pos = pool
                .named_indices
                .get(sid)
                .copied()
                .or_else(|| pool.profiles.iter().position(|p| p.id == *sid));
            if let Some(pos) = pos {
                fixed_base_indices.push(pos);
            }
        }
        fixed_base_indices.sort_unstable();
        fixed_base_indices.dedup();
        Self {
            n_props,
            ops,
            zfc_clauses: pool.zfc_clauses.clone(),
            zfc_units,
            zfc_binary,
            zfc_long_clauses,
            zfc_long_triggers,
            cond_triggers: pool.cond_triggers.clone(),
            nontrivial_cond_idx: pool.nontrivial_cond_idx,
            nonempty_cond_idx: pool.nonempty_cond_idx,
            fixed_base_indices,
        }
    }

    pub fn new_scratch(&self) -> ForwardScratch {
        let base_remaining: Vec<u16> = self
            .zfc_long_clauses
            .iter()
            .map(|c| c.len() as u16)
            .collect();
        let remaining = base_remaining.clone();
        ForwardScratch {
            out: LitBits::new(2 * self.n_props),
            queue: Vec::with_capacity(64),
            remaining,
            base_remaining,
            active_res: Vec::with_capacity(32),
        }
    }

    /// Compute the exact initial sound result condition bits strictly from `op.cond_transfers`.
    #[inline]
    pub fn initial_result_cond(&self, op: &CompiledOp, arg1_cond: u64, arg2_cond: u64) -> u64 {
        let mut out_cond = 0u64;
        for &(ci, mode) in &op.cond_transfers {
            if ci >= 64 {
                continue;
            }
            let mask = 1u64 << ci;
            let holds = match mode {
                0 => true,
                1 => (arg1_cond & mask) != 0 && (op.arity == 1 || (arg2_cond & mask) != 0),
                2 => (arg1_cond & mask) != 0 || (op.arity == 2 && (arg2_cond & mask) != 0),
                _ => false,
            };
            if holds {
                out_cond |= mask;
            }
        }
        if let (Some(nt), Some(ne)) = (self.nontrivial_cond_idx, self.nonempty_cond_idx) {
            if nt < 64 && ne < 64 && (out_cond & (1u64 << nt)) != 0 {
                out_cond |= 1u64 << ne;
            }
        }
        out_cond
    }

    #[inline]
    fn drain_zfc_worklist(&self, scratch: &mut ForwardScratch) -> bool {
        let mut qi = 0;
        while qi < scratch.queue.len() {
            let l = scratch.queue[qi] as usize;
            qi += 1;
            for &b in &self.zfc_binary[l] {
                if !scratch.out.has(b as usize) {
                    if scratch.out.has(lit_neg(b) as usize) {
                        return false;
                    }
                    scratch.out.set(b as usize);
                    scratch.queue.push(b);
                }
            }
            for &cid in &self.zfc_long_triggers[l] {
                let r = scratch.remaining[cid];
                if r <= 2 {
                    let cl = &self.zfc_long_clauses[cid];
                    let mut unassigned: Option<u16> = None;
                    let mut satisfied = false;
                    let mut two = false;
                    for &lc in cl {
                        if scratch.out.has(lc as usize) {
                            satisfied = true;
                            break;
                        }
                        if !scratch.out.has(lit_neg(lc) as usize) {
                            if unassigned.is_some() {
                                two = true;
                                break;
                            }
                            unassigned = Some(lc);
                        }
                    }
                    if !satisfied && !two {
                        match unassigned {
                            None => return false,
                            Some(lc) => {
                                if scratch.out.has(lit_neg(lc) as usize) {
                                    return false;
                                }
                                scratch.out.set(lc as usize);
                                scratch.queue.push(lc);
                            }
                        }
                    }
                }
                if r > 0 {
                    scratch.remaining[cid] = r - 1;
                }
            }
        }
        scratch.queue.clear();
        true
    }

    /// Zero-allocation forward unit propagation writing output into `scratch.out`.
    /// Returns `Some(out_cond)` on success, or `None` on contradiction.
    pub fn forward_unit_into(
        &self,
        op: &CompiledOp,
        arg1: &LitBits,
        arg1_cond: u64,
        arg2: Option<&LitBits>,
        arg2_cond: u64,
        scratch: &mut ForwardScratch,
    ) -> Option<u64> {
        scratch.out.clear();
        scratch.queue.clear();
        scratch.active_res.clear();
        scratch.remaining.copy_from_slice(&scratch.base_remaining);

        let mut out_cond = self.initial_result_cond(op, arg1_cond, arg2_cond);
        let a2 = arg2.unwrap_or(arg1);

        // Seed ZFC unit clauses.
        for &u in &self.zfc_units {
            if !scratch.out.has(u as usize) {
                if scratch.out.has(lit_neg(u) as usize) {
                    return None;
                }
                scratch.out.set(u as usize);
                scratch.queue.push(u);
            }
        }

        // Fast pass over pre-split direct single-result rules.
        let mut need_res_cond_rules = false;
        for dr in &op.direct_rules {
            if (arg1_cond & dr.arg1_cond) != dr.arg1_cond
                || (arg2_cond & dr.arg2_cond) != dr.arg2_cond
            {
                continue;
            }
            if !dr.arg1_req.iter().all(|&l| arg1.has(l as usize)) {
                continue;
            }
            if !dr.arg2_req.iter().all(|&l| a2.has(l as usize)) {
                continue;
            }
            if (out_cond & dr.need_res_cond) != dr.need_res_cond {
                need_res_cond_rules = true;
                continue;
            }
            let lc = dr.res_lit;
            if !scratch.out.has(lc as usize) {
                if scratch.out.has(lit_neg(lc) as usize) {
                    return None;
                }
                scratch.out.set(lc as usize);
                scratch.queue.push(lc);
            }
        }

        // Collect active residual clauses (0 or >=2 result literals).
        for (ri, rc) in op.residual_clauses.iter().enumerate() {
            if (arg1_cond & rc.arg1_cond) != rc.arg1_cond
                || (arg2_cond & rc.arg2_cond) != rc.arg2_cond
            {
                continue;
            }
            if !rc.arg1_req.iter().all(|&l| arg1.has(l as usize)) {
                continue;
            }
            if !rc.arg2_req.iter().all(|&l| a2.has(l as usize)) {
                continue;
            }
            if rc.res_lits.is_empty() && (out_cond & rc.need_res_cond) == rc.need_res_cond {
                return None;
            }
            scratch.active_res.push(ri);
        }

        if !self.drain_zfc_worklist(scratch) {
            return None;
        }
        out_cond = close_cond_bits(
            &scratch.out,
            out_cond,
            &self.cond_triggers,
            self.nontrivial_cond_idx,
            self.nonempty_cond_idx,
        );

        // Fixpoint only if residual or result-cond-gated rules exist.
        if !scratch.active_res.is_empty() || need_res_cond_rules {
            loop {
                let mut changed = false;
                if need_res_cond_rules {
                    for dr in &op.direct_rules {
                        if dr.need_res_cond == 0
                            || (out_cond & dr.need_res_cond) != dr.need_res_cond
                            || scratch.out.has(dr.res_lit as usize)
                        {
                            continue;
                        }
                        if (arg1_cond & dr.arg1_cond) != dr.arg1_cond
                            || (arg2_cond & dr.arg2_cond) != dr.arg2_cond
                            || !dr.arg1_req.iter().all(|&l| arg1.has(l as usize))
                            || !dr.arg2_req.iter().all(|&l| a2.has(l as usize))
                        {
                            continue;
                        }
                        if scratch.out.has(lit_neg(dr.res_lit) as usize) {
                            return None;
                        }
                        scratch.out.set(dr.res_lit as usize);
                        scratch.queue.push(dr.res_lit);
                        changed = true;
                    }
                }
                for &ri in &scratch.active_res {
                    let rc = &op.residual_clauses[ri];
                    if (out_cond & rc.need_res_cond) != rc.need_res_cond {
                        continue;
                    }
                    let mut unassigned: Option<u16> = None;
                    let mut satisfied = false;
                    let mut two = false;
                    for &lc in &rc.res_lits {
                        if scratch.out.has(lc as usize) {
                            satisfied = true;
                            break;
                        }
                        if !scratch.out.has(lit_neg(lc) as usize) {
                            if unassigned.is_some() {
                                two = true;
                                break;
                            }
                            unassigned = Some(lc);
                        }
                    }
                    if satisfied || two {
                        continue;
                    }
                    let lc = unassigned?;
                    if scratch.out.has(lit_neg(lc) as usize) {
                        return None;
                    }
                    scratch.out.set(lc as usize);
                    scratch.queue.push(lc);
                    changed = true;
                }
                if !changed {
                    break;
                }
                if !self.drain_zfc_worklist(scratch) {
                    return None;
                }
                out_cond = close_cond_bits(
                    &scratch.out,
                    out_cond,
                    &self.cond_triggers,
                    self.nontrivial_cond_idx,
                    self.nonempty_cond_idx,
                );
            }
        }
        Some(out_cond)
    }

    /// Convenience allocating wrapper over `forward_unit_into`.
    pub fn forward_unit(
        &self,
        op: &CompiledOp,
        arg1: &LitBits,
        arg1_cond: u64,
        arg2: Option<&LitBits>,
        arg2_cond: u64,
    ) -> Option<(LitBits, u64)> {
        let mut scratch = self.new_scratch();
        let oc = self.forward_unit_into(op, arg1, arg1_cond, arg2, arg2_cond, &mut scratch)?;
        Some((scratch.out, oc))
    }

    /// Build a reusable SAT solver template for `(op, arg1_cond, arg2_cond)`.
    pub fn build_op_sat_template(
        &self,
        op: &CompiledOp,
        arg1_cond: u64,
        arg2_cond: u64,
    ) -> SatSolver {
        self.image_sat_template(op, arg1_cond, arg2_cond, false)
    }

    /// For `op(x, x)`, both roles read the same property variables, including
    /// those whose signs are unknown. Pass the input assumptions just once.
    pub fn build_self_op_sat_template(
        &self,
        op: &CompiledOp,
        arg1_cond: u64,
        arg2_cond: u64,
    ) -> SatSolver {
        assert_eq!(op.arity, 2);
        self.image_sat_template(op, arg1_cond, arg2_cond, true)
    }

    fn image_sat_template(
        &self,
        op: &CompiledOp,
        arg1_cond: u64,
        arg2_cond: u64,
        self_pair: bool,
    ) -> SatSolver {
        let n = self.n_props;
        let mut sat = SatSolver::new();
        let offsets = [0, n, if self_pair { n } else { 2 * n }];
        let guard_base = offsets[op.arity] + n;
        sat.ensure_vars(guard_base);

        for c in &self.zfc_clauses {
            sat.add_clause(c.iter().map(|&lc| Lit(lc as u32)).collect());
        }

        let res_cond = self.initial_result_cond(op, arg1_cond, arg2_cond);
        // A result literal can establish a guard after transfer or ZFC inference.
        // Give each unknown guard a SAT variable. Each signed trigger implies
        // the guard, with no converse, just as in close_cond_bits.
        let guard = |ci: usize| Lit::pos(guard_base + ci);
        let mut needed = op.cond_masks[0] & !res_cond;
        if needed != 0 {
            if let (Some(nt), Some(ne)) = (self.nontrivial_cond_idx, self.nonempty_cond_idx) {
                if nt < 64 && ne < 64 && needed & (1 << ne) != 0 {
                    needed |= 1 << nt;
                    sat.add_clause(vec![guard(nt).not(), guard(ne)]);
                }
            }
            for &(ci, lc) in &self.cond_triggers {
                if ci < 64 && needed & (1 << ci) != 0 {
                    sat.add_clause(vec![Lit(lc as u32).not(), guard(ci)]);
                }
            }
        }

        let arg_conds = [arg1_cond, arg2_cond];
        'clauses: for cl in &op.clauses {
            let mut lits = Vec::with_capacity(cl.literals.len() + cl.conditions.len());
            for &(role, ci) in &cl.conditions {
                let mask = 1u64 << ci;
                if role == 0 {
                    if res_cond & mask == 0 {
                        lits.push(guard(ci).not());
                    }
                } else if arg_conds[(role - 1) as usize] & mask == 0 {
                    continue 'clauses;
                }
            }
            for &(role, lc) in &cl.literals {
                let var = offsets[role as usize] + (lc >> 1) as usize;
                lits.push(Lit::from_signed(var, (lc & 1) == 0));
            }
            sat.add_clause(lits);
        }
        sat
    }

    /// Check SAT consistency of an operator image using a pre-built solver template.
    pub fn check_image_sat_with_solver(
        sat: &mut SatSolver,
        n_props: usize,
        arg1: &LitBits,
        arg2: Option<&LitBits>,
    ) -> Result<(), Vec<u16>> {
        let mut assump = Vec::new();
        for lc in arg1.iter_ones() {
            let var = (lc >> 1) + n_props;
            assump.push(Lit::from_signed(var, (lc & 1) == 0));
        }
        if let Some(a2) = arg2 {
            for lc in a2.iter_ones() {
                let var = (lc >> 1) + 2 * n_props;
                assump.push(Lit::from_signed(var, (lc & 1) == 0));
            }
        }
        match sat.solve(&assump) {
            SolveResult::Sat => Ok(()),
            SolveResult::Unsat(core) => {
                let mut core_lits: Vec<u16> = core
                    .into_iter()
                    .filter(|l| l.var() >= n_props && l.var() < 2 * n_props)
                    .map(|l| lit_code(l.var() - n_props, l.is_pos()))
                    .collect();
                core_lits.sort_unstable();
                core_lits.dedup();
                Err(core_lits)
            }
        }
    }

    /// Convenience one-shot image SAT check.
    pub fn check_image_sat(
        &self,
        op: &CompiledOp,
        arg1: &LitBits,
        arg1_cond: u64,
        arg2: Option<&LitBits>,
        arg2_cond: u64,
    ) -> Result<(), Vec<u16>> {
        let mut sat = self.build_op_sat_template(op, arg1_cond, arg2_cond);
        Self::check_image_sat_with_solver(&mut sat, self.n_props, arg1, arg2)
    }

    /// Build a compact index over variable-arity tuples (`k >= 2`) for fast lookup of all
    /// tuples covered by a `LitBits`.
    pub fn index_tuples(n_lits: usize, tuples: &[Vec<u16>], freqs: &[usize]) -> TupleIndex {
        let mut by_pair: Vec<Vec<(u32, u8, u32)>> = vec![Vec::new(); n_lits * n_lits];
        let mut neighbors = vec![LitBits::new(n_lits); n_lits];
        let mut rest_pool: Vec<u16> = Vec::new();
        for (ti, tup) in tuples.iter().enumerate() {
            if tup.len() < 2 {
                continue;
            }
            let mut s = tup.clone();
            s.sort_by_key(|&l| freqs[l as usize]);
            let a = s[0] as usize;
            let b = s[1] as usize;
            let rest_start = rest_pool.len() as u32;
            let rest_len = (s.len() - 2) as u8;
            rest_pool.extend_from_slice(&s[2..]);
            by_pair[a * n_lits + b].push((rest_start, rest_len, ti as u32));
            neighbors[a].set(b);
        }
        TupleIndex {
            n_lits,
            by_pair,
            neighbors,
            rest_pool,
        }
    }
}

/// Inverted pair-indexed variable-arity tuple table for O(hits) lookup of all tuples covered by a `LitBits`.
pub struct TupleIndex {
    pub n_lits: usize,
    pub by_pair: Vec<Vec<(u32, u8, u32)>>,
    pub neighbors: Vec<LitBits>,
    pub rest_pool: Vec<u16>,
}

impl TupleIndex {
    pub fn lookup(&self, bits: &LitBits, out: &mut Vec<u32>) {
        let nw = bits.words.len();
        for a in bits.iter_ones() {
            if a >= self.n_lits {
                break;
            }
            let nb = &self.neighbors[a];
            let row_base = a * self.n_lits;
            for wi in 0..nw {
                let mut m = bits.words[wi] & nb.words[wi];
                while m != 0 {
                    let tz = m.trailing_zeros() as usize;
                    m &= m - 1;
                    let b = (wi << 6) + tz;
                    if b >= self.n_lits {
                        break;
                    }
                    for &(start, len, ti) in &self.by_pair[row_base + b] {
                        let s = start as usize;
                        let e = s + len as usize;
                        if self.rest_pool[s..e].iter().all(|&c| bits.has(c as usize)) {
                            out.push(ti);
                        }
                    }
                }
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::pool::build_pool;
    use serde_json::{json, Value};
    use tbe_query_core::kb::{KnowledgeBase, KB_VERSION};

    fn test_bank(arity: usize, clauses: Value) -> OperatorBank {
        let properties =
            ["a", "b", "c", "d", "p"].map(|id| json!({"id": id, "name": id, "role": "main"}));
        let kb: KnowledgeBase = serde_json::from_value(json!({
            "version": KB_VERSION, "fingerprint": "test", "properties": properties,
            "conditions": [
                {"id": "nonempty", "lean": "Nonempty", "implied_by": [["c", true]]},
                {"id": "nontrivial", "lean": "Nontrivial", "implied_by": [["p", false]]}
            ],
            "operators": [{"id": "op", "name": "op", "arity": arity}],
            "transfers": [{"id": "t", "name": "t", "operator": "op", "clauses": clauses}],
            "axioms": [], "axiom_implications": [], "consistency_regimes": [],
            "families": [], "spaces": [], "implications": [], "characterisations": [],
            "cardinal_bridges": [], "cardinal_rules": [],
            "relational_transfers": [], "concrete_relations": []
        }))
        .unwrap();
        let pool = build_pool(&kb, None, None, false).unwrap();
        OperatorBank::build(&KbIndex::build(kb), &pool, &[])
    }

    fn lit(role: &str, property: &str, positive: bool) -> Value {
        json!({"role": role, "property": property, "positive": positive})
    }

    #[test]
    fn result_guards_follow_signed_literals_and_nontrivial_implies_nonempty() {
        // Either c or ¬p establishes nonemptiness of the result. With b,
        // this activates a guarded rule that contradicts the unguarded ¬d.
        for (trigger, sign) in [("c", true), ("p", false)] {
            let bank = test_bank(
                1,
                json!([
                    {"literals": [lit("arg1", "a", false), lit("result", trigger, sign)]},
                    {"literals": [lit("arg1", "b", false), lit("result", "d", false)]},
                    {"literals": [lit("arg1", "b", false), lit("result", "d", true)],
                     "conditions": [["result", "nonempty"]]}
                ]),
            );
            let op = &bank.ops[0];
            let mut sat = bank.build_op_sat_template(op, 0, 0);
            let mut image_is_sat = |arg: &LitBits| {
                OperatorBank::check_image_sat_with_solver(&mut sat, bank.n_props, arg, None).is_ok()
            };
            let mut input = LitBits::new(2 * bank.n_props);
            input.set(lit_code(1, true) as usize);
            // With b alone, the result may have neither trigger.
            assert!(bank.forward_unit(op, &input, 0, None, 0).is_some());
            assert!(image_is_sat(&input));
            input.set(lit_code(0, true) as usize);
            assert!(bank.forward_unit(op, &input, 0, None, 0).is_none());
            assert!(!image_is_sat(&input));
        }
    }

    #[test]
    fn self_pair_shares_unknown_signs_and_reports_both_roles_in_core() {
        // a(x) and b(y) force c on the result, which requires p(x) and ¬p(y).
        // Independent argument blocks allow opposite signs for the unknown p.
        let bank = test_bank(
            2,
            json!([
                {"literals": [lit("arg1", "a", false), lit("arg2", "b", false),
                              lit("result", "c", true)]},
                {"literals": [lit("arg1", "p", true), lit("result", "c", false)]},
                {"literals": [lit("arg2", "p", false), lit("result", "c", false)]}
            ]),
        );
        let op = &bank.ops[0];
        let mut input = LitBits::new(2 * bank.n_props);
        input.set(lit_code(0, true) as usize);
        input.set(lit_code(1, true) as usize);
        assert!(bank.check_image_sat(op, &input, 0, Some(&input), 0).is_ok());
        let mut sat = bank.build_self_op_sat_template(op, 0, 0);
        assert_eq!(
            OperatorBank::check_image_sat_with_solver(&mut sat, bank.n_props, &input, None),
            Err(vec![lit_code(0, true), lit_code(1, true)])
        );
    }

    #[test]
    fn tuple_index_matches_brute_force_mixed_arity() {
        let n_lits = 16;
        let tuples = vec![
            vec![0, 2],
            vec![0, 2, 4],
            vec![1, 3, 5, 7],
            vec![2, 4, 6, 8, 10],
            vec![0, 4, 8, 12, 14],
            vec![3, 7, 11],
        ];
        let mut freqs = vec![0usize; n_lits];
        for t in &tuples {
            for &l in t {
                freqs[l as usize] += 1;
            }
        }
        let idx = OperatorBank::index_tuples(n_lits, &tuples, &freqs);
        let mut bits = LitBits::new(n_lits);
        for &l in &[0usize, 2, 4, 6, 8, 10, 11, 3] {
            bits.set(l);
        }
        let mut got = Vec::new();
        idx.lookup(&bits, &mut got);
        got.sort_unstable();
        let expected: Vec<u32> = tuples
            .iter()
            .enumerate()
            .filter_map(|(i, t)| t.iter().all(|&l| bits.has(l as usize)).then_some(i as u32))
            .collect();
        assert_eq!(got, expected);
    }
}
