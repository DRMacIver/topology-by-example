# Referee report on sections 7 to 10 of `normality.md`

All verdicts come from reconstructing the proofs on paper and reading Lean sources. Nothing was built or run in Lean. The one script run only counted the allowed rows. "Lean has X" means that the statement is in the source tree.

## 1. Errors and omissions, by importance

1. **The iteration theorem of the library does not cover U_E (Theorem 11).** This is more than a change of quantifier.
   * `IsPicIn` asks for the isomorphism condition at all heights, and the library derives properness from it (`IsPicIn.proper`, `AllPic.proper`). With the condition only at heights in T, properness at heights in E has to be a separate hypothesis on the iterands. It is supplied by Lemma 10 (ii).
   * `exists_isomorphic_submodels_of_ch` takes hulls of `insert xi S0` and does not control their heights. The hulls must be enlarged to have height in T.
   * Repair in section 4.
2. **Lemma 10 (iv) assumes that h is the identity on M1 n M2.** Clause 8 of the published aleph2-p.i.c. has this hypothesis. Lean's `IsPicIn` does not, and in the iteration the lifted pair in M[G_beta] is not known to satisfy it. The conclusion holds without it. Repair in section 3.
3. **Theorem 13: "I do not know whether the statement is in print" must be changed.** Kunen and van Mill, Fund. Math. 147 (1995), Theorem 1.2, prove from cof(N) = aleph1 that there is a Corson compact L-space. That gives the LC half (section 6). I found no source for the Q-set half; no systematic search was made.
4. **Section 10, A1: "(N) gives LC" is a GAP.** The proof of Theorem 13 uses more than (N). Repair in section 8.
5. **Theorem 14 (b), (c): the preservation theorem is cited as "not read".** It need not be cited. Lean has the slalom form for countable-support iterations of proper posets (`BoundedQSet/Iterate.lean`, `slalom_iteration_of_proper`). The published statement is also as claimed.
6. **Theorem 11, T rows: a sentence is missing.** For several T rows (cells 3, 7, 11, 11P among others) the library's model is not a countable-support iteration. The model meant here is the library's power S iteration with R left out, so it is a new model whose values have to be derived again. They do follow, by the same arguments (section 5).
7. **Section 9, wording.** Among the 14 Q S rows where nothing is known for Hp, those of cells 2 and 6 are not known to occur. The file says this for the Q T rows and should say it here too.

No statement in sections 7 to 9 was found false.

## 2. Verdicts

| Result | Verdict |
|---|---|
| Repairs asked for in sections 1 to 6 | made correctly |
| Lemma 10 (i), (ii), (iii) | CORRECT |
| Lemma 10 (iv) | CORRECT as stated; CORRECT AFTER REPAIR for its use in the iteration |
| Theorem 11, thirteen cells | CORRECT AFTER REPAIR (items 1, 2, 6) |
| Theorem 11, CH with a Souslin tree | CORRECT |
| Theorem 12 (i), (ii); "a Souslin tree gives LC" | CORRECT |
| Theorem 13, both halves | CORRECT; attribution to be added |
| Theorem 14 (a) | CORRECT, given Theorem 11 as repaired |
| Theorem 14 (b) | CORRECT, given Theorem 11 as repaired |
| Theorem 14 (c) | CORRECT; does not use Theorem 11 |
| Section 8, rules | CORRECT |
| Section 9, counts | CORRECT; wording in item 7 |
| Section 10, A1 | GAP, repaired below |
| Section 10, A2 (sigma-centred posets keep LC), D1 | CORRECT |
| Section 10, E | CONDITIONAL, as the file says |
| Section 10, F2 | CONDITIONAL, as the file says; its hypotheses were not confirmed |

Repairs in sections 1 to 6 that I checked: the weak form of F restricted to character at most c; the automorphisms in Theorem A (2); the equivalence of A and A1; the dense set of size at most aleph2 in Theorem B and the cells where it is used; Theorem 3; the Q-set inside the Cantor set; point-countability and the perfect nonempty T in Lemma 8; the values and SH in Theorem 7; S as a fixed coordinate in Proposition 6 (iv); the infinitely splitting tree; "above or equal", the label for the whole space, and Lemma 4 (i).

## 3. Lemma 10

**(i), (ii).** The set ran h_d n b is finite because b < d. So h_d n b and the finitely many functions f_d|r are in N, although h_d is not. A coordinate entering Phi at step n has a height below d at that time, so finitely many points of h_d have been decided and only these can be wrong. The union is therefore a condition at d. Stationarity of T is not used, so U_E is proper at all heights in every stage.

