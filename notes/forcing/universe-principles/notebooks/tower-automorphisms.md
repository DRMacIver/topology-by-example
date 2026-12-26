# Notebook: tower automorphisms (cell 7, T row) in Lean

Files: `lean/TopologyByExample/Wip/TowerAutomorphisms/`. Paper proof: `axioms-check-11.md`, section 6. The Lean
proof simplifies it as follows (checked on paper only, except where a Lean file is named).

- All coordinates of the iteration are tower coordinates; the level of a promise is any stage ζ, and it speaks
  about V[G_{ζ+1}]. Cohen reals over V[G_η] come from the tower forcing itself. Free iterands could be put in as
  products Q(S_β) × R_β.
- No set of cuts: a tower element is a permutation of ω, its cuts are the m with F''m = m. Exchange: compose with
  a transposition of two points of one atom in different irreducible blocks.
- A promise is a pair (ζ, ν) of the ground model, ν a name for a real over P_{ζ+1}. A coding `D : Code` of (stem,
  finite set of promises) by ω1, at all stages, lies in the ground model (needs CH there).
- Normal condition: all stems of one height n, one finite list L of promises, all levels of L in the support,
  promises at γ = members of L of level < γ. The tower permutation is the union of stems of normal p in K.
- `Rel` = order of a stage; the book comes from `IndependentSplitting.exists_generic_book`.

Lemmas, by induction on the stage, assuming earlier stages are good:
1. Normal lemma: K generic, p in K normal: p(γ) is active, F_γ is injective, F_γ follows F_ζ on ev ν from n on.
   The witness for activity is the predecessor of γ in dom p.
2. Order criterion: coordinatewise Rel gives ≤.
3. Density of normal conditions of large height with large support.
4. Merge (Lemma M): p, r normal of heights k ≤ n, G a stem of height n with cut k; t has domain the union, stem
   r(γ) on dom r, p(γ) ∪ G|[k,n) on dom p \ dom r, list L_p ∪ L_r. Hypotheses in the Lean statement.
5. ccc (hence Good): uncountably many conditions; Δ-system of supports; μ = max of the root below η; z below two
   restrictions to μ+1; r⁺ = merge of z and p_ξ'; merge with p_ξ, G = common top stem.
6. Souslin tree: run 1–5 over N = M[b0] with the same book and coding; so the iteration is ccc in M[b0].
7. Theorem Z (Catches at η+1 from μ+1): same merge, with G from the stem of μ and extra promises (μ, ν*_l) for
   the ultrafilter limits of the reals of promises of level ≤ μ.

Later: b = s = ℵ1 from Catches, cov(M), non(M) > ℵ1, the automorphism and not AutomorphismsInducedIn, the ZFC
theorem that this refutes Tr, ground model, joint theorem; plain row by the collapse.

## Status (2026-12-23)

Built with `lake build --wfail` (namespace `TopologyByExample.Forcing.Tower`), final theorems axiom-clean:

- `Stems`, `Normal`, `Order`, `Chain`, `Formula`, `Meaning`: stems, `Code`, `Code.Ok`, normal conditions, the
  order `Rel` and its internal definition, items 1 and 2.
- `Exists`: `exists_book`. `Dense`: `exists_normal_le` (3). `Merge`: `merge` (4). `Amalgam`, `Pairs`, `Good`:
  `good` (5), for every countable transitive model with the coding.
- `Coding`: `exists_code`, under CH a coding with `Code.Ok` and `Code.Full` (every countable name of a real over
  P_{ζ+1} is a promise; needed for item 7).
- `Larger`: `Larger M N` (same ω1, ω2), the two iterations have the same order (`Larger.le_iff`), `prod_hasCCC`,
  `keeps_souslin` (6), and the summary theorem `exists_tower`.

Paper only: item 7 and everything under "Later". Next: item 7. Its plan: U = covered indices, p_ξ ≤ p₀ normal
forcing r_{e_ξ} ⊆ U; Δ-system, μ = max of the root; `exists_generic_unbounded` gives K₀ for P_{μ+1}; Catches in
N[K₀] gives e with spine σ; choose ξ_j with σ(j) ∈ r_{e_{ξ_j}}; add to p_ζ the promises (μ, ν*_l), ν*_l the
ultrafilter limits of the reals of promises of level ≤ μ; then `merge` far out. Limits by `catches_limit`; stage 0
by `Coloured` and `catches_succ`.

## Status 2026-12-23 (later): Theorem Z is in Lean

