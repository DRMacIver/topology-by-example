# Third referee report on menger-alpha.md

Scope: 2.7b, 2.7c, the reflection lemma in 2.11, 2.14, the additions to 4.5, the model of 6.4 (6B plain T), the outline
in 7.6 (a2), the unchecked entries of values-menger-alpha.yaml, and a plan for Lean. Proofs were reconstructed on paper; nothing
was built. Section numbers are those of the manuscript. Labels as in BRIEF.md. "Defeats" is as in 2.7.

## 1. Errors, largest first

1. **7.6 (a2): the proof is wrong as written.** The set f[X] is not defined on all of X. The conclusion "X is not Menger" holds after a
   repair when the norms of a condition tend to infinity. It is false for posets with a fixed norm threshold (section 6).
2. **2.11, reflection lemma: two false steps.** "Posets of size aleph1" fails for the tree poset R, which occurs in the very rows it is
   used for, and "aleph1 nice names of a real under CH" is false for proper posets that are not ccc. Repaired in section 3.
3. **2.14 (b) applies to none of the Lean plain rows.** The Lean collapse is defined in the final model W, not in the ground. 14 of the
   30 plain rows use no collapse at all but force with a Souslin tree, which adds an omega1-sequence, so 2.14 (a) does not apply either.
   Replacements: (b') and the S-lemma (section 4).
4. **6.4: "the old reals stay non-null, so non(N) = aleph1" does not follow**: Model 11 has aleph2 old reals. Repaired in section 5.
5. **2.7b: "This covers the extensions by kappa random reals, kappa >= aleph2" is too broad**; it needs kappa >= d(V). Its two uses have d(V) = aleph2.
6. **values-menger-alpha.yaml: five values are marked `kind: lean` where Lean proves the principle only for a different model** (section 7).
7. **The rule `Mp, C2 => MG` was marked `checked: true` in notes/forcing/universe-principles.yaml with no proof in any note.** I found none either.
   It was removed from that file by another session while I was writing. Removing it changes no value of any model at level paper.
8. **c = aleph2 is recorded for almost no `realised_*` model**, so the C2-rules do not act and Mp and Al show "?" where section 6 says F (section 7).

## 2. 2.7b and 2.7c

**2.7b: CORRECT** (with the sentence in error 5 corrected). Given d, choose xi with d <= d_xi everywhere and i with e(i) = xi, x = r_i. This uses that
random forcing is omega^omega-bounding and that the ground family is closed under finite modifications. If i is in S_a, d_xi is in F(a) and defeats a, since d_xi(n) >= d(n)
for all n. If not, r_i is random over V[G|S_a], which contains a; the null set of y agreeing with a_n below 2n for infinitely many n is coded there, so r_i avoids
it, and a finite modification of h that is at least d at the exceptional n defeats a. |F(a)| <= aleph0. S_a exists since the measure algebra is ccc.

**2.7c: CORRECT.** For alpha >= delta, max(d_delta, h) is in F(a_alpha) and is everywhere >= d. For alpha < delta there are at most aleph1 functions w_alpha; z is eventually
different from each, x = c(z). If x and a_{alpha,n} agree below h(n), then z(n) = w_alpha(n), because c(z) below h(n) codes z(n); so this happens finitely often, and a finite modification of h
defeats a_alpha. Each F(a_alpha) has size at most aleph1 as delta <= alpha < omega2.
*Application to 6B Q T, Q S and 9 Q T, Q S: CORRECT*, checked in Lean source. In cell 9 the set of levels is omega (`CreatureModel/Instance.lean`) and the labels at level n are below a
ground function; `IsCond.big` makes the norm tend to infinity along a condition, and `BigAt.remove` with `IsCond.exists_thin` removes one label at each node. Aleph1
functions lie in one V_alpha, and the poset is used at cofinally many stages. If a creature poset has levels outside its set T, take the product over T only.

## 3. Reflection lemma of 2.11: CORRECT AFTER REPAIR

*Hypotheses to use.* P = P_omega2 is a countable-support (or finite-support ccc) iteration, P has the aleph2-chain condition, each V_alpha (alpha < omega2) satisfies CH, and every real of V[G]
and every antichain of size aleph1 is captured before omega2. No bound on the size of the iterands is assumed. In Lean the first two are `csIter_hasAleph2CC` and `csIter_ch`, from the
aleph2-isomorphism condition (`IsPicIn`), which R satisfies.

*Proof.* PROVED HERE. Let D' name a set of reals. For each alpha < omega2, V_alpha satisfies CH, so there are aleph1 names sigma_{alpha,i} (i < omega1) in V forced by 1 to enumerate the reals of
V_alpha. (This replaces the count of all nice names, which can be larger.) For each of them choose a maximal antichain A_{alpha,i} of P deciding "sigma_{alpha,i} in D'". It has size at
most aleph1 and each condition has bounded support, so it lies in P_beta for some beta < omega2. Let beta(alpha) be the supremum over i. The alpha closed under beta form a club C. Let alpha
in C have cofinality omega1. Every real of V_alpha is in V_gamma for some gamma < alpha, so it equals some sigma_{gamma,i}, and whether it lies in D is decided by the member of G_alpha in A_{gamma,i}.
The sequence of names and antichains is in V, so D cap V_alpha is in V_alpha.
*MG hypothesis.* For the names of functions f in the same lists choose antichains of conditions deciding a name (again from the lists) of a witness a in D, and close under these too. At
alpha in the club and of cofinality omega1, D cap V_alpha satisfies the hypothesis of MG in V_alpha. For aleph1 families D_xi intersect aleph1 clubs; the sequence of traces is in V_alpha because the sequence of
names is in V. QED

All uses in 2.11 go through with this version, because the iterations concerned satisfy the hypotheses.

## 4. 2.14 and the Lean plain rows

**2.14 (a): CORRECT.** The clause "every candidate of size at most aleph1" is, for MG and MA\*, a real or a function. Failure of Mp for sets of reals persists too.
**2.14 (b): CORRECT as stated** for Q in V, aleph2-closed (closed under sequences of length omega1), but see error 3.

**What Lean does.** `Forcing/PowerCollapse/Collapse.lean` defines `collapseAleph2Poset W A`: partial functions of size at most aleph1 from omega2 to A = P(omega1), computed in **W, the final model of
the iteration**. `exists_extension_powerAleph1EqContinuumIn` needs `ContinuumEqAleph2In W` and exports `NoNewAleph1Sequences` and `PowerAleph1EqContinuumIn`. Closure under increasing omega1-sequences is the private `exists_bound`.

**(b') Collapse in W.** PROVED HERE. *Let W satisfy c = aleph2 and let Q in W be closed under decreasing sequences of length at most omega1. Then a statement "for all A subset R, phi(A)", phi first order over (R, A) with quantifiers
over reals, has the same truth value in W and W[K].*
Proof. Q adds no reals and keeps aleph1 and aleph2, and every old A is in W[K], so truth goes down. Conversely let q force that a name A' is a counterexample. There are aleph2 pairs (formula, real parameters).
Build in W a decreasing sequence q_alpha (alpha < omega2) below q, deciding at each step one of them for (R, A') and, when an existential statement is forced, deciding a witness (possible as there are no new reals). At limits below
omega2 use closure. Let A\* = {x : some q_alpha forces x in A'}, a set in W. By induction on formulas, some q_alpha forces phi(A', r) iff (R, A\*) satisfies phi(r). So A\* is a counterexample in W. QED
Aleph1 many subsets of R can be coded by one. The principles are not literally first order, since they mention families of size aleph1, but the construction gives them:
* MG: decide the reflected families D_xi\*; they satisfy the hypothesis in W. X from MG in W is almost inside some a_xi in D_xi\*. By regularity of omega2 one q_alpha forces a_xi in D_xi for all xi.
* SH: H\* is omega-hitting in W. Take H' inside H\* omega-hitting of size aleph1; one q_alpha forces H' inside H.
* MA\*: also decide each set F(a) entirely (one dense set for each of aleph2 many a; F(a) has size at most aleph1, so it is decided by one condition). F\* then has values of size at most aleph1, and the d which MA\* gives in W for F\* works for F: for given x take a from W, and some q_alpha forces F(a) = F\*(a).
* Al concerns countable spaces, that is filters on omega, so the scheme applies directly. Mp for sets of reals is of the form of the scheme.
In these positive cases the sequence is built below an arbitrary q, so density gives the conclusion in W[K].

**S-lemma.** PROVED HERE. *Let P in W have size at most aleph1, preserve aleph1 and add no reals (for example a Souslin tree). Then each of MR, MG, MA\*, SH holds in W[P] iff it holds in W.*
Proof. In W[P] every set of at most aleph1 old reals is covered by a set in W of size at most aleph1 (list the possible values of an enumeration, one for each condition and index).
* MR: an unreaped family of size aleph1 in W stays one; conversely cover the family of W[P], after closing under finite changes, by an old family of infinite sets of size aleph1.
* MG true in W: for t in P let D_xi^t = {a : some t' <= t forces a in D_xi}. It satisfies the hypothesis of MG in W, since all f are old. Apply MG in W to these aleph1 families. The set X obtained is almost inside some a in D_xi^t for each t, so a dense
  set of t' forces X almost inside a member of D_xi.
* SH true in W: H^t = {B : some t' <= t forces B in H} is omega-hitting. Take H'_t inside H^t omega-hitting of size aleph1 and H' = union of the H'_t. Given t and a countable family, some B in H'_t hits it and some t' <= t forces B in H. So H cap H' is forced to be an omega-hitting subfamily of size aleph1.
* MA\* true in W: F\*(a) = {b : some t forces b in F(a)} has size at most aleph1, and d for F\* works for F, which has smaller values.
* Failures in W: a counterexample (aleph1 families; H; F) keeps its hypothesis as there are no new reals; a candidate of size at most aleph1 in W[P] is covered by an old one. For SH intersect the cover with H; enlarging a subfamily keeps it omega-hitting. QED
Al and Mp are then decided through SH, Hu => Al and MR, MG, MA\* => Mp; their failures persist, since countable spaces, sets of reals of W and countable sequences of open sets are old.

**The 30 plain rows.** l = plain; T/S = with a Souslin tree / Souslin's hypothesis.

| Construction in Lean | Rows (cell) | 2.14 (a) | 2.14 (b) | Use instead |
|---|---|---|---|---|
| Collapse over the final model (`realised_of_collapse`, `realised_withTree_of_power`, `realised_withoutTree_of_power`): 10 rows | filterMiller (4 lT); filterMiller_noTree (4 lS), mathias_noTree (2B lS), bigFamilies_cohen_noTree (3 lS), laver_noTree (6B lS), miller_noTree (10 lS), noPartition_uniformity_noTree (11 lS), partition_uniformity_noTree (11P lS), noPartition_noTree (12 lS), sacks_noTree (12P lS) | yes | **no** (Q is in W, not V) | (b') |
| Souslin tree S over the final model, S x T ccc (`realised_of_pair`, `SouslinPairIn.exists_extension`): 14 rows | all_large (1), mathias (2B), canjar (3), hechler (5), random_bounding (6), laver (6B), fsRandom (7), cohen (8), random_cohen (9), miller (10), noPartition_uniformity (11), random (11P), noPartition (12), sacks (12P); all lT | **no** (new omega1-sequence) | **no** | S-lemma |
| Coherent tree: a restricted Martin model, then the tree: 2 rows | all_large_noTree (1 lS), hechler_noTree (5 lS) | no | no | S-lemma from the restricted model |
| No last step: 4 rows | random_martin (6 lS), noSouslin_narrow (7 lS), noSouslin_cohen (8 lS), random_keeping (9 lS) | not needed | not needed | direct analysis |

With (b') and the S-lemma every plain-row value of section 6 that is transferred from a power row stands.

**Values obtained where section 6 has "?"** (cell 1). PROVED HERE, given the Lean facts named.
* `realised_all_large` (1 lT): the base, `exists_ctm_sigmaCentred_souslinPair`, is a finite-support sigma-centred iteration of length omega2 over GCH with t > aleph1 and c = aleph2. So MG holds there (t <= g) and MA\* holds by 2.9. By the S-lemma **MG = T, MA\* = T**.
* `realised_all_large_noTree` (1 lS): the base satisfies MA(aleph1) for posets whose product with S is ccc, and t > aleph1, so **MG = T**. Random forcing is sigma-linked, so its product with S is ccc; hence cov(N) > aleph1 in the base. S adds no reals and is ccc, so cov(N) > aleph1 and c = aleph2 remain, and 2.7 gives **MA\* = F**.
* `realised_all_large_power` (model 7b): MA\* = T is in the table but not in the yaml.
A solver run (with C2 added) confirms that these values agree with all rules.

## 5. 4.5 additions, and the model of 6.4

**4.5, cov(N) >= b and (c = d or non(N) <= d) => not Al: CORRECT.** Rechecked: fewer than b functions m_B are dominated by one m, and the exceptional null sets number fewer than b <= cov(N). A block with at least j indices k at which A_i meets I_k is missed with probability at
most (1 - 1/(j+1))^j <= e^(-1/2), independently for different j, so Borel-Cantelli gives infinitely many hits. mu_Q is atomless because infinitely many factors are non-trivial, so non(mu_Q) = non(N). |H'| <= d non(N) <= b, and no subfamily of size < b is hitting, so 4.4
applies. The case b < d is 4.3. *s >= b => not Al*, reread: CORRECT.

**6.4, aleph2 random reals over Model 11: CORRECT AFTER REPAIR**, conditional on one theorem not read.
* *Repair.* The first omega1 random reals are non-null: a null set is coded in the extension of Model 11 by a countable set of coordinates, and a random real whose coordinate is below omega1 and outside that set avoids it. So non(N) = aleph1, and s, cov(M) <= non(N) give s = cov(M) = aleph1.
* b = d = aleph2: random forcing is omega^omega-bounding, and by ccc aleph1 new functions are bounded by aleph1 old ones. cov(N) = aleph2: aleph1 null sets are coded by aleph1 coordinates. So non(M) = aleph2. The measure algebra has property K, so the Souslin tree survives. 2^aleph1 = c = aleph2. No uncountable Q-set and MG false by 2.4 (split the random coordinates into omega1 increasing parts).
* Al false: 4.5 with b = cov(N) = c. MR false: b > aleph1. MA\* false: 2.7. SH false: cov(N) > aleph1. Mp false: b = d <= r.
* Borel's conjecture in this model rests on Judah-Shelah-Woodin, PUBLISHED (not read). Without it the six values are proved, but not that the model lies in cell 6B. `checked: false` in the yaml is right.

## 6. 7.6 (a2): the set X of all T_H-generic branches

*Fault.* T'_k has successor sets E^k_n, "halves" of large norm. Then T'_k is itself a condition below which some later generic branch passes, so some members of X lie in F_k and f is not defined on them. X cap S is a G_delta of X; a
continuous dominating image of a G_delta subset does not refute the Menger property of X.

*Case A: the norm tends to infinity along each condition* (as in `IsCond.big`). **X is not Menger: CORRECT AFTER REPAIR.** PROVED HERE.
For k <= n choose in V nested sets E^0_n, E^1_n, ..., E^n_n in H(n), E^k_n inside E^(k+1)_n, with norm of E^k_n at least k and at most k + 1 (possible for large n if one point changes the norm by at most 1; below that take singletons, and drop
the finitely many levels where H(n) is too small). Let U^k_m = {y : y(n) is not in E^k_n for some n with k <= n <= m}. It is clopen and increases with m.
(i) For each k the sets U^k_m cover X: a condition has, from some level on, successor sets of norm above k + 1, so not inside E^k_n; choose such a successor. This is dense, so every generic branch leaves E^k.
(ii) No b chooses a cover. We need: for each b in the final model some g in X with g not in U^k_{b(k)} for every k. Let b be in V_beta, increasing, b(n) >= n. Put k(n) = min{k <= n : b(k) >= n}. As b(k) is finite for each k, k(n) tends to infinity. The tree with successor sets E^{k(n)}_n at level n
is a condition of V_beta, and by density of the stages (every condition with finite stem and this tail can be placed at some later stage) a later generic g is a branch of it. If k <= n <= b(k) then k(n) <= k, so g(n) is in E^{k(n)}_n, inside E^k_n. So g is not in U^k_{b(k)}.
As the U^k_m increase with m, a choice of finitely many members of each cover is given by such a b. So X is not Menger. QED
(The density in (ii) is over the whole iteration: given p in G forcing b to be in V_beta, put the tree at a stage beyond beta and the support of p.)

*Case B: a fixed threshold*, that is, every node of level n beyond the stem has norm at least phi(n), phi fixed in V (and the poset proper, MR or at least d > aleph1 as in D). **X is Menger**, so the claim is FALSE there. PROVED HERE.
Let covers of X be given by increasing clopen subsets U^k_m (m < omega) of prod H, all in some V_alpha, and let K^k_m be the complement of U^k_m. (Open covers reduce to this form.)
(i) Fix k and a stem s. For some m, no tree with stem s and all norms at least phi lies in K^k_m. Otherwise, by compactness (finitely many successor sets at each node, and a fixed threshold), some such tree lies in the intersection of all K^k_m.
It is a condition, so by density a later generic branch lies in that intersection and is in no U^k_m: contradiction. Let m_k(s) be the least such m. Non-existence is witnessed at a finite level, so it holds in later models too.
(ii) Let b in V_alpha satisfy b(k) >= m_k(s) for all s of length at most k. Let g be added at a stage from alpha on. For each condition with stem s and each k >= |s|, some node of the condition has all its branches in U^k_{b(k)}. So by density g is in U^k_{b(k)} for infinitely many k.
(iii) At most aleph1 members x of X lie in V_alpha. Put h_x(k) = the least m with x in U^k_m. As d > aleph1 some b' is not dominated by any h_x, so x is in U^k_{b'(k)} for some k. Then max(b, b') chooses finite subfamilies which together cover X. QED

So what 7.6 needs is a statement of which T_H is meant. For the creature posets of the library it is case A.

## 7. values-menger-alpha.yaml

*Consistency.* All levels (lean, ordinary, checked, paper) close without contradiction. For the variants this covers all codes at once.

*Entries not marked checked.*
| Entry | Verdict |
|---|---|
| SH, Hu => Al; MR, MG, MB => Mp | correct, LEAN |
| Mp in 13, 13a; Al and SH in 11, 11a; MR and MB in 13, 13a | correct, LEAN |
| Al, SH in `realised_laver`; MB in `realised_miller` | value correct, **label wrong**: Lean proves it before the Souslin tree is added. Paper, S-lemma |
| MR in `realised_filterMiller`, `realised_filterMiller_noTree` | value correct, **label wrong**: Lean proves it before the collapse. Paper, 2.14 (a) |
| MR in `realised_filterMiller_power`, `_noTree_power` | correct; sources `iter_reaping` and, for the second, `souslinFree_reaping` rather than `iter_generates` |
| Al, SH in `realised_laver_power`; MB in `realised_miller_power` | correct, LEAN for the iteration, which is the model of the row |
| hechler_random_fs, hechler_random_fs_power | six values correct; s = aleph1 rests on Judah-Shelah or Bartoszynski, not read by me; `checked: false` right |
| laver_plus_random | correct after the repair of section 5; `checked: false` right |

(Five wrong labels in all.)

*Missing C2.* `ContinuumEqAleph2In` occurs in the Lean proofs for the rows I read (all ten collapse rows; all_large, all_large_noTree, laver, miller, sacks), but the theorems `realised_*` do not state it and the yaml does not record it. If it is recorded for the 81 `realised_*` models that have no value now (leaving out
`realised_random_martin_power` and `realised_random_keeping_power`, where c > aleph2), the rules decide **35 values of Mp, 15 of Al and 1 of MA\***, all F, with no contradiction. I confirmed C2 only for the rows named; the others must be confirmed one by one, in particular `realised_martinAxiom` and the two `realised_largeTowerNumber_*`.

## 8. Plan for Lean

State of the library. While I worked, another session put these in `OpenProblems/Resolved/UniverseProperties/MoreRules.lean` (uncommitted; I did not build it): Al => ~Mp, Al with C2 => D, SH => D, C => MG, C2 with Mp => MR, from `Alpha.exists_two_not_one_of_boundingNumber_lt` (4.2, 4.3), `Alpha.exists_two_not_one_of_boundingNumber_le_splittingNumber`
(4.5, first bullet), `Alpha.SmallHitting.splittingNumber_eq`, `SelectionPrinciples.millerGrouping_of_lt_towerNumber`. Also in Lean: 2.1-2.3 (`millerReaping_iff`, `millerGrouping_iff_lt_groupwiseDensityNumber`, `groupwiseDensityNumber_le_dominatingNumber`), 3.1 (`ScaleSets.not_mengerProductive_of_dominatingNumber_le_reapingNumber`), 3.3, t = b => not Al.
`unproved --level paper` now lists only two rules of this parcel: **C2, Co => ~MB** and **MG, MR => C2**.

In order of rows gained for the work:

1. **C2 for the realised models.** Restate each `realised_*` with `ContinuumEqAleph2In` as an extra conclusion (or as a field of the profile). The proofs have it at hand. Up to 51 values (section 7).
2. **2.7 and 2.7c in one lemma.** `not_millerApproximation_of_eventuallyDifferent`: c = aleph2 and a finite-valued H such that every aleph1 members of prod H have an eventually different member.
   (a) Enumerate `ℕ → Set ℕ` and `ℕ → ℕ` by the ordinals below omega2, with initial segments of size at most aleph1. (b) F(a) = {max(d_delta, h)} with the finite modifications of h. (c) The two cases. Then cov(N) > aleph1 gives the hypothesis with H(n) = 2^(2n), from
   `nullCoveringNumber` (Axioms/CichonDiagram.lean) and the Borel-Cantelli pattern of Theorems/UniverseProperties/TwoColumnNull.lean. MA(aleph1) => cov(N) > aleph1 gives C2, Co => ~MB. I did not look for MA(aleph1) => cov(N) > aleph1 in the library. Gain: MA\* = F in the c = aleph2 rows of cells 6, 7 and 9 with cov(N) > aleph1, in 1 lS, and under MA(aleph1). The rows of cells 6B and 9 with Q-sets need the internal form (step 7).
3. **S-lemma, internal form**, over `b3SouslinTreePoset S hS hT`. Lemmas: no new reals and covering (`ccc_exists_ground_cover`, `souslinTree_sequence_mem`, `souslinTree_countable_mem`, all in SouslinExtension/Sequences.lean); then one theorem `souslinTree_X_iff` for X = `MillerReapingIn`, `MillerGroupingIn`, `MillerApproximationIn`, `SmallHittingIn`, following `souslinTree_splittingNumberEqAleph1In_iff`.
   Gain at once: `realised_laver` (Al, SH), `realised_miller` (MR, MG, MB, Mp), and MG in `realised_all_large`, `realised_all_large_noTree`. Later every result about a power T model gives its plain T row.
4. **Collapse.** MR and the failures need only `NoNewAleph1Sequences` (lemmas of PowerCollapse/Sequences.lean): MR in the two filterMiller plain rows. For truth of MG and SH export `exists_bound` as a closure statement and prove (b') for each principle separately, without the general scheme.
5. **2.4 (g = aleph1).** Same hypothesis as `not_isQSet_of_increasing_union` (Forcing/Universe/OpenCells.lean). Define G_xi, show groupwise density using the codes of initial segments, apply `millerGrouping_iff_lt_groupwiseDensityNumber`. Then the internal form for the random, Cohen, fsRandom and Hechler extensions. Gain: MG = F in 14 realised rows of cells 5-9.
6. **SH => cov(N) = aleph1, and the cov(N) branch of 4.5.** First 4.4 as a theorem of its own from `Alpha.exists_two_not_one_of_hitting`, then the family E with product measures. Gain: SH = F where cov(N) > aleph1 (cells 6, 7, 9, 11P), and Al = F in the four rows of cell 6.
7. **Reflection lemma** of section 3, for any `CSIterSpec` with `AllPic`. Generalise Miller/Reflect*.lean and LaverHitting/Reflect*.lean, which are two copies of one argument for fixed iterations; the ingredients are `csIter_hasAleph2CC`, `csIter_ch`, `CountablyBounded`, `exists_closure`, `exists_stage_of_subset`. Then:
   (a) MG at limit stages with Laver, Mathias, Miller and big-family iterands (`mem_evens_of_isLimitOrdinal`, `miller_records_grouping`): cells 1 pS, 2B, 3 S, 4, 6B, 10. (b) 2.7c and 2.13 for creature branches (`IsCond.exists_thin`, `BigAt.remove`, `Creature.remove`): MA\* and SH false in 6B Q and 9 Q, and SH false in cells 11 and 11P.
8. **Property (H) and tame posets** (2.12). Limit step `LaverHitting.extension_limit`, Laver step `laver_extension`; new are Hechler (rank argument), countable traces (`HasCountableTraces`), Sacks, Miller, and posets without new reals. With `one_of_two_of_smallHitting` this gives SH in cells 5, 6B S, 8, 10, 12P and **Al = T in all six rows of cell 5** and 6B S.
9. **MA\* true**: Cohen (2.8), sigma-centred iterations (2.9), Laver (2.10). About ten rows; each a separate argument.
10. **2.7b** (cells 6 pS and 9 pS only); 4.6 and 4.7 (exact form); 2.9b (one model, long).
11. **MR in Sacks rows**: needs preservation of P-points by Sacks forcing in the PPoint library.
12. **MG, MR => C2** last: needs r < d => r = u, g <= b^+ and u < g => d = c, none of which is in the library. No row depends on it.
13. 3.2, 3.5-3.9 and the variants of 6.2, 6.4, 6.6 decide no realised row and need models or theorems not in the library.

Steps 1-5 use only existing machinery. Steps 7 and 8 are the two large ones, and between them they carry most of the remaining values in sections 2 and 6.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
