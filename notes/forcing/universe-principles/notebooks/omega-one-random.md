# Notebook: omega1 random reals in Lean (parts 14-16 of `r-star-lean-plan.md`)

Folder: `lean/TopologyByExample/Wip/OmegaOneRandom/`. Build: `lake build --wfail TopologyByExample.Wip.OmegaOneRandom.<File>`.

## Part 14: DP (23 Dec 2026). DONE: `Diamond.lean`
* `randomPoset_splittingDiamondIn_of_subset`: every cardinal kappa of M with aleph1 contained in kappa. It includes the
  old theorem (kappa > aleph1). `randomAleph1_splittingDiamondIn`: kappa = aleph1.
* Method. No recursion for the coordinates. Fix one injection rho : omega1 x omega -> kappa (blocks of reals) and digits
  pi. `exists_countable_supports`: at delta only finite subsets of delta matter, so C uses a countable set J(delta) of
  coordinates. `exists_fresh_indices`: choose a block b(delta) > delta whose digits avoid J(delta). For A with
  supports R(xi), each R(xi) meets only boundedly many blocks; so on a club of delta all blocks >= delta avoid R(xi),
  xi < delta. b(delta) > delta is enough; the blocks b(delta) need not be distinct.
* omega is put into J(delta), so no special digits avoiding omega are needed (`exists_digits` not used).
* The last part of the proof is the text of `OstaszewskiFull/RandomDiamond.lean`.

## Part 15: values after omega1 random reals. DONE (builds with --wfail, no sorry, standard axioms asserted)

Files: `SmallNonmeagre`, `Evaluation`, `Meagre`. They imported `Wip/EightModels/OneRandom/{Family,Reading}`, which has since been removed.

Proof: other than check-18 5.2. Bartoszynski's characterisation and Borel-Cantelli are not needed. A point x of 2^omega
in W is read as an infinite list of instructions (sigma, w): "if the random real extends sigma, append w". So x has a value
at each y. A dense sequence D of N is read from y continuously, and witnesses are bounded by f in W (random forcing is
bounding). By compactness the finite s whose value meets D_k at *all* y are dense, and they are in W. A set of W
which is not meagre has an x that meets all of them. aleph1 points y suffice (countable parts of kappa).

Interface (kappa in M, omega in kappa; h1 : aleph1 contained in kappa; hk1 : M injects kappa into aleph1):
- `randomPoset_meagreUniformityEqAleph1In M hk hw hG hk1 h`: non(M) = aleph1 passes to M[G]. No h1: also kappa = omega.
- `OmegaOneRandom.small_values`: non(N), cov(M), s, t are aleph1 in M[G]; `existsSierpinskiSetIn`. Any ground model.
- `invariantValues_of_not_bounding` (b > aleph1, no Borel conjecture in M): `InvariantValues N true true true false true false false`.
- `invariantValues_of_uniformity` (non(M) = aleph1 < d in M): `InvariantValues N true false true false false false false`.
- `invariantValues_of_dominating` (d = non(M) = aleph1 in M): all aleph1; the partition (last Bool) is an argument, from part 16.
- `hasInjectionIn_aleph1_self`: hk1 for kappa = aleph1.
- `exists_eq_pointFilter`: each generic G for random reals is `pointFilter M hk hw x`, so `RandomColumns` applies to each G.
- `meagreUniformityEqAleph1In_of_reading`: transfer for any bounding extension whose reals are read continuously from a
  small family of points.
Gap: with b = aleph1 alone (non(M) > aleph1 = b in the ground model) non(M) of M[G] is not decided here. cov(N) is not treated.
## Part 16: partition kept. DONE (builds with --wfail, no sorry, standard axioms asserted)

Folder `lean/TopologyByExample/Wip/OmegaOneRandom/`: `Fans`, `FanName`, `FanRandom`, `FanIterate`.

Idea: replace points of the extension by *fans* (`PartitionTight.IsFan C Ω T`, T a set of numbers
`pair j c`, c the code of a finite list of strings): for each b in Ω and each j some list of level j avoids b;
any two choices of a list for each level from 3 on are hit by one string. `NoFan W C Ω`: no fan in `reals W`.
Points give fans, so NoFan implies covered. NoFan is what random forcing preserves.

Interface (W any transitive model, M a CTM):
- `noFan_of_meets (hΩ : {b | b ∈ Ω}.Countable) (hne : ∃ b, b ∈ Ω) h : NoFan W C Ω`, h = hypothesis of
  `closedPartitionIn_of_meets` (each positive tree S of W has ℓ, w₀ with `ℓ.Covers C Ω`, `Meets C ℓ S w₀`).
