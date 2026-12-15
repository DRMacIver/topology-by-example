"""Checked Lean proof trees for conditionally derived property values."""
import base64
import hashlib

from .content import (CONDITION_TRANSFERS, applicable_family_values, axiom_closure, condition_closure,
                      derived_cases, established_conditions, space_row, substitute)
from .content_lean import (_expr, _lit, _proof, _family_value_proof, axiom_statement,
                           CLASS_EXPR_RE, FAMILY_CLASS_RE, _substitute_x)


def stable_suffix(*parts):
    """Use a compact Lean identifier derived from the semantic key."""
    digest = hashlib.sha256("\0".join(map(str, parts)).encode()).digest()
    return base64.b32encode(digest[:8]).decode()[:12]


class ConditionalProof:
    """Reconstruct an existing branch, retaining every premise and transfer theorem."""

    def __init__(self, c, axioms, *, logic_pool=None, initial_lines=None):
        self.c = c
        self.axioms = axioms
        self.logic_pool = logic_pool
        self.lines = ['classical'] if initial_lines is None else list(initial_lines)
        self.done = {}
        self.serial = 0
        self.rules = set()
        self.ax = {a: 'branchAxiom' + str(i) for i, a in enumerate(axioms, 1)}

    stable_names = False

    def _proof_name(self, prefix, key, index):
        return prefix + (stable_suffix(*key) if self.stable_names else str(index))

    def fresh(self):
        self.serial += 1
        return 'h' + str(self.serial)

    def axiom(self, lit):
        if lit in self.ax:
            return self.ax[lit]
        # Breadth-first search gives a finite proof even when implications contain cycles.
        neg = lambda x: x[1:] if x.startswith('~') else '~' + x
        queue = list(self.ax)
        paths = {a: [] for a in queue}
        for source in queue:
            for t in self.c.theorems.values():
                if t.axiom_implication is None or t.status != 'lean':
                    continue
                a, b = t.axiom_implication
                for left, right, contra in [(a,b,False),(neg(b),neg(a),True)]:
                    if left != source or right in paths:
                        continue
                    paths[right] = paths[source] + [(source,right,t,contra)]
                    queue.append(right)
            if lit in paths:
                for source,target,t,contra in paths[lit]:
                    if target in self.ax:
                        continue
                    name = self.fresh()
                    left, right = t.axiom_implication
                    rule = self.fresh()
                    self.lines.append(f'have {rule} : ({axiom_statement(self.c,left)}) → '
                                      f'({axiom_statement(self.c,right)}) := {t.lean}')
                    tactic = 'by tauto' if 'classical' in self.lines else 'by\n  classical\n  tauto'
                    self.lines.append(f'have {name} : {axiom_statement(self.c,target)} := {tactic}')
                    self.ax[target] = name
                return self.ax[lit]
        raise ValueError(f'Cannot reconstruct axiom implication to {lit}')

    def condition(self, sid, cid):
        sp = self.c.spaces[sid]
        sc = sp.conditions.get(cid)
        name = self.fresh()
        expr = _substitute_x(self.c.conditions[cid].lean, sp.lean['type'])
        if sc is not None and sc.status == 'lean':
            term = _proof(sc.lean, sc.lean_proof)
        else:
            fv = next((v for v in applicable_family_values(self.c, sid)
                       if v.condition == cid and v.status == 'lean'), None) if sp.family else None
            if fv is not None:
                term = self.family(sid, fv.key)
            elif cid == 'nonempty' and (rule := CONDITION_TRANSFERS.get((cid, sp.operator))) in ('all', 'any', 'always'):
                args = [arg for arg in sp.args
                        if established_conditions(self.c,arg).get(cid) == 'lean']
                if (rule == 'any' and not args) or (rule == 'all' and len(args) != len(sp.args)):
                    raise ValueError(f'{sid}: no Lean proof of condition {cid}')
                premises = [] if rule == 'always' else args[:1] if rule == 'any' else args
                for arg in premises:
                    proof, typ = self.condition(arg,cid)
                    self.lines.append(f'let : {typ} := {proof}')
                term = 'inferInstance'
            else:
                raise ValueError(f'{sid}: no Lean proof of condition {cid}')
        self.lines.append(f'have {name} : {expr} := {term}')
        return name, expr

    def family(self, sid, key):
        sp = self.c.spaces[sid]
        f = self.c.families[sp.family]
        v = next(v for v in applicable_family_values(self.c, sid) if v.key == key)
        closure = condition_closure(f, sp.hypothesis)
        names = {}

        def specialized(proof):
            aliases = [f'let {var} := {typ}' for var,typ in sp.witness.items()]
            aliases += [f'let {var} := {term}' for var,term in names.items() if var.startswith('h_')]
            return '(by\n' + '\n'.join('  '+line for line in aliases) + f'\n  exact ({proof}))'

        def add(cid):
            if cid in names:
                return
            expr = substitute(f.conditions[cid].lean, sp.witness)
            parent = closure[cid]
            if parent is None:
                term = sp.witness_proofs.get(cid, 'inferInstance')
            else:
                add(parent)
                term = specialized(f.conditions[parent].implies_proof or 'inferInstance')
            name = self.fresh()
            self.lines.append(f'have {name} : {expr} := {term}')
            if FAMILY_CLASS_RE.match(f.conditions[cid].lean):
                self.lines.append(f'let : {expr} := {name}')
            names['h_' + cid.replace('-', '_')] = name
            names[cid] = name

        for cid in v.when:
            add(cid)
        return specialized(_family_value_proof(f, v))

    def prove(self, sid, pid, *, derivation=None):
        key = sid, pid
        if key in self.done:
            return self.done[key]
        c = self.c
        sp = c.spaces[sid]
        d = derivation or space_row(c, sid, self.axioms).derivations[pid]
        target = _lit(c, pid, d.value, sp.lean['type'])
        name = self.fresh()
        if d.asserted:
            if d.family:
                term = self.family(sid, d.family)
            else:
                v = sp.values[pid]
                if v.value == 'independent':
                    cs = next(cs for cs in v.cases if cs.value == d.value
                              and set(cs.axioms) <= axiom_closure(c, self.axioms))
                    proof = _proof(cs.lean, cs.lean_proof)
                    if cs.lean_proof:
                        # In function position a tactic block has no expected type.
                        hypotheses = ' → '.join(f'({axiom_statement(c, a)})' for a in cs.axioms)
                        proof = f'show {hypotheses} → ({target}) from {proof}'
                    term = f'({proof}) ' + ' '.join(self.axiom(a) for a in cs.axioms)
                else:
                    term = _proof(v.lean, v.lean_proof)
            self.lines.append(f'have {name} : {target} := {term}')
        else:
            premises = [self.prove(subj, p) for subj, p, _ in d.premises]
            t = c.theorems[d.theorem]
            if t.kind not in ('implication', 'transfer'):
                raise ValueError(f'Conditional proof via {t.kind} is not supported: {t.id}')
            subjects = {None: sid} if t.kind == 'implication' else {
                'result': sid, **{f'arg{i}': a for i, a in enumerate(sp.args, 1)}}
            terms = {role: c.spaces[subj].lean['type'] for role, subj in subjects.items()}
            forward = False
            if t.kind == 'transfer' and t.forward_lean is not None:
                step = {(s,p,not v) for s,p,v in d.premises} | {(sid,pid,d.value)}
                forward = any({(subjects[r],p,v) for r,p,v in clause} == step
                              and not t.clause_conditions(clause) for clause in t.clauses)
            conds = [(self.condition(subjects[role], cid), cid)
                     for role, cid in (() if forward else t.conditions)]
            aliases = ({'X': terms[None]} if t.kind == 'implication' else
                       {v: terms[f'arg{i}'] for i,v in enumerate(('X','Y','Z','W')[:len(sp.args)],1)})
            local = [f'let {v} : Type _ := {typ}' for v,typ in aliases.items()]
            for i, ((proof, expr), cid) in enumerate(conds, 1):
                if CLASS_EXPR_RE.match(c.conditions[cid].lean):
                    local.append(f'let : {expr} := {proof}')
                else:
                    local.append(f'let c{i} : {expr} := {proof}')
            axiom_args = [self.axiom(a) for a in t.axioms]
            local = [f'let a{i} : {axiom_statement(c,a)} := {proof}'
                     for i,(a,proof) in enumerate(zip(t.axioms,axiom_args),1)] + local
            hyps = []
            if t.kind == 'implication':
                hyps = [(p, v, terms[None]) for p, v in t.hypotheses]
            elif t.rule == 'all-implies' or forward:
                hyps = [(t.rule_property, True, terms[f'arg{i}']) for i in range(1, len(sp.args)+1)]
            def literal(expr, p, value, typ):
                e = expr(p,typ)
                return e if value else f'¬({e})'
            def statement_parts(expr):
                if t.kind == 'implication':
                    end = 'False' if t.conclusion is None else literal(expr,*t.conclusion,terms[None])
                elif t.rule == 'all-implies' or forward:
                    end = expr(t.rule_property,terms['result'])
                elif t.rule == 'iff-all':
                    rhs = ' ∧ '.join(f'({expr(t.rule_property,terms[f"arg{i}"])})'
                                     for i in range(1,len(sp.args)+1))
                    end = f'({expr(t.rule_property,terms["result"])}) ↔ {rhs}'
                else:
                    clauses = []
                    for clause in t.clauses:
                        neg = [expr(p,terms[r]) for r,p,v in clause if not v]
                        pos = [expr(p,terms[r]) for r,p,v in clause if v]
                        rhs = ' ∨ '.join(f'({e})' for e in pos) or 'False'
                        clauses.append('(' + ' → '.join([f'({e})' for e in neg]+[rhs]) + ')')
                    end = ' ∧ '.join(clauses)
                return ' → '.join([f'({literal(expr,p,v,ty)})' for p,v,ty in hyps]+[f'({end})']), end
            statement, conclusion = statement_parts(lambda p,ty: _expr(c,p,ty))
            self.rules.add(t.id)
            order_props = ('linearly-orderable', 'complete-linearly-orderable')
            proof_base = rule_name(t.id, forward)
            explicit = [f'(a{i} := a{i})' for i in range(1, len(t.axioms)+1)]
            explicit += [f'({v} := {v})' for v in aliases]
            explicit += [f'(h{i} := h{i})' for i,(p,v,_) in enumerate(hyps,1)
                         if not(v and CLASS_EXPR_RE.match(c.properties[p].lean or ''))]
            explicit += [f'(c{i} := c{i})' for i,(_,cid) in enumerate(conds,1)
                         if not CLASS_EXPR_RE.match(c.conditions[cid].lean)]
            proof = ' '.join([proof_base] + explicit)
            has_order_hyp = any(v and p in order_props for p, v, _ in hyps)
            rule = self.fresh()
            self.lines.append(f'have {rule} : {statement} := by')
            keep = [pair[0][0] for pair in conds] + axiom_args
            self.lines.append(' '.join(['  clear * -', *keep]))
            self.lines += ['  '+line for line in local]
            if hyps:
                self.lines.append('  intro '+' '.join('h'+str(i) for i in range(1,len(hyps)+1)))
                for i,(p,v,ty) in enumerate(hyps,1):
                    if v and CLASS_EXPR_RE.match(c.properties[p].lean or ''):
                        self.lines.append(f'  let : {_expr(c,p,ty)} := h{i}')
            if has_order_hyp:
                # When a concrete carrier already carries a global LinearOrder/Preorder instance,
                # `letI := o; OrderTopology T` elaborates with that global Preorder rather than `o`,
                # while the abstract rule expects `o.toPreorder`; re-pack with `inferInstance`.
                explicit_ord = [f'(a{i} := a{i})' for i in range(1, len(t.axioms)+1)]
                explicit_ord += [f'({v} := {v})' for v in aliases]
                explicit_ord += [
                    (f'(h{i} := ⟨inferInstance, h{i}.choose_spec⟩)'
                     if v and p in order_props else f'(h{i} := h{i})')
                    for i,(p,v,_) in enumerate(hyps,1)
                    if not(v and CLASS_EXPR_RE.match(c.properties[p].lean or ''))
                ]
                explicit_ord += [f'(c{i} := c{i})' for i,(_,cid) in enumerate(conds,1)
                                 if not CLASS_EXPR_RE.match(c.conditions[cid].lean)]
                proof_ord = ' '.join([proof_base] + explicit_ord)
                self.lines.append('  first')
                self.lines.append(f'  | exact ({proof} : {conclusion})')
                self.lines.append(f'  | exact ({proof_ord} : {conclusion})')
            else:
                self.lines.append(f'  exact ({proof} : {conclusion})')
            # Propositional reasoning is checked on opaque proposition variables: unfolding
            # concrete topological classes here can make even a three-literal step expensive.
            atoms = {(sid, pid)} | {(subj,p) for subj,p,_ in d.premises}
            if t.kind == 'implication':
                atoms.update((sid,p) for p,_ in t.hypotheses)
                if t.conclusion is not None:
                    atoms.add((sid,t.conclusion[0]))
            else:
                atoms.update((subjects[r],p) for clause in t.clauses for r,p,_ in clause)
            keys = sorted({(p,c.spaces[subj].lean['type']) for subj,p in atoms})
            atom_names = {key: f'P{i}' for i,key in enumerate(keys,1)}
            exprs = [_expr(c,p,ty) for p,ty in keys]
            abstract = lambda p,ty: atom_names[p,ty]
            premise_types = [literal(abstract,p,v,c.spaces[subj].lean['type']) for subj,p,v in d.premises]
            abstract_statement, _ = statement_parts(abstract)
            abstract_target = literal(abstract,pid,d.value,sp.lean['type'])
            if self.logic_pool is not None:
                # Place premises before the rule so Lean solves proposition metavariables from
                # concrete premise types and the target before elaborating `fun _ ↦ «rule»`.
                logical_type = ' → '.join(f'({e})' for e in premise_types + [abstract_statement, abstract_target])
                logic_key = (len(exprs), logical_type)
                logic_name = self.logic_pool.get(logic_key)
                if logic_name is None:
                    logic_name = self._proof_name('propLogic', logic_key, len(self.logic_pool))
                    self.logic_pool[logic_key] = logic_name
                self.lines.append(f'have {name} : {target} := {logic_name} ' +
                                  ' '.join(f'({e})' for e in exprs) + ' ' + ' '.join(premises + [rule]))
            else:
                logical_type = ' → '.join(f'({e})' for e in [abstract_statement]+premise_types+[abstract_target])
                logic = self.fresh()
                self.lines.append(f'have {logic} : ∀ ('+' '.join(f'P{i}' for i in range(1,len(exprs)+1))+
                                  f' : Prop), {logical_type} := by')
                self.lines += ['  clear * -', '  classical', '  tauto']
                self.lines.append(f'have {name} : {target} := {logic} '+
                                  ' '.join(f'({e})' for e in exprs)+' '+ ' '.join([rule]+premises))
        self.done[key] = name
        return name


