# Fourth check of normality.md: Theorems 11a, 11 and H, Lemma 10 (iv), section 8, items A1 and A2

Scope: the parts of `normality.md` (446 lines, version of 23 Dec 2026 00:03) named in the title, and `values-normality.yaml`. Each proof was
reconstructed. The tracked copy `notes/forcing/universe-principles/normality.md` has the same text, so the corrections apply to it too. Nothing was built in Lean; Lean statements are quoted from the source files as they stand.

## 0. Errors, by importance

1. **Section 10, A1 contains a false sentence**: "A Cohen real gives a closed null set which meets uncountably many K_a." For the family
   of Theorem 13 a Cohen real gives no such set (section 5). What a Cohen real does destroy is (N+), by a closed set of *positive* measure.
   The failure of (N+) is not a failure of LC: by A2 the family keeps LC after a Cohen real.
2. **Theorem 11a and Lemma 10 (iv) do not fit together as written.** (H2) assumes only that Q_g is in K1 and that h fixes Q_g and its
   order. Lemma 10 (iv) also needs E and the ladders in K1 and fixed by h. Repair in section 3.
3. **A2 omits a step.** It proves that hereditary Lindelofness survives a sigma-centred poset, but not that the C_a stay point-countable at
   the *new* points of Y. Without this the space in the extension need not be Corson. Repair in section 5. The third report passed A2; this was overlooked there.
4. **LC has two meanings.** In `values-normality.yaml` it is the plain statement; in `notes/forcing/universe-principles.yaml` it is
   `ConeSpaces.StrongLindelofCones` ("with the selection property used for Q-sets"). `universe_rows.py` merges declarations with the same code, so rules and
   values stated for one meaning are used with the other. Details in section 6.
5. **Theorem H, step (5)**: "a_{x,0} < ... < a_{x,k-1}" cannot be arranged. One condition may contain several triples with the same second
   coordinate (different n, or different s). Repair in section 2; the argument survives.
6. **Section 11 understates the library.** It says that the library proves "a statement of Balogh's kind". The library proves the
   Gruenhage-Koszmider theorem itself: `OpenProblems.Solutions.TbeOp3691.proved` (MA(aleph1) implies that normal locally compact
   metalindelof spaces are paracompact), through `gk_induction`.
7. The values file has **14** rules, not 13.

## 1. Verdicts

| Item | Verdict |
|---|---|
| Theorem H | CORRECT AFTER REPAIR (indexing in step 5) |
| Consequence: Hp and F in `realised_all_large_noTree` | CORRECT |
| Lemma 10 (iv), with the coding c_f | CORRECT |
| Theorem 11a | CORRECT AFTER REPAIR (a parameter in (H2)) |
| Theorem 11, thirteen cells | CORRECT, given 11a as repaired |
| Theorem 11, CH with a Souslin tree | CORRECT; there is a shorter argument for "no new reals" |
| LC => ~L; LC => ~Co; BN => CN; CN => ~Me; CN => ~M | CORRECT |
| Section 10, A1: (N+) gives LC | CORRECT |
| Section 10, A1: the sentence on Cohen reals | FALSE |
| Section 10, A2 | CORRECT AFTER REPAIR (point-countability) |
| `values-normality.yaml` | values CORRECT; the meaning of LC must be fixed |

## 2. Theorem H

### 2.1 The proof, reconstructed

Hypotheses: S is a coherent binary Souslin tree, closed under initial segments. The root forces (h) for the B(a), that m -> y(a,m) is one-to-one, and
that Y_a minus finitely many B(b), b different from a, is infinite. If only a node forces this, change the names off that node to the trivial family (B empty, Y = omega).

* **(1), (2).** (h) for singletons gives point-countability. {b : Y_a meets B(b)} is then countable in V[g], and since S is ccc it has a countable cover N_a in V.
  At level l_b every y(b,m) in B(a), a <= b, is decided; at level l_a every y(a,m) in B(b), b in N_a, is decided; for b outside N_a the root decides.
  So both halves of each constraint of (3) are decided by the node of their own triple.
* **(4).** A new n puts (n,a,s) in without any constraint. For lengthening c(n,a,s), only the finitely many b with (n,b,t) in the domain and
  t comparable with s matter. The node s decides all the membership questions, and it forces that infinitely many m are free, so infinitely many m are free in V.
  The number of poset elements and of dense sets is aleph1.
