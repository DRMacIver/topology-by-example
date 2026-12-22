# Second referee report on `normality.md`

Scope: the parts not covered by `normality-check.md`, that is Theorem 3, Theorem E, the poset R_S (Lemmas 4 and 5, Proposition 6, Theorem 7), Lemma 8,
Corollary 9, Theorem G and the row counts. Every proof was reconstructed on paper. Lean files were read, nothing was compiled.
The row counts were recomputed by a read-only script from `universe-combinations.yaml`.

## Errors, in order of importance

1. **Lemma 8 (used in Theorem 7 and Corollary 9 for cells 11 and 12): a condition of the poset is not verified.** The partition-promise poset of the
   library (`Forcing/PartitionPromise/Families.lean`, structure `Rows`) admits a family F only if every point of the current model is in at most countably many members.
   The manuscript only says that F has at most aleph1 members, none with a nonempty relatively open part of T. Repair R1. The lemma stands.
2. **Theorem 7: "the preservation arguments apply without change" is not literally true at one place.** The Lean assembly (`alternate_spec`, `souslinFree_spec`,
   `realised_souslinFree`) has "every Souslin tree is destroyed" as the property of the iterand and "no Souslin tree" as its conclusion. For R_S both are false, since S survives.
   The iterand must also be specified over an arbitrary earlier stage. Repair R2. All other uses of R carry over.
3. **Proposition 6 (iv): "S is fixed by the isomorphism" needs S in both models and a suitable coding.** Repair R3.
4. **Theorem E, formalisation only: the library's `BinarySouslinTree` cannot be used directly.** In a binary tree the path ending at t is isolated in the path space (it is the only path which
   contains t and misses both successors), so the space has uncountably many isolated points and is not hereditarily Lindelof.
   The hypothesis "infinitely many successors" in the manuscript is therefore essential. Repair R4 derives it. The existing Lean layer (from a Souslin line) does not serve either: its cones are not nested or disjoint.
5. Wording. (a) Theorem E: "u above no element of e(t)" must mean "above or equal to no element". (b) The empty path lies in no C_t, so a label for the whole space has to be added.
   (c) Lemma 4 (i): when e is restricted to alpha, drop the nodes whose restriction falls below s_T. (d) In Lemma 8, T is nonempty because the partition has aleph1 nonempty pieces.

No result in scope is false, and no gap remains after the repairs. One statement stays CONDITIONAL, as the manuscript says: F with CH and Souslin's hypothesis.

## Verdicts

| Result | Verdict |
|---|---|
| Theorem 3 (diamond for stationary systems at aleph1 => F+) | CORRECT |
| Theorem E (Souslin tree + uncountable Q-set => not Hp) | CORRECT |
| Lemma 4 | CORRECT |
| Lemma 5 | CORRECT |
| Proposition 6 (i), (ii), (iii) | CORRECT |
| Proposition 6 (iv) | CORRECT AFTER REPAIR (R3, small) |
| Theorem 7 | CORRECT AFTER REPAIR (R1, R2) |
| Lemma 8 | CORRECT AFTER REPAIR (R1) |
| Corollary 9 | CORRECT, given the repaired Lemma 8 |
| Theorem G | CORRECT |
| Row counts of section 8 | CORRECT |
| CH + Souslin's hypothesis | CONDITIONAL, not checked further |

## Theorem 3

S(p) meets alpha+1 in a set which depends only on p|alpha. The function g is defined from the guesses, before A. It is injective on the club C, so A exists, and p is chosen after A.
Both cases end in a contradiction. The Lean definition `DiamondForStationarySystemsAt` has the two features used: S f is stationary for every f, and its
part at alpha depends only on f below alpha. A pair (A,p) is coded by one function omega1 -> omega1.
The Lean lemma `cwnClosed_regular_stationary_contradiction` works with neighbourhood bases indexed by kappa, so at kappa = aleph1 it already has the shape needed for F+.

## Theorem E

*Supports.* An uncountable Q-set gives one of size aleph1, and 2^aleph0 = 2^aleph1 > aleph1, so that set embeds in the Cantor set. Correct.

