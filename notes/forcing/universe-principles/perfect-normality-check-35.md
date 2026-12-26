# Referee report on `perfect-normality-26.md` (L fails in 4 Q S, 9 Q S, 4 plain S, 4 power S)

23 December 2026. Read: 26 in full; 9, sections 2-4; 12, section 2; 14, 8.1-8.3; 22, section 1; checks 25 and 26. Lean: statements of `FiniteNorm/{Norm, Conditions, Merge, Bounding, Unbounded, Iterand}`, part of `Fusion`, `Dichotomy`. No build, no literature search.

## 0. Errors first
1. **3.3 (fusion), gap, repaired.** "q[t]⊆r for each state (t,r)" is false as written. Two steps u, v from one state may lie in the same I_k with u a proper initial segment of v. Then t∪v end-extends t∪u, so it is in q[t∪u], but it need not be in r_u. A condition below q[t∪u] could then avoid r_u, and "predense" is not proved.
   *Repair.* For each state and task replace C by C', the members of C of which no proper initial segment is in C. Each member of C contains a member of C', so C'∈ℋ. Now let t=st(p)∪u_1∪...∪u_l and s=st(p)∪v_1∪...∪v_m be nodes of q, s an end-extension of t. Suppose (u_i),(v_i) first differ at i. If m<i, then s⊆t, so s=t and there is nothing to show. Otherwise u_i, v_i come from the same state, so from the same C'. Both have the minimum of the next element of s, so both lie in the same I_k, and v_i=s∩I_k. If i<l, then t has elements beyond I_k, so u_i=t∩I_k=v_i. If i=l, then u_i is an initial segment of v_i, so equal to it by the choice of C'. So s comes from t by further steps, and s∈r. The same proves "deeper nodes have larger depth".
2. **3.1, definition, repaired.** "Almost all members" must mean "all members with minimum >=b, for some b" (as in `FCond.step` and `FLe`), not "all but finitely many". With the second meaning (H1) fails for {u∈C : min u>=k}, as infinitely many members of Z may meet k.
3. **3.4, last sentence:** "it serves every poset of this kind, also those of 15, section 2" is NOT CHECKED. 3.3 uses that one Z serves countably many C; 15 has other data. Nothing depends on it.

**Verdict: Theorem A CORRECT. Theorem B CORRECT AFTER REPAIR (1, 2). Theorem C CORRECT, given check 26 for the cardinals.**

## 1. Verdicts, by risk
**1.3 Limit levels: CORRECT.**
- *n_i exists after the branches.* ∪P_{γ_i}(n)=T_{γ_i} increasingly, γ_k∈W_{γ_i}(n) for large n, and then n∈G_{γ_k} by (2). The condition concerns nodes at level γ_i only; the extension of a node to γ_{i+1} is free.
- *(1).* P_e(n_i)⊆R_e(n_i)⊆A_{i+1}=P_e(n_{i+1}); the extra branch enters at A_{i+1}. W_e(n_i)∩γ_k=W_{γ_k}(n_i), so the union is e.
- *(2).* p|γ_i∈P_{γ_i}(n_i)⊆R_{γ_i}(n_i); a witness of the first kind is in R_{γ_i}(n_i); one of the second kind restricts to p|γ_i.
- *(3), second kind.* e'<γ_i<e'+w gives e'+w=γ_i+w<=e. At this moment p is fixed only up to γ_i, so p and its finitely many new branches can be separated below γ_i+w, before the dense sets are met. By the bookkeeping of q_∅ each node of T_c has an extension in N_{c+n} for some n.
- New branches which agree at γ_i are separated later without any condition. So all finite tuples of distinct branches meet all dense sets, and the proof of (O^m) in 9, 3.1 holds unchanged; it uses nothing on N_e. For e=w all W, P, R are full at finite levels, (2) and (3) are empty there, and only the second kind occurs.