* **(5).** From an uncountable antichain (c_x,t_x) some node forces uncountably many t_x into g. The c_x for these x are pairwise incompatible, because
  t_x and t_z then have a common extension.

**Repair of the indexing.** After the Delta-system step list the triples of c_x outside the root as (n_i, a_{x,i}, s_{x,i}), i < k, with
a_{x,0} <= ... <= a_{x,k-1}. Equalities may occur. The rest uses only two facts, and both hold after thinning:

* a_{x,i} < a_{z,j} for all x < z and all i, j;
* for fixed i the map x -> a_{x,i} is injective.

The first gives that a failing constraint between c_x and c_z has the form "s_{z,j} forces y(a_{z,j},m) in B(a_{x,i})", since a_{z,j} is not in N_{a_{x,i}}.
The second gives that the final centred family has uncountably many distinct indices. Triples with the same second coordinate never constrain each other,
because (3) speaks only of a < b.

* **The changed branch.** s_{x,i} differs from g on a finite set D_{x,i} of levels. Thin to a Delta-system with root R_i and constant values on R_i,
  the rest of D_{x,i} lying above all the levels used earlier. Let g_j be g changed on R_j. For each level below some l_{a_{z,j}} the initial segment of g_j is
  an initial segment of a node s_{z,j}, so it is in S. It is not necessary that S be closed under finite changes. So g_j is a cofinal branch, it is generic because S is
  Souslin, and V[g_j] = V[g].
* **The ultrafilter.** For x in G the sets {z : the failure of (x,z) has index (i,j,m)} are finitely many, and the index set does not depend on x. So one triple
  (i,j,m) serves for uncountably many x. For finite H in this set one z works for all x in H, and s_{z,j} forces that the B(a_{x,i}), x in H, have a common point. This statement
  is decided at level l_b, b = max a_{x,i}, and there s_{z,j} agrees with g_j. So the family is centred in V[g_j], against (h) there. (h) holds in
  V[g_j] because the root forces it and g_j is generic.
* **(6).** The A_n cover omega1. They may overlap; one makes them disjoint, or picks a stationary piece, which is all that is used.

So P' x S is ccc and the theorem holds.

### 2.2 Remarks

* The same argument in V without S is Lemma 1 of Gruenhage and Koszmider: the same poset of finite pieces, the same uniform ultrafilter. I read their proof
  of Lemma 1 in the published paper. They state (h) for disjoint finite families; only singletons are used here. This loses nothing: if the unions
  over finite families are centred, extend them to an ultrafilter and take from each union one member in the ultrafilter; these singletons are centred.
* Point-countability alone does not suffice for arbitrary sets: B(b) = {finite F containing b}, for example. For compact B(b) it does, and this is the case used.
* Only the case aleph1 of Lemma 1 needs a forcing axiom. This is confirmed in Lean: `MaMetaLindelof.sepProp_of_aleph1_lt` is proved in ZFC for regular
  kappa > aleph1, and `gk_induction` takes `SepProp` as a hypothesis.
* The Remark before Theorem H (the counterexample to the first proof) is right.
* The definition used in Lean, `MartinAxiomFor` (posets of size at most aleph1 whose product with the tree is ccc, aleph1 dense sets), is what the proof uses.

### 2.3 F in the same model (Theorem C)

The proof is correct. Lean's `IsBinarySouslinTreeIn` requires both successors of every node, so the two sides needed for the point g exist at the next level.

## 3. Lemma 10 (iv), Theorem 11a and Theorem 11

**Lemma 10 (iv).** If f and h(f) agree below d then they are equal: the difference of the coding subsets of omega1 would have a least element below d, and h fixes all ordinals
below d. So a coordinate common to both models gives the same generic sequence, and the other coordinates are independent. The union of the sequence is a condition
since d is not in E, so no ladder is attached at d.

**Theorem 11a, the mathematics.** The heights of the chain N^xi_nu are strictly increasing and continuous, so they form a club, which meets T. The function
xi -> N_xi is in M. CH gives aleph1 types. The two models have the same height d in T. Generic conditions do not change the height, so (H2) is only
applied at height d. At coordinates belonging to one of the models only, or to neither, properness is enough. (C1)-(C4) follow as in the library.

