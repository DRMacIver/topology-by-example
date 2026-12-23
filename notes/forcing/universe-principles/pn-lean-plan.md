# Lean plan: L fails with (PN): the rows with t > aleph1, and cells 1 Q and 5 Q, without Souslin trees

23 December 2026. Mathematics: `perfect-normality-16.md` ("16, x.y") with the repairs of `perfect-normality-check-22.md`;
9 = `perfect-normality-9.md`. DONE = compiled with `--wfail`. READ = statement read in the library. CLAIM = my argument, no second
reader, not in Lean. Line numbers for work not done are guesses from files of similar content, not measurements.

## 1. Four corrections before anything is given out
1. **`CompactLSpaceIn` is false in the final models** (CLAIM). They have b > aleph1, and then `reading` fails: choose u dominating, so that the
   finitely many balls B(q_k,u(k)), k < N, miss an active node for uncountably many d. `reading` holds in the nice extensions only. The final
   model needs another principle, `covered` (section 2).
2. **`Book.exists_companions` does not serve for Kill(S).** Its companion satisfies a formula in the stage model M[G_a]. "P_a * R has (PN)" speaks
   of extensions of M and depends on the choice of E, so it is not such a formula. The recursion must choose R in M by a formula over M (part 6).
   For this (PN) must be definable in M; section 3 has a form which is.
   *Settled:* the statement does not serve, but its proof does. `Book.exists_companions_of_invariant` (DONE, `Wip/PnRows3/StageBook.lean`) adds a
   definable property of the stages; `ListedBook.lean` is unchanged.
3. **`IsThinTree.bar` (`Wip/CompactLSpaces/Incomparable.lean`) is false for the orders needed here.** `bar` says that beyond each countable set
   countably many elements lie below almost all others. The orders <_W of 16, 2.1 need not have it, and cannot be enlarged to a tree which has it
   and has countable sets of predecessors. Example: 2^{<w} with one node above each of aleph1 branches. Section 5 has a proof of the lemma without `bar`.
4. **Ultrafilters W on RO(P) are not needed.** `exists_decision` (DONE) gives a coherent choice of finitely satisfiable decisions.

## 2. The principle for the last model
Notation: nodes S as in `IsLSpaceNodes`; for m < w1 and an active node (m,n) the *point* (m,n) is the function with the values of S up to m and 0 after m.
Also the zero function is a point. For a finite partial function sigma: w1 -> 2, [sigma] is the set of points which extend it.
> **`covered`**: for each family E of pairs (xi,sigma), xi < w1 unbounded, sigma finite, there are (xi,sigma) in E and a finite B of members (eta,tau) of E,
> eta < xi, such that [sigma] is contained in the union of the [tau], (eta,tau) in B.

`IsLSpaceNodes'` := `coherent`, `active`, `covered`. For one configuration the inclusion is a bounded formula in S, w1, w, so it is absolute between
models with the same w1. This is what makes the transfer in (c) trivial.

**DONE**, (a)-(c), `Wip/PnRows2/` (1331 lines): `Principle` (206; `CoveredNodesPrinciple`), `Internal` (242), `Cover` (557), `Transfer` (326).

(a) *Universe:* these three give a compact, perfectly normal, nonseparable space. The space, its compactness, `cut_mem`, `exists_support`, `exists_point`,
   `not_separableSpace` are those of `Theorems/CompactLSpaces/Principle.lean`; only `exists_level` gets a new proof: `covered` is the Lindelof property of
   open sets, so a closed set is an intersection of countably many sets which depend on finitely many coordinates. (These lemmas are private: make them
   depend on `exists_level` as a hypothesis, and use the result for both principles.)
(b) *In a model:* `reading` and `linked` give `covered` (CLAIM). For a family F of finite functions call sigma *positive* if [sigma] is not covered by finitely many
   members of F. Repeat `exists_bad`, `exists_free`, `exists_level` of `Principle.lean` with "all finite parts are positive" for `Near`. This gives e < w1 such that
   a function f all of whose finite parts are parts of points has only positive finite parts, if this is so for the finite parts of f up to e.
   There are countably many finite functions on e+1; for each which is not positive choose a finite cover; let c bound the indices used. Take (xi,sigma) in E with
   xi >= c. If sigma were positive for F' = the members of E with index < xi, `exists_decision` (conditions: positive functions for F'; Z = w1; A, B the values
   1 and 0; C = {sigma}) would give f above sigma with positive finite parts for F'. Its parts on e+1 are positive for E, since the covers chosen
   use only F'. So all its parts are positive for E, but sigma is covered by itself: contradiction.
