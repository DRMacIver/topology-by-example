# Second reader: "hit" systems (last section, group 2, of ostaszewski-lean-notebook.md)

Independent reading, begun 2026-12-23 03:36 UTC (from `date`). Nothing was built. "Read" means that I read the statement and the proof in the file named; "statement read" that I read only the statement; "memory" that I did not look it up.

**Result.** No contradiction and no false step. The three one-step lemmas are correct on paper. Three repairs are needed, all short: the empty set in the definition (R1), the form of the Mathias lemma which fits the library (R2), and the choice of the iterations for the rows with a tree (R3). The point marked NOT CHECKED (s = aleph1 for Hechler forcing with countable supports, without the tree poset) is proved in Lean in `Wip/HittingRows/Models.lean`.
**What is new.** On paper, no value: at the level `checked` each of the 16 rows already has a model with ~N, ~K (section 1). In Lean, ~N in the 12 rows other than power T, and ~K in the 8 rows S.

## 1. Search for a contradiction

Rows: cells 1 (Mathias and Cohen), 2B (Mathias), 5 (Hechler), 6B (Laver), each T/S and power/plain. In all of them E holds (no uncountable Q-set), C fails, Co fails.

* *Rules.* I added ~N, ~K to each row and closed under the rules at the four levels `lean`, `ordinary`, `checked`, `paper`. All 16 are consistent at each level. The only new forced values are ~FM, ~SF and (at `paper`) ~SZ.
* *Already forced.* In the rows T, `~O => ~K`; in the rows power T also `X, ~O => ~N`. Both are named Lean rules (`universe-theorems.yaml`). So for 4 rows N and K are decided in Lean already, and for the 4 rows plain T only N is open there.
* *Already recorded at `checked`.* 1: full-mathias-cohen-notree-power, ostaszewski-all-large-notree, collapsed-all-large, realised_all_large_power. 2B: full-mathias-notree(-power), collapsed-mathias, realised_mathias_power. 5: full-hechler-notree-power, ostaszewski-hechler-notree, collapsed-hechler, realised_hechler_power. 6B: full-laver-notree(-power), model 11, realised_laver_power.
* *Models with N or K true in the same rows.* gently-* (N) and no-compact-s-space-* (N, K; cells 1 and 5, S). They use iterands made to destroy such spaces. They are other models of the same row, so there is no conflict.
* *The tower number.* A hit system gives p = aleph1 directly: some countable Y is unbounded; the sets Y \ Cov(c) have the strong finite intersection property; a pseudointersection Z would meet each Cov(c) in a finite set, but Z has a cluster point. So a row with t > aleph1 would be a contradiction (this is also `C => N`). An uncountable Q-set exists if t > aleph1 (`UniverseProfile.tower`, used in `JointProfiles/Profiles.lean`, read), and there is none in the 16 rows. So t = aleph1 in all of them. This also covers cell 1, which the test in the notebook leaves out. In addition Mathias forcing and totally proper posets keep towers without pseudointersection (`TowerSteps.lean`, statements read).
* *h > aleph1.* For each point a, the infinite Z <= Y which either converge to a or are almost disjoint from a neighbourhood of a are open and dense. If h > aleph1, some Z does this for all a at once. As X is countably compact, Z converges, so Z is bounded. No contradiction; the space is only sequentially compact, as it is anyway.
* *b > aleph1.* The proof that fullness gives b = aleph1 uses finite pieces of a discrete sequence of unbounded length. With single points it gives nothing.
* *A concrete test of the Mathias lemma.* Let K_i be a partition of a countable ordinal into compact open sets and Y = the union of the K_i with i in the Mathias real. The lemma then claims a set A' such that for all late a and all n, U(a,n) meets K_i for almost all i in A'. For arbitrary aleph1 many a this looks too strong. It is true, because the late points have a countable dense subset and each of the countably many tasks can be met in turn: the set of x which are good for A is again unbounded for the shrunken A. So the uniform bound comes from the hereditary separability and not from h or CH.

I found no theorem of ZFC against such a system from b, s, h or cov(M) > aleph1. Known theorems which exclude such spaces use p > aleph1 or forms of MA (memory).

## 2. The notion, and what carries over

