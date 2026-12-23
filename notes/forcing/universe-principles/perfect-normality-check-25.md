# Referee report on `perfect-normality-20.md`, sections 1 and 3 (FB in the power rows; the space along a scale)

23 December 2026. Read: 20, sections 1 and 3; 17; 18; `perfect-normality-check-24.md`; 3, section 5; 9, sections 2-5; 14, sections 1, 8, 9, 11; 12, section 2; 16, sections 1-3. Lean, statements read: `Forcing/HereditaryRows/{FreePoset, FreeCopy, FreeReduction, FreeLimit, KeptBook, NarrowRow}`, `CanjarIteration/{Ground, Bounding, Stage, Model}`, `ProperIteration/{Pic, ChainCondition}`, `CreatureQSet/Fusion`. No build, no literature search. 3.5 was not judged.

## 0. Errors first
1. **3.2 is WRONG AS WRITTEN, theorem and corollary.** "Enlarging α is always allowed, and waiting ends, so all density arguments remain" fails: in one reading the space does not exist, in the other the theorem is false. Details in section 2. So the second proof of ~L in 3 power and 3 plain, 3.4, and the theorem of part 22 (cells 4 and 9 Q) are **not proved**. The proof of ~L for cell 3 in check 24, section 4, does not use 3.2 and is not affected.
2. **1.2, definition of the poset.** It allows nodes of T_a which lie on no branch x^S. Then a node may be put above an arbitrary cofinal branch of T_{<α} after omitting a level, and both 1.3 and 1.4(b) are false for such nodes. One clause repairs this.
3. **1.3, gap.** A continuous chain of countable models N_α, α<w1, contains only aleph1 of the aleph2 or more names S. The same gap was found in part 18 (check 24, error 2), and the same repair works.
4. **1.4, gap.** 1.3 is proved for V^{𝔽\*P} only, but is used in V^{𝔽\*ℍ\*P}, ℍ the other factors and the tail.
5. **3.3(a), Miller forcing.** "Finitely many exceptions at each node separately" does not give a transitive order.
6. **3.3(b)** does not apply to Q_Y as stated: deleted sets of nodes outside N are not controlled at x_ξ, ξ>=δ. Part 22, 1.8 repairs this; see `perfect-normality-check-26.md`.

**Theorem 1.6 stands after the repairs of 2-4:** FB, hence no Souslin tree and L, in 1 power S, 3 power S, 3 plain S, 5 power S, 7 power S.

## 1. Section 1: FB in the rows 1, 3, 5, 7 power S and 3 plain S
### 1.1 The reduction: CORRECT
FB implies SH (a free set of a tree relation is an antichain, a bounded set a chain), and FB => L is in Lean. "Thin" passes to smaller relations (`Thin.anti`), and a free or bounded set for the larger relation is one in the sense needed (`freeOrBoundedIn_of_thin`).

### 1.2 The poset 𝔽(P): CORRECT AFTER REPAIR
*Repair.* Add to the definition: **every node of T_a is x^S_c for some S∈dom(a) and c∈C_S.** Levels may be empty, and the first element of a new C_S gives a root, with empty block and B={∅}.
With it, the levels of the nodes below or equal to x=x^S_c are exactly C_S∩(c+1), a closed set. New nodes are always added for some S, so the density arguments, the unions with a last level and the amalgamations respect the clause.
*σ-closed:* a descending sequence has a lower bound (union, and one level at the supremum for those S whose C_S became unbounded). It need not have a greatest one. So the direct proof of the chain condition in check 24, 2.3, which uses greatest lower bounds, does **not** transfer. The proof by the aleph2-p.i.c. does:
*aleph2-p.i.c.* Let Q be the countable support product over all ccc P on w1 at the stage (CH). Take N_i, N_j, h:N_i→N_j as in `IsPicIn`, G∩N_i given by a generic descending sequence with union a.
- A poset P∈N_i∩N_j has h(P)=P, and T, A, the sets B_x, and C_S, g_S for S∈N_i∩N_j are hereditarily countable subsets of w1-coded objects, so h fixes them.
- For S∈N_i\N_j the name h(S) has the same branch in T and the same C_S. Its bounded sets B are compatible, being the same finite sets.
- Coordinates in one model only are disjoint. So a∪h(a), with one level at N_i∩w1, is a condition; it is generic for both models and h moves G as required.
`csIter_hasAleph2CC` has no hypothesis on the size of the iterands. So aleph2 is preserved, and aleph1 as the poset is σ-closed.
*Sizes.* In W_0 let 2^{aleph1}=2^{aleph2}=aleph3 and CH. Then there are at most aleph3 names S at each stage, |ℍ|<=aleph3, and U satisfies CH and 2^{aleph1}=aleph3. **The hypothesis 2^{aleph2}=aleph3 must be stated.**
*σ-closed posets keep P ccc:* build a descending w1-sequence which decides an alleged uncountable antichain; its values form an antichain in the ground model.