*Hereditarily Lindelof.* A basic neighbourhood of x_t contains all paths which contain t and miss a finite set e(t) of successors. The set of u described is dense: above an element t of P take a successor outside e(t).
All positions of x were checked: x in M; x of limit length without upper bound, with t below delta or not; x longer than delta; x of length exactly delta. In each, x is in some U_t with t in M.

*The compactum.* Y is closed in 2^T, so it is compact Hausdorff, and with hereditary Lindelofness perfectly normal and completely normal. The cones are clopen, not empty and separate
points, and each path is in countably many. The words a -> t_a are injective at each level.

*Selections.* The antichains of minimal elements are countable, so one delta bounds all of them, and T has countably many nodes of height at most delta. Hence only countable domination is used. If t_a has height above delta, every m(n,i) below t_a is below
its restriction to delta. The choice i = f_t(n) <= g(n) gives a member of F_n whose cone contains that of a. This is `cover`.

*The three properties.* From `Space.lean`, `Compact.lean`:
complete normality (`completelyNormal`) uses only the fields of `System` and complete normality of each layer; Corson (`corson`) uses only that cones are point-countable; the failure of hereditary paracompactness (`not_paracompact`,
`not_hereditarilyParacompact`) uses only that the index set is uncountable. None has a cardinal hypothesis. So the space is as claimed.

**What changes in Lean** (`OpenProblems/Resolved/CorsonCompacta/`):

* `Space.lean`, `Compact.lean`: nothing.
* `Suslin.lean`: `exists_layer` stays for the old theorem. Add a second layer, on the paths of an infinitely splitting tree T (R4):
  `Pt` the downward closed chains; labels `Option OmegaOne`, `cone none = univ`, `cone (some a) = {x | t_a in x}`; clopen, nonempty, separating, point-countable;
  **the main new lemma**, `HereditarilyLindelofSpace Pt`; and two order lemmas, cone u in cone t for t <= u, and disjoint cones for incomparable nodes.
* `Selections.lean`: `finite_stages` and `finite_selections` (hypothesis `aleph1 < boundingNumber`) are replaced by one tree lemma with no hypothesis on b, using `isEventuallyBounded_of_countable` (`Theorems/SparseTwin009.lean`).
  The old proofs work for arbitrary clopens. The new one needs the tree order.
* `Selections.lean`, `supports`: MA(sigma-centred) and not CH enter only through `MrowkaQSet.completelyNormalSpace` and `cantorQ`. Replace `cantorQ` by a subset Q of the Cantor set of size aleph1 all of whose subsets are relative F_sigma, and
  use `MrowkaQSet.completelyNormalSpace_of_relative_fSigma`. `closed_tips` has the same proof. New bridge lemma: an uncountable Q-set gives such a Q. `Labelled` is not needed for this theorem.
* `exists_system`: hypotheses `ExistsBinarySouslinTree` and an uncountable Q-set; `word a n = some a` as before; `cover` from the new lemma.
* `Answers.lean`: the theorem in the style of `op4813`, with the weaker hypotheses.

**R4 (an infinitely splitting tree).** Let T be a `BinarySouslinTree` and T' the set of its nodes whose height is 0 or a limit, with the same order. An antichain of T' is one of T, so it is countable. T' is closed under limits of the initial segments of its nodes, and
each node extends to every higher level by `normal`. By `split` a node of height alpha has 2^n extensions of height alpha + n, and by `normal` each extends to height alpha + omega, so it has infinitely many successors in T'. The path space of T' is
the one of the manuscript. Heights of T' are omega times an ordinal, and it is simplest to keep the heights of T and state the submodel argument for a limit of limits delta.

## R_S

**Lemma 4.** (ii) The branch b' differs from b by the exchange of one initial segment, so it is in M', and T is Souslin when evaluated by it. (iii) The bound is found in the ground model because S is ccc.
**Lemma 5.** Bad is closed under restriction at heights at least alpha0. The passage to the hull Z is the argument of the Lean `exists_free_extension`.
**Proposition 6.** The union of the a_n is a countable set of nodes, an antichain by freeness, and the B_n witness spreading at delta. S is omega-distributive, so alpha* exists.
For (iv) alpha* must also decide the promises named in K2. The construction has the structure of the Lean `exists_master`.