def rule_name(tid, forward=False):
    return '«conditional_rule.' + tid + ('.forward' if forward else '') + '»'


def render_logic_pool(logic_pool, *, private=True):
    """Emit each distinct propositional deduction schema once."""
    if not logic_pool:
        return []
    vis = 'private ' if private else ''
    out = []
    for (arity, logical_type), name in logic_pool.items():
        vars_ = ' '.join(f'P{i}' for i in range(1, arity + 1))
        out.append(f'{vis}theorem {name} ({vars_} : Prop) : {logical_type} := by\n  classical\n  tauto')
    out.append('')
    return out


def render_rules(c, ids, *, private=True):
    """Check templates once at abstract carriers, avoiding concrete instance-search pollution."""
    from .content_lean import _implication, _transfer
    import re

    out = []
    for tid in sorted(ids):
        t = c.theorems[tid]
        lines = _implication(c,t) if t.kind == 'implication' else _transfer(c,t)
        index = 0
        for offset,line in enumerate(lines):
            if not line.startswith('example '):
                continue
            binders = line.removeprefix('example ').removesuffix(' :')
            name = rule_name(tid, index > 0)
            if t.shared_universe:
                # Some proofs use a single universe throughout (e.g. singular homology).
                name += '.{uCarrier}'
                binders = binders.replace(' : Type u)', ' : Type uCarrier)')
            else:
                binders = re.sub(r'\(([XYZW ]+) : Type u\)',
                                 lambda m: ' '.join(f'({v} : Type _)' for v in m[1].split()), binders)
            conclusion = lines[offset+1].strip().removesuffix(' :=')
            proof = lines[offset+2].strip()
            if private:
                out += ['-- Retain uniform template binders, including unused topology instances for cardinality rules.',
                        '@[nolint unusedArguments]',
                        f'private abbrev {name} :=',
                        f'  fun {binders} ↦ ({proof} : {conclusion})']
            else:
                out += ['-- Retain uniform template binders, including unused topology instances for cardinality rules.',
                        '@[nolint unusedArguments]',
                        f'theorem {name} {binders} :',
                        f'    {conclusion} :=',
                        f'  {proof}']
            index += 1
        out.append('')
    return out


