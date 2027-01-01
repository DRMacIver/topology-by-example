# Property I, part 7: power rows with s < c

Labels as in the [README](README.md). Continues property-I-5.md section 1. Theorems A and B have had a second reader; section 7 has a shorter proof for the row of Theorem B, which is compiled in Lean. No second reader: section 5, attempts 1, 2 and 4 of section 4, the reading of `exists_ctm_souslin_predicts` in section 3, and section 8.
Only one rule is used for I: **SL => ~I** (LEAN). SL says that for some cardinal k with s <= k < c the countable subsets of k have a cofinal family of size k; "s < c and s < aleph_omega" implies it. In the models of this file k = aleph2.
Codes: BN = CH; X = 2^aleph1 > c; ~D, C, Hu, Me, R, M say that s, t, b, d, cov(M), non(M) > aleph1; ~E = uncountable Q-set; Z = Borel's conjecture; Co = MA(aleph1); ~O = Souslin tree; Pa = partition of [0,1] into aleph1 closed sets.

## 0. Errors and limits first

1. The iterations of property-I-5.md 1.1, also in the Lean form (length aleph_{omega+1}, then a collapse of c to aleph3), cannot give a power row: MA(aleph1) for sigma-centred posets gives t > aleph1, hence 2^aleph1 = c, and the collapse forces 2^aleph1 <= aleph3 = c.
2. The iteration behind `exists_ctm_souslin_predicts` does **not** work without CH in the ground (section 3).
3. The iterands of Theorem A have **no** small dense subsets (section 3), so Theorem A does not fit `fsIterPoset` or `lmaIterPoset`. Theorem B replaces them by other posets of size aleph1 and does fit `lmaIterPoset`.
4. I have **no** proof for the row without a Souslin tree (section 4).
5. The pattern reaches **no new row** of the table (section 5). Cell 1, power, with a tree already has ~I by `efimov-tower-power-tree` (paper, checked). What is new there is a model with SL, and a route that looks feasible in Lean.

## 1. Theorem A: large iterands, length omega2

**Theorem A (PROVED HERE).** There is a model with a Souslin tree and s = b = cov(M) = non(M) = aleph2 < c = aleph3 < 2^aleph1 = aleph4.

*Ground.* W = L[H], H generic for the countable partial functions from omega4 x omega1 to 2. This poset is countably closed and, by CH, has the aleph2-chain condition. So W has the cardinals and the omega-sequences of ordinals of L; CH holds; 2^aleph1 = aleph4; aleph3^aleph0 = aleph3; a Souslin tree T of L stays Souslin (LEAN: `countablyClosed_preserves_souslin_tree`).

*Forcing.* First add aleph3 Cohen reals with finite conditions, giving V_0. Then iterate with finite supports for omega2 steps. At step a let U_a be any nonprincipal ultrafilter of V_a, and use the product of
 - M(U_a): pairs (s,A), s a finite set, A in U_a; (t,B) <= (s,A) if t end-extends s, B is inside A and t minus s is inside A;
 - Hechler forcing: pairs (s,f), s a finite sequence, f in omega^omega; new values are >= f;
 - Cohen forcing.
Conditions of the first two with the same s have a common extension, so the product is sigma-centred. Let P be the whole forcing and V* the final model.

*Cardinals.* A sigma-centred poset has property K, and finite-support iterations keep property K. So P is ccc. By induction each iterand has size at most aleph3 = c, so P has a dense subset of size aleph3 and there are aleph3^aleph0 = aleph3 nice names of reals: c = aleph3. Also 2^aleph1 <= (aleph3^aleph1)^W = aleph4, and the aleph4 subsets of omega1 in W remain. So **c = aleph3 < 2^aleph1 = aleph4**.

*Lower bounds.* P is ccc and cf(omega2) > aleph1, so any aleph1 reals of V* are in some V_a, a < omega2.
 - s > aleph1: the generic set of M(U_a) is infinite and almost inside every member of U_a, so no set in V_a splits it.
 - b > aleph1: the Hechler real dominates V_a. So d, non(M) > aleph1.
 - cov(M) > aleph1: the Cohen real of step a is in no meagre set coded in V_a.

