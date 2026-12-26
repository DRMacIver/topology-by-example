# Lean plan: the joint poset for all far relations of a stage

Source: `property-B-proof-side-6.md` sections 2, 3, 9 (Theorem 9.2, 9.3 (a), (d)), check: `property-B-check-16.md`.
Files: `lean/TopologyByExample/Forcing/JointFar/` (namespace `Forcing.FarRelationRows.Joint`). State: part A is
finished (2600 lines, `--wfail`, axioms propext, Classical.choice, Quot.sound); so are parts B, C, D and E, except for the iterand of section C0.

## 0. How the Lean proof differs from section 9

1. **No joins in the poset.** The family is a set `E` of relations which is *directed*: two members are contained in a
   third. The finite joins are put into E beforehand (part B). A promise belongs to one member of E.
2. **No towers of length omega^omega, no list of the pairs (dense set, condition).** An index of K is `(r, (e, R))`, r in
   omega, e a countable set of *tasks*, R in E. A task is a set of triples `(R, (g, b))`, total in (R, g). A set X of pairs
   (r, g) is *coherent* for (e, R) if below each (r, g) in X there are cofinally many (r', g') in X, for each r' < r, such
   that each task gives a value < g at (R, g'). The rank of g is thus a natural number, coded by X in K. The dense set D and
   the condition p give the task "(R, (g, b)): Lemma 5 for D, p, R holds from B_b on, with B_g in the new points".
   Lemma 5 needs no countable T and no CH: the point and the set are taken in K.
3. `N_t(O)` (`IsPoint`): the y in K with a witness (e', R', X, r', g, a, W) in K, above the index t: y contains B_z for
   z < g, y is inside W for R', W n B_a is almost contained in O. O is *usable* if N_t(O) is nonempty for all t.
4. **Two sets of ultrafilters.** `k` lists aleph1 points (they occur in conditions; an isomorphism fixes their numbers). A
   set `Z`, meant to be *all* ultrafilters of V, is used for y* in Lemmas B and C; it occurs in the conditions (as an unused
   part of a mark), so it is in each submodel containing the poset. This repairs the point found by the reader (Lemmas 1 (a)
   and 4 are needed for all ultrafilters of V, not only for the listed ones).
5. The lower bound has a height b_q above K n omega1, chosen after the run for the countably many marks.

## A. Core (finished)

| File | Lines | Main statements |
|---|---|---|
| `Setting` | 152 | `JointSetting V E Z k B`, `Tame V E Z k B` (the hypotheses, see part B) |
| `Poset` | 300 | `jconds`, `JLe`, `JointSetting.poset`, `extend` |
| `Dense` | 101 | `exists_catch` (Lemma 5) |
| `Ranks` | 142 | `IsTask`, `Coherent`, `exists_coherent`, `exists_coherent_model` |
| `Shift` | 268 | `ParModel`, `Side`, `side_iso`, `exists_shift` (thinning, one point) |
| `Usable` | 304 | `indices`, `IsPoint`, `Usable`, `usable_omega`, `usable_inter` (Lemma A), `exists_task` |
| `Shrink` | 271 | `exists_isLimit` (y*), `exists_kept` (Lemma B), `exists_usable_apart` (Lemma C) |
| `Params` | 251 | `params_mem`, `map_cond`, `side_map`, `map_le` |
| `Step` | 243 | `exists_dense_step` (step (i)), `exists_bound_model`, `refine_promise`, `refine_mark` |
| `Fusion` | 580 | `Tame.exists_master` (one sequence, common lower bound), `Tame.totallyProper`, `Tame.isPicIn` |

Reused from `Forcing/FarRelationRows` : Setting, GoodSets (`FarRel.exists_family` is general in the ideal J, so it gives
Lemma 3 and the claim in Lemma B), Families, Promise, Poset (`restr`, `supps`), two small lemmas of Dense. From the library:
`exists_run`, `exists_club_closed`, `exists_unbounded_piece`, `IsoPair`, `exists_mem_model`.

**Everything in A is conditional on `Tame`**, that is on:
(T1) `directed`, (T2) `no_free` for each R in E, (T3) `exists_limit`: a countable directed family of countable nonempty sets of
numbers has a limit in Z, (T4) `exists_bound`: a promise for R has one b such that each z in Z containing B_b is around
uncountably many of its sets, (T5) `exists_apart`: each z in Z has a member far for R from a set almost containing some B_g.

## B. `Tame` holds after the infinite sets modulo finite sets (about 1100 lines)

Ground V with CH, U generic for `infPoset V`, V1 = V[U]; B the tower of `InfStage.exists_tower`; k the list of a `Points V`
(the same list for all relations, which `Points` does not give at present: its R has to be separated from its table);
Z = the ultrafilters of V; E = the finite joins of the splitting far relations of V without a free sequence in V1.
* `Joins` (400): join of two far relations by finite covers; `between` for the join; the join has no free sequence if both
  have none (Lemma 2.2.1). The last point is the longest: a direct proof on relations, or the product theorem of
  `SymmetricSystems` for the two compacta and the translation points/sets. (T1), (T2).
* `Wide` (450): (T4) from `exists_settles` and `exists_close` with the numbers replaced by all ultrafilters of V: the
  recursion there decides a point for each step and never uses that there are aleph1 points. (T3): the sets X which contain
  "almost all" of some member of the family form a filter; everything is countable, so it is in V, and any ultrafilter of V
  above it serves. (T5): density in `infPoset`, as `exists_supplied`, for a given z and one of the two relations of the join.
* `Listed` (100): each member of the list k is in Z. Needed only in C, not in A.
* `Chain` (150): under CH each condition is small (as `FarRelationRows/Small`). The aleph2-c.c. of the iteration comes from the
  pic, so it is not needed for one step.

### B is in Lean: `Forcing/JointFar/`, 1560 lines

| File | Main statements |
|---|---|
| `Ultra` | `exists_isUltra`: with CH a filter of the model extends to an ultrafilter of the model (perhaps principal) |
| `Join` | `joinRel`, `join_induct`, `FarRel.join`, `subset_join` |
| `JoinFree` | `noFree_join`: the join of two relations without free sequences has none (needs CH) |
| `Wide` | `exists_close_wide`, `CloseOn.exists_bound`: Lemma 4 for any list of ultrafilters, with numbers in any set |
| `TameStage` | `ultras`, `exists_ultraList`, `farRels V N`, `IsTower`, `exists_isTower`, `IsTower.tame` |

`farRels M M[U]` = all splitting far R in M, contained in the square of P(omega), without a free sequence in M[U]; it is itself directed, so no
finite joins have to be added. `IsTower.tame` holds for *every* list k of aleph1 ultrafilters of M and *every* decreasing base B of U, so
k may be chosen in M in a fixed way. If `farRels` is empty, `Tame` fails (`rels_nonempty`): the iterand is then to be trivial after Q.
The proof of `noFree_join` is not by compacta: `FarRel.exists_family` is applied twice, first to R with the ideal of the sets which are not
positive on some set around z for R', then to R'.

## C. Free sequences and the iterand (about 1100 lines)

**C is in Lean as the existence of one poset, `Forcing/JointFar/`:** FreeSequence, AddTop, TwoStep, NamedPoset, Stage
(`exists_stagePoset`: every N with CH has Q, `one = ∅`, pic, totally proper, freeing all far splitting relations of N). The
definable choice of names is in `Forcing/JointProfiles/GroundChoice`. The following was the plan.
* `FreeSequence` (400): for each R in E the poset adds a free sequence for R (hence for each smaller relation), copying
  `FarRelationRows/FreeSequence`: marks (R, (sup p, z)) are dense, a point containing a late B_b can be added keeping
  countably many promises (T4) and marks (T5 with `Listed`), all heights below omega1 occur by total properness.
* `Stage` (700): the iterand. **`SmallCopy`, `Guess` and `CopyForm` cannot be used**: they need 2^aleph1 <= aleph2
  (copies on pairs of ordinals below omega2), and here there are aleph3 conditions. Instead a definable iterand with small
  conditions, as `TreePoset/Iterand` (all trees at once), with a fixed well-order of the small sets of M as a parameter: the
  list k and the tower B are the first ones in it. A choice of (k, B) by the generic filter is not possible, since then p and
  h(p) would be incompatible and the pic would fail. Z and E are those of the stage before; compute them from the poset of the stage
  a + 1 alone, as `Guess` does for the guessed relation, or take Q * P as one iterand.
  Result: `Supplies jointSpec (IsPicIn)`, `(TotallyProper)`, small names, and "at each stage a of cofinality omega1 all splitting
  far relations of V_a get free sequences".

## C0. The choice of names

In Lean there are `exists_stagePoset` (a poset for each model N of CH, `Forcing/JointFar/Stage`), `exists_forcedPoset`
(`Forcing/Iteration/NamedPoset`), and the ground model with definable choice (`Forcing/JointProfiles/GroundChoice`, `exists_isGround_choice`).
`HasJointIterands` now asks for one ground model. Open: the `CSIterSpec` from these two. *Plan.* Let R be a property of posets given by a pure
formula. Good(P, le, A, L) says that A, L are P-names and that the poset (P, le, empty) forces "(A, L, empty) is a poset with R"
(`forcesF`, `forces_iff_forall_generic`). `exists_forcedPoset` gives such names for each P, and definable choice (`HasDefinableChoice`)
picks them; the set of the stage is insert empty (niceNamePool ..) (`ZFFormula.isNicePoolInsertF`). For R take: the isomorphism condition
(`PicF`), total properness (`TotF`), and "if CH holds, there are free sequences for all splitting far relations" (`freePsi`); where CH fails
take the trivial poset. This gives the three hypotheses of `hasJointIterands_of_frees`.

## D0. The interface J (Lean: `Forcing/FarRelationRows/Joint.lean`, namespace `Forcing.FarRelationRows`)

`structure JointIterand (M : CTM) (J : CSIterSpec M (aleph2In M.carrier)) (Psi : CTM -> Prop) : Prop` with the fields
* `pic : Supplies J fun N Q => IsPicIn N.carrier Q`;
* `totallyProper : Supplies J fun N Q => TotallyProper N.carrier Q`;
* `last`: for every iteration S with `AllPic S` which agrees with J at the limit stages (`AgreesAtLimits S J`) and every generic filter, the last model satisfies Psi.

`withJoint J A = souslinFree (limitMix J A)`: J at the limit stages, A at the other even stages, the library's poset against Souslin
trees at the odd stages. `withJointTwo J A B` has in addition B at the successors of limit stages. **There is no hypothesis on the size of conditions, for J or for A**, and no copies are made. J is one iterand at a limit
stage, so for FP it is the infinite sets followed by the joint poset, as ONE poset. The hypotheses are to hold in all
extensions `M.extend P hK` (that is the meaning of `Supplies`), also where CH fails: there let J be the trivial poset.

*To get `last` for FP (part C):* `JointIterand.of_frees hCH pic totallyProper frees`, where
`frees : Supplies J (FreesSplittingFar M)`, that is: if N has CH and the aleph1, aleph2 of M, then for each far splitting relation R in N on
the subsets of omega in N (R contained in the square of `powersetIn N omega`) and each H generic for Q over N,
`HasFreeSequenceOver N.carrier (N.extend Q hH).carrier R`.
*For P, or another principle:* prove `last` from `StageReflect.exists_stage_relation hG hAll hCH hR hRs Q hQ hQe hQm`
(`Forcing/FarRelationRows/Reflect.lean`), which needs no diamond and no bound on 2^aleph1: for a relation R between reals of the last
model and a definable increasing test Q there is a stage a, countably bounded and closed under Q, such that the restriction of R to V_a is in V_a.
`AgreesAtLimits` with `SameStage.stage` gives the iterand at a (a is a limit: `isLimitOrdinal_of_countablyBounded`). A triple is coded by one relation as in `a-lean-plan.md` 3.
FP and P together: Psi = both; one J must do both at each limit stage.

*What one gets:* `Rows.lean`: `HasJointIterands Psi` (such a J over each M with `IsGround M true`) gives models with
c = aleph2, no Souslin trees, no Q-sets, Psi and the profile of the row, for thirteen rows, with 2^aleph1 > c, and with
2^aleph1 = c if `KeptByLastStep Psi`. For FP this is proved (`keptByLastStep_splittingFar`, `Collapse.lean`); for another principle
it has to be proved with `collapseAleph2_reflection`, as in `Collapse.lean`.

## D. Reflection without diamond (FINISHED: `Forcing/FarRelationRows/Reflect.lean`, 430 lines)

2.4: R a splitting far relation of the last model; a club of a, for cf a = omega1: R n V_a is in V_a, far and splitting there
(names for the reals of V_a, aleph1 decisions each; `AllPic.stage_facts` for CH at the stages). With C:
`splittingFarHasFreeSequenceIn` for the last model. One can prove this step with the diamond for stationary systems, which is
not available with 2^aleph1 > aleph2; the closure argument does without it.

## E. The rows (FINISHED relative to the interface: `Forcing/FarRelationRows/Joint.lean`, `Collapse.lean`, `Rows.lean`)

The Lean proof uses `souslinFree (limitMix J A)`, so the points `Mixed`, small names and small conditions below are not needed.
What remains is `HasJointIterands` for FP: parts B and C, then `hasJointIterands_of_frees`. The original plan was:

* Ground: `IsGround M true` (diamond, so CH, and no injection of P(omega1) into aleph2), `exists_isGround true`. At the end
  `AllPic.not_powerAleph1EqContinuumIn` (it needs only the pic of all iterands and the ground inequality).
* `Mixed`: `withJoint T`, by `mix` on a set of stages, for each iteration T whose iterands have the pic and small names. This is the
  pattern of `withAvoid`/`IsTame` (`HittingRows/AvoidIteration`): `Supplies`, `allPic_mix`, `small_conditions_of_stage`. The iteration T of the
  row contains `souslinFree`, so Souslin trees are destroyed as before, all trees of a stage at once.
* Invariants: Q (countably closed) and P (totally proper) add no reals, so they are `RowPreserving`, preserve P-points, have the Laver
  property, are bounding (`TotallyProper.rowPreserving`, `.preservesPPoints`, `hasLaverProperty_of_totallyProper`,
  `givesBounding_of_totallyProper`, `preservesLines_of_totallyProper`); the proof of each `InvariantValues` is repeated with the mixed iteration.
* `exists_withoutTree_of_iteration` gives both values of `power` by its last step (collapse of 2^aleph1). For the plain rows one
  has to check that B is kept by this last step, which adds no reals and no new sets of aleph1 reals; B speaks about spaces, so this
  is a separate lemma (to be checked, not proved).
* B: `SA_of_splittingFarHasFreeSequence`, `X_imp_E`, `E_imp_J`, `SA_and_J_imp_B`.

Total left: about 3400 lines (guess). Order: B `Wide`, B `Joins`, C, D, E. The riskiest parts are `Joins` (T2) and `Stage`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