(c) *Transfer (16, 1.2):* if P has (PN), P is ccc and `covered` holds in the nice models, then `covered` holds in M[G]. In M choose for unboundedly many xi
   conditions p_xi <= p which decide some sigma_xi with (xi,sigma_xi) in E. In N take J, then xi and B from `covered`. A common lower bound of p_xi and the p_b forces a
   true instance of `covered`; so p does not force the failure.

## 3. (PN) for countable transitive models
`HasCentred M Nice P` (DONE, `Wip/PnRows/Step.lean`), for a class `Nice` of models: for each f : w1 -> P in M and unbounded I in M there are N in Nice and
an unbounded J in N, J a subset of I, such that each finite part of {f i : i in J} has a lower bound in P. Families are total functions on w1 with a set I of
indices, so nothing has to be reindexed.

*The class:* Nice N := N = M[H] for a generic H of some poset of M, with the same w1, and `IsGroundNodes N S` (`Wip/CompactLSpaces/Transfer.lean`:
`reading`, `linked`, tight). M itself is in it. Then (PN) is a statement of M: "for all f, I there are a poset Q, q in Q and a name of J such that q forces
...". It is definable by `UniformForces` with a variable poset; `HechlerQSet/Book.lean` does this for a variable stage (private there).
**DONE**, `Wip/PnRows3/`: `Definable.lean`: `exists_definable_hasCentred`, for the class given by any first-order property; `Nodes.lean`: `NodeClass M S`
is such a class (`exists_groundClass`), so (PN) for it is definable (`exists_definable_nodes`), and `HasCentred.coveredNodesIn_of_nodes`.
*Not chosen:* one iteration which specialises all tree orders. It would need no two-step extensions, but limit steps, which section 5 avoids.

## 4. The one-step theorem   (DONE, `lean/TopologyByExample/Wip/PnRows/`, 814 lines)
| file | content |
|---|---|
| `Decision.lean` (195) | `exists_decision`: monotone sets A, B of pairs (p,z) such that for each z it is dense to be in A or B; C centred. Then some R in the model decides all z in Z so that each finite part is realised below finitely many members of C |
| `Delta.lean` (178) | `exists_deltaSystem`: for uncountably many finite functions w1 -> w, an uncountable subfamily with common points in one set, on which all agree |
| `Step.lean` (441) | the definitions and the theorem below |

- `IsThinning M Nice`: the models extend M with the same w1; and `thin`: for N in Nice, R in N a tree order on w1 (x R y implies x < y; transitive; predecessors
  comparable) and an uncountable family of finite sets, given by a set of pairs, whose union has no uncountable chain in N, there is a larger N' in Nice with an uncountable
  subfamily in which x R y never holds for x only in one member and y only in another.
- `IsTreeName M P A B`: (p,(x,y)) in A: p forces x below y; in B: p forces them incomparable. That the tree is Souslin is not needed.
- `BranchCentred`, `SpecialCentred`: (PN) for P|p0 * S and for P|p0 * Sp(E), E = {s_i : i in I, f_i in G}, on conditions with a definite second part.
> **`IsTreeName.branch_or_special`**: `IsTreeName M P A B`, `IsThinning M Nice`, `HasCentred M Nice P` imply for each p0: `BranchCentred M Nice P A p0`, or there are
> f, s, I in M, I uncountable, f_i <= p0, s injective on I, with `SpecialCentred M Nice P B f s I`.

It covers both cases of 16, 3.2. Not in it: conditions with definite second part are dense, E is uncountable below some p', ccc.

