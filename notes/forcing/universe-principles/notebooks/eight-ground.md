# Notebook: ground model and the family J (items 1 to 5 of eight-check-1.md, section 4)

> This records the first attempt at the eight models. Its Lean files, `Wip/EightModels`, have been removed. The
> proofs which replaced them are described in [the notes on the eight models](../../eight-models/lean.md).

Lean goes to `lean/TopologyByExample/Wip/EightModels/Ground/`. Started 23 December 2026, 04:00 UTC.

## What exists and is reused

* Item 1: `exists_ctm_model5a_full` (`Forcing/Examples/SigmaCentredPart1.lean`) already gives one CTM with CH, `DiamondIn`,
  a binary Souslin tree and 2^aleph1 > aleph2. So item 1 is a corollary (the referee's "diamond there is new" is too pessimistic).
* Arithmetical closure: `PartitionTight/Arithmetic.lean` (`ArithClosed`, `Ar`, tactic `arith`), `PartitionTight/Uniform.lean`
  (`UAr`, tactic `uarith`, `arithClosed_reals`, `mem_reals`), `PartitionTight/Row.lean` (`Ar.exists_seq`: recursion on omega).
* Recursion of length omega_1 on reals: `RandomGuess/Recursion.lean` (under CH), pattern for the version with diamond.
* `PartitionTight/Stage.lean`, `System.lean`: pattern "stage relation is arithmetical + stage exists + recursion".

## Design of item 3 (differs from the note in form only)

* Trees are `Set (List Bool)`. The product is the finite-support power J^(omega): functions `Nat -> tree`, almost all entries the full
  tree. J^l is the part with support in l.
* A family is `A : Nat -> Nat -> Set Str` (row k = a tuple; an entry can be empty, then the row is dead). A real codes it directly by its
  trees, so no renaming between stages.
* Section of A at coordinate i by a point u: entry i of row k becomes full if u is a branch of it, empty otherwise.
* All requests come from the diamond sequence: H : omega_1 -> reals is guessed at a stationary set of stages as a *set of rows*.
  A dense set D is guessed through d_beta in D compatible with p_beta, for an enumeration (p_beta) of J^(omega).
  A request for a point below T, or for the Sacks property, is a constant H. So no CH enumeration is needed, and permanent
  incompatibility need not be sealed separately (it follows from the main statement applied to {q : q misses p and p'}).
* Sacks property in a form that is absolute: q <= p, F_j finite of size <= h j, and every finite tuple of nodes of q lies in the box of a
  row k in F_j of A_j.

## Files planned (lines estimated)

| File | Content | Lines |
|---|---|---|
| Base | item 1 | 40 |
| Numbers | item 2: tower e_r, m_j, widths | 250 |
| Trees | perfect trees, compatibility, predense families, sections | 250 |
| Point | the generic point of a stage | 250 |
| FusionStep, Fusion | the fusion that adds trees | 700 |
| Recursion | recursion with diamond on reals | 250 |
| Stage | the stage relation is arithmetical, stages exist | 400 |
| System | J, U: ccc, joint genericity, Sacks | 400 |
| Poset | the same as `ForcingPoset`, `HasCCC`, submodels | 400 |

## Log

* 04:25 UTC. Built with `--wfail`: Numbers (item 2 complete, with primitive recursiveness), PerfectTrees, GenericPoint
  (`exists_genericPoint`), FusionStep, Fusion, FusionExists (`exists_fusion`; T, F arithmetical in the data).
* Changed design of the recursion: the diamond sequence guesses *sets of reals* D through the injection iota : reals -> omega_1
  (D_alpha guesses {iota S : S in D}); row (1,n) of G_alpha runs through {S in D : iota S < alpha}. No coding of omega_1 x omega needed.
  ccc at stage alpha: use `isClubIn_closedUnder_omega_prod` for the club of alpha such that each tuple over U_beta (beta<alpha)
  has a common extension with some d in D, iota d < alpha, in the trees of U_gamma, gamma<alpha.
* Stage relation: rows (0,n) of G = earlier U_beta or empty; index trees JI G a and families SI G m totally (full tree/full family for
  dead indices) so that everything is a sequence N -> ... . U codes: (0,r,t) trees, (1,(m,k,i),t) families, (2,s) point, (3,i,t) new
  trees, (4,j,F) rows chosen for the Sacks property.

* 05:15 UTC. **Items 1, 2, 3 are proved**, all files built with `--wfail`. Order of the files: Numbers | PerfectTrees, GenericPoint, FusionStep,
  Fusion, FusionExists, Stage, StageExists, DiamondRecursion, System, Sealing, Power | Base.
* What later items use (namespace `Forcing.EightModels`), for `H : IsSystem V ι r G U` (exists under diamond: `exists_isSystem`; ground model: `exists_ground`):
  `AllTrees V U` (= J), `pt U α` (the points, `H.pt_injective`), `H.power n : ForcingPoset V` (= J^n; conditions are codes `natSet S`, `mem_power`,
  `power_le_iff`, `power_compat_iff`), `H.hasCCC_power`, `H.exists_sealed_power` (countable predense subset, and joint genericity after a stage),
  `H.exists_pt`, `H.exists_bound_of_not_compat`, `H.exists_sacks`, `H.exists_club` (reflection), `H.exists_set` (sets of reals defined from U).
* Next: item 4 (section property and localization with Borel codes; persistence under countably closed forcing), then item 5.
  First steps: the set {(α, code of pt U α)} in V; names for reals in J^n as countable sequences of predense sets, read at tuples of points.

## Design of item 4 (05:20 UTC)

* No codes. In a model `N` the Borel subsets of a set `Y ∈ N` of reals are the least σ-algebra of `N` on `Y` containing `{z : k ∈ z}`: a set
  `borelIn N Y ∈ N`, induction for properties definable over `N`. A test on tuples over `U` is a Borel set of codes `tcode l n` (length and number,
  points as rows); the class satisfies all closure properties of part L's `TestClass` (`Trees/TestClass.lean`); only `sect` and `tuple` need the section property.
* In `V`: normal form `NF c m n β B`: for `x` of `m` different points of index `> β` there is a box `S ∋ x` from `Trees U β` such that `(x' ++ c, n) ∈ B` has the
  same truth value for all such `x'` in `S`. Proved by induction on `B`; union step = sealing of a dense set, with `c, m, n` fixed (no closure needed there).
* Section property and localization: one closure point `α*`; `D = {x_β : β < α*}`. Localization: the slalom of a box is the set of values taken on it (no names).
* Persistence: only `borelIn N Y ∩ ... ⊆ borelIn V Y`, which holds as soon as `N` has no new ω-sequences of old sets.
* Files: Borel | Tests | NormalForm | SectionGround | LocalizeGround | Persist.

* 06:20 UTC. **Item 4 is proved**, files: Borel | Tests | Points | NormalForm | SectionGround | LateValues | LocalizeGround | Persist. Main results: `IsSystem.exists_locConst` (Borel tests are locally
  constant at late points), `IsSystem.sectionProperty`, `IsSystem.localizes`, `NoNewSeqs`, `noNewSeqs_extend`, `IsSystem.testClass_of_noNewSeqs`, `IsSystem.localizes_of_noNewSeqs`.
* Next: item 5 is being done by L in `Trees/` (Choices, ChoiceStep; plan section 7, L 05:40). For G remain: real codes for Borel sets (`B ∈ borelIn W Y` iff a real `c` ...), so that the task of a stage is a formula
  with quantifiers over numbers, reals and ground sets; ask the coordinator who proves the rest of `Phi` (plan section 7, "G to I").

## Wrap-up, 2026-12-23

- **G, 2026-12-23, state at the wrap-up.** Built with `--wfail`: `Ground/Codes.lean` (`mem_tests_iff`: tests = relations with real codes; `exists_isCode_of_mem_borelIn`, `exists_borel_of_isCode`) and
  `Ground/Formula.lean` (`Expr Y R`, closure rules `Expr.not/and/or/imp/iff/comp/prim/ex/all/mem/memPar/dist/exReal/allReal/setDist/ground`; `exists_isParams`: the parameters `pi`; `Expr.exists_fm`: the formula `phi : Fm` for the environment of `stageEnv`).
  **Not done:** (a) the property of the ultrafilter written as an `Expr` ("if `par` is a real which is the graph of a function, then (i), (ii), (iii)" of L's entry of 06:40; ground sets: `tspace P`, slaloms with rows of width `a`, both in the ground model);
  (b) `Solvable` from L's `exists_ultrafilter` with it; (c) items 13, 14: `SectionProperty` and `Localizes` in `N[G_j]`. Without (c) `Solvable` has no hypotheses to use.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