**Repair of (H2).** Give the condition a parameter: `IsPicOff V E e Q` says that for countable elementary K1, K2 and an isomorphism h with height not in E,
with Q *and e* in K1 and h(Q) = Q, h(e) = e, the conclusion holds. Here e = (E, (h_d : d in E)). In step 1 put e in S0. Then e is in N1 and N2 and
h(e) = e, and the lift h' fixes e because it fixes the check name of e. Lemma 10 (iv) then applies. For A and R the parameter is not used.

**What the Lean change really involves.** The text says that the proof uses of the hulls only that they are countable elementary submodels containing {xi} u S0, given by a
function in M. This is right for the mathematics. In Lean, `exists_isomorphic_submodels_of_ch` (`Forcing/Iteration/CountableSupport.lean`) is
stated and proved for one map `Nmap` equal to the Skolem hull (`hNmapApp`), so it must first be restated for an arbitrary map in M with these properties. Equality of heights
is already there (`IsoPair.height_eq`). In `succ_step` and `exists_master` the uses of `hAll.proper` become uses of `CSIterAllProper`; `exists_coord` gets the height hypothesis; `AllPic.isProper_stage`,
`Frame.exists_agree`, `csIter_ch`, `alternate_spec`, `allPic_mix` and `souslinFree_spec` must accept the weaker hypothesis. The text does not name the last three.

**Theorem 11, the thirteen cells.** Each step is correct. The theorems named in the text exist in the library, including `RowHitting.TotallyProper.preservesPPoints`.
In the T rows of cell 12P the one-step lemma for Sacks forcing still has to be extracted, as the text says.

**Theorem 11, CH with a tree.** That no reals are added needs neither 11a nor an isomorphism. Let K be a countable elementary submodel of height d not in E, and
(p_n) a K-generic sequence for the whole iteration. Define q on K n omega2 by recursion: q(g) names the coordinatewise union of the p_n(g). If q|g is a condition below all p_n|g,
it is K-generic, so the union at g has height d and is a condition because d is not in E. So q is a lower bound. Such K exist for each p and each countable list of dense open
sets, so the poset is omega-distributive. Theorem 11a is needed only for the aleph2-chain condition, hence for catching the ladder colourings at an earlier stage.

## 4. Section 8

* **LC => ~L.** Correct. A hereditarily Lindelof compactum is perfectly normal, and a separable Corson compactum is metrizable.
* **LC => ~Co.** Correct: weight aleph1, ccc, sigma-centred base under MA(aleph1), so separable, so metrizable, against the aleph1 distinct clopen cones.
* **BN => CN.** cof(N) <= c.
* **CN => ~Me, CN => ~M.** Me is d > aleph1 and M is non(M) > aleph1; both cardinals are at most cof(N).

## 5. Section 10

### A1

**The claim is correct, and point-countability is automatic.** (N+) gives hereditary Lindelofness as in Theorem 13. Apply (N+) also to G = {z}, z in Y_omega: for a >= a' the part of K_a
over z is relatively open in K_a and null, hence empty. So each point is in countably many C_a. This matters because Y has new points in an extension, even without new reals; the argument covers them, since z is
then in the ground model. The text should say so instead of adding point-countability as a separate hypothesis.

**The Cohen sentence is false.** Let the family satisfy (*) in V, let c be Cohen over V, and let G in V[c] be a closed null subset of Y_b. Then G misses K_a for all but countably
many a.
*Proof.* Let G' be a name, forced to be closed and null by q. List the conditions below q as q_i, each infinitely often. By compactness choose q_i' <= q_i and clopen
U_i in V with m(U_i) < 2^{-i-1} such that q_i' forces G' to be a subset of U_i. Let E_k be the complement of the union of the U_i, i >= k. The E_k are closed and increasing, their measures tend to 1, and
the sequence is in V. For each k the set of the q_i', i >= k, is dense below q, so G is contained in U_i for some i >= k, and G misses E_k. By (*) there is a' such that for a >= a' the
set K_a lies over some E_k. So G misses K_a. QED

**The correct statement.** A Cohen real destroys (N+). Let I_n be disjoint finite blocks of omega, |I_n| >= 2 log_2(n+2), let c choose c(n) in 2^{I_n}, and
O_k = {z : z|I_n = c(n) for some n >= k}. The measure of O_k tends to 0. Let G be the complement of O_k in Y_omega.
For every a, O_k n K_a is dense in K_a: let U be a basic clopen set of V meeting K_a. For every n the part U n K_a meets [s] for some s in 2^{I_n}, and genericity gives an n >= k for which c(n) is such an s.
If m(K_a) > m(O_k), then K_a n G is nonempty and has empty interior in K_a, so it is not relatively open. Uncountably many a satisfy this for one k.
So the method (N+) stops at Cohen reals, as the text wants. LC of the family does not: Cohen forcing is countable, and A2 applies.