**(iii).** N is in M and has height b < d, and t has height d, so t|b is N-generic for the Souslin tree S. The set of x having some r <= p' that forces x above or equal to a member of A is dense, open and in N. The proof stands. It treats countably many nodes and countably many dense sets in one sequence, so it is compatible with (ii).

**(iv), repair in full.** Let h : M1 -> M2 be an isomorphism of countable elementary submodels of the same height d not in E, with E, the ladders and the poset in both and fixed by h. Do not assume that h is the identity on M1 n M2.
* Code a family f by a subset c_f of omega1 (the ladders are fixed). h fixes every countable ordinal of M1, so c_f n d = c_{h(f)} n d.
* Let g be a common coordinate of the two sequences: g = h(f) with f and g both in M1. Then c_f and c_g are in M1 and agree below d = M1 n omega1. By elementarity c_f = c_g, so f = g.
* So on each common coordinate both sequences use the same family f with h(f) = f. Conditions of Q_f are hereditarily countable, hence fixed by h, and the unions in this coordinate are equal.
* On other coordinates the unions are independent. Each has height d, which is not in E, so nothing is required at d. The union over all coordinates is a common lower bound.

This is the argument of `IsoPair.tree_eq` in `Forcing/TreePoset/Iso.lean`.

**The restriction to T is needed for this argument.** Let d be in E. If h(f) is different from f, the two families agree at all ladders below d but may differ at infinitely many points of the ladder at d. The matching condition makes the generic functions of the coordinates f and h(f) equal below d, so they cannot both be correct at d.

## 4. Theorem 11: the iteration, repaired

**Hypotheses on the iterands.** Each iterand is (a) proper at all heights, and (b) satisfies the isomorphism condition for pairs of height in T. For the library's iterands (b) is the restriction of what is proved. For U_E use Lemma 10.
Let U_E be the trivial poset at a stage where omega1 is not that of the ground or E is not stationary, as `supplies_treePoset_*` does; the predicate `Supplies` ranges over arbitrary earlier posets.

1. *Properness.* By (a) and the countable-support iteration theorem every P_beta is proper. So omega1 and all stationary subsets of omega1 are preserved, in particular E and T.
2. *Models.* Work in the ground with CH. For xi < omega2 build a continuous chain of countable elementary submodels containing xi and the fixed parameters, among them E, T, the ladders and the iteration. Its heights form a club, so some member N_xi has height in T.
   By CH there are aleph1 isomorphism types with fixed parameters, so aleph2 many N_xi have the same type and height. A Delta-system argument gives the usual frame. In the Lean proof only the choice of the hull changes: use the hull of {xi} u S0 u d(xi) with d(xi) in T equal to its height. The rest of that proof uses only that the hulls are countable, elementary, contain {xi} u S0, and are chosen by a function in the model.
3. *Induction on beta.* For a pair N, N' = h(N) of height d in T find q in P_beta, generic for both, with h[G n N] = G n N'. At a successor work in M[G_beta]: N[G] and N'[G] are elementary, have height d because q is generic, and h lifts to an isomorphism. Now (b) in M[G_beta] applies. Limits are as in the library.
   Only pairs of height d occur, so (b) is never needed at a height in E, and T has to be stationary only in step 2, in the ground.
4. *Consequences.* The aleph2-chain condition for P_{omega2}, and CH at stages beta < omega2, follow as before.
5. *Uniformisation.* A family f = (f_d) in the last model is coded by a subset of omega1. By the chain condition it is in some stage beta < omega2. A later U_E, taken in a stage containing f, has the coordinate Q_f, whose generic function is defined on all of omega1 by Lemma 10 (i). So U_w(E) holds and F fails.
6. *Cardinal arithmetic.* c = aleph2 as before. 2^aleph1 = aleph3 in the ground is kept: the iteration has a dense set of size at most aleph3, and has the aleph2-chain condition. That U_E itself has size 2^aleph1 = aleph3 is harmless, since the chain condition comes from step 2 and not from the size.
   Collapsing 2^aleph1 to aleph2 adds no omega1-sequences, so it keeps U_w(E), Souslin trees, the cardinals of the diagram and the lack of uncountable Q-sets.

**CH with a Souslin tree.** With U_E alone, a generic sequence for a model of height in T has a lower bound, found coordinate by coordinate, because all lower bounds are full unions. So no reals are added, CH holds, and a ground Souslin tree survives by Lemma 10 (iii) and the preservation theorem for countable supports.

