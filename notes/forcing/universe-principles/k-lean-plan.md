# K in Lean: plan

K: every hereditarily separable (HS) compact Hausdorff space is perfectly normal. Lean has K so far only from MA(aleph1). Sources: `perfect-normality-4.md` 7 (cells 1, 5), `weak-diamond-more.md` 2.2, 2.3 (2B, 6B, Q S) and 6 (2B, 6B, power S and plain S). All rows here have no Souslin tree. Line numbers are estimates.

## 1. The principle

Points of a space with a base (U_i), i<omega1, are coded by the sets {i : z in U_i}, so a space of weight aleph1 is a family Z of subsets of omega1. A *regular family* satisfies the axioms of a base and of regularity. *Left-separated*: a sequence x_a (a<omega1) in Z with an index i_a in x_a which is in no x_b, b<a. The principle P is the conjunction of

* **(A) `CompactFamiliesPointed`.** A nonempty compact regular family has a left-separated sequence, or a point z with a countable c, contained in z, such that z is the only point which contains c. (Compact HS spaces of weight aleph1 have a point of countable character.)
* **(B') `UncoveredFamiliesSeparated`** (replaces the former (B), after `axioms-check-21.md`, 1.4). Let X be a compact regular family in which each sequence has a convergent subsequence, and J a set of indices such that no countable part of J covers all points of X covered by J. Then X has a left-separated sequence.

**P => K** (ZFC, no assumption on b):
1. If K fails, there is a compact HS space Y with a base indexed by omega1, points x_a, continuous g_a >= 0 with g_a(x_a)=1 and g_a(x_b)=0 for b>a. L = union of the sets {g_a>0}.
2. (A) for closed subsets of Y shows that Y is sequentially compact.
3. (B') applies to Y and J = {i : U_i is contained in some {g_a>0}}. So Y is not HS.

**Why not the plain dichotomies of the paper.** Part 4, 7.3 first uses the P-ideal dichotomy, then the poset of 7.4 on a countably compact Z. A separate clause "P-ideal dichotomy for aleph1 countable sets" is not suitable for the last model: the alternative "no infinite countable subset of B is in the ideal" speaks of all later reals, and I know no proof that it persists. In (B') the hypothesis is on the compact X, it reflects to a stage, and both steps are done at the stage. The conclusion is absolute upwards.

**Form.** (A), (B) quantify over sets of subsets of omega1 (as `PointFamiliesFree` does over sets of reals), so they are not statements over H(aleph2). K itself reduces to H(aleph2): Y is the closure of a countable set in [0,1]^{omega1}, and both kinds of separated sequences are in H(aleph2). This is what passes through the collapse to the plain rows.

## 2. (A) and (B) in the models (paper, not in Lean)
**Read with the corrections of `axioms-check-21.md`, part 1** (J' in place of J; an elementary chain in place of "Z in V[G_a]"; not (B) but K in the plain rows; P(I) before P(Z)).


(B) holds after a CS iteration over CH of proper posets with the isomorphism condition, if b>aleph1 at the end and at stationarily many stages of cofinality omega1 P(I) and a poset killing relevant spaces are used before reals are added:
* Reflect Z to Z_a = Z in V[G_a]; the hypotheses reflect; b>aleph1 gives domination of aleph1 functions of V[G_a] (used for the P-ideal and (r4)).
* Choose x_a in Z outside all U_i, i in J, i<a, and i_a in x_a, i_a in J. P(I) gives an uncountable B. Either each U_{i_a} contains finitely many x_b, b in B, so they form a discrete set; or every infinite subset of B meets some {b : i_a in x_b} in an infinite set.
* In the second case let Z_B be the set of limits in Z_a of sequences from B. By domination Z_B is sequentially compact, and it inherits (r3). It is not compact by the choice of x_a. So it is relevant for part 4, 7.4.
(A):
| rows | reason |
|---|---|
| 1, 5: p S, pl S, Q S | cov(M)>aleph1 and a countable pi-base (Shapirovskii) |
| 2B, 6B p S | c<2^aleph1, Cech-Pospisil, and the poset of 6.3 for U-compact spaces |
| 2B, 6B Q S | CH at the stage, Cech-Pospisil, and the poset of 2.2 with guessing (2.3), or 6.3 |
| 2B, 6B pl S | K itself, not (A), passes from the power row through the collapse |

## 3. Which poset (superseded by section 7)

* **6.3 serves all 12 rows if its class is enlarged** (expected, my argument, no second reader). Let "relevant" mean U-compact *or* sequentially compact. A finite product of such spaces is countably compact: pass to a subsequence on which the sequentially compact coordinates converge, then take a cluster point of the others. Section 6 uses U only for this. Then the second poset P(Z') of 6.4 is not needed. **It must not be started before weak-diamond-more.md 6 is confirmed.**
* **7.4 (checked twice) serves (B) in all 12 rows**, and with cov(M)>aleph1 it gives the 6 rows of cells 1 and 5 completely. It needs neither pi-character nor U. In 2B, 6B it needs a second poset for (A).
* So: 7.4 first. 6.3 costs in addition Shapirovskii's theorem and countable tightness of finite products, in ZFC.

## 4. What exists
* Principle, rule, sentence, reflection for a related statement: `Wip/CompactRows` (N). Its planned group B poset is close to 7.4: maximal filter, promises, ban, safe families. **The two posets should share the parts B2-B4 of `n-rows-lean-plan.md`.**
* Code of ultrafilters along CS iterations: `Forcing/FilterMiller`; Dow-Eisworth type promises: `Wip/FarRelationRows` (`Promise`, `Ultra`, `Proper`), read by name only.
* Iterations and collapse: `ProperIteration.Alternate`, `JointProfiles.SouslinFree`, `PowerCollapse`. Codes for the universe: `Forcing/InternalForms/Codes`.
* Not found: P-ideal dichotomy posets (searched by name only); Shapirovskii's theorem was not looked for in detail.

## 5. Parts and sizes
| | content | lines | state |
|---|---|---|---|
| K1-K3 | principle with (B'), P => K; `...In`, sentence; rule | 764 | **done** |
| Z1 | spaces, promises, the poset | 395 | **done** (`Spaces`, `Poset`) |
| Z2 | one-step lemma, also in a submodel; adding points | 507 | **done** (`Dense`, `Points`) |
| Z3 | conditions on the single spaces imply `Tame` | 695 | **done except `local_pibase`** (`Relevant`); that field: 600-900 (estimate) |
| Z4 | zones; shrinking for one promise and for one index | 1285 | **done** (`Tame`, `Shrink`, `Zones`, `Keep`) |
| Z5 | fusion with h: totally proper, `IsPicIn` | 1158 | **done for `Tame` families** (`Heights`, `Transfer`, `Chain`, `Step`, `Proper`) |
| Z6 | closed sequences, maximal safe family, generic object | 1416 | **done** (CountableTightness4 `Raw`, `Sequence`, `Maximal`, `Extension`, `Generic`, `Outside`; `local_pibase` in CountableTightness5) |
| Z7 | the ultrafilters and the poset as an iterand | 712 + open | **parts done** (`SmallCount`, `LargeCopy`, `PosetCount`, `RelevantForm`); iterand open, see 6a |
| K5 | P(I) of ENS | 1500-2000 | |
| K7 | reflection; K through the collapse; Cech-Pospisil | 700-1000 | |
| K8 | the 12 rows | 500-800 | |

## 6. State (05:40 UTC, 23 December 2026)
* `Wip/CountableTightness` (`Principle`, `Internal`, `Rule`), `CountableTightness2` (`Spaces`, `Poset`, `Dense`, `Points`), `CountableTightness3` (`Tame`, `Shrink`, `Zones`, `Keep`, `Heights`, `Transfer`, `Chain`, `Step`, `Proper`, `Relevant`). All built with `--wfail`; axioms propext, Classical.choice, Quot.sound. Not linted.
* `Tame.totallyProper`, `Tame.isPicIn`: hypotheses are the fields of `Tame`. `Relevant.tame`: `Tame` follows from conditions on the single spaces, `local_pibase` and `safe`.
* **Not in Lean:** that any family satisfies `Relevant`; `local_pibase`; a maximal safe family; any model.
* The state of the fusion is a condition and a set T of allowed points (a *zone*). T is given by a finite v and triples (k, box, number); later points at indices in v are in one of the boxes and in the closed set with that number. Limit numbers `ζ k` are chosen once and are closed under all relations of the submodel (`Sweeps`).

**`local_pibase` (closed L in a finite product has a countable local pi-base at t).** Proof sketch, not checked by a second reader; the published theorems are Malykhin's and Shapirovskii's. Points of Z are ordinals, so the compact HS closures X_i of (B') must be coded in V first; work with the closure of L in the product of the X_i, where L is dense.
1. *No local pi-base => free sequence.* For a < omega1 choose open O_a, V_a around t, cl V_a in O_a, such that none of the countably many nonempty open sets "finite intersection of V_b, minus finitely many cl O_c" (b, c < a) is contained in cl O_a. By compactness choose y_a in cl V_b for all b < a and outside O_b for all b >= a. Then {y_b : b > a} is in cl V_a, {y_b : b <= a} is outside O_a, so (y_a) is a free sequence.
2. *No free sequence in a product of two compact spaces X, Z of countable tightness.* Let (y_a) be one, f in the closure of every tail, H the union of the closures of the initial segments; f is not in H. H meets the fibre of f in a closed set (tightness of the fibre), so there is open W around f with cl W disjoint from it. Let H' be the same union for the y_a in W. The projection of H' to Z is closed (tightness of Z, compactness), so it contains the projection of f; so H' in cl W meets the fibre of f, a contradiction. Induction on the number of factors.

## 6a. State at the wrap-up (supersedes 6 for Z6 and Z7)
* `Raw.exists_poset`: under CH a family with `Raw` and `LocalPibase` has a poset, totally proper and `IsPicIn`, which separates every space of the family. `raw_relevantCodes`, `localPibase_relevantCodes` (CountableTightness5/Codes) give these hypotheses for all relevant codes of an ultrafilter.
* The power rows need no bound on 2^aleph1: use `Choice M (pairs (Small M))`. `hasInjectionIn_small_extend`, `Spaces.hasInjectionIn_code` and `exists_copy_of_injection` give a copy on these pairs over a poset with the aleph2-cc, small conditions and the same omega1.
* Next: (1) `form` := field, `PicF`, `TotF`, C = set of all i with `RelCodeOn`, and `ForcedF` of `AllSepOn` for (omega1, C), as in `FreeForm`; (2) the `Choice` with an ultrafilter name as `aux`, `Supplies` by `supplies_of_form`, separation as in `free_of_poset`; (3) the ultrafilter names. Idea for (3), unchecked: order the names by (stage, ground well-order) and take the greedy ultrafilter; its traces on the stages are then coherent.
* Not in Lean: the iterand, coherent ultrafilters, reflection, P(I), any row.

## 7. Decision: one poset for all 12 rows (23 December, after `perfect-normality-check-16.md`)
**The poset of 6.3 with the enlarged class, first and only.** Section 3 above is superseded; 7.4 is not formalised.
| | 7.4 first | 6.3 enlarged |
|---|---|---|
| poset, properness | 1500-2500, then 2500-3500 for a second one | 2500-3500 |
| (A) | cov(M), Shapirovskii 500-800 (cells 1, 5) and 6.3 (2B, 6B) | from the same poset and Cech-Pospisil at the stage |
| ZFC facts | countable pi-base | tightness of finite products, countable pi-character: 400-600 |
| P(I), reflection | the same | the same, and the names of the ultrafilters: 200-400 |
| sum without P(I), reflection | 4500-6800 | 3100-4500 |

Estimates only. 6.3 needs no Cohen reals (cov(M)) and no sequences y_z with (r3).

**A point which section 3 above did not say.** Property (q3) is proved in 6.4 for E_a, *not* for the space Z_B of the reduction of (B): closures in Z_B are smaller than closures in E, so "the intersection of the closures is contained in O" does not reflect. Use instead (my argument, no second reader)
* **(q3')** *for countable sets D_{k,i}, decreasing in i, there is r such that for each basic O and almost all k: if D_{k,i} is contained in O for some i, then D_{k,r(k)} is contained in O.*
It speaks of points and O only, so for both kinds of spaces the functions "least i with D_{k,i} contained in O" are in W, b > aleph1 gives r there, and elementarity gives r at the stage. (`axioms-check-21.md`, 1.4, notes that some closure is contained in O by countable compactness, but does not speak of the reflection of r for Z_B. So (q3') should be read once more.) It suffices in 6.3, steps 3 and 4: choose basic O' with x in O' and cl O' contained in O; the intersection of the closures is in O', so by countable compactness some closure is in O', so D_{k,r(k)} is in O', and its closure is in O.
The other uses of 𝒰 in 6.3 are: every sequence in a finite product has a cluster point. For a product of sequentially compact and U-compact spaces take first a subsequence which converges in the coordinates of the first kind, then the U-limit *along the enumeration of the subsequence*.

**Form for Lean** (`Wip/CountableTightness2`). Everything in a transitive model V.
* Data: X the set of indices, points are the countable ordinals, U and A sets of triples (i,g,x): x is in the basic set with number g, x is in A^i_g. So h fixes points and numbers; X, U, A are stored in each condition.
* A *box* is a function b from a finite v to omega1. A *promise* on v is a set of pairs (z,b) with z unbounded in omega1 such that each b(i) meets A^i_z. The points y_z are not stored. The number z must be kept: in step 7 (Z not in the safe family) the restriction to v has to remember that b(Z) meets A^Z_z.
* Condition: (a, b, Phi), a a countable set of pairs (i,x), b a countable set of pairs (i,z) ("all new points of coordinate i are in A^i_z"), Phi a countable set of promises. No negative information and no maximum of ordinals.
* **The one-step lemma needs neither CH nor countable families**: for p, D dense, u finite, let f be the set of all (z,b), b on u, b meets A_z, such that no q <= p in D has its new points in b. If f is unbounded it is a promise; add it to p, extend into D; the extension keeps some (z,b) in f. Contradiction. So f is bounded.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