### A2

**Hereditary Lindelofness** is proved correctly.

**Repair: point-countability.** Let P be sigma-centred, and let p force that u is a point of Y (an ultrafilter on the same Boolean algebra) lying in uncountably many C_a. Choose
p_x <= p and distinct a_x, x < omega1, with p_x forcing u in C_{a_x}. Uncountably many p_x are in one centred piece. For finitely many of them a common lower bound forces that
the C_{a_x} have a common point; for finitely many clopen sets this is absolute. So uncountably many C_{a_x} are centred in V, and by compactness they have a common point in V, against point-countability there. QED

**Limits of finite support.** At a limit of cofinality omega, uncountably many of the p_x are in one earlier stage. At cofinality omega1 thin the supports to a Delta-system with
root in P_g. Finitely many conditions with compatible parts in P_g are then compatible, so the two arguments run over V[G_g], where LC holds by induction. At larger cofinality all the p_x lie in one earlier stage. The text's
reference "as for Souslin trees" covers this once both properties are carried.

The last sentences are right: an uncountable antichain of a copy of T gives uncountably many disjoint cones, and an uncountable branch gives a point in uncountably many cones.

## 6. The models and values-normality.yaml

### 6.1 Which Lean models are extensions by a coherent Souslin tree over a model of MA(S)

**Exactly one: cell 1, plain S, `realised_all_large_noTree`** (`CoherentTree.exists_ctm_noSouslin_noQSet`, over `exists_ctm_martinAxiomFor_coherent`). Theorems H and C both apply.

No other row can contain such a model. After forcing with S over MA_aleph1(S) there is no Souslin tree and no uncountable Q-set, t = aleph1, 2^aleph1 = c, and s, b, cov(M), non(M) are above aleph1. These values determine cell 1, plain S.

| Models | Last step | Theorem C (F) | Theorem H (Hp) |
|---|---|---|---|
| `realised_all_large_noTree` | coherent S over MA_aleph1(S) | applies | applies |
| `realised_hechler_noTree` (cell 5, plain S) | coherent S over `MartinAxiomTraces` only | applies | does not apply |
| plain T rows built with `realised_of_pair` or `SouslinPairIn.exists_extension` | a Souslin tree of a pair, over at most MA for sigma-centred posets | applies | does not apply |
| `realised_noSouslin_cohen`, `realised_noSouslin_narrow` | finite-support iteration, no fixed tree at the end | not by this route | does not apply |

The plain T rows are `realised_all_large`, `realised_random_bounding`, `realised_random_cohen`, `realised_cohen`, `realised_fsRandom`, `realised_laver`, `realised_miller`, `realised_sacks`,
`realised_random`, `realised_hechler`, `realised_mathias`, `realised_canjar`, `realised_noPartition`, `realised_noPartition_uniformity`.

**Cell 5, plain S** (the question left in log item H1): the ground there satisfies Martin's axiom only for posets with countable traces, and it cannot satisfy MA_aleph1(S), since s = aleph1.
The poset P' need not have countable traces: the trace of a triple (n,b,t) on d depends on {a < d : t forces y(b,m) in B(a)}, and these may be uncountably many sets. So Theorem H gives nothing for Hp in this model.

### 6.2 The file

* **Rules.** 14, all as in the text. The five marked unchecked (LC => ~Co, LC => ~L, BN => CN, CN => ~Me, CN => ~M) are confirmed in section 4.
* **Recorded values.** All eight entries agree with the text. F and Hp for `realised_all_large_noTree` may be marked checked. F also holds in `realised_hechler_noTree`, which is only present as the variant `branch-5-plain-S`.
* **Variants: 114.** 30 from F+ (26 T: 13 cells, power and plain; 4 S: cells 6 and 9); 6 from a final branch; 1 coherent; 24 from Theorem 7; 53 from Theorem 11 (13 cells, four rows, and CH with a tree).
  In every cell the exact values agree with `universe-combinations.yaml`. LC occurs in T rows and where CN holds. ~Hp occurs in all ladder T rows, and in ladder S rows only for 12 and 12P. All as in the text.