**1.5 Proof of (Ψ): CORRECT.** For infinite δ and δ∈W_e(a_j): a_j∈G_δ, Φ_j⊆R_e(a_j), so Φ_j|δ⊆R_δ(a_j); and α_j∩δ=W_e(a_{j+1})∩δ=W_δ(a_{j+1}). So one sequence serves all δ<e. g is defined from x and δ only, and is increasing because R_δ(n), W_δ(n) are. If a_{j+1}>=g(a_j), then x((Φ_j∩[ρ])|δ,m,θ)⊆W_δ(a_{j+1})⊆α_j, so e escapes. Otherwise a_{j+1}<g(a_j) for all late j; with a_j>=j (take a_1>=1) f_e(j)<=f_e(a_j)<=a_{j+1}<=H(j+1), H depending on (j\*,a\*) only. One H for uncountably many e bounds the whole family. For finite δ (Ψ) is trivial.
The fact of 14, 8.1 is needed only in the form (Ap), and 14, 8.3 uses (Ψ), (O^<w), (T5), (T7), not genericity of N_e.
*The failures known before:* check 25, reading A, does not apply, as (3) supplies new points inside R_δ(a_j) which differ on δ if e'+w<=δ. Reading B and the Miller real do not apply, as the index of Φ_j|δ and the last distance are the same number a_j. 23, 1.2 does not apply, as x enters through the one function g.

**1.2 Successor: CORRECT.** Φ_j⊆R_e(a_j)⊆P_e(a_{j+1}). Later points agree with an ancestor in Φ_j on W_e(a_{j+1}), so Φ_i⊆N_e. N_e∩T_e=∪Φ_j, as the first j other members of T_e are missed. (M+): if z∈N_e, z|e'=u and q_j|e'≠u for late j, then z∈B(q_j) contradicts the choice of a_{j+1}. (2) for γ=e: Φ_{j-1}⊆P_e(a_j), Φ_j⊆R_e(a_j). (3) for p⌢1: the witness is in Φ_j.

**1.4: CORRECT.** (T5) from (1), (3); (T7) as said.

**3.1: CORRECT with error 2.** Density: a lower bound of Z and countably many Z_s exists in 𝒢 (σ-closed); then (Z',p) satisfies `FCond`. (H2) is `Good.or` with genericity. (H3): `Good.merge` with F=B, Q u=C_u applies below each Z'<=\*Z, after a tail of Z' is taken, so the merged set is in 𝒢 by density.

**3.2: CORRECT.** **3.3: CORRECT AFTER REPAIR,** error 1.

**3.4: CORRECT.** *One c:* the set of (v⃗,a), a⊇a_o for a witness o of s, is in N, as s is finite. By 9, 2.2 goodness for ht(v⃗)>=δ is goodness of v⃗|δ, by a witness in N. So the least c_s exists, s↦c_s is in N with countable domain, and c<δ. So D, D^+, q∈N. *Second case:* for each step u of r' the object o itself is a witness for s∪u, and 9, 2.2 gives o\*∈N, o\*→t⃗; so all these steps are in C(s). In the fusion take then C=the steps of q and r_u=q[t∪u].

**Section 2: CORRECT.** σ-closed posets, 𝔸, Q'_S (22, 1.5), Q_Y (22, 1.8 as repaired) and Miller forcing (20, 3.3(a) as repaired) keep (O^<w) without (M). `unbounded_iteration` speaks of all functions of the first model; (f_e) is cofinal there. Its hypotheses are: proper and almost bounding at each stage, which the table gives. The argument for Miller forcing is right.

**Section 4: CORRECT relative to check 26,** where the cardinals, localisation, SH, the Q-set and the aleph2-chain condition were read; 22, 1.7 failed only by the space and by the good families, which are supplied here. I did not read those parts again. Adding aleph3 subsets of w1 adds no reals and keeps (O^<w). ~Pa follows from d>aleph1, ~Z from b=aleph1. The collapse is as in 12, 2.8.

**Section 6, Lemma: CORRECT.** C_{e'} depends on coordinates below γ_e, on which all points of C_e agree; the C_e are open and not empty.

## 2. Values
Added to `values-perfect-normality.yaml`, `checked: true`: `chained-levels-qset-norms-notree` (4 Q S), `chained-levels-qset-miller-notree` (9 Q S), `chained-levels-norms-notree` (4 plain S), `chained-levels-norms-notree-power` (4 power S), each with ~L.
*Test on a scratch copy* with `tools/universe_rows.py` at the four levels: each entry matches exactly one of the 101 rows, no conflict with the rules, models 1414 to 1418 (checked) and 1462 to 1466 (paper). No recorded universe of these four rows has L, so whether L is *decided* there is open.

## 3. Times (`date`, UTC)
Start 06:29:29; sources reread from about 06:34; test finished 06:37:32; report written after that.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