*Upper bound for s.* Let c_a be the Cohen real of step a. A meagre set has its code in some V_a with a < omega2 and does not contain c_a. So {c_a : a < omega2} is not meagre and non(M) <= aleph2.
s <= non(M) in ZFC: for infinite x the set of y with x cap y or x minus y finite is meagre, so a nonmeagre set of reals (its infinite members) splits every x. Hence **s = aleph2 < c = aleph3**, and SL holds. In the same way b <= non(M) <= aleph2. The Hechler reals of the steps a < omega2 dominate every real, so d <= aleph2 and cov(M) <= d gives cov(M) = aleph2.

*Tree.* A poset with property K keeps T ccc: given uncountably many pairs (p_i,t_i), pass to uncountably many i with the p_i pairwise compatible; two of the t_i are comparable. So P x T is ccc and T is ccc in V*. T is normal, so it stays Souslin. QED

**The 13 values.** ~BN, X, ~D, ~C, Hu, Me, R, M, E, ~Z, ~Co, ~O, ~Pa.

| Value | Reason |
|---|---|
| ~BN, X | c = aleph3 < 2^aleph1 |
| ~D, Hu, Me, R, M | s, b, d, cov(M), non(M) > aleph1 |
| ~C | t > aleph1 gives 2^aleph1 = c |
| E | an uncountable Q-set gives 2^aleph1 <= c |
| ~Z | cov(M) > aleph1 makes every set of aleph1 reals strong measure zero |
| ~Co | MA(aleph1) gives 2^aleph1 = c (or: T) |
| ~O | T |
| ~Pa | such a partition gives d = aleph1 |

SL holds, so ~I. Also ~C2 (c is not aleph2) and ~TC (t = aleph1 < c).

*Remark.* W = L also works if one starts with aleph_{omega1} Cohen reals: then c = aleph_{omega1} by GCH, and 2^aleph1 > c by Koenig, since cf(c) = omega1. The rest is unchanged.

## 2. Theorem B: iterands on omega1

**Theorem B (PROVED HERE, except (c), which is quoted from Lean).** Let lambda = aleph_{omega+1}. There is a finite-support iteration of length lambda of sigma-centred posets **on omega1**, over a model of CH, with s, b, cov(M) > aleph1, s <= aleph2, c = lambda < 2^aleph1, and a Souslin tree.
The 13 values, and SL, are those of Theorem A, for the same reasons.

*Ground.* W = L[H], H adding lambda^+ subsets of omega1 as before. In W: CH; the alephs of L; no new omega-sequences of ordinals, so lambda^aleph0 = lambda; 2^aleph1 >= lambda^+; a Souslin tree T.
**Covering:** there is E inside [lambda]^{<=aleph1}, |E| = lambda, cofinal under inclusion. Take E = ([lambda]^{<=aleph1})^L, of size lambda by GCH in L. By the aleph2-chain condition a set of aleph1 ordinals in W is inside such a set of L.
(GCH is false in W, and 2^aleph1 > lambda. So the names of posets on omega1 cannot all be listed; only E and the names of reals can.)

*Three iterands made from a sequence of reals.* Let (x_i : i < omega1) be subsets of omega in a model V'.
 - **Canonical splitting poset.** Define y_i by recursion: y_i = x_i if x_i meets every finite intersection of the earlier y_j in an infinite set, and y_i = omega minus x_i otherwise. *All finite intersections of the y_i are infinite:* in the second case some finite intersection B of earlier sets has B cap x_i finite; for every finite intersection B' of earlier sets B' cap B is infinite, so B' minus x_i is infinite. At limits nothing is to be shown.
   Conditions (s,a), s a finite set of numbers, a a finite subset of omega1; (t,b) <= (s,a) if t end-extends s, a is inside b, and t minus s is inside every y_i, i in a. The generic set m is infinite and almost inside every y_i. So no x_i splits m.
 - **Small Hechler poset.** Let g_i in omega^omega be the function coded by x_i. Conditions (s,a), s a finite sequence; new values t(n) are >= g_i(n) for i in a. The generic function dominates every g_i.
 - **Cohen forcing.**