* **One model each.** All the values of a variant hold together in one model: in the power rows the model of the text, in the plain rows its collapse of 2^aleph1 (Theorem D), or the library model. `universe_rows.py` reads all the files and closes all 260 models under the rules without a conflict; this includes the 114.
* `branch-1-plain-S` and `coherent-1-plain-S` are the same model; the second contains the first.
* **The code LC.** With the strong meaning, ~O => LC and CN => LC need the selection property. The families of Theorems E and 13 have it, but the citation for the plain statement does not give it. With the plain meaning, LC, ~E => ~Hp needs
  b > aleph1, as the file has it. Use two codes, or declare the strong meaning here and prove both rules for it.
* **Counts in section 9 after Theorem H.** Hp: "only true" 9 -> 10, "none" 41 -> 40. Pairs in the rows with E: only (1,1) 8 -> 9, none 27 -> 26, and "22 of these 27" -> "21 of these 26".

## 7. Order of lemmas for Lean

**Theorem H.**
1. *Colouring principle* for a relation R(a,m,b) on omega1 x omega x omega1. (h'): there is no uncountable A such that every finite H in A has a pair (a,m) with R(a,m,b) for all b in H.
   (inf): for each a and finite F without a, infinitely many m satisfy no R(a,m,b), b in F. Conclusion: a colouring c of omega1 by omega such that for each a infinitely many m have no b, different from a, with c(b) = c(a) and R(a,m,b).
2. ZFC: the principle implies `MaMetaLindelof.SepProp` at aleph1 for Hausdorff spaces, following `sepProp_aleph1_of_martinsAxiom` with `sepProp_conclusion_of_coloring`; compactness and point-countability give (h').
3. ZFC: 2, `sepProp_of_aleph1_lt`, `gk_induction` and `exists_pointCountable_sigmaCompact_refinement` give: normal locally compact metalindelof spaces are paracompact. With `corsonCompact_hereditarilyMetaLindelof` this gives Hp.
4. The principle inside a transitive model, and its bridge, on the pattern of `Forcing/LindelofCones/Sentences.lean`. It speaks of a subset of omega1 x omega x omega1 only.
5. In the ground: the sets N_a and the levels l_a, by the forcing theorem for S (`Forcing/CoherentTree/Truth.lean`).
6. The poset P', its size and its dense sets, on the pattern of the colouring poset in `Forcing/CoherentTree/Poset.lean`.
7. The branch g_j: `Coherent`, `IsBranch.isGeneric`, `extend_subset_of_branch`, `delta_system_lemma`.
8. No uncountable antichain of P' in V[g] along g (step 5), then the product with S is ccc by `prod_hasCCC_of_thinIn`.
9. `MartinAxiomFor`, then the principle in V[g]; add it to the conclusion of `CoherentTree.exists_ctm_noSouslin_noQSet`.

**Theorems 11a and 11.**
1. `exists_isomorphic_submodels_of_ch` for an arbitrary map of countable elementary submodels in M; then the version with heights in a stationary set.
2. `IsPicOff V E e Q`; the present `IsPicIn` implies it.
3. `exists_coord`, `succ_step`, `exists_master`, `exists_frame`, `csIter_hasAleph2CC`, `Frame.exists_agree`, `csIter_ch` with `CSIterAllProper` and `IsPicOff`.
4. Lemma 10: extension; total properness (`TotallyProper`); preservation of Souslin trees; then (iv) with `IsoPair.fix`, `IsoPair.tree_eq`, `IsoPair.height_eq`, `moves_of_filter`.
5. Alternation of three iterands: `alternate_spec`, `promiseStages_alternate`, `souslin_of_steps`.
6. `ConeSpaces.LadderUniformisation` in the final model, then not F in ZFC.
7. For CH with a tree: the recursion of section 3.

**Section 8 and A2.** LC => ~L and LC => ~Co from `ConeSpaces.IsConeSpace`; the cardinal rules from the inequalities of Cichon's diagram. For A2: one lemma for a sigma-centred poset with the two conclusions, then the limit lemma by Delta-systems.

## 8. Sources

Read here: Gruenhage-Koszmider, Fund. Math. 149 (1996) 275-285: the introduction, Lemmas 1-8 and part of the proof of Lemma 9; the main induction was compared only in its Lean form. Not read: Balogh's paper, Larson-Tall, the paper of Kunen and van Mill. The facts on Cichon's diagram and
on MA(aleph1) and sigma-centred posets are used as standard. Preservation theorems of the library were taken as stated in Lean.

*This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