| Step | Verdict |
|---|---|
| hit <=> full for families of sets with at most one element | CORRECT AFTER REPAIR (R1) |
| full => hit; diamond gives a hit system | CORRECT (`exists_fullSystem_of_diamondIn`, statement read) |
| hit => dense, countably compact => `ExistsCompactDenseSystemIn` | CORRECT (`IsFullIn.isDenseIn`, `IsDenseSystemIn.isCompactIn`, read: both apply fullness only to families of singletons) |
| => ~K, ~N | CORRECT (`op4997_of_compactDenseSystem`, `op4864_of_compactDenseSystem` in `Resolved/SubOstaszewski/CompactRow.lean`, statements read) |
| criterion `hasLimits_extend` | CORRECT (read: it is stated for one ground family A) |
| limits of countable support iterations | CORRECT (section 5) |
| `treePoset` | CORRECT (section 6) |
| countable posets | CORRECT (`Countable.lean`, read: fullness is used only for subfamilies of A; the bound is a supremum over the countably many conditions) |
| extensions without new omega1-sequences | CORRECT (`NoNewAleph1Sequences.existsFullSystemIn`, read; the class of families is absolute) |

**R1.** With "at most one element" the family may contain the empty set, which misses every code and is near every point. Such a family is trivially unbounded and trivially has all limits, so the definition is right. But a condition may satisfy `LateFam` by putting the empty set, and then the one-step lemmas, which speak of points, do not apply. *Repair:* let p be late for D. If some q <= p puts the empty set, then q and every beta settle the family, since D is closed under strengthening. Otherwise no condition below p puts the empty set, all members put below p are singletons, and the lemmas for points apply to p. The empty set cannot simply be left out of the class, since in `Tree.lean` the finite sets of limits may be empty (section 6).

*Names for uncountable families.* They are treated uniformly. The name is replaced by the table D <= P x [omega1]^{<=1}, in the ground model; no lemma lists the family or uses that it is countable. All countable choices are made in one countable submodel, or run over countably many stems, and one beta serves for the whole name. The quantifiers in `SettledFam` (q and beta first, then all a, n, r) are those which the lemmas prove.

## 3. The one-step lemmas

Used throughout: Put(U) is closed under stronger conditions and monotone in U; Cov(c) is open; if x_i is in U(x,n) then some U(x_i,k) <= U(x,n) (`exists_nb_subset`, statement read). T is countably compact in the model over which one forces, since it is hit there.

*The countable list.* There are countably many (a_j,n_j), a_j >= delta, and beta such that each U(a,n), a > beta, contains some U(a_j,n_j). This is `IsDenseSystemIn.exists_list` (statement read) and follows from hereditary separability. *Reflection:* if Y in K is unbounded, then its bound lies in K, and `reflect_family` (read) gives a member of Y in K near (a_j,n_j). The set Put(U(a_j,n_j)) is not in K, but U(x,k) with x in K is, and the condition is chosen for it in K. The notebook does this correctly.

**Laver. CORRECT.**
(1) A cluster point x of the x_i is not in Cov(c). S is the union of the S_i over the infinitely many i with x_i in U(x,n), so it has infinitely many successors at t. A condition below S has an extension whose stem passes through one t^i, which is below S_i. If some value occurs infinitely often, x is this value, and nothing changes.
(2) A node which is not good has only finitely many good successors, and these are removed. Goodness for S implies goodness for T', as S_t <=0 T'_t. The stem t of a condition r <= S which puts v outside Cov(c) is good, with x = v: r has stem t and is contained in T'_t.
(3) and (4) as above. (5) S_{t^i} is contained in (S_t)_{t^i}, so by induction the part of q above a node t is contained in S_t. A condition below q has extensions with arbitrarily long stems, which pass through a node of height j. Each node has infinitely many successors in q.
The fusion needs the submodel only for a common bound; no genericity is claimed or needed, since properness is known separately.