In the first two, (s,a) and (s,a') have the common extension (s, a cup a'). So they are sigma-centred, and they have aleph1 conditions. A coding of the pairs by omega1 in L turns each into a preorder on omega1 which is **defined uniformly** from (x_i). No choice of an ultrafilter is needed.

*Iteration.* Let D be the set of finite partial functions from lambda to omega1; the conditions with values in omega1 (and not names) are dense at each stage and belong to D, whatever the iterands are. Let (r_z : z < lambda) list all functions from omega to the countable subsets of D; there are lambda^aleph0 = lambda of them. The value of r_z in a generic extension is the set of n such that r_z(n) meets the generic filter, and r_z is a P_a-name if all conditions in it have domain inside a.
So the list does not depend on the iteration, and by the ccc every real of the final model is the value of some r_z. Let a -> (k_a, e_a) from lambda to {0,1,2} x E take each value cofinally often, with e_a given together with an enumeration of length omega1.
At step a let x_i be the value of r_z, z the i-th member of e_a, if r_z is a P_a-name, and x_i = omega otherwise. Use the poset of kind k_a for this sequence.

*(a) Cardinals.* All iterands are sigma-centred, so P_lambda has property K, and T stays Souslin as in Theorem A. P_lambda has a dense subset of size lambda, so c <= lambda^aleph0 = lambda, and there are lambda Cohen reals. So c = lambda < lambda^+ <= 2^aleph1.

*(b) s, b, cov(M) > aleph1.* Let Y be a set of aleph1 reals of V*. Choose names r_z, z in A, |A| <= aleph1, for its members; by the ccc A can be taken in W. Take e in E containing A. Each name uses countably many conditions with finite supports, so the r_z, z in A, are P_b-names for one b < lambda, as cf(lambda) > aleph1.
For each kind k there is a > b with (k_a, e_a) = (k, e). Then every member of Y is some x_i at step a. Kind 0 gives an infinite set which no member of Y splits, kind 1 a function dominating those coded in Y, kind 2 a real in none of the meagre sets coded in Y.

*(c) s <= aleph2.* LEAN, read and not compiled: `LargeMASplitting.narrow` holds for **every** book of `lmaIterPoset`; the active iterands need only be ccc. Consequence: if S is the set of steps using one fixed name of Cohen forcing, then for each infinite x in V* all but aleph1 of the Cohen reals with index in S split x. So any aleph2 of them form a splitting family.
*A proof on paper.* Close the countable support of a name for x under "all coordinates used by the names of the iterands at its members". Each iterand has a name with aleph1 conditions, so the closure Z has size at most aleph1, and P_Z is a complete suborder. For a Cohen step u outside Z the set Z u {u} is closed too, and its poset is P_Z x C. So the Cohen real of step u is Cohen over a model containing x, and splits x.
In `splittingNumberLeAleph2In` the hypothesis `hH` (the book hits every name cofinally often) is used only once, to see that S has size lambda. Here that holds by the choice of k_a. QED

*Why t = aleph1 survives.* For given sets with infinite finite intersections one would like a pseudo-intersection. The list E only gives a larger family, in which finite intersections may be finite, and the recursion may then choose complements of the given sets.
If all given families could be treated, t > aleph1 and 2^aleph1 = c would follow. The same observation shows that `DiagonalIn`, used in `TowerRow.lean`, **fails** in this model: it implies t > aleph1. So the tree is preserved here. (One more Cohen real, as in `TowerRow.lean`, also works: see section 7.)

## 3. How the iterands fit the library

**Does the iteration behind `exists_ctm_souslin_predicts` work without CH? No.** Read in `Forcing/RandomExtension/Borel.lean` and `Forcing/Examples/StemForcing/Model.lean`. CH of the ground (`hCH1`) is used twice.
 1. `exists_stemForcing_book` needs it through `exists_isStemPreorder_of_ch`: CH holds at every stage below omega2, so there are an ultrafilter enumerated by omega1 and all functions enumerated by omega1 (`IndependentSplitting.exists_isUltrafilterIn_subset` for the ultrafilter). The conditions, with **all** of U and omega^omega, are then coded by omega1.
 2. `ch_ccc_powerset_omega_bound` with `hasInjectionIn_funsIn_omega_aleph2_of_ch` gives c <= aleph2.