## 5. Theorem 11: the thirteen cells

For the S rows the library mixes an iterand A with R. Every property of R used for the values is the isomorphism condition, definability, destruction of trees, or a consequence of `TotallyProper` (`.rowPreserving`, `hasLaverProperty_of_totallyProper`, `preservesLines_of_totallyProper`, `givesBounding_of_totallyProper`, `TotallyProper.preservesPPoints`, the slalom property). U_E is totally proper at all heights, so it has the same consequences.
Values which are obtained by adding objects cofinally often are not affected by further iterands. For the T rows leave R out, start with a Souslin tree, and use that the iterand keeps it.

| Cell | Iterand A in Lean (S rows) | A keeps Souslin trees |
|---|---|---|
| 1 | Mathias, Cohen | Lean (`mathias_souslinDecides`); Cohen is countable |
| 2B | Mathias | Lean |
| 3 | big families, Cohen | Lean; Cohen is countable |
| 4 | big families | Lean |
| 5 | Hechler | sigma-centred |
| 6B | Laver | Lean (`preservesSouslin_laver`) |
| 7 | narrow sets | sigma-centred: conditions with the same first coordinate are compatible |
| 8 | Cohen | countable |
| 10 | Miller | Lean (`preservesSouslin_miller`) |
| 11 | promises, wide trees | Lean |
| 11P | wide trees | Lean |
| 12 | promises | Lean (finitely decisive) |
| 12P | Sacks | Lean for the pure iteration (`sacksIter_souslin_dense`); I found no separate one-step lemma |

A sigma-centred poset keeps a Souslin tree S: from uncountably many conditions, each forcing a node into an uncountable antichain, uncountably many are in one centred piece, and their nodes form an uncountable antichain of S.

In cells 11 and 12 (Pa false) the promise stages must remain cofinal when a third iterand is added. `PromiseStages.of_eq` and `promiseStages_alternate` have the shape needed. Total properness gives d = aleph1 in cells 11, 11P, 12, 12P and the Laver property in 6B. All thirteen cells keep their values in power S, plain S, power T and plain T.

Cells 2, 6 and 9 are correctly excluded. Cell 2 has no model in the list. The models of 6 and 9 add random reals after the other steps, and Theorem A gives F+ there.

## 6. Theorems 12 and 13

**Theorem 12 (i).** I checked every field of `LSys`.
* `select`: F_i is finite and contained in S at level i. For d in S, for almost all k the value u(h_d(k)) = f_d is 1 + m, so F_i covers C_d.
* The field also requires F_i to be empty along almost all of the ladder of a tip d outside S. This holds because f_d = 0 there.
* A ladder is strictly increasing, so it meets each x at most once, and u may be a function on omega1.
* `crowded` is Fodor's lemma on E. The resulting space is Corson: a point is in countably many of the clopen sets used. The countable clopen families of all copies of Y must be among the labels, with one more label for the whole space.

**Theorem 12 (ii).** The family (i_a) has size aleph1 and b > aleph1 bounds it. CORRECT.

**LC and Corson compact L-spaces.** *LC holds if and only if there is a zero-dimensional, nonmetrizable, hereditarily Lindelof Corson compactum.*
* Forwards: the given clopen sets are point-countable and separate points, so Y is Corson. A compact metrizable space has countably many clopen sets, so Y is not metrizable.
* Backwards: such a space X has a point-countable family of clopen sets separating points, and it is uncountable since X is not metrizable. Choose aleph1 distinct nonempty members and identify points not separated by them. The quotient is compact and Hausdorff, the chosen sets are clopen and distinct in it, and it is hereditarily Lindelof as a continuous image of X.

So LC follows from Kunen and van Mill, Theorem 1.2: their space is a closed subspace of a power of the convergent sequence omega + 1, hence zero-dimensional. The proof in the manuscript does not depend on this.

**Theorem 13, points checked.**
* *Slaloms.* With c(n,0) the large piece and c(n,j) of measure below 2^-n 4^-j, the measure of W_n is at most the sum over j of (n+j+1) 2^-n 4^-j, and these numbers have a finite sum over n. So the E'_j increase to measure 1. If c(n,j) is captured for all n >= n0 and all j, then E'_j is contained in E_{k_n} for n = max(j, n0). Slalom members of the wrong measure are discarded.
* *Choice of K_a.* At stage a there are countably many pairs (b, sequence). Members of a full sequence have measure tending to 1, so the total loss can be kept small. Removing the null relatively open sets gives the condition on open subsets.
* *Hereditarily Lindelof.* K_a n G is clopen in K_a because K_a is contained in G u L_k with L_k compact and disjoint from G. The removal of coordinates from the largest downwards ends at a: B is in C_a, so the last projection is a nonempty null relatively open subset of K_a, a contradiction.
* *Q-set.* The sets E_k increase, and their complements have measure below the sum of 2^-n for n >= k. For a below a' (countably many) g has to be increased once more, which `cover` allows because it is an "almost all n" condition.