**Mathias. CORRECT ON PAPER; for the library form REPAIR R2.**
(1) The limit x does not depend on n or on B, since x_i -> x along the whole of A'. From i_{k+1} in B_k and B_{k+1} <= B_k it follows that the elements of B' beyond i_k lie in B_k. Each condition below (s,B') can be extended to have a new first element i_k, and is then below (s+i_k,B_k).
(2) First decide each t (chi, or psi for a smaller set). Then make the set of i with psi at t+i empty or everything, for each t. If chi holds at t, "everything" is impossible by (1), so chi passes to all t+i, and by induction to all t from A. A condition (t,A') which puts v outside Cov(c) satisfies psi(t,A') with x = v and B' = B, for each n and B. Contradiction. Each of the two shrinkings is an ordinary diagonal fusion: at each step only finitely many t are concerned.
(3), (4) At step j there are at most 2^j stems, shrunk one after the other inside K; Put is hereditary, so the earlier ones are not lost. A condition below q extends to (t',C) with C <= {n_i : i >= j}; it is below (s u t, A_{j+1}).

*R2.* The notebook leaves open whether the library lemma applies. `Mathias.pure_decision` (read) does **not** apply to psi. It asks that if R holds for all one-step extensions of (t,X) then R holds for (t,X) itself (`Joinable`), and (1) gives psi only for some A' <= A: the witnesses x_i may have several cluster points. *Repair:* let psi*(s,A) be: every infinite B <= A has an infinite B' <= B with psi(s,B').
* psi* is hereditary, and psi implies psi*, as psi is hereditary.
* psi* is joinable. Let psi*(t+k, X \ (k+1)) hold for all k in X, and let B <= X. By a diagonal choice there is B_1 <= B with psi(t+k, B_1 \ (k+1)) for all k in B_1: take k_0 = min B, shrink the rest so that psi holds at t+k_0, let k_1 be the least element left, and so on; psi is hereditary. By (1) some B' <= B_1 has psi(t,B').
* So `pure_decision` applies to psi*. Its second alternative says that psi* fails for all conditions below (s,B). It is refuted by a condition (t,A') which puts v outside Cov(c). So psi*(s,B) holds, and psi(s,B') for some B' <= B.
No second diagonal shrinking has to be formalised, apart from the short one for joinability (`Mathias.fusion` with the relation psi).

**Hechler, tree form. CORRECT.** The library poset is the tree form: `ProperModels/HechlerPoset.lean` (read as far as the order) has functions on finite sequences, and the value after u is at least phi(u).
(1) Take i >= phi(s) with x_i in U(x,n). Then (s^i,phi) <= (s,phi), and phi >= phi0 as goodness at s^i requires.
(2) If s is bad, each bad u has only finitely many good u^i, so phi(u) can exceed them, and all sequences allowed by (s,phi) are bad. The stem t of a condition r = (t,chi) <= (s,phi) which puts v outside Cov(c) is good with x = v: for given phi' the condition (t,max(chi,phi')) is below r and below (t,phi').
(3) There are countably many stems, so one beta. For r = (t,psi) <= p and a > beta take x in B(t) and in U(a,n), k with U(x,k) <= U(a,n), and apply the definition of B(t) to k and psi >= phi0. So p itself is settled.
The remark on the linear form is right as far as it goes: that proof does not work there. It does not show that the linear form fails, and nothing depends on it.

**Cohen forcing** in cell 1: countable, see section 2. CORRECT.

## 4. Does "hit" pass from stage to stage

Yes. The hypothesis of each one-step lemma is "T is a dense system and hit in N", with N the model of the stage, and its conclusion is the same for N[H]. No lemma needs CH, diamond, or new reals to be controlled. Being unbounded is absolute, as the codes and Cov(c) are the same in all these models (`unbdd_congr`, read).

## 5. Limits of countable support iterations: CORRECT

I read `Limit.lean` and `Iterate.lean`. For a ground family A and a table D, `exists_next_fam` forms in M[G_k], k < beta, the set W <= A of members which the rest of the iteration can still put below the current condition. It is unbounded by a density argument, and fullness in M[G_k] is used only for W, a subset of A. If the members of A have at most one element, so have those of W. The other uses of the hypothesis are density (`mono_full`) and reflection, for the same W.
The fusion (`LabelFusion.exists_fusion`, statement and use read) treats countably many tasks along an omega-sequence cofinal in sup(N n beta), so the limit may have any cofinality. In particular aleph1-many names are not treated at once: the conclusion is proved for one name at a time. The iterands need only be proper. `isFullIn_iteration` has as hypothesis one step over each M[G_gamma], so mixed iterations are covered.

## 6. `treePoset`: CORRECT

I read `Tree.lean`. Fullness is used in three places. (a) `exists_isGood`: the family Y of finite sets G of limits, with size at most k, the same k as for A. The ultrafilter limits of sets of size <= 1 form a set of size <= 1. This G may be empty; the argument then still works, since `IsLim` for the empty set says that no compact set meets all members put at that level, which is what the last step contradicts. So the class must contain the empty set, as in the notebook. (b) `exists_put_fam`: a subfamily of A. (c) `isFullIn_treePoset`, the branch for families of subsets of a countable ordinal: not needed for k = 1, since every A in the class falls under the branch with a bound for the size.
No CH and no property of the ground model beyond "dense and full" is used.

## 7. The rows

**S (8 rows). CORRECT.** `exists_laver_noTree`, `exists_mathias_noTree`, `exists_mathias_cohen_noTree`, `exists_hechler_souslinFree` (statements and short proofs read) are iterations of A alternating with `treePoset` over a ground model with diamond and 2^{aleph1} > aleph2. The last step is trivial or the collapse: the case "force with a Souslin tree" of `LastStep` is excluded, as there is none (`LastStep.existsFullSystemIn`, read). For the mixture use `supplies_limitMix`.

**T (8 rows). CORRECT AFTER REPAIR (R3).**
*R3.* (i) The library models `exists_laver_tree false` and `exists_mathias_tree false` must not be used for the plain rows. They start from GCH, and their last step forces with a Souslin tree (`exists_of_pair`, read). It is not shown that this keeps a hit system, and forcing with a tree can destroy such spaces (perfect-normality-4, remark 2 after 1.1). The right models are those of `exists_tree_compactDenseSystem` (Wip, read), as the notebook says: ground model with 2^{aleph1} > aleph2 in both cases, and then nothing or the collapse, which adds no omega1-sequences and so keeps the Souslin tree, the absence of Q-sets, the cardinals and the system.
(ii) *Souslin trees.* Laver: `preservesSouslin_laver` (`LaverAlternation/Souslin.lean`, statement read). Mathias: `preservesSouslin_mathias` (`Wip/TightnessModels/MathiasSouslin.lean`, read). Cohen: `supplies_cohen_preservesSouslin` (`Wip/OstaszewskiFull/Linked.lean`, statement read). Hechler: sigma-centred, `supplies_hechler_preservesSouslin` (`Wip/HittingRows/Models.lean`, read). Limits: `souslin_iteration_of_step` (use read).
(iii) *Cell 1 with a tree.* `cofinally_limit` and `cofinally_nonlimit` (read) are stated only for `alternate (limitMix A B) C`, so without the tree poset they do not apply. Use `alternate (mathiasIterSpec M) (cohenSpec M ..)` with `cofinally_left` and `cofinally_right`. This gives s, b > aleph1 from Mathias forcing and cov(M) > aleph1 from Cohen forcing; non(M) >= b, d >= b, and Borel's conjecture fails as cov(M) > aleph1.

**s = aleph1 for Hechler forcing with countable supports, without the tree poset. CORRECT** (was marked NOT CHECKED). `exists_hechler_countableSupport_tree` in `Wip/HittingRows/Models.lean` (read; no `sorry`, and a compiled file is present) has the whole profile: s = aleph1, b, cov(M), non(M) > aleph1, a Souslin tree, both powers. The proof: `csIter_splittingNumberEqAleph1In` asks only that the iteration is proper and that each iterand satisfies `RowPreservingFor .. tailRows`, and `supplies_hechler_rowPreservingFor` gives this for the Hechler iterands alone. The tree poset is one more iterand with the property and plays no other part, so leaving it out is harmless. The proof of `hv` there can be copied for `exists_tree_compactDenseSystem`.

## 8. Remarks for the formalisation

1. Class of families: "all members have at most one element". Put R1 into one lemma, which passes from sets to points, before the three posets.
2. The three posets share the step "a cluster point of points outside Cov(c) is outside Cov(c)". The Mathias step also needs a convergent subsequence inside a given infinite set.
3. Hechler forcing is the shortest: no submodel, no fusion. Its iterands are copies (`exists_isCopy_hechler`), so a transport as in `supplies_wide_keepsFull` is needed.
4. For the power rows with a tree nothing has to be done for N and K alone (section 1).

## 9. Entries

16 entries `hit-*` with `checked: true` were added to `values-perfect-normality.yaml` in this directory. With this file and the other `values-*.yaml` of `notes/forcing/universe-principles/`, `Universe` loads at the levels `checked` and `paper` without a contradiction, and the entries lie in 16 different rows. (With the other files of `work/` it stops at `realised_cohen_noTree`, an unknown name in `values-convergence-models.yaml`; this has nothing to do with these entries.) ~L is entered only for the rows with a tree; in the rows without a tree nothing is claimed about L. I did not edit the copy under `notes/forcing/universe-principles/`; at 03:42 UTC it already contained the entries (commit 7202f4469, not mine).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