The second use is only a count. The first is essential: `fsIterPoset` takes names of preorders on omega1 (`fsNicePreorders`). Nothing else in the proof uses CH: 2^aleph1 > c comes from aleph3 subsets of omega1 in the ground, and the tree from sigma-centredness.

**No dense subset helps in Theorem A.** If D is dense in Hechler forcing, the functions f with (s,f) in D for some s are a dominating family. So |D| >= d, and d = aleph3 in V_0, because of the aleph3 Cohen reals. If D is dense in M(U), the sets A with (s,A) in D generate U together with the cofinite sets, so |D| >= the character of U, which is at least cov(M) = aleph3 in V_0. So already the first step does not fit on omega1 (or on omega2).
This bookkeeping also fails for length omega2 with iterands on omega1: families of aleph1 reals taken from aleph3 reals need at least aleph3 tasks. (This does not show that no such iteration exists.)

| Iterand | `fsIterPoset` (length omega2, on omega1) | `lmaIterPoset` (length aleph_{omega+1}, on omega1) |
|---|---|---|
| Cohen | fits | fits (`FSFrame.cccPreorders_exists_cohenName`) |
| Hechler, all functions | only under CH at each stage | no |
| M(U), U an ultrafilter | only under CH at each stage | no |
| Hechler for aleph1 functions | fits, but too few steps if c > aleph2 | fits (kind 1) |
| canonical splitting poset | the same | fits (kind 0) |

**Larger index sets.** I found no finite-support iteration in the library whose iterands may be larger than omega1. `CSIterSpec` allows an arbitrary pool of names at each stage, but `csIterPoset` has countable supports, and so c <= aleph2 in the end. Theorem A would need a finite-support version of `csIterPoset`; I estimate this as much more work than Theorem B.

## 4. Cell 1, power, without a Souslin tree: not obtained

Wanted: s, b, cov(M) > aleph1, Souslin's hypothesis, s < c < 2^aleph1. Four attempts, with the point where each fails.
 1. *Kill the trees in the iteration of Theorem A or B.* Every Cohen real adds a Souslin tree (LEAN: `CohenTree.existsBinarySouslinTreeIn_extend`), so trees must be killed cofinally often. The final model has 2^aleph1 > c subsets of omega1, and the steps can treat only c tasks. A covering family like E does not help: a tree is one subset of omega1 and not a set of aleph1 independent tasks.
 2. *Kill all trees of V_a in one step.* The finite-support product of the posets specialising all Aronszajn trees of V_a is ccc (finite unions of Aronszajn trees are Aronszajn). But it has 2^aleph1 nontrivial factors, so it adds 2^aleph1 Cohen reals and makes c >= 2^aleph1.
 3. *Raise 2^aleph1 afterwards.* Let P in L be ccc and give a model with the right values and 2^aleph1 = c, and force over it with the countable partial functions of L. Sketch: that forcing adds a tree T by countable approximations, and approximations followed by T have a countably closed dense subset. A countably closed poset keeps P ccc, so P x T is ccc after the approximations and T is Souslin in the end.
 4. *The method of cells 6 and 9 (LEAN):* a model of MA(aleph1), then a measure algebra adding lambda reals, lambda of cofinality omega1. No Souslin tree appears and 2^aleph1 > c. But aleph1 random reals form a splitting family, so s = aleph1.
The poset R of the library kills all trees without new reals, but it is used with countable supports, and so c = aleph2.
What is missing: a way to have cov(M) > aleph1 and c >= aleph3 without trees that cannot be listed. I have not searched the literature for this, so I do not call it open.

## 5. Which other rows the pattern reaches

**Cells 5 and 7** have s = aleph1 and not CH, so SL holds in ZFC and I is already false in all their rows (LEAN rule). Nothing is needed.
At the level `paper`, I is open in 33 of the 101 rows; 9 of them have a model of ~I and 24 have no model with a value. The 24, all with s > aleph1:

| Rows without a value | Number | Does the pattern reach them? |
|---|--:|---|
| Cell 1, power S and Q S | 2 | no: section 4; Q-set below |
| Cell 3, power S, plain S, Q T, Q S | 4 | no; power T and plain T have the matrix of property-I-5.md 1.2 |
| Cell 2, power and plain and Q, T and S | 6 | no: cov(M) = aleph1 |
| Cell 2B, the same | 6 | no: cov(M) = aleph1 |
| Cell 4, the same | 6 | no: cov(M) = aleph1 |

 - **cov(M) = aleph1 (18 rows).** A finite-support iteration of nontrivial posets whose length has uncountable cofinality k has non(M) <= k <= cov(M), by the Cohen reals at limits, if it is ccc. So cov(M) = aleph1 gives k = aleph1 and s <= non(M) = aleph1. Countable supports give c <= aleph2, and then s > aleph1 means s = c. So neither standard method can give SL in these rows; one needs another kind of forcing. (This says nothing about ~I by other rules.)
 - **Cell 3 (b = aleph1).** Theorem B fails because kind 1 is not allowed, and because I do not know that kind 0 keeps an unbounded family of size aleph1. The matrix replaces this for the rows with a tree.
 - **Q-sets (cells 1 and 3).** Here 2^aleph1 = c, so all subsets of the future Q-set can be listed over GCH, with `lma_exists_bookkeeping_of_gch`. Missing is a poset of size aleph1 which decides aleph1 given sets and keeps a tower (cell 1) or an unbounded family (cell 3) of length omega1. The library builds the ultrafilter for this under CH, against all functions h; for c > aleph1 there are too many h for omega1 steps.
   *This is the most useful next question:* one such lemma for towers would give cell 1, Q S with SL, and one for unbounded families would give cell 3, plain S and both Q rows.

## 6. Order of lemmas for Theorem B in Lean

Not needed for the row, which is compiled by the route of section 7. Steps 12 and 13 would need more than a weaker hypothesis: `exists_cohen` and `FSFrame.cccPreorders_exists_cohenName` take the book as an argument and give the Cohen name only behind an existential quantifier, so the name has to be defined before the book.

Write W for the ground, L for lambda = `lmaLambda W`. Names marked (exists) were read; the others are to be written. Many lemmas of `MartinAxiom/LargeContinuum.lean` are private and need `import all`, as in `LargeMASplitting`.

1. **Ground.** `addOmega1Poset` with kappa = (aleph_{omega+1})^+ over `exists_ctm_constructible`: CH, Souslin tree, alephs up to aleph_omega (exists: `addOmega1Poset_isCountablyClosed`, `_aleph2_cc_of_ch`, `_adds_kappa_subsets`, `aleph2CC_and_countablyClosed_preserves_alephOmega`). New: aleph_{omega+1} and its successor are preserved, so 2^aleph1 does not inject into L.
2. **Counting in W.** `cntSubsetsIn (fsDomain W L)` injects into L. The library has it under GCH (`lma_hasInjectionIn_cntSubsets_of_gch`); transfer it from the constructible model, since no countable sets are added.
3. **Covering in W.** A family E of size L, cofinal among subsets of L of size aleph1 (from `lma_hasInjectionIn_funsIn_aleph1_of_gch` in the constructible model and the aleph2-chain condition).
4. **Dynamic book of length L.** Port `exists_dynamic_fsBook` from omega2 to L.
5. **The posets.** In any transitive model, from a sequence of aleph1 reals: the recursion for y_i, both preorders on omega1 with top the empty set, sigma-centred, and what a filter meeting the obvious dense sets gives. This is independent of the iteration and can be done first.
6. **Uniform names.** For the sequence of names given by e_a, one member of `lmaNicePreorders W` which evaluates to the poset of step 5 in every generic extension by P_a. By the definability of forcing and nice names; no maximal principle is needed, because the poset is defined and not chosen. The name for Cohen forcing is `FSFrame.cccPreorders_exists_cohenName` (exists).
7. **The book.** From 3, 4, 6: every active name is one of the three kinds, each pair (k,e) occurs cofinally often, and every step is `LMAStageGood`.
8. **ccc** (exists: `lmaIter_hasCCC`).
9. **The tree survives.** `FSFrame.prod_ccc` with `FSFrame.stageCCC_of_sigmaCentred` (exist, for any length), then `prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree` (exists, for any poset).
10. **Capture.** A family of aleph1 reals of the final model consists of values at one step a, of any wanted kind (`ccc_exists_ground_cover` (exists), step 3, and the support of a nice name has size at most aleph1, as in `fsNicePreorder_support_bound` for length omega2).
11. **s, b, cov(M) > aleph1** from 5, 10 and `FSFrame.stage_filter` (exists).
12. **s <= aleph2.** Restate `splittingNumberLeAleph2In` with the hypothesis that the one Cohen name, defined independently of the book, occurs cofinally often.
13. **c >= aleph_omega and c > aleph2.** The same weakening of the hypothesis in `lmaIter_adds_lambda_reals`.
14. **c <= L < 2^aleph1.** `ch_ccc_powerset_omega_bound` (exists; despite its name it takes the count as a hypothesis) with step 2, then step 1.
15. **Joint theorem.** `realised_of_power` with `withTree true false true true true true false false` (as in `realised_all_large_power`) gives the profile; `SplittingNumberLeAleph2In.splittingNumberSmallIn` (exists) gives SL. State both for the same model.