def render_derived_cases(c):
    from .site.publish import lean_only

    lines = ['', '/-! ## Derived independent cases -/', '']
    done = set()
    rules = set()
    logic_pool = {}
    for view in (c, lean_only(c)):
        for sid, sp in view.spaces.items():
            for pid in view.properties:
                for cs in derived_cases(view,sid,pid):
                    key = sid,pid,cs.axioms
                    if cs.status != 'lean' or key in done:
                        continue
                    done.add(key)
                    pr = ConditionalProof(view,cs.axioms,logic_pool=logic_pool)
                    result = pr.prove(sid,pid)
                    rules.update(pr.rules)
                    hyps = ' '.join(f'(branchAxiom{i} : {axiom_statement(view,a)})'
                                    for i,a in enumerate(cs.axioms,1))
                    # Expanding a composed space's proof tree can exceed the style
                    # limit for one declaration. Keep the exception local to that example.
                    if len(pr.lines) + 2 > 200:
                        lines.append('set_option linter.longDeclaration false in')
                    lines += ['set_option maxHeartbeats 800000 in',
                              '-- Reconstructing deep conditional proof trees needs extra elaboration steps.',
                              'set_option linter.unusedTactic false in', f'-- Derived case of {sid}/{pid} under {cs.axioms[0]}: {str(cs.value).lower()}',
                              f'example {hyps} : {_lit(view,pid,cs.value,sp.lean["type"])} := by']
                    lines += ['  '+line for line in pr.lines]
                    lines += [f'  exact {result}', '']
    return render_rules(c, rules) + render_logic_pool(logic_pool) + lines
