# Lean plan: not A, not B, not K in the rows without Souslin trees (and 11 T)

23 December 2026 (UTC). Paper proofs: [5], [6], [9], [10] = `property-B-5.md`, `-6.md`, `-9.md`, `-10.md`. No Lean was written or compiled for this plan. Labels: LIB = docstring or statement read in the library; WIP = read in `lean/TopologyByExample/Wip/`; GUESS = estimates of lines, by comparison with directories of known size.

## 0. Cautions first
1. [9] 1.4 is confirmed with repairs (`property-B-check-17.md`). **[10] has no finished second reading when this is written:** rows 5 S Q, 5 S plain, 5, 7, 8 S power, 1 S wait for it.
2. **The reflection now being formalised for the T rows does not cover the S rows.** `Wip/EfimovTree/{Reflect,Descend}` replaces a family that obeys a relation E by a family of an earlier stage that obeys the *same* E for *all* pairs. This uses centred pieces, or late supports. The poset P_T of finite colourings of a tree is only ccc: two conditions of an uncountable family may be incompatible, so the earlier family does not obey E. A new step is needed (2.2).
3. 6B S and 11 S power rest on Hirschorn's poset R(H), whose proofs we have not read. They are last.
4. No plan for the Q rows of 9, 6B, 11, 11P: there is no paper proof (`property-B-11.md`).

## 1. The principles
| principle | sentence | gives | rows |
|---|---|---|---|
| `EfimovTree.TreeSplitting` (WIP) | `TreeSplittingIn.exists_sentence`, bridge `TreeSplittingIn.treeSplitting` (WIP, proved) | ~A, ~B, ~K (`Wip/EfimovTree/Universe`) | **8, 7 S Q; 5, 1 S Q; 5, 1 S plain; 5, 7, 8, 1 S power: ten rows** |
| `SupportedSplitting` (LS, LIB) | in the library (`SupportedSplittingIn`) | ~A, ~B; ~K from b = aleph1 or a tree | 11 T power, plain; 6B S power, plain; 11 S power: five rows |

LS+ is false in the Q rows. LS itself is not shown in the first group and is not needed there. So no new principle and no new sentence is needed.

**`IsCohesive` follows from [9], [10] as follows (PROVED HERE, short).** Let z, w be as in `earlier`, so z_v|v = w_v|v. *Case 1: some {z_u|l0} is uncountable.* Thin out so that all are different, all v >= l0; HS for z gives v < u with z_v leaving z_u at D < l0 in O(z_u,F_u); w_v leaves z_u at the same D. *Case 2: no such l0, and no branch contains z_u|u for stationarily many u.* Q gives D < v, and w_v leaves z_u at D. *Case 3: a branch z\* contains them.* w_v is different from z\* for large v and leaves it at D_v >= v; B1 with L_v = {D_v}; thin out so that D_v < u for v < u; then w_v leaves z_u at D_v. *`later`* is the statement that bounded height is hereditarily Lindelof, [9] 1.3. *`separate`* follows from (NC), or from (CC0) of [10]: a sequence of levels with compact closure, or whose closure contains a club, is divided by some set at a node of x.
So the target for each model is: **ML (that is HS, Q, B1) and `separate` at the last stage.** Use `earlier` and `later` themselves as the induction statements, for the families in V_b with F_u restricted to nodes of level < b. This saves the compactness form 1.1 of [9].

## 2. One family theorem
**Theorem (target).** *M a transitive model of ZFC and CH. P a finite-support iteration of length omega2 with*
* *Fn(omega1,2) at limit stages (as in `Forcing/IndependentSplitting`; its blocks are the splitting reals, WIP `Nodes`);*
* *at each successor stage an iterand which is (a) sigma-centred, or (b) the colouring poset of an order D on omega1 in which predecessors of a point are pairwise comparable, countable in number, and which has no uncountable chain;*
* *each iterand has the property* Sep: *it keeps `separate` for branches of earlier stages.*

*Then the last model satisfies `TreeSplittingIn`.*

### 2.1 What the library and Wip give
* `Forcing/IndependentSplitting` (8820 lines): the iteration, quotients `isGenExt_quot`, supports `hasSupports_quot`, pressing down `IsStationaryIn.press_finite`. **Best frame.** Its `Book` asks for sigma-centred iterands (`isSigmaCentredIn`). To be generalised: "ccc, and at limits Cohen". Its diamond is used for its ultrafilters only as far as I see; to be checked.
* WIP `Nodes`, `Generic` (`exists_split`: a new real splits each unbounded set of levels given without its block), `Reflect`, `Descend`: usable for all stages of kind (a) and for limits.
* `Forcing/HechlerSouslin` (1988 lines): `Colour` (the colouring poset has countable traces), `Trees`, `Stages`, `Book` (mixes one kind of iterand with a first-order class Psi, and catches every name with Psi), `Model.exists_ctm_noSouslin_noQSet`. The class in (b) can be such a Psi.
* `Forcing/HechlerQSet` (2528), `Forcing/RandomTreeIteration` (3196; the profile of 7 Q, with or without trees), `Forcing/CanjarQSet`, `Forcing/TowerQSet`: values and Q-sets. Their profiles are proved for *their* iterations. The profile proofs must be applied to an iteration which has Cohen blocks at limits. Finite supports add Cohen reals anyway, so either read the blocks off the library's own iterations (**preferred: no new values are then needed**), or repeat the values.
* `Wip/NarrowRows` does **not** contain narrow posets in the sense of [9]: it treats Borel's conjecture after random reals, for 6B T. It serves for 6B S only.