The main costs are steps 4, 6 and 9. Steps 5, 12 and 13 are independent of these.

## 7. A shorter route to the row of Theorem B

**Theorem.** N, defined below, has the 13 values of cell 1, power, with a Souslin tree, and SL. (This replaces Theorem B for that row. The proof has had a second reader and is compiled in Lean.) Notation: L is the constructible model (GCH); P in L is the ccc iteration of `TowerRow.lean`, L[G] satisfies MA(aleph1), s <= aleph2 and c >= aleph_omega; Q in L is the set of countable partial functions from kappa x omega1 to 2, where kappa is the successor in L of a cardinal which is at least |P(omega x P)|; C is Cohen forcing; H x G x r is generic for Q x P x C over L, W = L[H], K = L[G][r], N = W[G][r].

1. **P is ccc in W.** Suppose q forces that t is an injection of omega1 onto an antichain of P. Build in L a decreasing sequence q_i (i < omega1) below q and a_i in P such that q_i forces t(i) = a_i. At a limit i the sequence built so far is countable and lies in L, so it has a lower bound. For i < j the condition q_j forces a_i and a_j to be distinct and incompatible; both statements are absolute. So {a_i} is an uncountable antichain of P in L, a contradiction. (Q must be closed in L and P must lie in L; nothing is said about posets of W.)
2. **Generic filters.** A dense subset of P in L is one in W, so a G generic over W is generic over L, and L[G] is the TowerRow model for that G. Every theorem used about L[G] holds for all generic G. P is not claimed to be an MA iteration in W, and MA(aleph1) fails in N.
3. **Reals.** P x C is ccc in W, so a real of N has a name consisting of countably many pairs (n, condition). This is a countable subset of a member of L, so it lies in L, and the real is in K. The same holds for omega-sequences of members of K. Hence c is the same cardinal in K and N: at most |P(omega x P x C)| of L, so below kappa. By CH, Q has the aleph2-chain condition, so alephs are kept and kappa stays a cardinal; H gives kappa subsets of omega1. So **2^aleph1 >= kappa > c**.
4. **Covering.** Let F in N be a subset of Z in K with |F| <= aleph1. Replace Z by an ordinal by a bijection in K. As P x C is ccc in W, F is inside a set of W of size aleph1; by the aleph2-chain condition of Q that set is inside a set of L of size aleph1. So F is inside some B in K, B inside Z, |B| <= aleph1.
5. **The characteristics.** If F in N has size aleph1 and is a splitting family, an unbounded family or a family of closed nowhere dense sets covering the reals, then so is a B as in 4 (take for Z the set of all infinite sets, functions or nowhere dense trees of K; these are those of N by 3). So s, b, cov(M) > aleph1 pass from K to N. A splitting family of size aleph2 in K splits every real of N, so s <= aleph2, and aleph2 < c gives SL.
6. **Q-sets.** Every subset of an uncountable Q-set A is the trace of an F_sigma set, so 2^aleph1 <= 2^|A| <= c. This fails in N, so there is **no uncountable Q-set**, and t = aleph1.
7. **The tree.** r is Cohen over W[G], which gives a Souslin tree in N.