New files in `lean/TopologyByExample/Wip/TowerAutomorphisms/`: `Names`, `Extend`, `Limit`, `Covers`, `Thin`, `CatchStep`, `Catching`, `BoundingSplitting`. All build with `--wfail`, no sorry, standard axioms only. Lint and pytest not run.
- `catchesLabelled_tower`: Theorem Z with labels, for every stage. `catches_tower`: without labels. `bounding_splitting_eq_aleph1`: b = s = aleph1 over a model of CH.
- The two corrections of `axioms-check-18.md` to the plan for item 7:
  1. `merge_top` takes G = the stem of r(eta), as required. (This replaces "G from the stem of mu" above.) Every member of the uniform set has eta in its support, so the case "eta not in the root" does not arise.
  2. Different xi_j are not needed. If the sequence p_j is constant (= a) on a set in the ultrafilter, then a and the prescribed p in A have a common extension (`exists_common_below` for a and p with the limit promises), and it forces e into the covered set. Otherwise each member of A is excluded on a set in the ultrafilter, and finitely many exclusions suffice.
- One Delta-system serves all cofinalities (`Thin`); the limit stages use the lemmas of `RandomTreeIteration/Labels`.
- Next: cov(M), non(M); the nontrivial automorphism and its principle; the row theorems.
  X D ~C Hu Me R M E ~Z O ~Pa has set()
  X D ~C Hu Me ~R M E Z O ~Pa has set()
  X D ~C Hu Me ~R M E Z ~O ~Pa has set()
  X D ~C ~Hu Me R M E ~Z O ~Pa has set()
  X D ~C ~Hu Me R ~M E ~Z O ~Pa has set()
  X D ~C ~Hu Me ~R ~M E ~Z O ~Pa has set()
  X D ~C ~Hu ~Me ~R M E ~Z O Pa has set()
  X D ~C ~Hu ~Me ~R M E ~Z O ~Pa has set()
  X D ~C ~Hu ~Me ~R M E ~Z ~O ~Pa has set()
  X D ~C ~Hu ~Me ~R ~M E ~Z O Pa has set()
  X D ~C ~Hu ~Me ~R ~M E ~Z O ~Pa has set()
  X D ~C ~Hu ~Me ~R ~M E ~Z ~O ~Pa has set()
  X ~D ~C Hu Me R M E ~Z O ~Pa has set()
  X ~D ~C Hu Me ~R M E Z O ~Pa has set()
  X ~D ~C Hu Me ~R M E Z ~O ~Pa has set()
  X ~D ~C Hu Me ~R M E ~Z O ~Pa has set()
  X ~D ~C Hu Me ~R M E ~Z ~O ~Pa has set()
  X ~D ~C ~Hu Me R M E ~Z O ~Pa has set()
  X ~D ~C ~Hu Me R M E ~Z ~O ~Pa has set()
  X ~D ~C ~Hu Me ~R M E ~Z O ~Pa has set()
  X ~D ~C ~Hu Me ~R M E ~Z ~O ~Pa has set()
  ~X D ~C Hu Me R M E ~Z O ~Pa has set()
  ~X D ~C Hu Me R M ~E ~Z O ~Pa has set()
  ~X D ~C Hu Me R M ~E ~Z ~O ~Pa has set()
  ~X D ~C Hu Me ~R M E Z O ~Pa has set()
  ~X D ~C Hu Me ~R M E Z ~O ~Pa has set()
  ~X D ~C Hu Me ~R M ~E Z O ~Pa has set()
  ~X D ~C Hu Me ~R M ~E Z ~O ~Pa has set()
  ~X D ~C Hu Me ~R M ~E ~Z O ~Pa has set()
  ~X D ~C Hu Me ~R M ~E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu Me R M ~E ~Z O ~Pa has set()
  ~X D ~C ~Hu Me R M ~E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu Me R ~M ~E ~Z O ~Pa has set()
  ~X D ~C ~Hu Me R ~M ~E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu Me ~R M ~E ~Z O ~Pa has set()
  ~X D ~C ~Hu Me ~R M ~E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu Me ~R ~M ~E ~Z O ~Pa has set()
  ~X D ~C ~Hu Me ~R ~M ~E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu ~Me ~R M E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu ~Me ~R M ~E ~Z O Pa has set()
  ~X D ~C ~Hu ~Me ~R M ~E ~Z O ~Pa has set()
  ~X D ~C ~Hu ~Me ~R M ~E ~Z ~O Pa has set()
  ~X D ~C ~Hu ~Me ~R M ~E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu ~Me ~R ~M E ~Z ~O ~Pa has set()
  ~X D ~C ~Hu ~Me ~R ~M ~E ~Z O Pa has set()
  ~X D ~C ~Hu ~Me ~R ~M ~E ~Z O ~Pa has set()
  ~X D ~C ~Hu ~Me ~R ~M ~E ~Z ~O Pa has set()
  ~X D ~C ~Hu ~Me ~R ~M ~E ~Z ~O ~Pa has set()
  ~X ~D C Hu Me R M ~E ~Z O ~Pa has set()
  ~X ~D C Hu Me R M ~E ~Z ~O ~Pa has set()
  ~X ~D ~C Hu Me R M ~E ~Z O ~Pa has set()
  ~X ~D ~C Hu Me R M ~E ~Z ~O ~Pa has set()
  ~X ~D ~C Hu Me ~R M E Z O ~Pa has set()
  ~X ~D ~C Hu Me ~R M E Z ~O ~Pa has set()
  ~X ~D ~C Hu Me ~R M E ~Z O ~Pa has set()
  ~X ~D ~C Hu Me ~R M E ~Z ~O ~Pa has set()
  ~X ~D ~C Hu Me ~R M ~E Z O ~Pa has set()
  ~X ~D ~C Hu Me ~R M ~E Z ~O ~Pa has set()
  ~X ~D ~C Hu Me ~R M ~E ~Z O ~Pa has set()
  ~X ~D ~C Hu Me ~R M ~E ~Z ~O ~Pa has set()
  ~X ~D ~C ~Hu Me R M E ~Z ~O ~Pa has set()
  ~X ~D ~C ~Hu Me R M ~E ~Z O ~Pa has set()
  ~X ~D ~C ~Hu Me R M ~E ~Z ~O ~Pa has set()
  ~X ~D ~C ~Hu Me ~R M E ~Z ~O ~Pa has set()
  ~X ~D ~C ~Hu Me ~R M ~E ~Z O ~Pa has set()
  ~X ~D ~C ~Hu Me ~R M ~E ~Z ~O ~Pa has set()

