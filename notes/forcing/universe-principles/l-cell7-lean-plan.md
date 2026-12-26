# Lean plan: L fails in cell 7, plain S

23 December 2026. Mathematics: `perfect-normality-14.md`, section 8 ("8.x"), with `perfect-normality-check-20.md`; `perfect-normality-9.md`, section 4.
Target: SH, no uncountable Q-set, s = b = aleph1, d = cov(M) = non(M) = c = 2^aleph1 = aleph2, and `CompactLSpaceIn`, hence not L (`Wip/CompactLSpaces`).
DONE = compiled. CLAIM = my argument, no second reader. Line numbers for work not done are estimates.

## 1. Three simplifications (CLAIM, except where DONE)
**1. Theorem 8.3 is not needed.** `CompactLSpaceIn` asks only for `coherent`, `active` (absolute), `reading` and `linked`. The analysis of families (rho, sigma) and rigid trees in 8.3 can be left out.
**2. No Cohen real is needed first.** (Psi) holds in the ground model already.
**3. (Psi) is an instance of a property the library preserves.** Fix e and finite sets F_0 <= F_1 <= ... exhausting e+1. A *task* is (d,a), a finite. The pair (K,m) *fits* (d,a) if finitely many active nodes at d, each extending one of the
first K nodes at e, approximate all active nodes at d on a and on F_m. List the tasks as xi < omega1; the row of xi is the set of pairs that fit. Then
> **(C_e)** for each uncountable set of tasks there is K such that each (K,m), m < omega, fits a task in it.

This is `Catches` (`Forcing/SouslinFree/Catch.lean`) for the columns {K} x omega.
- *(C_e) gives `reading` at e.* Let x(K) be an m such that F_m contains u(k), cut to e+1, for all k < K. If uncountably many tasks violated `reading`, some (K,x(K)) would fit one of them. DONE.
- *The columns have spines* (rows are closed downwards in m), so posets with clustered colourings keep (C_e). These include the posets of sequences avoiding narrow sets, which the library uses in place of random forcing to make non(M) and cov(M) large. DONE (spines).
- *Posets with countable traces keep `Catches`, for every family E.* DONE. This is 8.4 (a) in general form. It also gives b = s = aleph1 (`HasRuns`) and 8.6, no uncountable Q-set (`rowsOff`), both already stated through `Catches`.
 *Proof.* Let Y be a name of an unbounded set and alpha < omega1 such that for each i the conditions below alpha which decide "i is covered" are predense. Below eta, uncountably many xi are forced into Y by conditions with one trace on alpha; their rows cover some e in E.
 Let p be one of these conditions. If q <= p forced that i in e is not covered, some k < alpha compatible with q would force this. But k is compatible with p, so with the condition forcing xi into Y, where i is in row xi: contradiction.
- *Specialising posets have countable traces:* in the library, `hasCountableTraces_colourPoset` (`Forcing/HechlerSouslin/Colour.lean`).

## 2. The property `linked` in the iteration (CLAIM)
Carry **(Pairs)**: (O^m) for all m, for the objects (d,f,a) of `Wip/CompactLSpaces/Tuples.lean`: each uncountable family has o, o' with o -> o'. (O^1) gives `linked`.
- *Class of iterands.* As `Admissible` in `HechlerSouslin/Admissible.lean`, with the Souslin tree replaced by the objects: each uncountable family of (condition, object) has two members with compatible conditions and o -> o'. Together with countable traces this is a first-order property.
- *Narrow posets:* countably many colours, two conditions of one colour are compatible. So (Pairs) for one colour suffices.
- *Limits, all cofinalities at once.* Let p_xi force o_xi into the name. Make the supports a Delta-system with root below gamma < alpha, the p_xi of one kind. By ccc some G_gamma contains uncountably many p_xi|gamma. (Pairs) in V[G_gamma] gives o_xi -> o_xi' with both restrictions in G_gamma. The supports above gamma are disjoint, so p_xi and p_xi' are compatible.
- *Specialising posets* are in the class: 9, Lemmas 4.1-4.3 (n+1 pairwise free copies; one is free from the domain of the last condition). This is the hardest step here, and is part E1 of `l-fails-lean-plan.md`. It needs only (Pairs) and (T5), (T7), so one file serves both plans.
- *No Souslin tree at the end:* as in `HechlerSouslin/Trees.lean` and `exists_filter` in `Stages.lean`. Only Souslin trees have to be specialised.