## 5. `thin` for the class of section 3
*From a specialising function* (CLAIM; simpler than 16, 2.2(b), no sums). Let f : Y -> w be injective on chains, the finite sets rho_i a Delta-system without its root, f < F on all of them
(thin first), all members of rho_i >= i. For a limit i let g(i) < i bound all y < i which are below a member of rho_i and have f(y) < F: there are at most F of them
for each member. Press down (`IsStationaryIn.press`, READ by name): g(i) = c on a stationary set. Thin so that c < i and rho_i lies below j for i < j. If x in rho_i is below y in
rho_j, then x < j and f(x) < F, so x <= c < i <= x: contradiction. About 200 lines.
*The function* comes from Q_Y (9, sections 4 and 5; parts E1-E3 of `l-fails-lean-plan.md`). These parts must be stated for tree orders on Y, a subset of w1, with Y cut at a
instead of the levels below a. This also covers their own use.
*E1 without `bar`* (CLAIM). Let Y be a wide family of finite sets with at most n elements, thinned to disjoint a_j, j < w1, with a_j >= j. Conditions: uncountable sets J of indices.
A: all a_j, j in J, are off x (no member comparable with x). B: no a_j, j in J, is off x. One of the two is dense for each x. `exists_decision` gives R. Suppose x_0,...,x_n outside R are
pairwise incomparable. One uncountable J is in B for all of them; take j in J above all x_i. Each x_i is below a member of a_j, so two are below the same: contradiction.
So the complement of R has no antichain with n+1 elements, and it is countable as in `countable_bad`. Each finite set b inside R has uncountably many a_j off all of b. This is
what `exists_off` is used for, with a countable set which does not depend on b; `exists_free` follows by induction on the number of families.
*Two steps.* N = M[H], N' = N[H']: N' must be an extension of M by one poset. `twoStep_generic_split` (READ) is the other direction; I found no theorem for this one by name.
Q_Y keeps `IsGroundNodes`: `Transfer.lean` for bounding extensions, and the criterion of `Approximation.lean` for tight.

## 6. The iterations
Books and stages as in `Forcing/HechlerIteration`, `HechlerQSet`, `TowerQSet`. `HasCentred` for the stages by induction:
- *0:* trivial, N = M. DONE (`HasCentred.of_trivial`, `Wip/PnRows3/CentredBook.lean`).
- *Limits, all cofinalities at once* (16, 1.3), DONE (`HasCentred.limit`, `Wip/PnRows4/Limit.lean`): thin in M to a Delta-system of supports with root below g < a, apply the hypothesis at g to the restrictions; `fsIter_exists_common`
  (`MixedIteration/Stages.lean`, READ) gives the common lower bound from one of the restrictions. `delta_system_lemma` (`Layer008`) for the supports.
- *sigma-centred iterands* (16, 1.4), DONE (`HasCentred.next_of_centredOrder`, `exists_next_centred`, `Wip/PnRows4/CentredStep.lean`): choose p'_i <= p_i deciding the number of the centred part. Hechler, avoiding, Laver-Prikry posets: conditions with one stem.
- *Kill(S)*: a maximal antichain of p' as in section 4, and mixing of the names. Uncountably many members of a family are below one member of the antichain.
- *ccc:* the stages have it from the book (`fsIter_hasCCC`); it also follows from (PN).