### 1.3 No other uncountable branches: CORRECT AFTER REPAIR
*Repair.* Let X be the set of names S. Let (a_0,p) force that ḃ is an uncountable branch, and let F name a function from finite subsets of X∪w1 to X∪w1. As P is ccc, F is covered by a function in V^𝔽 with countable values. Let M be a countable elementary submodel with everything, and a the union of an M-generic sequence below a_0. Then dom(a)=X∩M, and a decides ḃ|α as a P-name, α=M∩w1. Add level α: nodes only above the branches of those S∈X∩M whose C_S is unbounded in α, and roots. The new condition forces M∩(X∪w1) to be closed under F.
A node z of ḃ at a level >α lies on the branch of some S'. If z is not above a node of level α, then its predecessors have a last level below α (C_{S'} is closed), which contradicts that ḃ|α is unbounded in α. So α∈C_{S'}, and the node of level α is x^S_α for some S∈X∩M. Hence the set of countable Z⊆X∪w1 with "ḃ(Z∩w1)=x^S_{Z∩w1} for some S∈Z" is stationary in V^{𝔽\*P}. By Fodor's lemma for countable sets one S serves for uncountably many levels. So ḃ is the branch of S. QED

### 1.4 The union relation is thin: CORRECT after the same repair
- *(a)* Correct. Names of single elements are countable, so they are decided by the σ-closed part. P stays ccc. If (h,p) forces a statement on the ground objects, then p forces it over V for the interpretation.
- *Use in the larger model (error 4).* The other factors and the tail are σ-closed over V^{𝔽(P)}, since no factor adds w-sequences. So (a) applies over V^{𝔽(P)} to the P-name A itself, and thinness proved in V^{𝔽\*P} passes to V^{𝔽\*ℍ\*P}.
- *(b)* Let Y be uncountable without a bounded uncountable subset of the kind wanted. Restrict Y to Y∩ran g_S for the S given by 1.3. Then y lies in the blocks of both branches S and S', and B_y decides boundedness for both. With the clause of 1.2 "the branch of z is the branch of some S'" is true. Correct.
- *(c)* Correct; points which are in no block below z are put into a block above a new root.

### 1.5 The preparation and FB at the end: CORRECT
Checked: P_γ must be coded on finite functions from γ to w1, as in check 24, error 4, so that a P_γ-name is a P_γ'-name in the same model. The book needs β(γ')>=γ' with P_{γ'} and its coding in U_{β(γ')}. A name is mixed with the empty relation below the conditions which do not force it to be thin. In the last model a thin relation has size aleph1, so it is in a stage γ<w2 of the ccc iteration, and it is a P_γ-name from some U_β. The generic union contains a copy; the later stage F_A gives a free or bounded uncountable set for the copy.
c=aleph2 and 2^{aleph1}=aleph3. As t>aleph1 implies 2^{aleph1}=c, we get t=aleph1, and there is no uncountable Q-set.

### 1.6 The rows
**1 power: CORRECT.** Finite supports, length w2: F_A, Hechler, Mathias-Prikry (for s), Cohen. b, s, cov(M)=aleph2; so d, non(M)=aleph2.

**3 power: CORRECT.** The fact needed is that F_A keeps an unbounded increasing family (f_ξ), ξ<w1. *Lemma: it is unbounded iff every uncountable Y⊆w1 has m with {f_ξ(m) : ξ∈Y} unbounded.* (<=) If g bounds the family, thin Y so that f_ξ<=g from one n_0 on, with one f_ξ|n_0; then all columns are bounded. (=>) If all columns on Y are bounded, their suprema bound (f_ξ), ξ∈Y, which is cofinal. Code this with I=w×w, ξ r (m,k) iff f_ξ(m)>=k, and e_m={(m,k) : k<w}. This is a spined relation with countable I, so `IsCopy.keepsCatching` applies; it uses only that the relation is thin, spined and caught, and CH at the stage. The ultrafilter stages (`CanjarIteration`) apply at each stage with CH at which the family is unbounded. Limits: `unbounded_iteration`. So b=aleph1, s=cov(M)=aleph2.

**3 plain: CORRECT.** Collapse 2^{aleph1} to aleph2 by partial functions of size aleph1 from w2 to P(w1). This adds no subsets of w1 and keeps aleph2. All values except X concern reals or subsets of w1 only; so FB, no Q-set, and the invariants stay.

**5 power: CORRECT.** Steps checked in 3, 5.2-5.4 and in the text:
- 𝒵, the family of sets to be avoided, is a closed set coded by the finite bounded subsets of γ=N∩w1; each question is decided by a countable antichain in N. Maximality of ℬ is Π^1_1, so absolute.
- R^{W_0} is σ-centred by the first coordinate.
- π(q)=(s∩γ, {f∩γ : f∈F}∪{pred(β)∩γ : β∈s\γ}) is in R: pred(β)∩γ is bounded, by β.
- For (a',H')<=π(q) in N the condition q'=(s∪a',F∪H') extends q: the new points avoid pred(β) and F, and members of H' are bounded below γ, so no point of s\γ is in them.
- The generic filter is recovered: (a,H)∈G iff a⊆X and (X\a)∩∪H=∅.
- 3, 5.3 needs definable centred pieces over a model of CH only, not V=L. So s=aleph1. b and cov(M) are given by Hechler and Cohen forcing.

**7 power: CORRECT.** The route of `NarrowRow` (7 plain) uses CH at the stages and thinness only; the power of aleph1 plays no part. s=b=aleph1, cov(M)=non(M)=d=aleph2.

**The values.** Codes as in `universe-principles.yaml`.

| value | reason | 1 power | 3 power | 3 plain | 5 power | 7 power |
|---|---|---|---|---|---|---|
| BN (CH) | c=aleph2 | no | no | no | no | no |
| X | 2^{aleph1}=aleph3 at the end; plain: collapsed | yes | yes | no | yes | yes |
| D (s=aleph1) | see above | no | no | no | yes | yes |
| C (t>aleph1) | X, or t<=b=aleph1 | no | no | no | no | no |
| Hu (b>aleph1) | see above | yes | no | no | yes | no |
| Me (d>aleph1) | cov(M)<=d | yes | yes | yes | yes | yes |
| R (cov(M)>aleph1) | cofinally many Cohen reals | yes | yes | yes | yes | yes |
| M (non(M)>aleph1) | s<=non(M), b<=non(M); 7: as in `NarrowRow` | yes | yes | yes | yes | yes |
| E (no Q-set) | X; plain: no new subsets of w1 | yes | yes | yes | yes | yes |
| Z (Borel) | cov(M)>aleph1 gives an uncountable strong measure zero set | no | no | no | no | no |
| O (S) | FB | yes | yes | yes | yes | yes |
| Pa | cov(M)>aleph1 | no | no | no | no | no |
| Co (MA) | no t>aleph1 | no | no | no | no | no |

In addition c=aleph2 (C2), FB and L. The same collapse gives nothing new for 1, 5, 7 plain.

## 2. Section 3
### 3.1 One Miller step destroys (Ψ): CORRECT, proof only sketched
A precise version. Let m be the Miller real (strictly increasing) and x'(l)=m(n+1) for m(n)<=l<m(n+1). For the space of 14, 8.1 let j_i be the index of Φ|δ after the i-th addition of a point, and v_i the length of the initial segment of δ which is inside α just before the next addition. If the tree T is in M_e, genericity gives for each splitting node s infinitely many i and immediate splitting values b with b>=v_i, b>j_i, and with the next splitting value a_r(b)<j_{i+1}. Thin T to such b. The smaller tree forces x'(j_i)>=v_i for almost all i. So e does not escape. This holds for all but countably many e.

### 3.2 The space along a scale, theorem and corollary: WRONG AS WRITTEN
The rule "a point is added at step k only if all subsets of Φ_k|δ have index <=k; otherwise one waits" has two readings.
**Reading A: Φ_k contains the new point,** so that the index bound holds for Φ_k at every k. The proof of the theorem uses this ("take such a k": at the k where f_e(k)>x'(k) the subsets of Φ_k|δ must have index <=k). *Then the space does not exist for a scale.* Let g_δ(k) be the least n such that any two different t, t'∈T_δ with {t}, {t'} of index <=k differ on the first n elements of δ. Suppose f_e(k-1)>=g_δ(k) for almost all k. Let q_{sn} be added at a late step k. It agrees with q_s on α_{k-1}, which contains the first f_e(k-1) elements of δ, and both restrictions to δ have index <=k. So q_{sn}|δ=q_s|δ. From some step on all new points repeat old restrictions to δ. So the tasks for (T5) at a level e' with e'+w<=δ, for instance δ=w and e'=0, are never met again, and the density arguments of 9, 3.1 fail. Waiting makes it worse, since α grows by the rule while one waits, and with it the condition "agrees with q_s on α". If (f_e) is dominating, which is what "scale" says and what CH gives (`exists_scale`), then f_e dominates g_δ(k+1) for all but countably many e.
**Reading B: only the old Φ must have index <=k when a point is added.** Then the space exists, but at the k with f_e(k)>x'(k) the set Φ_k may have an index >k, and the proof breaks. The theorem is then **false**: Miller forcing keeps (f_e) unbounded and keeps (O^<w), and the argument of 3.1 applies without change, with v_i computed from the last α before the next addition.
So the gap is not one of exposition. For an unbounded family which is not dominating neither the existence of the space nor its failure is shown.
**Consequences.** Not proved: the corollary; the second proof for 3 power and 3 plain; the use in 3.4 and in part 22, 1.7. What remains true without 3.2: finite-support results which use the original (Ψ), and w^w-bounding posets, which keep the original (Ψ) trivially.
**An idea for a repair (NOT CHECKED).** Choose (f_e) increasing and unbounded but *not* dominating, with sets D_e, decreasing modulo finite sets, on which f_e is below a fixed slow function, and choose the enumerations of the T_δ coherently in δ, so slow growth of f_e at d∈D_e leaves a witness for each (T5)-task of index <=d which agrees with q_s on the prescribed part of α, for all δ of the list together. Add points only at steps d∈D_e. One must prove that such enumerations exist at limit levels, where (T7) enters. This is a construction, not a detail.

### 3.3(a) Posets with stems: general principle CORRECT; cases as follows
*Principle.* A counterexample to (O^m) in V^P stays one in a larger extension with the same w1; σ-closed posets and posets of property K keep (O^m). Correct.
- **Mathias:** P(w)/fin followed by M(𝒰). CORRECT.
- **Laver:** pure parts R, a map from nodes to infinite sets, R'<=\*R iff R'(s)⊆\*R(s) for each s. CORRECT, (t,R)↦tree is a projection.
- **Miller: CORRECT AFTER REPAIR.** With "finitely many exceptions at each node" a link of R'' is a composition of links of R' through nodes at which exceptional links may be used. So the order is not transitive. *Repair:* use strictly increasing sequences as nodes, R(s) an infinite set of extensions of s with different first new values. Let R'<=\*R iff there is **one** n such that each t∈R'(s) whose first new value is >=n is a composition of links of R. *Transitive:* in a composition starting with first new value >=n all later links have larger first new values. *σ-closed:* for (R_i) with numbers n_i, increasing, let R_w(s)={t_i : i>=i(s)}, t_i∈R_i(s) with first new values distinct and >=n_0,...,n_i, where i(s)→∞ as max s→∞; for each i only finitely many first new values are exceptional, since there are only finitely many increasing s with max s below a bound. *σ-centred over 𝒢:* finitely many conditions with stem t have a common lower bound after the first new values below one number are removed. *Projection:* let T_{t,R} be the tree with splitting nodes reached from t by links of R. Given T'<=T_{t,R} with stem t', let R''(s) be the set of next splitting nodes of T' above s, one for each value, for splitting nodes s of T', and R''(s)=R(s) otherwise. Then R''<=\*R with n=0.
- **Big families:** the text uses one number already; the order is transitive, and σ-closure and the projection are as stated. CORRECT.
- **Good families:** the text only says "this applies". No pure parts and no order are given. **NOT PROVED.** It would be needed for cell 4.

### 3.3(b) Finitely branching trees with norms: CORRECT AFTER REPAIR, not for Q_Y
*Repair of the constants.* When the closures C_s are deleted for the nodes s of block j one after the other, a later node may lie below up to j+1 of them. So the cost is not a bounded amount, but up to j+1 steps of the norm (a factor 2^{-(j+1)} in the version with nor/2). Choose the block bounds with M_{j+1}>=2^{j+2}(M_j+j+1), and h_j accordingly late. The norm must be monotone. With this the proof of 9, 5.5 applies; different o\*_w for different end nodes are harmless.
*Q_Y:* see error 6.

### 3.4
A plan. It depends on 3.2, on good families in 3.3(a), and on 3.5. Nothing to confirm.

## 3. Summary
| item | verdict |
|---|---|
| 1.1 | CORRECT |
| 1.2 | CORRECT AFTER REPAIR (nodes lie on branches; 2^{aleph2}=aleph3) |
| 1.3 | CORRECT AFTER REPAIR (Fodor on countable sets of names) |
| 1.4 | CORRECT AFTER REPAIR (applied over V^{𝔽(P)}) |
| 1.5 | CORRECT |
| 1.6: 1, 3, 5, 7 power S; 3 plain S | CORRECT, given the repairs |
| 3.1 | CORRECT (sketch completed) |
| 3.2, theorem and corollary | **WRONG AS WRITTEN** |
| 3.3(a) | Mathias, Laver, big families CORRECT; Miller AFTER REPAIR; good families NOT PROVED |
| 3.3(b) | CORRECT AFTER REPAIR; not for Q_Y as stated |
| 3.4 | depends on 3.2 |

Entered in `values-perfect-normality.yaml`: `universal-relations-mathias-cohen-notree-power`, `universal-relations-canjar-notree-power`, `universal-relations-canjar-notree`, `universal-relations-hechler-notree-power`, `universal-relations-narrow-notree-power`. The entries for ~L in cell 3 cite check 24 only and stay.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