## 7. Theorem 14 and the counts

**(b), (c).** `Slalom V W` in Lean says that every f : omega -> X in W, with X in V, is covered by a slalom of V of any prescribed width in V tending to infinity. The iterands are as follows.
* Partition promises and the coding posets have it (`FinitelyDecisive.slalom`, `codePoset_slalom`, `supplies_task_slalom`), and trees have it (`treeStage_slalom`).
* R and U_E add no new functions.
* For Sacks forcing (12P, power S and plain S) Lean has `sacksIter_slalom` for the pure iteration. The mixed iteration needs the one-step statement, which must be extracted.

Over a ground with CH there are aleph1 slaloms in the ground, and they serve directly as the family in Theorem 13. So cof(N) need not be mentioned in the formal proof. For (c), the slalom property is already proved inside `exists_ctm_qSet_noSouslin` and `exists_ctm_noSouslin` (`PartitionQSet/Realised.lean`), but the theorems do not state it.

**Counts.** The script for the 13 properties gives 101 rows: 66 with E and 35 without (17 with a Souslin tree and 18 without, one of these with MA(aleph1)). By hand from the theorems:
* F: 35 + 53 + 8 + 5 = 101.
* Hp: 18 + 23 + 19 + 41 = 101.
* F is realised in 31 + 30 = 61 rows.
* Pairs with E: 23 + 8 + 8 + 27 = 66. Pairs without E: 18 + 17 = 35.

All agree with section 9. The counts for not F and not Hp depend on Theorem 11 as repaired.

## 8. Section 10

* **A1, repair.** Replace (N) by (N+): *for each stage b and each closed G in Y_b there is a' < omega1 such that for all a >= a' the set K_a n G is relatively open in K_a* (G is identified with its preimage). Every nonempty relatively open subset of K_a has positive measure, so the last part of the proof of Theorem 13 then works. (*) gives (N+) for G when it is applied to the full sequence G u L_k. Like (N), (N+) speaks only about closed subsets of countable stages, so posets without new reals keep it.
* **A2.** Correct when it is run with basic clopen sets of Y, and not only with the sets C_a: a failure of hereditary Lindelofness gives aleph1 basic clopen sets, none covered by countably many earlier ones.
* **D1.** Correct: tips in `System` and `LSys` spaces have countable character, so each failure of Hp there gives a failure of F.
* **E.** For U_E alone the claim is Lemma 10 (iv). For the mixture the induction in `Forcing/NoNewReals` has to be redone for heights in T. I read only its module descriptions.
* **F2.** A recent paper (arXiv 2607.12936) states, citing Bartoszynski, Judah and Shelah (1993), that the countable-support iteration of PT_{f,g} over CH has d = aleph1 < non(M). I found no statement about outer measure or about Souslin trees for PT_{f,g}. The conclusion stays conditional.
* A3, B, C, D2, F1, F3 and G record attempts. I checked no claim in them beyond consistency with the theorems.

## 9. What to formalise first