## For importers (ad24, a419)

**Abstract form of the automorphism theorem (for ad24).** `Wip/TowerAutomorphisms/PermTower.lean`:
`structure PermTower V T f W` with `T ∈ V` a set of ordinals (linearity of ∈), `f : ZFSet → Equiv.Perm ℕ`,
`W : ZFSet → Set (Set ℕ)` (the reals of the stage), fields `definable`, `arith` (`ArithClosed (W ζ)`),
`sub`, `perm_mem` (f ζ ∈ W ζ), `coherent` (ζ ∈ ζ', x ∈ W ζ), `covers`, `escapes` (each g of V lies in some
W ζ with g (f ζ i) < i infinitely often). Conclusion `PermTower.nontrivialAutomorphismIn`. No iteration is
mentioned. `Automorphism.lean` checks the fields for the original iteration (`exists_small`,
`exists_permTower`, `nontrivialAutomorphismIn_tower`); `Permutations.lean` has the tower facts
(`exists_definable_tow`, `tow_mem_stage`, `exists_perm`, `coherent`, `exists_stem`, `exists_stage_of_small`).


- **Principle.** `Wip/TowerAutomorphisms/Principle.lean` (no `OpenProblems` import):
  `SetTheory.LiftsOrderAut`, `SetTheory.NontrivialAutomorphism`, `Forcing.NontrivialAutomorphismIn M`,
  with `NontrivialAutomorphismIn.exists_sentence`, `.univ_iff`, `.nonempty_consistentWithZFC`.
- **Rule against Tr.** `Wip/TowerAutomorphisms/NotTr.lean` (imports `OpenProblems`):
  `SetTheory.NontrivialAutomorphism.not_tr`, `Forcing.NontrivialAutomorphismIn.not_tr`.
- **Souslin trees (a419).** Every stage of the tower keeps every binary Souslin tree of the ground model:
  `Tower.keeps_souslin` in `Forcing/TowerAutomorphisms/Larger.lean`, also a clause of `exists_tower` there.
- **`Escapes` (a419).** No lemma that tower stages keep `EscapeData.Escapes`. What is proved is the labelled
  catching property, `Tower.catchesLabelled_tower` (`Catching.lean`). `Escapes` gives it through
  `Escapes.catchesLabelled_runs` (private, `Forcing/RandomTreeIteration/QSet.lean`); the converse is not proved.

## Status: both rows of cell 7 with a Souslin tree are done

All files are in `lean/TopologyByExample/Wip/TowerAutomorphisms/` and build with `--wfail`.