**R3.** Put S into the poset as a fixed coordinate, for instance into the largest element, so that every submodel containing the poset contains S and the isomorphism h satisfies h(S) = S.
Take S to be a set of functions from countable ordinals to omega, and code a suitable name T as the set of pairs (s,t) with s forcing t in T. Both are sets of hereditarily countable objects. As h is the identity on hereditarily countable members of K1, T in K1 and h(T) in K1 give h(T) = T, as in the Lean `tree_eq`.
The Lean notion `IsPicIn` assumes only that h fixes the poset and its order, which is why this is needed.

### What the Lean proofs of the thirteen rows use about R

All uses of `treePoset` outside `TreePoset/` and `NoNewReals/` were found by a text search. They fall into four groups.

| Fact about R in Lean | Used for | Same for R_S? |
|---|---|---|
| `supplies_treePoset_isPicIn` | properness, aleph2-chain condition over CH, CH at earlier stages, alephs, c = aleph2, 2^aleph1 > c | yes, Prop. 6 (iv) with R3 |
| `TotallyProper` (`supplies_treePoset_totallyProper`) and its consequences: `_rowPreserving`, `_givesBounding`, `hasLaverProperty_orderPoset`, `preservesLines_orderPoset`, `preservesPPoints` | the values of b, d, s, cov(M), non(M), Borel's conjecture, partitions | yes, all are derived from Prop. 6 (i) alone |
| `supplies_treePoset_destroys` (`DestroysSouslinTrees`) | Souslin's hypothesis | **no**, replace by R2 |
| definability of the iterand (`CSIterSpec`) | the iteration | yes, S is an allowed parameter |

No proof uses a bound on the size of R, or a collapse of c by it. CH at the intermediate stages is part of the general iteration theorem for `IsPicIn` iterands.

**R2.** (a) *Iterand.* At a stage N let the iterand be R_S computed in N if omega1 is preserved, CH holds and S is Souslin in N, and the trivial poset otherwise. This is needed because `Supplies` quantifies over arbitrary earlier posets.
(b) *S survives.* The iteration theorem is in Lean (`souslin_of_steps` in `FilterMiller/Iteration.lean`). Its single steps are there for Mathias, Laver, Miller, wide trees, big families and all finitely decisive posets, which include
the partition promises. Cohen forcing is countable. Hechler forcing and the narrow-set poset are sigma-centred (conditions with the same stem are compatible), hence keep S. For R_S it is Prop. 6 (ii). For Sacks forcing Lean has only the pure iteration (`Sacks/Souslin.lean`); the single step follows by fusion (finitely many values per step), as in `preservesSouslin_of_finitelyDecisive`.
(c) *Souslin's hypothesis after S.* An S-name for a Souslin tree on omega1 is coded by a set of size aleph1, so by the aleph2-chain condition it is in some stage. It is forced to be Souslin over that stage, since omega1 is preserved later. It reduces to a suitable name.
The next R_S adds, by Lemma 4 (iii) and density in S, nodes of unboundedly many heights with s in the branch. So S forces an uncountable antichain.
(d) *Statement.* The analogue of `realised_souslinFree` concludes for the last stage: S is Souslin, and S forces that there is no Souslin tree. The profile is read off after one more forcing with S.

**Values after S.** The Lean theorems on forcing with one Souslin tree (`SouslinExtension/`) are stated for any single binary Souslin tree. They give t = aleph1, no uncountable Q-set, and the unchanged values of c, of 2^aleph1 against c, and of b, s, d, cov(M), non(M).
Borel's conjecture is kept when b > aleph1 (cells 2B, 6B) and fails in the other rows as before. A partition of [0,1] into aleph1 closed sets is kept. If d > aleph1 the absence needs Lemma 8 only in cells 11 and 12, as the manuscript says.
**Cells.** The rows are the thirteen power S rows outside cells 2, 6, 9, all obtained in Lean with R; eleven plain S rows (these without cells 1, 5) follow by Theorem D.