*Choice of the book.* By recursion in M along w2 (`exists_recursion_of_definable`): at a stage choose R in `fsNicePreorders` with "R is of the kind the stage asks for (sigma-centred, or: R destroys the listed tree)
and the next stage has (PN)". This is definable over M by section 3. Existence is section 4, or 1.4. The listing of names at arbitrarily late stages is as in the `exists_mixed_book`s.
**DONE** except for the two hypotheses: `exists_centred_companions` (`Wip/PnRows3/CentredBook.lean`). For each first-order Theta there is a book whose stages all have (PN), which
uses at each stage a companion (Theta) of a listed relation, with each name listed arbitrarily late. Hypotheses: `hlim` (nonzero limit stages, part 6) and `hex` (part 7:
for a book B with (PN) up to a, a in w2, and a listed name F0 there is a book B' equal to B below a, whose relation at a satisfies Theta for F0, with (PN) at a+1;
`Book.exists_update` makes B' from a name). Theta may treat several kinds of iterands by cases on the listed relation. `Book.coveredNodesIn`: such a book gives `covered` in the last model.
*No Souslin trees:* a tree of the last model is in a stage, is listed later, and gets an uncountable branch or an uncountable antichain; both persist.
**DONE** for the row with t > aleph1: `exists_row_of_isThinning` (`Wip/PnRows4/Row.lean`): from `IsGroundNodes`, GCH and `IsThinning M (NodeClass M S)` an iteration with MA(sigma-centred),
c = 2^aleph1 = aleph2, no Souslin trees and `CoveredNodesIn`. `exists_row_book` is the book for any Theta, but it always uses the listed sigma-centred orders; the rows 1 Q and 5 Q need
`exists_centred_companions_of_succ` with their own Theta (and `exists_next_centred` for each sigma-centred iterand).

## 7. Values
All three rows: c = 2^aleph1 = aleph2 (`ccc_aleph2_poset_cardinal_bounds`), O by Kill(S), ~L by section 2.
| value | t > aleph1 | 1 Q | 5 Q |
|---|---|---|---|
| t | MA for sigma-centred posets, `martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn`; as in `OstaszewskiPreservation/LargeTower` | = aleph1: `narrow_iteration`, `Narrow.towerNumberEqAleph1In` | = aleph1, from s |
| s | > aleph1, from t | > aleph1: `Tower.not_splittingNumberEqAleph1In`, Laver-Prikry posets | = aleph1: `eventuallySplits_mixed` |
| b, cov(M) | > aleph1, from t | `HechlerSouslin.not_bounding_and_not_meagreCovering` | the same |
| Q-set | from MA(sigma-centred) | `Avoid.existsQSetIn` | the same |
| ~Co | from `Co => L` | t = aleph1 | t = aleph1 |

`narrow_iteration` and `eventuallySplits_mixed` are stated for arbitrary books (READ): each iterand is robust, a copy of a Hechler or avoiding poset, or has `CountableTraces`.
Kill(S) must have the last property: check 22, section 6. For S and for Sp(E) the trace on a countable downwards closed set D is given by the predecessors in D and finitely many values.
The library builds its books inside the proofs (`exists_stems_extension`), so the lemmas are used, not the final theorems.

## 8. Parts, sizes, order
| part | content | nearest file | lines |
|---|---|---|---|
| 1 | one-step theorem | | 814, DONE |
| 2 | `covered`: universe (a), internal form and sentence | | 448, DONE |
| 3 | `reading` and `linked` give `covered` (b); transfer (c) | | 883, DONE |
| 4 | E1 without `bar`; thinning from f; Q_Y for tree orders | `Incomparable` 343 | 400, and E1-E3 of a9ac (2500, not counted here) |
| 5a | class Nice, definability of (PN) | | 426, DONE |
| 5b | `IsThinning` for `NodeClass`: two steps in one, and `thin` from part 4 | section 5 | 400 |
| 6 | (PN) at limits, sigma-centred iterands | `MixedIteration/Stages` | DONE (`Wip/PnRows4`) |
| 7 | Kill(S) as an iterand: section 4 at stage a+1, antichain, countable traces | `HechlerSouslin/{Antichain,Colour}` 594 | 900 |
| 8a | the book, with (PN) at limits and for each iterand as hypotheses | | 462, DONE |
| 8b | the formula Theta for the kinds of iterands, no Souslin trees | `TowerQSet/Book` 439 | DONE (`Wip/PnRows4`; 1 Q, 5 Q in `Wip/PnRows5`) |
| 9 | ground model | `GenericLSpace.exists_ground` (`Wip/GenericLSpace/GroundModel.lean`) | DONE |
| 10 | three rows | `Wip/PnRows5/Rows.lean` | DONE from the hypothesis `Thins` (part 5b, open) |

Own part still to write: about 3100 lines (a guess), besides E1-E3 and the ground.
**Order:** 6 and 7 at once; section 5's lemma before a9ac builds more on `bar`; then 5b, 8b, 10. **Risk:** E3, and part 5b.

## 9. 7 Q S
The coding poset of 14, 9.2 is sigma-centred (check 21), and Kill(S) replaces Sp(S), so 14, 8.3 is not needed. But random forcing and the narrow posets, which make cov(M) and non(M)
large there, are not sigma-centred as given. **CLAIM (not checked, not needed for the three rows):** a measure algebra R of size aleph1 keeps (PN). In N the decisions R of `exists_decision`, applied
to the measures of finite combinations, give a finitely additive measure; the generic filter of its measure algebra contains uncountably many of the conditions. This needs that such algebras
keep `IsGroundNodes` (9, 2.5). b = s = aleph1 must come from (Psi_X) or `Catches`, not from (PN), which allows dominating reals.

## 10. Times
Files of section 4: begun 04:20:36, last build with `--wfail` before 04:34:58 (`date`, UTC). This plan was written after 04:36:48.
`Wip/PnRows3` and this update: begun 05:05:23, last build of all four files with `--wfail` before 05:26:30.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