## 3. Ground model (CLAIM)
Diamond (V = L), the recursion of 8.1. *Genericity without models:* list the functions x : omega -> omega as x_c, c < omega1 (CH). When the nodes at d are built, for all c, e < d and each finite a inside d there must be a step k with a and F^e_{x_c(K)} inside alpha_k, K being a bound for the numbers at e of the restrictions of the
points in Phi_k. These are countably many tasks; each is met by enlarging alpha at one step.
*This gives (C_e):* if it failed for a set Y of tasks, let x(K) be an m such that (K,m) fits no member of Y, and x = x_c. A task (d,a) in Y with d > c, e has a step k as above. As later points agree on alpha_k with members of Phi_k, (K,x(K)) fits (d,a): contradiction.
The remaining clauses are those of part B of `l-fails-lean-plan.md`. As (C_e) implies `reading`, **one construction serves both plans**: part B with these tasks added.

## 4. Parts and lines
| part | content | comparable or used | lines |
|---|---|---|---|
| P1 | `Traces.lean`: countable colourings give countable traces; countable traces keep `Catches` at successors | `RandomTreeIteration/Step` | DONE, 273 |
| P2 | `Reading.lean`: rows of fitting pairs, spines, (C_e) gives `reading` | `RandomTreeIteration/Runs` | DONE, 211 |
| P3 (done: `Wip/GenericLSpace/Iterate`) | iteration theorem: iterands clustered or with countable traces keep `Catches` with spines | `catches_extend_spined` | 120 |
| P4 (done: `Wip/GenericLSpace2/KeepsTight`, `KeepingOrder`, `KeepingIteration`) | (Pairs), the class of iterands, its formula, successor step, narrow posets | `HechlerSouslin/Admissible` 266 | 350 |
| P5 (done: `Wip/GenericLSpace2/FiniteSupportLimit`) | (Pairs) at limits | `stage_prod_hasCCC`; Delta-systems of the library | 350 |
| P6 (done: a9ac's `Wip/CompactLSpaces`, then `Wip/GenericLSpace2/SpecialisingPoset`) | 9, 4.1-4.3 (shared, E1); specialising posets are in the class | none | 700 + 150 |
| P7 (done: `Wip/GenericLSpace2/MixedBook`) | bookkeeping: class of P4, or a narrow poset; each name of the class used | `HechlerSouslin/Book` 200, `RandomTreeIteration/Copy` | 200 |
| P8 (done: `Wip/GenericLSpace/GroundModel`, `exists_ground`, by forcing with finite trees over GCH instead of a recursion with diamond) | ground model (shared, B) with the tasks of section 3 | `OstaszewskiFull/Ground`, `Split` | 1300 + 200 |
| P9 (done: `Wip/GenericLSpace2/NodeSystems`, `Rows`; `UniverseProfile.holds_noSouslin_narrow_compactLSpace`) | final model: transfer of tasks and lists, `CompactLSpaceIn`, no Souslin tree, no Q-set, b, s, cov(M), non(M), c; the row | `RandomTreeIteration/Model` 300, `HechlerSouslin/Model` | 450 |

All parts are written and compile (2026-12-23); no full build, lint or independent reading yet.
**Order:** P3, P4, P5, P7 (independent of the rest), then P6, P8, P9. **Risk:** P6 and P8.

## 5. Points to settle
1. *Who writes P6 and P8.* Both are in the plan of the other worker. P8 needs the additional tasks from the start.
2. *Form of (Pairs).* `Approximation.IsTight` ("some b is good") and the pair form are equivalent by 5.1 of the other plan; for finite supports the pair form is convenient. Only tight => pairs is stated in `Tuples.lean`; the converse (thinning) is short.
3. *At integration:* the second half of `catches_succ_traced` repeats that of `catches_succ_clustered`. A common lemma ("densely many conditions cover or bound") should go to `RandomTreeIteration/Step.lean`; it is private there and I did not change the library.
4. *Random forcing* itself, as in 8.5, is not used. The row does not change: non(M) and cov(M) are large by the narrow posets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