- `Follow`, `Swap`, `Step` (`exists_stem_mem`: genericity of the stage β + 1 for sets of codes).
- `PermTower` (abstract automorphism theorem), `Permutations` (tower facts, `exists_stem`), `Automorphism`.
- `Generic`: `exists_match`, `exists_match_lt`, `exists_cohen`. `Category`: `not_meagreCovering_tower`,
  `not_meagreUniformity_tower`.
- `Rows`: `SameReals.nontrivialAutomorphismIn` (a last step without new reals keeps the automorphism),
  `exists_tower_tree power`, and the joint theorems `exists_nontrivialAutomorphism_power_tree` (T, 2^ℵ₁ > 𝔠) and
  `exists_nontrivialAutomorphism_tree` (T, 2^ℵ₁ = 𝔠, no uncountable Q-set).

## Status: cell 7 with an uncountable Q-set is done (T and S)

Files in `lean/TopologyByExample/Wip/TowerAutomorphisms2/`, namespace `MixedTower`: tower forcings at the stages in
`D.T` (limit stages), free iterands at the successor stages. The folder contains its own copy of the base of
`Wip/MixedTowers` and must not be imported together with it. All build with `--wfail`.

- **Wide promises.** A promise of level ζ in T uses names of the whole stage up to the next stage of T. This is
  what Theorem Z needs; fields `closed` and `prev` of `Code.Ok`, and `Pairs.IsRootStage`.
- **Theorem Z.** `Limit`, `Thin`, `Extend`, `Covers`, `CatchStep`, `Catching`: `catchesLabelled_extend` for free
  stages which are clustered, linked with labels, or settling (`TemperedAt`). r and E lie in the ground model.
- `Fills`: `exists_amalgam_family` (common part of the filling and the Souslin arguments).
- `Keep`: `prod_hasCCC_tower`, `prod_hasCCC`, `keeps_souslin` (free stages σ-centred).
- `Category`: `not_meagreUniformity`. `Nice`: `exists_nice_book` (GCH; all nice relations are used).
- `QSetRows`: `exists_nontrivialAutomorphism_qset sh` for `withQSet true false true true true false false sh`.

## Open: the other rows

- **7 S plain.** No uncountable Q-set needs `catchesLabelled_extend` for r, E in the extension by a stage γ. Plan
  (not checked): take μ₀ in T above γ, put μ₀ in all supports, so that the root stage is above γ, and state `Covers`
  relative to the generic of the root stage. 7 power S: no method and no paper entry.
- **3 Q T, Q S.** Plan (not checked): an increasing family f_ξ is unbounded with labels iff the relation
  {(ξ,(n,v)) : v ≤ f_ξ(n)} catches the sets {n} × ω, n ≥ k. So the tower stages keep it by `catchesLabelled_tower_succ`
  and the ultrafilter stages by `Forcing/CanjarQSet` (`unbounded_extend`). Needed: a book with both kinds of free
  stages.
- **3 plain T, power T.** The same over CH only: `exists_book` with GCH has to be replaced by a definable choice.
- **5 plain T, power T.** 𝔰 = ℵ₁ comes from the symmetry argument of `Forcing/HechlerSplitting`; not looked at with
  tower stages.

## Cell 3 (Wip/TowerAutomorphisms3), state at the wrap-up

Done: `exists_nontrivialAutomorphism_qset_largeSplitting (sh : Bool)` in `CanjarQSetRows.lean`, that is 3 Q T
and 3 Q S. Books: `GuessBook`, `FreeBook`, `NiceBook`, `CanjarBook`; `Unbounded.lean` keeps the labelled family.

Not started in Lean, plan for 3 T (plain and power):
- `exists_isGround power` gives `M0`; add `aleph1` Cohen reals to get `M`; `IsGround.treeBase` needs a version for
  this step (proof as in `treeBase_of_ccc`, but with CH in `M`; `ccc_small_preserves_gchIn` for plain,
  `power_le_of_extension` for power); then `TreeBase.hasTrees` for the iteration over `M`.
- `exists_labelled_family` and `exists_canjar_book` (CH suffices), `unbounded_extend`, `keeps_souslin` as in the Q
  rows, with ultrafilter stages at all free stages.
- cov(M) > aleph1: a mixed version of `Tower.not_meagreCovering_tower` (from `Tower.exists_cohen`) is missing;
  the ultrafilter stages here are used with `Q = {0}` and give no Cohen real.
Then 7 S plain: see the plan above (unchecked).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