- `NoFan.covered`; `NoFan.closedPartitionIn hC hΩ hd hΩ1 : ClosedPartitionIn W`.
- `MeasureRep.noFan m hC hΩ h hG : NoFan (M.extend P hG).carrier C Ω` (any poset with a measure
  representation; iterable), `MeasureRep.closedPartitionIn_of_noFan m hccc ...`.
- `randomPoset_noFan`, `randomPoset_closedPartitionIn_of_noFan`, `randomPoset_closedPartitionIn_of_meets`
  (any κ with ω ⊆ κ, so also κ = ℵ₁).
- `noFan_iterate`: same hypotheses as `covered_iterate`, conclusion NoFan in M[G].
- `PartitionQSet.Lines.noFan`, `Lines.closedPartitionIn_random`: same hypotheses as `Lines.closedPartitionIn`;
  the second one adds random reals (any κ ⊇ ω of M[G]) after the iteration.
- `exists_forces_isFan`: a fan of M[G] has a name which some p in G forces to be a fan.
`Line.Covers C Ω ℓ` speaks of all functions ℕ → Bool of the universe, not of a model, so one proof serves every
extension; there is nothing to transfer.

How to use for another forcing: show that each positive tree in M[G] meets a covering line (then
`noFan_of_meets`), or that the forcing preserves lines (then `Lines.noFan`); then `randomPoset_*`.

## Rows (23 Dec 2026). DONE: `lean/TopologyByExample/Wip/OmegaOneRandom2/`
All build with --wfail, no sorry, standard axioms asserted. Ground models W: `Wip/RandomTrees5/{Frame,Models}` (other worker).
- `Common`: `exists_randomAleph1_noTree W hI hc hp hv power` (from the principle for directed ideals, c = aleph2 < 2^aleph1 in W
  and the `InvariantValues` of the random extension to the full profile without Souslin trees, with DP); `exists_randomAleph2_noTree`
  (the same with aleph2 random reals, with LS, DP, NE, no Miller principles); `randomAleph1_continuum`,
  `randomAleph1_not_powerAleph1EqContinuumIn`, `randomAleph2_values_of_dominating`.
- `Rows` (each for power = false and true): 12P S and 12 S with aleph1 random reals (DP); 11P S and 11 S with aleph2 random reals (LS, DP).
- 6B S (Laver) with aleph2 random reals is in `Wip/NarrowRows2/NoTreeRow.lean` (other worker); not repeated here.
- 10 S (Miller) belongs to the worker of `Wip/RandomTrees4`. No T row is listed by gap.py for a random last step
  with ~A, ~N, ~L or ~K: random reals at the end destroy uncountable Q-sets and give D, and all T rows with D and E have ~A, ~N in Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

## Rows with ~B, no Souslin tree and cov(M) > aleph1 (cells 8, 7, 5, 1): not reachable by these parts

* Every row asked for (8, 7, 5 S) has R: cov(M) > aleph1. After omega_1 or more random reals over any
  ground, aleph1 of them form a non-null set, so cov(M) <= non(N) = aleph1 (Rothberger) and R fails. So no
  model with random reals at the end has one of these profiles. (PAPER, standard; not checked in Lean.)
* Cohen reals over an ideal ground give a Souslin tree, so they give T rows only.
* CapturingPrinciple implies cov(M) = aleph1 (fan-no-tree.md 5.1), so it does not serve these rows either.
* Sources on paper: property-B-9.md 1.4, 1.7 (8, 7 S Q), property-B-10.md 1.4, 1.5 (5, 1 S Q and plain), 2.5
  (5, 7, 8, 1 S power). Finite supports, permutation posets and finite colouring posets P_T of trees, with
  the induction ML(b) (HS, Q, B1) and (CC0).
* Wip/RandomSplitting3 (StrongIn) has steps for Cohen, jointly linked posets and limits. For P_T there is none.
  property-B-9.md, section 1: preservation of SC*(A) under P_T is not known (property-B-8.md 4.1 is wrong).
  `newBranch_strongIn` and `cohenStep_strongIn` also assume centred iterands, which P_T need not be.
* Attempt on P_T (GUESS): one wants finitely many pairwise compatible p_u whose u strike all traces. Even if
  each large set of u contains, for finitely many traces, one u struck by all of them, choices from different
  cones of the tree need not cover: with traces in a product of Cantor spaces and cone i giving only proper
  clopen conditions on coordinate i, no finite choice with one u from each cone covers. So the argument needs
  more than the covering property and the ccc; this does not refute preservation.