1. **Theorem 13 in slalom form, then Theorem 14 (c).** No new forcing. State the hypothesis as: there are aleph1 slaloms such that every function is covered by one of them. New: the inverse system Y_a with its measures, and (*). Reused unchanged: `CorsonCompacta/Space.lean` (`Layer`, `System`). Add the slalom property to the conclusions of `exists_ctm_qSet_noSouslin` and `PartitionQSet/Realised.exists_ctm_noSouslin`, and translate it into the ordinary statement. This settles Hp in two Q S rows.
2. **Theorem 12 (i).** Generalise `LadderCones.eberlein` and the lemma `clopens_finite` in `LadderCones/Compact.lean` from finite to countable sets of clopen sets through a point, following `CorsonCompacta/Compact.lean`. `completelyNormal` and `not_hereditarilyParacompact` need no change. Also "a Souslin tree gives LC", from the layer of Theorem E.
3. **The poset U_E.** Totally proper (`TotallyProper`, `ProperStep.lean`), keeps Souslin trees, and Lemma 10 (iv) in the form of section 3, following `TreePoset/Iso.lean`. The row CH with a Souslin tree then needs only the U_E iteration, and it is a good first test.
4. **The iteration theorem for heights in T.** Generalise as follows.
   * `IsPicIn` to a predicate `IsPicOff V E Q` for pairs of height not in E. `AllPic` to this predicate together with `CSIterAllProper`.
   * `exists_coord`, `succ_step`, `exists_master`: carry the hypothesis that the height is not in E. The height is unchanged in the extension by genericity.
   * `Frame`: a field for the common height. `exists_isomorphic_submodels_of_ch`: a version with heights in a given stationary set. Then `exists_frame`, `csIter_hasAleph2CC`, `Frame.exists_agree`, `csIter_ch`.
   * `AllPic.aleph2CC` and the results on alephs, the continuum, 2^aleph1 and Souslin trees in `Stages.lean`, `Continuum.lean`, `Souslin.lean`: weaken the hypothesis only.
   * `allPic_mix`, `alternate_spec`, `souslinFree_spec`, `realised_souslinFree`: three iterands. For cells 11 and 12 also `promiseStages_alternate`.
   * Other users of `AllPic` (`ProperModels`, `PartitionPromise`, `ProperPreservation/SparseAgreement`, `CreatureTower`, `LaverAlternation`, `BoundedQSet`, `PartitionQSet`, `RandomGuess`) use it only through properness, the chain condition, CH at stages, and cardinals. Taking E empty recovers the present theorems, so they can stay as they are until needed.
5. **One-step lemmas.** Preservation of Souslin trees for sigma-centred posets (covers Cohen, Hechler, narrow sets; Lean has `fsIter_sigmaCentred_preserves_binarySouslinTree` for finite supports, in `Examples/SigmaCentredPart2Base.lean`) and for Sacks forcing; the slalom property for Sacks forcing.
6. **Theorem 11 by cells, then Theorem 14 (a), (b).** The profile theorems (`withTree`, `withoutTree ... .Realised`) must also give U_w(E), so a form of `Realised` with an extra statement about the model is needed.

## 10. Sources

Read, in the parts named:
* Kunen and van Mill, *Measures on Corson compact spaces*, Fund. Math. 147 (1995) 61-72: introduction, Lemma 1.3, Lemma 4.1 and the proof of Theorem 1.2. https://staff.fnwi.uva.nl/j.vanmill/papers/papers1995/kunen.pdf
* Plebanek, *Musing on Kunen's compact L-space*: introduction. Confirms the attribution; its Theorem 1.2 gives a connected version from cof(N) = aleph1. https://arxiv.org/pdf/2012.01849
* *Localization and anti-localization cardinals*: Theorem 4.2 (Bartoszynski 1984). For every h tending to infinity, cof(N) is the least number of slaloms of width h localising all functions. This is the form used. https://arxiv.org/pdf/2305.03248
* Schlindwein's exposition of Shelah: Corollary 4.10. A countable-support iteration of proper posets with the Sacks property has it. The hypothesis is on each iterand in its stage. https://arxiv.org/pdf/math/0505645
* *Gently killing S-spaces*: Definition 1.3, the aleph2-p.i.c., credited there to Chapter VII of Shelah's book. Clause 8 is that h is the identity on the intersection. No restriction on heights occurs, so the published iteration theorem does not literally cover U_E. https://arxiv.org/pdf/math/9812133
* Judah and Shelah, *Q-sets, Sierpinski sets, and rapid filters*: introduction and the definition of the Sacks property. They state that their iteration for an uncountable Q-set has it. https://shelah.logic.at/files/95365/336.pdf
* Soukup, *Ladder system uniformization on trees I & II*: introduction and Section 2. It states the weak diamond theorem and that uniformising posets for all limit ordinals add no reals but cannot be iterated without adding reals. This agrees with the need for T. https://arxiv.org/pdf/1806.03867
* Zhang, *Reflection principles, GCH and the uniformization properties*: Theorem 2.1, crediting Shelah with the analogous uniformisation on a stationary set with stationary complement by an iteration adding no short sequences. https://arxiv.org/pdf/2001.12005

Not read: Shelah's *Proper and Improper Forcing*; Bartoszynski and Judah, *Set Theory*; Bartoszynski, Judah and Shelah (1993); Devlin and Shelah, *A weak version of diamond* (seen only as quoted by Soukup); Kunen's compact L-space paper; Tall and Larson-Tall on PFA(S)[S].

*This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