### 2.2 New files
| file | content | lines (GUESS) |
|---|---|---|
| `TreePosetStep` | (o): from uncountably many conditions and one Delta-system, two compatible ones; at most countably many per decided node; k^2+1 pigeonhole. Combinatorics on omega1, no forcing | 250-350 |
| `TreePosetReflect` | the step of kind (b) for `earlier` and `later`: repair R1, Q, one branch | 600-900 |
| `Mixed` | limits: cofinality omega, and claim (+) of [9] 1.4 for cofinality omega1; coordinates of kind (b) in the root | 700-1000 |
| `Sep` | interface; limits of cofinality omega; countable traces ([10] 1.1, 1.2) | 350-500 |
| `SepHechler` | Hechler forcing and avoiding posets ([6] 2.2) | 400-600 |
| `SepLinear` | (NC) for R(Y) and narrow posets, all H in A^n at once ([9] 1.5) | 600-900 |
| `FamilyTheorem` | assembly, from `IsCohesive` in the last model to `TreeSplittingIn` | 300-400 |

**First thing to try, before any of this:** whether the Delta-system argument can be avoided in (b) by treating the whole tail as one ccc poset with (o) as an axiom ("for uncountable families I, J of conditions with one root there are compatible p_v, q_u, v < u"). If finite-support iterations of (a) and (b) keep this property, then `Reflect` can be restated once, with "some pair is realised" in place of "all pairs", and `Mixed` shrinks. I have not proved that they keep it.

### 2.3 Rows from the family theorem
| step | rows | extra work | lines (GUESS) |
|---|---|---|---|
| 1 | 5 S Q | iteration of `HechlerQSet` with all trees; `SepHechler` | 200-400 |
| 2 | 5 S plain | `HechlerSouslin.Model`, with V[S] as ground ([10] 1.5): the iteration seen over V[S], and the posets P' as orders of kind (b) there | 400-700 |
| 3 | 7 S Q, 8 S Q | `RandomTreeIteration/QSet` with trees; for 8 the same without the narrow posets; `SepLinear` | 300-500 |
| 4 | 5, 7, 8 S power | [10] section 2: a countable-support preparation of names together with a finite-support iteration. **Nothing like it was found in the library** | 2500-4000 |
| 5 | 1 S Q, plain, power | L_U step for `Sep` ([6] 2.4) | 700-1000 |

## 3. The rows from random reals
| step | rows | extra work | lines (GUESS) |
|---|---|---|---|
| R1 | 11 T power, plain | LS after the random reals is in the library (`fsRandom_supportedSplittingIn` for finite supports, `randomPoset_aleph2_supportedSplittingIn` for the measure algebra); [9] 5.2, 5.3: point-countable families after random reals, from `PromiseStages.avoiding`; iteration without last step (repair R6); values | 900-1300 |
| R2 | 6B S plain, power | the theorem on Borel's conjecture of `b8-lean-plan.md` (in progress in `Wip/NarrowRows`); [9] 4.4; R(H) as a proper poset without new reals, in a mixed iteration with Laver forcing | 2500 or more, and the 2007 paper has to be read |
| R3 | 11 S power | R1, [9] 4.4 and R(H) | 400 after R2 |

## 4. Order
1. **R1 (11 T, two rows)**: independent of everything else, only confirmed mathematics, uses finished library parts.
2. `TreePosetStep`, and the test in 2.2 of the property (o) for iterations. This decides the shape of `Mixed`.
3. When worker ae6b has the T rows (one kind of iterand, (a)): generalise the book, then `TreePosetReflect`, `Mixed`, `Sep`, `SepHechler`, `FamilyTheorem`, and step 1. First S row: 5 S Q.
4. Steps 3 and 2: 8 and 7 S Q, 5 S plain.
5. Step 5; then step 4, for which 2.3 (c) of [10] must first be confirmed; then R2, R3.

*Total for the first S row, over the finished T rows:* 2800-4150 lines. *For the four rows 5 S Q, 5 S plain, 7, 8 S Q:* 4100-6250. All numbers are guesses.
**Division of work.** ae6b should keep `Reflect` general in one respect now: state the step lemmas for the pair relation of one family, with the kind of iterand as a hypothesis on conditions ("among uncountably many there are v < u with ..."), so that (b) is added and nothing rewritten.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