What does not pass: t > aleph1 and MA(aleph1). A set B as in 4 need not have the finite intersection property, or be a family of dense sets of one ccc poset of N. This is as it must be, since both give 2^aleph1 = c.

*Correction to section 2.* The remark there that the tree cannot be obtained by the method of `TowerRow.lean` does not follow and is withdrawn: 7 does it.

**LEAN.** All of this is compiled in `lean/TopologyByExample/Forcing/RestrictedMartin/`: `ClosedChain` (1), `Covers` (3, 4), `CoverValues` (5), `PowerExtension` (2^aleph1 > c, for any ccc poset over any model of CH), `TowerPowerRow` (`exists_holds_all_large_power_splittingNumberSmall`: the row and SL in one model).

## 8. Which other power rows the trick gives

*General statement (LEAN: `exists_powerExtension`, `CoverValues`).* Let K be an extension of a model of CH by a ccc poset. There is N containing K, with 2^aleph1 > c, with the reals of K, and in which each of CH, s, b, d, cov(M), non(M) = aleph1 holds exactly if it holds in K. From K to N also pass: t = aleph1, ~Z, Pa, s <= aleph2, SL when c >= aleph_omega. If ~Pa holds in K because d > aleph1, it holds in N.
So a plain row whose model is a ccc extension of a model of CH gives the power row of the same cell; Q-set rows give it too, but lose the Q-set.

*Trees (paper).* A Souslin tree T of K stays Souslin in N: the two-step poset P * T is ccc over the model of CH, so it is ccc after adding the subsets of omega1, by 7.1. So no Cohen real is needed where cov(M) = aleph1 is wanted.

All 13-value power rows with a tree already have a model, except cell 2 (b > aleph1, cov(M) = aleph1, ~Z), where no plain model is known either. For the further values I compared the tables (level `paper`). A value counts below only if it is missing in the power row with a tree and known in a plain model of the same cell.

**Would be new (paper sketches, no second reader).**

| Value | Power rows with a tree | Plain model to use | Why it passes |
|---|---|---|---|
| SL and ~C2 | cell 1 | `TowerRow.lean` | done, LEAN |
| ~C2 | cells 6, 9, 11 | `random-large-6/9/11-plain-T` (aleph3 random reals) | an injection of aleph3 into the reals; alephs are kept |
| ~C2 | cell 8 | Model 3 | the same |
| TT, so also TF | cells 5, 6, 7, 8, 9, 10, 11P, 12P | the `...-over-sigma-centred...-plain-T` models; Model 9d for cell 6 | height omega2, and the clauses speak only of the given sets; more than c branches because cardinals are kept |
| MF | cell 3 | `tr-cell3-plain-tree` | see below |

*MF.* Let E in K be the injection and H in N an uncountable monotone part of E. A countable dense subset D of H lies in K, and so does the closure of D intersected with E. That set is monotone too (E is injective, and the first difference of two points is decided by approximations) and contains H, so E is not a witness in K.

*To check first in each case:* that the plain model can be built by a ccc poset over a model of CH. `property-V.md` builds the random-real models over L; the proof of `exists_ctm_sigmaCentred_souslinPair` does use a finite-support ccc iteration over a model of GCH, but the later steps of each TT model must be ccc too, and for MF the ground of Theorem A' of axioms-check-4.md. I did not check these constructions line by line.

**The fourteen properties.** No missing value is filled. T and J hold and V fails in every power row by the rules. ~Tr and ~Mp pass from K to N (an automorphism of P(omega)/fin, or two Menger sets of reals, remain what they were, since countable sequences of reals are the same), but they are already known in the rows where a plain model has them. The missing values (A, B, I, Mp, Al, Tr, and some negations) are universal statements about all compacta, sets of reals or automorphisms of N. These may have size c, so they are not covered by objects of K, and the trick says nothing about them.

**What it cannot give.** Rows with a Q-set, t > aleph1 or MA(aleph1) (false when 2^aleph1 > c); rows without a tree; models which need countable supports (Sacks, Miller, Laver, Mathias), whose posets are not ccc; SL in cells 2, 2B and 4, because no plain model with SL is known there; LB in cell 9 (the plain model `exists_splitting_tree_localization` does not seem to be a ccc extension; not checked).

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