## R1: Lemma 8

Suppose that x is in two different members C, C' of F, and let s_C, s_{C'} >= s force them to be pieces. A common extension would force two different pieces to meet. So s_C and s_{C'} are incompatible.
At each stage of the iteration S is still Souslin, hence ccc, so each point of that stage lies in only countably many members of F. Thus F is point-countable at every later stage.
Also T has no isolated point: at an isolated point some piece would contain a nonempty relatively open part of T. So T is a perfect set and (T,F) is a condition. The rest of the proof is correct. The members of F are in the
ground stage because S adds no reals. The Lean `PartitionForcing/NoPartition.exists_family` treats the companion poset in this way.

**Corollary 9.** The ground models satisfy diamond, which gives in Lean a pair of trees with ccc product, and both the pair and its product survive. After one tree is used the other is Souslin.

## Theorem G

*The paper.* The proof of (c) was read. MA(aleph1) enters only through Lemma 1, for the finite-support power of the poset P and aleph1 dense sets. The case L(X) > aleph1 uses a ZFC lemma. So the reduction is right.
*Filling.* Two conditions with the same root part are incompatible only if a new value of one is in L^e of the other, in some coordinate e. For fixed (e,i,j) the indices eta with y^e(xi,i,j) in L^e_eta are countably many, by point-countability; this disposes of one direction. For the other,
if uncountably many eta fail E-almost everywhere, finitely many of the sets {xi : y^e(xi,i,j) in L^e_eta} have a common xi, so the L^e_eta are centred, against the hypothesis. The choice of xi_0, ..., xi_{n-1} then works,
as each step excludes countably many indices and E_v-null sets. Pairwise compatibility gives a common lower bound because all conditions have the same functions on the root.
*Lean.* The notion agrees with `FillsRel`, and `Filling.exists_filter` is for posets of size at most aleph1, which the power has. The model satisfies not MA(aleph1), t > aleph1 and Souslin's hypothesis. The statement of the row "t > aleph1 without a tree" is right.

## Row counts

The script gives 101 rows; 35 without E; 2 with CH; 1 with MA(aleph1); 17 with a Souslin tree and an uncountable Q-set; 17 with neither a tree nor E nor MA(aleph1).

* F: false in 35, undecided in 66. Realised 31 + 4 + 2 + (13 + 11) = 61. The missing five are CH with Souslin's hypothesis and four rows of cell 2.
* F+ in 31 = 1 + 2 x 13 + 4.
* Hp: true in 1, false in 17, undecided in 83 = 16 + 1 + 66.
* Item 4 of section 9: 66 - 31 = 35, and 61 - 31 = 30.

`tools/universe_properties.py coverage` reports 93 of 101 rows realised, all in Lean. The eight others are the six of cell 2 and the two Q rows of cell 6, which agrees with the text.

## Not checked

* The iteration theorem for R_S with CH (`NoNewReals`, about 6700 lines) with R_S in place of R.
* Parts of `normality.md` treated in the first report, except as used here: in particular Theorem C, Theorem D and Gruenhage-Koszmider (a), beyond reading the statement.
* The items of section 9 were read, not refereed. No literature search was made.

## Sources

* Gruenhage and Koszmider, *The Arkhangel'skii-Tall problem under Martin's Axiom*, Fund. Math. 149 (1996) 275-285: text read, including Lemma 1 and the proof of the main result. The papers it relies on were not read.
* Lean, read in whole or in the parts used: `CorsonCompacta/`, `Forcing/TreePoset/`, `Forcing/ProperModels/{Assembly,TreeIterand}`, `Forcing/ProperIteration/{Alternate,Frame,ChainCondition}`, `Forcing/PartitionPromise/`,
  `Forcing/PartitionForcing/NoPartition`, `Forcing/SouslinExtension/`, `Forcing/CoherentTree/`, `Forcing/MixedIteration/`, `Forcing/FilterMiller/Iteration`, `Axioms/BinarySouslinTree`.
* Miyamoto's paper was not read. The iteration theorem was checked only through the Lean statement.

*This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.*
