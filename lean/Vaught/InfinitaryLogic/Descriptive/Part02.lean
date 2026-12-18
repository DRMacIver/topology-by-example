/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Descriptive.Part01
public import InfinitaryLogic.Lomega1omega.All
public import Mathlib.Basic.Finite.Sum
public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Logic.Small.Basic
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# `InfinitaryLogic.Descriptive.Part02`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Descriptive.ModelClassStandardBorel
section _Consolidated_001

/-!
# Standard Borel Structure on the Model Class

This file shows that `ModelsOf φ` (the set of coded ℕ-models of an Lω₁ω sentence φ)
inherits `StandardBorelSpace` as a measurable subspace of the structure space.

## Main Results

- `modelsOf_isClopenable`: `ModelsOf φ` is clopenable (admits a finer Polish
  topology making it clopen).
- `modelsOf_standardBorel`: The subtype `↥(ModelsOf φ)` is standard Borel.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- `ModelsOf φ` is clopenable in the structure space: there exists a finer Polish
topology making it both open and closed. This follows from `ModelsOf φ` being
measurable in a Polish + Borel space. -/

theorem modelsOf_isClopenable (φ : L.Sentenceω) :
    PolishSpace.IsClopenable (ModelsOf φ) :=
  (modelsOf_measurableSet φ).isClopenable

/-- The subtype of coded ℕ-models of φ is standard Borel: it inherits a
standard Borel structure as a measurable subspace of the standard Borel
structure space. -/

instance modelsOf_standardBorel (φ : L.Sentenceω) :
    StandardBorelSpace ↥(ModelsOf φ) :=
  (modelsOf_measurableSet φ).standardBorel

/-- The space of coded ℕ-models of φ, as a standard Borel space. -/
abbrev ModelSpace (φ : L.Sentenceω) := ↥(ModelsOf φ)

end Language

end FirstOrder

end

end _Consolidated_001

-- Source: InfinitaryLogic.Descriptive.PolishAction
section _Consolidated_002

/-!
# The Polish logic action of `S∞` on the structure space (issue #27, commit 3)

The capstone: the algebraic action of `S∞ = Equiv.Perm ℕ` on `StructureSpace L` (from
`LogicAction.lean`) is **jointly continuous** for the pointwise topology on `Equiv.Perm ℕ`
(`PermPolishGroup.lean`) and the *existing* product topology on `StructureSpace L`
(`Topology.lean`) — packaged as a `ContinuousSMul` instance. Together with the Polish structures
already in place this exhibits `StructureSpace L` as a **Polish `S∞`-space**.

## Main results

- `FirstOrder.Language.continuous_smul_action` and the `ContinuousSMul` instance: the action
  `(σ, c) ↦ σ • c` is jointly continuous. No countability or relationality hypothesis is needed.
- `FirstOrder.Language.isPolishSInftySpace`: under `[Countable (Σ l, L.Relations l)]`,
  `StructureSpace L` is a Polish `S∞`-space — `Equiv.Perm ℕ` is a Polish topological group,
  `StructureSpace L` is Polish, and the action is continuous.

## Design

Joint continuity factors coordinatewise, exactly as anticipated: for a fixed relation query
`⟨R, v⟩`, the value `(σ • c) ⟨R, v⟩ = c ⟨R, σ⁻¹ ∘ v⟩` reads `c` at a query whose tuple depends on
`σ` through the finitely many *continuous* evaluations `σ⁻¹ (v i)`. On the clopen neighborhood where
those are frozen, the map reduces to a single continuous evaluation of `c`. The countability
hypothesis for Polishness of `StructureSpace L` lives only in the final packaging — never on the
action, the algebra, or the orbit equivalence.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Topology Filter

namespace FirstOrder.Language

variable {L : Language.{0, 0}}

/-- **Per-query continuity.** For a fixed relation query `⟨R, v⟩`, the map
`(σ, c) ↦ (σ • c) ⟨R, v⟩` is continuous: near `(σ₀, c₀)` the tuple `σ⁻¹ ∘ v` is frozen at
`i ↦ σ₀⁻¹ (v i)` on a clopen neighborhood, where the map is the single evaluation `c ↦ c ⟨R, m⟩`. -/
theorem continuous_smul_query (R : Σ l, L.Relations l) (v : Fin R.1 → ℕ) :
    Continuous (fun p : Equiv.Perm ℕ × StructureSpace L => (p.1 • p.2) ⟨R, v⟩) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨σ₀, c₀⟩
  set m : Fin R.1 → ℕ := fun i => σ₀⁻¹ (v i) with hm
  have hcont : ContinuousAt (fun p : Equiv.Perm ℕ × StructureSpace L => p.2 ⟨R, m⟩) (σ₀, c₀) :=
    ((continuous_apply (⟨R, m⟩ : RelQuery L)).comp continuous_snd).continuousAt
  refine hcont.congr ?_
  have hmem : ∀ i : Fin R.1,
      {p : Equiv.Perm ℕ × StructureSpace L | p.1⁻¹ (v i) = m i} ∈ 𝓝 (σ₀, c₀) := by
    intro i
    have hopen : IsOpen {p : Equiv.Perm ℕ × StructureSpace L | p.1⁻¹ (v i) = m i} :=
      (isOpen_discrete ({m i} : Set ℕ)).preimage
        ((NatPerm.continuous_inv_apply (v i)).comp continuous_fst)
    exact hopen.mem_nhds (by simp only [Set.mem_ofPred_eq, hm])
  filter_upwards [Filter.iInter_mem.mpr hmem] with p hp
  simp only [Set.mem_iInter, Set.mem_ofPred_eq] at hp
  have hmw : (⇑p.1⁻¹ ∘ v) = m := by funext i; exact hp i
  show p.2 ⟨R, m⟩ = (p.1 • p.2) ⟨R, v⟩
  rw [logicAction_apply, hmw]

/-- **Joint continuity** of the logic action `(σ, c) ↦ σ • c`. -/
theorem continuous_smul_action :
    Continuous fun p : Equiv.Perm ℕ × StructureSpace L => p.1 • p.2 := by
  apply continuous_pi
  intro q
  obtain ⟨R, v⟩ := q
  exact continuous_smul_query R v

/-- The logic action of `S∞` on `StructureSpace L` is jointly continuous. -/
instance instContinuousSMulPermStructureSpace :
    ContinuousSMul (Equiv.Perm ℕ) (StructureSpace L) :=
  ⟨continuous_smul_action⟩

/-- **Packaged Polish `S∞`-space.** For a countable relational vocabulary, `StructureSpace L` is a
Polish `S∞`-space: `Equiv.Perm ℕ` is a Polish topological group, `StructureSpace L` is Polish, and
the logic action is jointly continuous. The countability hypothesis appears here and nowhere
upstream — the action, its `MulAction` laws, and the orbit/isomorphism identification are all
hypothesis-free. -/
theorem isPolishSInftySpace [Countable (Σ l, L.Relations l)] :
    PolishSpace (Equiv.Perm ℕ) ∧ IsTopologicalGroup (Equiv.Perm ℕ) ∧
      PolishSpace (StructureSpace L) ∧ ContinuousSMul (Equiv.Perm ℕ) (StructureSpace L) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

end FirstOrder.Language

end

end _Consolidated_002

-- Source: InfinitaryLogic.Descriptive.StructureIsoSetoid
section _Consolidated_003

/-!
# The ambient isomorphism relation on coded structures

`isoSetoid φ` lives on the subtype `↥(ModelsOf φ)`, which means every statement about it is
implicitly a statement about a chosen Polish structure *on that subtype*.  For a perfect set
that is the wrong place to work: whether a set is perfect should be a fact about the ambient
`StructureSpace L`, not about a refinement chosen to make one particular model class Polish.

So the isomorphism relation is defined **once**, ambiently, as `structureIsoSetoid L`, and
`isoSetoid φ` *is* its pullback along the subtype inclusion — that is its definition, not a
theorem about it.  The sentence-level predicates below then quantify over perfect subsets of
`StructureSpace L` contained in `ModelsOf φ`, and the chosen refinement never enters their
statements.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal Set

universe u v

namespace FirstOrder.Language

variable {L : Language.{u, v}} [L.IsRelational]

/-- **The ambient isomorphism relation**: two codes are related iff the structures they decode
on `ℕ` are `L`-isomorphic.  Stated on all of `StructureSpace L`, with no reference to any
sentence. -/

def structureIsoSetoid (L : Language.{u, v}) [L.IsRelational] : Setoid (StructureSpace L) where
  r c₁ c₂ := Nonempty (@Language.Equiv L ℕ ℕ c₁.toStructure c₂.toStructure)
  iseqv :=
    { refl := fun c => ⟨@Language.Equiv.refl L ℕ c.toStructure⟩
      symm := fun {c₁ c₂} ⟨e⟩ => ⟨@Language.Equiv.symm L ℕ ℕ c₁.toStructure c₂.toStructure e⟩
      trans := fun {c₁ c₂ c₃} ⟨e₁⟩ ⟨e₂⟩ =>
        ⟨@Language.Equiv.comp L ℕ ℕ c₁.toStructure c₂.toStructure ℕ c₃.toStructure e₂ e₁⟩ }

variable [Countable (Σ l, L.Relations l)]

/-- The isomorphism equivalence relation on coded ℕ-models of φ: the ambient relation
restricted to the models of `φ`.  Two codes are related iff the decoded structures on ℕ are
L-isomorphic. -/

def isoSetoid (φ : L.Sentenceω) : Setoid ↥(ModelsOf φ) :=
  (structureIsoSetoid L).comap Subtype.val

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- `isoSetoid φ` is the ambient relation pulled back along the subtype inclusion.  True by
definition; stated so consumers can rewrite with it without unfolding. -/
theorem isoSetoid_eq_comap (φ : L.Sentenceω) :
    isoSetoid φ = (structureIsoSetoid L).comap (Subtype.val : ↥(ModelsOf φ) → StructureSpace L) :=
  rfl

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Membership in the pulled-back relation is membership in the ambient one. -/
theorem isoSetoid_r_iff {φ : L.Sentenceω} {c₁ c₂ : ↥(ModelsOf φ)} :
    (isoSetoid φ).r c₁ c₂ ↔ (structureIsoSetoid L).r c₁.1 c₂.1 := Iff.rfl

/-! ### Sentence-level predicates

Stated ambiently, so that no Polish refinement of the model subtype appears in the
definitions. -/

/-- `φ` has a perfect set of pairwise non-isomorphic countable models. -/
def Sentenceω.HasPerfectSetOfPairwiseNonisomorphicNatModels (φ : L.Sentenceω) : Prop :=
  HasPerfectAntichainOn (structureIsoSetoid L) (ModelsOf φ)

/-- `φ` is thin on its countable models: no such perfect set. -/

def Sentenceω.IsThinOnNatModels (φ : L.Sentenceω) : Prop :=
  IsThinOn (structureIsoSetoid L) (ModelsOf φ)

omit [Countable ((l : ℕ) × L.Relations l)] in
theorem Sentenceω.isThinOnNatModels_iff {φ : L.Sentenceω} :
    φ.IsThinOnNatModels ↔ ¬φ.HasPerfectSetOfPairwiseNonisomorphicNatModels := Iff.rfl

/-- **The bridge to the existing quotient**: a perfect set of pairwise non-isomorphic models
gives continuum-many isomorphism classes.

The antichain lives in the ambient space, while the quotient is over the subtype, so the
transversal is transported through the inclusion — which is exactly what `isoSetoid_eq_comap`
licenses. -/
theorem Sentenceω.HasPerfectSetOfPairwiseNonisomorphicNatModels.continuum_le
    {φ : L.Sentenceω} (h : φ.HasPerfectSetOfPairwiseNonisomorphicNatModels) :
    Cardinal.continuum ≤ #(Quotient (isoSetoid φ)) := by
  obtain ⟨P, hperf, hne, hsub, hanti⟩ := h
  -- the ambient perfect set sits inside `ModelsOf φ`, so it maps into the subtype quotient
  have hinj : Function.Injective
      (fun x : P => (Quotient.mk (isoSetoid φ) ⟨x.1, hsub x.2⟩)) := by
    intro x y hxy
    have hq : Quotient.mk (isoSetoid φ) ⟨x.1, hsub x.2⟩
        = Quotient.mk (isoSetoid φ) ⟨y.1, hsub y.2⟩ := hxy
    have hr : (isoSetoid φ).r ⟨x.1, hsub x.2⟩ ⟨y.1, hsub y.2⟩ := Quotient.exact hq
    exact Subtype.ext (hanti x.1 x.2 y.1 y.2 (isoSetoid_r_iff.mp hr))
  -- `StructureSpace L` is metrizable but carries no chosen metric, so upgrade the Polish
  -- structure here; the topology is unchanged, hence `hperf` still applies.
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace L)
  calc Cardinal.continuum = #P := (hperf.mk_eq_continuum hne).symm
    _ ≤ #(Quotient (isoSetoid φ)) := Cardinal.mk_le_of_injective hinj

/-! ### From a Polish refinement back to the ambient space

A Cantor antichain is built where the model class is well behaved — in a finer Polish topology
of the kind `modelsOf_isClopenable` supplies.  The perfect set, though, must be perfect in the
*ambient* `StructureSpace L`, or `IsThinOnNatModels` would be a statement about whichever
refinement happened to be chosen.

The two steps are ordered so that the delicate one never arises: coarsening is applied to the
**Cantor** antichain, where only continuity moves, and perfectness is then obtained in the
ambient space.  Nothing here asserts that perfectness survives coarsening — it does not in
general. -/

/-- The ambient topology on the structure space, bound by name so that statements quantifying
over a refinement can compare against it explicitly. -/
abbrev ambientTop (L : Language.{u, v}) [L.IsRelational]
    [Countable (Σ l, L.Relations l)] : TopologicalSpace (StructureSpace L) := inferInstance

/-- The ambient half of the route: a Cantor antichain on the model class in the ambient topology
gives a perfect set of pairwise non-isomorphic models.

`StructureSpace L` is metrizable but carries no chosen metric, so the `T2Space` instance that
`HasCantorAntichainOn.hasPerfectAntichainOn` needs is produced here rather than assumed. -/
theorem Sentenceω.hasPerfectSet_of_ambient_cantorAntichain {φ : L.Sentenceω}
    (h : HasCantorAntichainOn (structureIsoSetoid L) (ModelsOf φ)) :
    φ.HasPerfectSetOfPairwiseNonisomorphicNatModels := by
  -- upgrading supplies a metric, hence `T2Space`, without changing the topology
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace L)
  exact h.hasPerfectAntichainOn

/-- A Cantor antichain in any finer topology yields an **ambient** perfect set of pairwise
non-isomorphic models. -/
theorem Sentenceω.hasPerfectSet_of_refined_cantorAntichain {φ : L.Sentenceω}
    {t' : TopologicalSpace (StructureSpace L)} (hle : t' ≤ ambientTop L)
    (h : @HasCantorAntichainOn _ t' (structureIsoSetoid L) (ModelsOf φ)) :
    φ.HasPerfectSetOfPairwiseNonisomorphicNatModels :=
  Sentenceω.hasPerfectSet_of_ambient_cantorAntichain (h.mono_topology hle)

/-- The refinement `modelsOf_isClopenable` produces is one the route above accepts, and it is
still genuinely clopen: the conclusion keeps `IsClosed[t']` and `IsOpen[t']` alongside the
implication, so a consumer needing the clopen structure — as the tiered counting theorem may —
does not have to rebuild the refinement. -/
theorem Sentenceω.exists_clopenable_refinement_forcing_perfectSet (φ : L.Sentenceω) :
    ∃ t' : TopologicalSpace (StructureSpace L),
      t' ≤ ambientTop L ∧ @PolishSpace _ t' ∧
        @IsClosed _ t' (ModelsOf φ) ∧ @IsOpen _ t' (ModelsOf φ) ∧
        (@HasCantorAntichainOn _ t' (structureIsoSetoid L) (ModelsOf φ) →
          φ.HasPerfectSetOfPairwiseNonisomorphicNatModels) := by
  obtain ⟨t', hle, hpolish, hclosed, hopen⟩ := modelsOf_isClopenable φ
  exact ⟨t', hle, hpolish, hclosed, hopen,
    fun h => Sentenceω.hasPerfectSet_of_refined_cantorAntichain hle h⟩

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Descriptive.BFTree
section _Consolidated_004

/-!
# The forced back-and-forth tree of a pair of coded structures

For two codes `c d : StructureSpace L` of relational structures on `ℕ`, `bfTree c d` is the
tree of finite partial isomorphisms built by a **forced** schedule: step `2 i` puts element `i`
of the left structure into the domain, step `2 i + 1` puts element `i` of the right structure
into the range, and a node is a list of the opposite-side answers.  A node is in the tree iff
the two finite tuples it decodes have the same atomic type.

## Main declarations

* `CodeBFEquiv α c d`: the empty tuples of the decoded structures are `α`-back-and-forth
  equivalent.
* `bfLeft s`, `bfRight s`: the left and right tuples decoded from a node `s : List ℕ`; position
  `2 i` is `i` on the left and `s[2 i]` on the right, position `2 i + 1` is `s[2 i + 1]` on the
  left and `i` on the right.
* `bfNodes c d`, `bfTree c d`: the nodes whose decoded tuples have the same atomic type, and the
  tree they form (`bfNodes_prefix` is the prefix closure, `mem_bfTree_iff` the membership
  condition).
* `isClosed_setOf_mem_bfTree`: each node condition is closed in the product topology on
  `StructureSpace L × StructureSpace L`, for every relational `L`;
  `isClopen_setOf_mem_bfTree` when `L` has finitely many relation symbols;
  `measurableSet_setOf_mem_bfTree` and `measurable_bfTree` when it has countably many.
* `hasInfiniteBranch_bfTree_iff`: the tree has an infinite branch iff the two coded structures
  are isomorphic.
* `nil_mem_bfTree_iff`, `bfTree_eq_bot_iff`: the root is a node iff the empty tuples agree on
  every atom (the nullary relation symbols), and otherwise the tree is empty.
* `le_rank_bfTree_of_bfEquiv`, `lt_treeHeight_bfTree_of_codeBFEquiv`: back-and-forth
  equivalence bounds the rank of a node, and that of the empty tuples the height of the tree.

## Interpretation choices

* **Closed, not necessarily clopen.**  A node condition demands full agreement of all equality
  and relation atoms on the decoded tuples.  With infinitely many relation symbols this tests
  infinitely many atoms, so the node set is an intersection of infinitely many clopen sets: it
  is closed, not necessarily clopen, and the assignment `p ↦ bfTree p.1 p.2` need not be
  continuous.  It is clopen when there are finitely many relation symbols, and measurable (for
  the product σ-algebra on `Set (List ℕ)`) when there are countably many.
* **Rank convention.**  Ranks are `WellFounded.rank (extBelow (bfTree c d))`, where `extBelow`
  is strict extension: a node sits above its proper extensions.  One tree step is one forth or
  one back move, and there is **no ordinal offset at nodes**: `BFEquiv α` at the tuples of a
  node gives rank at least `α` (`le_rank_bfTree_of_bfEquiv`).  The height
  `treeHeight T = ⨆ x, succ (rank x)` is a strict supremum, which is the only offset: a tree
  consisting of the root alone has root rank `0` and height `1`, and `CodeBFEquiv α c d` gives
  `α < treeHeight (bfTree c d)` (`lt_treeHeight_bfTree_of_codeBFEquiv`).
* **The empty tree.**  Root membership is not assumed: it is obtained from atomic agreement of
  the empty tuples.  If a nullary relation symbol holds in one structure and fails in the
  other, the tree is empty (height `0`), and `CodeBFEquiv α c d` fails at every `α`, since it
  already fails at level `0` (`bfTree_eq_bot_iff`).
* **Universes.**  `L : Language.{u, v}` is arbitrary and only `[L.IsRelational]` is assumed;
  countability of the relation symbols enters only the measurability statements.  The carrier is
  `ℕ`, so ranks and back-and-forth levels are both `Ordinal.{0}` and no lift appears.

## References

* Trees on `ℕ`, their infinite branches, the ranks of well-founded trees and the
  Kleene–Brouwer order are standard in descriptive set theory; see A. S. Kechris, *Classical
  Descriptive Set Theory*, Graduate Texts in Mathematics 156, Springer, 1995.  The forced
  schedule is the usual back-and-forth enumeration of an isomorphism between countable
  structures, recorded here as a tree of finite partial isomorphisms.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

open Descriptive KleeneBrouwer Structure MeasureTheory

variable {L : Language.{u, v}} [L.IsRelational]

/-! ### The empty tuples and the node tuples -/

/-- `CodeBFEquiv α c d`: the empty tuples of the structures coded by `c` and `d` are
`α`-back-and-forth equivalent. -/
def CodeBFEquiv (α : Ordinal.{0}) (c d : StructureSpace L) : Prop :=
  @BFEquiv L ℕ c.toStructure ℕ d.toStructure α 0 Fin.elim0 Fin.elim0

/-- The left tuple of a node: position `2 i` holds `i` (element `i` of the left structure enters
the domain), position `2 i + 1` holds the node's entry (the left answer to element `i` of the
right structure). -/
def bfLeft (s : List ℕ) : Fin s.length → ℕ :=
  fun j ↦ if j.val % 2 = 0 then j.val / 2 else s[j.val]

/-- The right tuple of a node: position `2 i` holds the node's entry (the right answer to
element `i` of the left structure), position `2 i + 1` holds `i` (element `i` of the right
structure enters the range). -/
def bfRight (s : List ℕ) : Fin s.length → ℕ :=
  fun j ↦ if j.val % 2 = 0 then s[j.val] else j.val / 2

/-- Position `2 i` of the left tuple is `i`. -/
@[simp]
theorem bfLeft_two_mul (s : List ℕ) (i : ℕ) (h : 2 * i < s.length) :
    bfLeft s ⟨2 * i, h⟩ = i := by
  simp [bfLeft]

/-- Position `2 i + 1` of the left tuple is the node's entry there. -/
@[simp]
theorem bfLeft_two_mul_add_one (s : List ℕ) (i : ℕ) (h : 2 * i + 1 < s.length) :
    bfLeft s ⟨2 * i + 1, h⟩ = s[2 * i + 1] := by
  simp [bfLeft, Nat.add_mod]

/-- Position `2 i` of the right tuple is the node's entry there. -/
@[simp]
theorem bfRight_two_mul (s : List ℕ) (i : ℕ) (h : 2 * i < s.length) :
    bfRight s ⟨2 * i, h⟩ = s[2 * i] := by
  simp [bfRight]

/-- Position `2 i + 1` of the right tuple is `i`. -/
@[simp]
theorem bfRight_two_mul_add_one (s : List ℕ) (i : ℕ) (h : 2 * i + 1 < s.length) :
    bfRight s ⟨2 * i + 1, h⟩ = i := by
  simp [bfRight, Nat.add_mod]
  omega

/-- On a prefix, the decoded tuples are restrictions. -/
private theorem bfLeft_comp_castLE {s t : List ℕ} (hst : s <+: t) :
    bfLeft t ∘ Fin.castLE hst.length_le = bfLeft s := by
  funext j
  simp only [Function.comp_apply, bfLeft, Fin.val_castLE]
  split_ifs
  · rfl
  · exact (hst.getElem j.2).symm

private theorem bfRight_comp_castLE {s t : List ℕ} (hst : s <+: t) :
    bfRight t ∘ Fin.castLE hst.length_le = bfRight s := by
  funext j
  simp only [Function.comp_apply, bfRight, Fin.val_castLE]
  split_ifs
  · exact (hst.getElem j.2).symm
  · rfl

/-- The decoded tuples of a one-step extension: the left tuple gains the left move of position
`s.length`. -/
private theorem bfLeft_append_singleton (s : List ℕ) (x : ℕ) :
    bfLeft (s ++ [x]) = Fin.snoc (bfLeft s)
      (if s.length % 2 = 0 then s.length / 2 else x) ∘ Fin.cast (by simp) := by
  funext j
  obtain ⟨j, hj⟩ := j
  have hj' : j < s.length + 1 := by simpa using hj
  rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hlt | rfl
  · have : (Fin.cast (by simp) ⟨j, hj⟩ : Fin (s.length + 1)) = Fin.castSucc ⟨j, hlt⟩ := rfl
    simp only [Function.comp_apply, this, Fin.snoc_castSucc, bfLeft]
    rw [List.getElem_append_left hlt]
  · have : (Fin.cast (by simp) ⟨s.length, hj⟩ : Fin (s.length + 1)) = Fin.last _ := rfl
    simp only [Function.comp_apply, this, Fin.snoc_last, bfLeft]
    split_ifs <;> simp

private theorem bfRight_append_singleton (s : List ℕ) (x : ℕ) :
    bfRight (s ++ [x]) = Fin.snoc (bfRight s)
      (if s.length % 2 = 0 then x else s.length / 2) ∘ Fin.cast (by simp) := by
  funext j
  obtain ⟨j, hj⟩ := j
  have hj' : j < s.length + 1 := by simpa using hj
  rcases Nat.lt_succ_iff_lt_or_eq.mp hj' with hlt | rfl
  · have : (Fin.cast (by simp) ⟨j, hj⟩ : Fin (s.length + 1)) = Fin.castSucc ⟨j, hlt⟩ := rfl
    simp only [Function.comp_apply, this, Fin.snoc_castSucc, bfRight]
    rw [List.getElem_append_left hlt]
  · have : (Fin.cast (by simp) ⟨s.length, hj⟩ : Fin (s.length + 1)) = Fin.last _ := rfl
    simp only [Function.comp_apply, this, Fin.snoc_last, bfRight]
    split_ifs <;> simp

/-! ### The tree -/

/-- The nodes of the forced back-and-forth tree: the lists whose decoded left and right tuples
have the same atomic type (all equality and relation atoms agree). -/
def bfNodes (c d : StructureSpace L) : Set (List ℕ) :=
  {s | @SameAtomicType L ℕ c.toStructure s.length ℕ d.toStructure (bfLeft s) (bfRight s)}

/-- The node set is closed under one-step prefixes: restricting a partial isomorphism keeps the
atomic type (`SameAtomicType.relabel`). -/
theorem bfNodes_prefix (c d : StructureSpace L) ⦃s : List ℕ⦄ ⦃a : ℕ⦄
    (h : s ++ [a] ∈ bfNodes c d) : s ∈ bfNodes c d := by
  have hst : s <+: s ++ [a] := List.prefix_append s [a]
  have := @SameAtomicType.relabel L ℕ c.toStructure ℕ d.toStructure _ _ _ _ h
    (Fin.castLE hst.length_le)
  rwa [bfLeft_comp_castLE hst, bfRight_comp_castLE hst] at this

/-- **The forced back-and-forth tree** of a pair of codes. -/
def bfTree (c d : StructureSpace L) : tree ℕ :=
  ⟨bfNodes c d, fun _ _ h ↦ bfNodes_prefix c d h⟩

/-- Membership in the tree is atomic agreement of the decoded tuples. -/
theorem mem_bfTree_iff {c d : StructureSpace L} {s : List ℕ} :
    s ∈ bfTree c d ↔
      @SameAtomicType L ℕ c.toStructure s.length ℕ d.toStructure (bfLeft s) (bfRight s) :=
  Iff.rfl

private theorem mem_bfTree_of_bfEquiv {c d : StructureSpace L} {α : Ordinal.{0}}
    {s : List ℕ}
    (h : @BFEquiv L ℕ c.toStructure ℕ d.toStructure α s.length (bfLeft s) (bfRight s)) :
    s ∈ bfTree c d :=
  (@BFEquiv.zero L ℕ c.toStructure ℕ d.toStructure _ _ _).mp
    (@BFEquiv.monotone L ℕ c.toStructure ℕ d.toStructure _ _ _ zero_le _ _ h)

private theorem bfLeft_nil : bfLeft [] = Fin.elim0 := funext fun j ↦ absurd j.2 (by simp)

private theorem bfRight_nil : bfRight [] = Fin.elim0 := funext fun j ↦ absurd j.2 (by simp)

/-- `CodeBFEquiv` is back-and-forth equivalence at the root node. -/
private theorem codeBFEquiv_iff_root {α : Ordinal.{0}} {c d : StructureSpace L} :
    CodeBFEquiv α c d ↔ @BFEquiv L ℕ c.toStructure ℕ d.toStructure α ([] : List ℕ).length
      (bfLeft []) (bfRight []) := by
  rw [bfLeft_nil, bfRight_nil]
  rfl

/-- **The root is a node iff the empty tuples agree atomically**, i.e. iff every nullary
relation symbol has the same truth value in both structures. -/
theorem nil_mem_bfTree_iff {c d : StructureSpace L} :
    [] ∈ bfTree c d ↔ CodeBFEquiv 0 c d := by
  rw [codeBFEquiv_iff_root, @BFEquiv.zero L ℕ c.toStructure ℕ d.toStructure]
  rfl

/-- **The empty tree**: `bfTree c d` is the empty tree `⊥` iff the empty tuples already
disagree at level `0`. -/
theorem bfTree_eq_bot_iff {c d : StructureSpace L} :
    bfTree c d = ⊥ ↔ ¬ CodeBFEquiv 0 c d := by
  rw [Tree.tree_eq_bot, nil_mem_bfTree_iff]

/-! ### Closedness and measurability of the node conditions -/

/-- One atomic condition at fixed tuples is clopen on the pair space. -/
private theorem isClopen_setOf_holds_iff {n : ℕ} (a b : Fin n → ℕ) (idx : L.AtomicIdx n) :
    IsClopen {p : StructureSpace L × StructureSpace L |
      @AtomicIdx.holds L ℕ p.1.toStructure n idx a ↔
        @AtomicIdx.holds L ℕ p.2.toStructure n idx b} := by
  cases idx with
  | eq i j =>
    by_cases h : (a i = a j ↔ b i = b j) <;>
      simp [AtomicIdx.holds, h, isClopen_empty, isClopen_univ]
  | rel R f =>
    let g : StructureSpace L × StructureSpace L → Bool × Bool :=
      fun p ↦ (p.1 ⟨⟨_, R⟩, a ∘ f⟩, p.2 ⟨⟨_, R⟩, b ∘ f⟩)
    have hg : Continuous g :=
      ((continuous_apply _).comp continuous_fst).prodMk
        ((continuous_apply _).comp continuous_snd)
    exact (isClopen_discrete {x : Bool × Bool | x.1 = true ↔ x.2 = true}).preimage hg

/-- The node condition is the intersection, over all atoms, of the atomic conditions. -/
private theorem setOf_mem_bfTree_eq_iInter (s : List ℕ) :
    {p : StructureSpace L × StructureSpace L | s ∈ bfTree p.1 p.2} =
      ⋂ idx : L.AtomicIdx s.length, {p | @AtomicIdx.holds L ℕ p.1.toStructure _ idx (bfLeft s) ↔
        @AtomicIdx.holds L ℕ p.2.toStructure _ idx (bfRight s)} := by
  ext p
  simp only [Set.mem_ofPred_eq, Set.mem_iInter]
  rfl

/-- **Node conditions are closed**, for every relational `L`: the set of code pairs whose tree
contains `s` is an intersection of clopen atomic conditions.  It need not be clopen, and the
assignment `p ↦ bfTree p.1 p.2` need not be continuous, when there are infinitely many relation
symbols (compare `isClopen_setOf_mem_bfTree`). -/
theorem isClosed_setOf_mem_bfTree (s : List ℕ) :
    IsClosed {p : StructureSpace L × StructureSpace L | s ∈ bfTree p.1 p.2} := by
  rw [setOf_mem_bfTree_eq_iInter]
  exact isClosed_iInter fun idx ↦ (isClopen_setOf_holds_iff _ _ idx).isClosed

omit [L.IsRelational] in
/-- Finitely many relation symbols give finitely many atoms over a fixed tuple length. -/
private theorem finite_atomicIdx [Finite (Σ l, L.Relations l)] (n : ℕ) :
    Finite (L.AtomicIdx n) :=
  Finite.of_equiv (Fin n × Fin n ⊕ Σ R : (Σ l, L.Relations l), (Fin R.1 → Fin n))
    { toFun := fun | .inl ⟨i, j⟩ => .eq i j | .inr ⟨⟨_, R⟩, f⟩ => .rel R f
      invFun := fun | .eq i j => .inl ⟨i, j⟩ | .rel R f => .inr ⟨⟨_, R⟩, f⟩
      left_inv := fun | .inl ⟨_, _⟩ => rfl | .inr ⟨⟨_, _⟩, _⟩ => rfl
      right_inv := fun | .eq _ _ => rfl | .rel _ _ => rfl }

/-- **Node conditions are clopen when there are finitely many relation symbols**: then a node
condition tests finitely many atoms. -/
theorem isClopen_setOf_mem_bfTree [Finite (Σ l, L.Relations l)] (s : List ℕ) :
    IsClopen {p : StructureSpace L × StructureSpace L | s ∈ bfTree p.1 p.2} := by
  have := finite_atomicIdx (L := L) s.length
  rw [setOf_mem_bfTree_eq_iInter]
  exact isClopen_iInter_of_finite fun idx ↦ isClopen_setOf_holds_iff _ _ idx

/-- **Node conditions are measurable** when there are countably many relation symbols: a node
condition is `BFEquiv 0` at the decoded tuples (`bfEquivSet_measurableSet`). -/
theorem measurableSet_setOf_mem_bfTree [Countable (Σ l, L.Relations l)] (s : List ℕ) :
    MeasurableSet {p : StructurePairSpace L | s ∈ bfTree p.1 p.2} := by
  have h := bfEquivSet_measurableSet (L := L) 0 (by simp [Ordinal.omega_pos])
    s.length (bfLeft s) (bfRight s)
  convert h using 1
  ext p
  exact (@BFEquiv.zero L ℕ p.1.toStructure ℕ p.2.toStructure _ _ _).symm

/-- **The tree assignment is measurable** when there are countably many relation symbols, for
the product σ-algebra on `Set (List ℕ)` (`Set.instMeasurableSpace`). -/
theorem measurable_bfTree [Countable (Σ l, L.Relations l)] :
    Measurable fun p : StructurePairSpace L ↦ (bfTree p.1 p.2 : Set (List ℕ)) :=
  measurable_set_iff.2 fun s ↦ measurableSet_setOfPred.1 (measurableSet_setOf_mem_bfTree s)

/-! ### Infinite branches are isomorphisms -/

/-- The left sequence along a branch `z`: even positions enumerate the left structure. -/
private def seqLeft (z : ℕ → ℕ) (j : ℕ) : ℕ := if j % 2 = 0 then j / 2 else z j

/-- The right sequence along a branch `z`: odd positions enumerate the right structure. -/
private def seqRight (z : ℕ → ℕ) (j : ℕ) : ℕ := if j % 2 = 0 then z j else j / 2

private theorem seqLeft_two_mul (z : ℕ → ℕ) (i : ℕ) : seqLeft z (2 * i) = i := by
  simp [seqLeft]

private theorem seqLeft_two_mul_add_one (z : ℕ → ℕ) (i : ℕ) :
    seqLeft z (2 * i + 1) = z (2 * i + 1) := by
  simp [seqLeft, Nat.add_mod]

private theorem seqRight_two_mul (z : ℕ → ℕ) (i : ℕ) : seqRight z (2 * i) = z (2 * i) := by
  simp [seqRight]

private theorem seqRight_two_mul_add_one (z : ℕ → ℕ) (i : ℕ) :
    seqRight z (2 * i + 1) = i := by
  simp [seqRight, Nat.add_mod]
  omega

private theorem bfLeft_ofFn (z : ℕ → ℕ) (n : ℕ)
    (j : Fin (List.ofFn fun i : Fin n ↦ z i).length) :
    bfLeft (List.ofFn fun i : Fin n ↦ z i) j = seqLeft z j := by
  simp [bfLeft, seqLeft]

private theorem bfRight_ofFn (z : ℕ → ℕ) (n : ℕ)
    (j : Fin (List.ofFn fun i : Fin n ↦ z i).length) :
    bfRight (List.ofFn fun i : Fin n ↦ z i) j = seqRight z j := by
  simp [bfRight, seqRight]

/-- Along a branch, every atom at every finite set of positions agrees: relabel a node long
enough to contain the positions. -/
private theorem holds_seq_of_branch {c d : StructureSpace L} {z : ℕ → ℕ}
    (hz : ∀ n, List.ofFn (fun i : Fin n ↦ z i) ∈ bfTree c d) {l : ℕ} (g : Fin l → ℕ)
    (idx : L.AtomicIdx l) :
    @AtomicIdx.holds L ℕ c.toStructure l idx (seqLeft z ∘ g) ↔
      @AtomicIdx.holds L ℕ d.toStructure l idx (seqRight z ∘ g) := by
  obtain ⟨N, hN⟩ : ∃ N, ∀ k, g k < N :=
    ⟨Finset.univ.sup g + 1, fun k ↦ Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_univ k))⟩
  have ht : ∀ k, g k < (List.ofFn fun i : Fin N ↦ z i).length := by simpa using hN
  let σ : Fin l → Fin (List.ofFn fun i : Fin N ↦ z i).length := fun k ↦ ⟨g k, ht k⟩
  have h := @SameAtomicType.relabel L ℕ c.toStructure ℕ d.toStructure _ _ _ _ (hz N) σ idx
  have hl : bfLeft (List.ofFn fun i : Fin N ↦ z i) ∘ σ = seqLeft z ∘ g :=
    funext fun k ↦ bfLeft_ofFn z N (σ k)
  have hr : bfRight (List.ofFn fun i : Fin N ↦ z i) ∘ σ = seqRight z ∘ g :=
    funext fun k ↦ bfRight_ofFn z N (σ k)
  rwa [hl, hr] at h

/-- **A branch gives an isomorphism**: `m ↦ z (2 m)`.  Equality atoms give injectivity, and
surjectivity by comparing position `2 n + 1` (where the right structure offers `n`) with
position `2 z(2 n + 1)`; relation atoms at long enough nodes give preservation. -/
private theorem nonempty_equiv_of_branch {c d : StructureSpace L} {z : ℕ → ℕ}
    (hz : ∀ n, List.ofFn (fun i : Fin n ↦ z i) ∈ bfTree c d) :
    Nonempty (@Language.Equiv L ℕ ℕ c.toStructure d.toStructure) := by
  have heq : ∀ i j, seqLeft z i = seqLeft z j ↔ seqRight z i = seqRight z j :=
    fun i j ↦ holds_seq_of_branch hz ![i, j] (.eq 0 1)
  let e : ℕ → ℕ := fun m ↦ z (2 * m)
  have hinj : Function.Injective e := by
    intro m m' hm
    have := (heq (2 * m) (2 * m')).mpr (by simpa [seqRight_two_mul] using hm)
    simpa [seqLeft_two_mul] using this
  have hsurj : Function.Surjective e := by
    intro n
    refine ⟨z (2 * n + 1), ?_⟩
    have := (heq (2 * z (2 * n + 1)) (2 * n + 1)).mp
      (by rw [seqLeft_two_mul, seqLeft_two_mul_add_one])
    rwa [seqRight_two_mul, seqRight_two_mul_add_one] at this
  refine ⟨@Language.Equiv.mk L ℕ ℕ c.toStructure d.toStructure (Equiv.ofBijective e ⟨hinj, hsurj⟩)
    (fun f ↦ isEmptyElim f) (fun {l} R v ↦ ?_)⟩
  have h := holds_seq_of_branch hz (fun k ↦ 2 * v k) (.rel R id)
  have hl : seqLeft z ∘ (fun k ↦ 2 * v k) = v := funext fun k ↦ seqLeft_two_mul z (v k)
  have hr : seqRight z ∘ (fun k ↦ 2 * v k) = e ∘ v := funext fun k ↦ seqRight_two_mul z (v k)
  simp only [AtomicIdx.holds, Function.comp_id, hl, hr] at h
  exact h.symm

omit [L.IsRelational] in
/-- An isomorphism preserves the atomic type of every tuple.  The structures are implicit
arguments, not instances, so that two structures on the same carrier can be supplied.

This is the special case `(SameAtomicType.map_equiv (Language.Equiv.refl L M) e).mpr
(SameAtomicType.refl a)` of the library lemma `SameAtomicType.map_equiv`, which lives in
`Scott/AtomicDiagram.lean`, inside this module's minimal import closure; the proof is that one
line.  The helper is kept only to fix the structures as implicit arguments. -/
private theorem sameAtomicType_comp_equiv {M N : Type*} {iM : L.Structure M}
    {iN : L.Structure N} (e : @Language.Equiv L M N iM iN) {n : ℕ} (a : Fin n → M) :
    @SameAtomicType L M iM n N iN a (e.toEquiv ∘ a) := by
  let _ := iM
  let _ := iN
  exact (SameAtomicType.map_equiv (Language.Equiv.refl L M) e).mpr (SameAtomicType.refl a)

/-- **An isomorphism gives a branch**: `z (2 i) = e i` answers element `i` of the left
structure, `z (2 i + 1) = e⁻¹ i` answers element `i` of the right structure; every initial
segment decodes a tuple and its image under `e`. -/
private theorem branch_of_equiv {c d : StructureSpace L}
    (e : @Language.Equiv L ℕ ℕ c.toStructure d.toStructure) :
    ∃ z : ℕ → ℕ, ∀ n, List.ofFn (fun i : Fin n ↦ z i) ∈ bfTree c d := by
  let f : ℕ ≃ ℕ := @Language.Equiv.toEquiv L ℕ ℕ c.toStructure d.toStructure e
  set z : ℕ → ℕ := fun j ↦ if j % 2 = 0 then f (j / 2) else f.symm (j / 2) with hz
  refine ⟨z, fun n ↦ ?_⟩
  have hR : ∀ j, seqRight z j = f (seqLeft z j) := by
    intro j
    by_cases hj : j % 2 = 0 <;> simp [seqLeft, seqRight, hz, hj]
  have hfun : bfRight (List.ofFn fun i : Fin n ↦ z i) =
      f ∘ bfLeft (List.ofFn fun i : Fin n ↦ z i) := by
    funext j
    rw [Function.comp_apply, bfLeft_ofFn, bfRight_ofFn, hR]
  rw [mem_bfTree_iff, hfun]
  exact sameAtomicType_comp_equiv e _

/-- **Branches are isomorphisms**: the forced back-and-forth tree of `c` and `d` has an infinite
branch iff the coded structures are isomorphic.  Every element of both structures is covered:
the left structure's element `i` enters at step `2 i`, the right structure's at step
`2 i + 1`. -/
theorem hasInfiniteBranch_bfTree_iff (c d : StructureSpace L) :
    HasInfiniteBranch (bfTree c d) ↔ (structureIsoSetoid L).r c d := by
  rw [hasInfiniteBranch_iff_exists_seq]
  constructor
  · rintro ⟨z, hz⟩
    exact nonempty_equiv_of_branch hz
  · rintro ⟨e⟩
    exact branch_of_equiv e

/-! ### Ranks -/

omit [L.IsRelational] in
/-- Reindexing along a cast of the tuple length does not change `BFEquiv`.  The structures are
implicit arguments, not instances. -/
private theorem bfEquiv_comp_cast {M N : Type*} {iM : L.Structure M} {iN : L.Structure N}
    {α : Ordinal.{0}} {n m : ℕ} (h : n = m) (a : Fin m → M) (b : Fin m → N) :
    @BFEquiv L M iM N iN α n (a ∘ Fin.cast h) (b ∘ Fin.cast h) ↔
      @BFEquiv L M iM N iN α m a b := by
  subst h
  rfl

/-- `BFEquiv` at the tuples of a one-step extension is `BFEquiv` at the extended tuples. -/
private theorem bfEquiv_append_singleton_iff {c d : StructureSpace L} {α : Ordinal.{0}}
    (s : List ℕ) (x : ℕ) :
    @BFEquiv L ℕ c.toStructure ℕ d.toStructure α (s ++ [x]).length (bfLeft (s ++ [x]))
      (bfRight (s ++ [x])) ↔
    @BFEquiv L ℕ c.toStructure ℕ d.toStructure α (s.length + 1)
      (Fin.snoc (bfLeft s) (if s.length % 2 = 0 then s.length / 2 else x))
      (Fin.snoc (bfRight s) (if s.length % 2 = 0 then x else s.length / 2)) := by
  rw [bfLeft_append_singleton, bfRight_append_singleton]
  exact bfEquiv_comp_cast _ _ _

/-- **Node rank comparison**: if the decoded tuples of a node are `α`-back-and-forth
equivalent, the node has rank at least `α`, with no offset.  Each tree step is one move: at
even length the forth property answers the next left element, at odd length the back property
answers the next right element. -/
theorem le_rank_bfTree_of_bfEquiv {c d : StructureSpace L} [WellFounded (extBelow (bfTree c d))]
    {α : Ordinal.{0}} {s : List ℕ} (hs : s ∈ bfTree c d)
    (h : @BFEquiv L ℕ c.toStructure ℕ d.toStructure α s.length (bfLeft s) (bfRight s)) :
    α ≤ WellFounded.rank (extBelow (bfTree c d)) ⟨s, hs⟩ := by
  induction α using Ordinal.limitRecOn generalizing s with
  | zero => exact zero_le
  | add_one β ih =>
    rw [← Order.succ_eq_add_one] at h ⊢
    have hex : ∃ x, @BFEquiv L ℕ c.toStructure ℕ d.toStructure β (s ++ [x]).length
        (bfLeft (s ++ [x])) (bfRight (s ++ [x])) := by
      by_cases hk : s.length % 2 = 0
      · obtain ⟨y, hy⟩ :=
          @BFEquiv.forth L ℕ c.toStructure ℕ d.toStructure _ _ _ _ h (s.length / 2)
        exact ⟨y, (bfEquiv_append_singleton_iff s y).mpr (by simpa [hk] using hy)⟩
      · obtain ⟨y, hy⟩ :=
          @BFEquiv.back L ℕ c.toStructure ℕ d.toStructure _ _ _ _ h (s.length / 2)
        exact ⟨y, (bfEquiv_append_singleton_iff s y).mpr (by simpa [hk] using hy)⟩
    obtain ⟨x, hx⟩ := hex
    have hmem : s ++ [x] ∈ bfTree c d := mem_bfTree_of_bfEquiv hx
    have hrel : extBelow (bfTree c d) ⟨s ++ [x], hmem⟩ ⟨s, hs⟩ :=
      ⟨List.prefix_append s [x], fun he ↦ by simpa using congrArg List.length he⟩
    exact Order.succ_le_of_lt ((ih hmem hx).trans_lt (WellFounded.rank_lt_of_rel hrel))
  | limit β hβ ih =>
    by_contra hlt
    have hsucc := hβ.succ_lt (not_le.mp hlt)
    exact (Order.lt_succ _).not_ge (ih _ hsucc hs
      (@BFEquiv.monotone L ℕ c.toStructure ℕ d.toStructure _ _ _ hsucc.le _ _ h))

/-- **Root rank comparison**: if the empty tuples are `α`-back-and-forth equivalent, then
`α < treeHeight (bfTree c d)`.  Root membership is obtained from atomic agreement of the empty
tuples (`nil_mem_bfTree_iff`), not assumed; the strict inequality is the `succ` in
`treeHeight`. -/
theorem lt_treeHeight_bfTree_of_codeBFEquiv {c d : StructureSpace L}
    [WellFounded (extBelow (bfTree c d))] {α : Ordinal.{0}} (h : CodeBFEquiv α c d) :
    α < treeHeight (bfTree c d) := by
  have hnil : [] ∈ bfTree c d := nil_mem_bfTree_iff.mpr
    (@BFEquiv.monotone L ℕ c.toStructure ℕ d.toStructure _ _ _ zero_le _ _ h)
  have hle := le_rank_bfTree_of_bfEquiv hnil (codeBFEquiv_iff_root.mp h)
  calc α < Order.succ (WellFounded.rank (extBelow (bfTree c d)) ⟨[], hnil⟩) :=
        Order.lt_succ_of_le hle
    _ ≤ treeHeight (bfTree c d) :=
        Ordinal.le_iSup (fun x : ↥(bfTree c d) ↦
          Order.succ (WellFounded.rank (extBelow (bfTree c d)) x)) ⟨[], hnil⟩

end FirstOrder.Language

end

end _Consolidated_004

-- Source: InfinitaryLogic.Descriptive.BFSeparation
section _Consolidated_005

/-!
# Uniform back-and-forth separation of analytic sets of non-isomorphic pairs

If `A` is an analytic set of pairs of codes of countable relational structures and no pair in
`A` is isomorphic, then a single countable back-and-forth level separates every pair of `A`:
there is `α < ω₁` with `¬ CodeBFEquiv α c d` for every `(c, d) ∈ A`.  The proof is descriptive
boundedness applied to the forced back-and-forth trees: the trees `bfTree c d` with
`(c, d) ∈ A` form an analytic family of well-founded trees with closed node sets, so their
heights are bounded by one `α < ω₁`, and `CodeBFEquiv α c d` would put `α` strictly below the
height of `bfTree c d`.  No sentence, coding of sentences, or boundedness theorem for
well-orders is involved.

## Main declarations

* `exists_uniform_bfSeparation`: an analytic isomorphism-free set of pairs is separated at one
  back-and-forth level `α < ω₁`.
* `exists_uniform_bfSeparation_forall_ge`: the same level separates at every higher level.
* `exists_uniform_bfSeparation_of_analyticSets`: for analytic `B` and `C` with no element of `B`
  isomorphic to an element of `C`, one level `α < ω₁` separates every `x ∈ B` from every
  `y ∈ C`.

## Interpretation choices

* **Universes.**  `L : Language.{u, v}` is arbitrary and only `[L.IsRelational]` is assumed.
  The carrier is `ℕ`, so tree heights, the bound and the back-and-forth levels are all
  `Ordinal.{0}`, and no lift appears.
* **No countability of symbols.**  Analyticity refers to the product topology on
  `StructureSpace L × StructureSpace L`, which exists for every `L` (`AnalyticSet` needs only a
  topology), and the node conditions of `bfTree` are closed for every relational `L`
  (`isClosed_setOf_mem_bfTree`).  Countably many relation symbols are needed only to *produce*
  analytic sets from Borel ones, which is not done here.
* **Rank convention.**  Inherited from `BFTree`: ranks are those of strict extension and
  `treeHeight T = ⨆ x, succ (rank x)`, so `CodeBFEquiv α c d` gives
  `α < treeHeight (bfTree c d)` (`lt_treeHeight_bfTree_of_codeBFEquiv`); with the strict
  height bound `treeHeight (bfTree c d) < α` from `KleeneBrouwer.analytic_tree_rank_bounded`,
  the level `α` itself separates, with no offset.
* **Isomorphism.**  Non-isomorphism is stated through `structureIsoSetoid L`; no invariance
  predicate is assumed or produced.
* **Products of analytic sets.**  Mathlib has no product lemma for analytic sets; the
  two-set form uses `MeasureTheory.AnalyticSet.prod` from `AnalyticClosure` (Mathlib-only
  imports), stated there for arbitrary topological spaces.

## References

* A. S. Kechris, *Classical Descriptive Set Theory*, Graduate Texts in Mathematics 156,
  Springer, 1995, §31.A (the Boundedness Theorem for well-founded trees, Theorem 31.2) and
  §14.A (analytic sets as continuous images of Baire space).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

open Descriptive KleeneBrouwer MeasureTheory

variable {L : Language.{u, v}} [L.IsRelational]

/-- **Uniform back-and-forth separation.**  If `A` is an analytic set of pairs of codes and no
pair in `A` is isomorphic, then one countable back-and-forth level separates every pair of `A`.
No countability of the relation symbols is assumed. -/
theorem exists_uniform_bfSeparation {A : Set (StructureSpace L × StructureSpace L)}
    (hA : AnalyticSet A) (hA_noniso : ∀ p ∈ A, ¬ (structureIsoSetoid L).r p.1 p.2) :
    ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧ ∀ p ∈ A, ¬ CodeBFEquiv α p.1 p.2 := by
  have hwf : ∀ p ∈ A, WellFounded (extBelow (bfTree p.1 p.2)) := fun p hp ↦
    (wellFounded_extBelow_iff_not_hasInfiniteBranch _).mpr fun hb ↦
      hA_noniso p hp ((hasInfiniteBranch_bfTree_iff _ _).mp hb)
  obtain ⟨α, hα, hbound⟩ := analytic_tree_rank_bounded hA (fun p ↦ bfTree p.1 p.2)
    isClosed_setOf_mem_bfTree hwf
  refine ⟨α, hα, fun p hp h ↦ ?_⟩
  have := hwf p hp
  exact ((lt_treeHeight_bfTree_of_codeBFEquiv h).trans (hbound p hp)).false

/-- `CodeBFEquiv` is antitone in the level. -/
theorem CodeBFEquiv.monotone {α β : Ordinal.{0}} (hαβ : α ≤ β) {c d : StructureSpace L}
    (h : CodeBFEquiv β c d) : CodeBFEquiv α c d :=
  @BFEquiv.monotone L ℕ c.toStructure ℕ d.toStructure _ _ _ hαβ _ _ h

/-- **Uniform separation persists upward**: the separating level of
`exists_uniform_bfSeparation` separates every pair of `A` at every higher level too, since
back-and-forth equivalence is antitone in the level. -/
theorem exists_uniform_bfSeparation_forall_ge {A : Set (StructureSpace L × StructureSpace L)}
    (hA : AnalyticSet A) (hA_noniso : ∀ p ∈ A, ¬ (structureIsoSetoid L).r p.1 p.2) :
    ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧
      ∀ β, α ≤ β → ∀ p ∈ A, ¬ CodeBFEquiv β p.1 p.2 := by
  obtain ⟨α, hα, hsep⟩ := exists_uniform_bfSeparation hA hA_noniso
  exact ⟨α, hα, fun β hαβ p hp h ↦ hsep p hp (CodeBFEquiv.monotone hαβ h)⟩

/-- **Uniform separation of two analytic sets.**  If `B` and `C` are analytic and no element of
`B` is isomorphic to an element of `C`, then one countable back-and-forth level separates every
element of `B` from every element of `C`.  This is `exists_uniform_bfSeparation` for the
analytic product `B ×ˢ C` (`MeasureTheory.AnalyticSet.prod`). -/
theorem exists_uniform_bfSeparation_of_analyticSets {B C : Set (StructureSpace L)}
    (hB : AnalyticSet B) (hC : AnalyticSet C)
    (hdisj : ∀ x ∈ B, ∀ y ∈ C, ¬ (structureIsoSetoid L).r x y) :
    ∃ α : Ordinal.{0}, α < Ordinal.omega 1 ∧ ∀ x ∈ B, ∀ y ∈ C, ¬ CodeBFEquiv α x y := by
  obtain ⟨α, hα, hsep⟩ :=
    exists_uniform_bfSeparation (hB.prod hC) fun p hp ↦ hdisj p.1 hp.1 p.2 hp.2
  exact ⟨α, hα, fun x hx y hy ↦ hsep (x, y) ⟨hx, hy⟩⟩

end FirstOrder.Language

end

end _Consolidated_005

-- Source: InfinitaryLogic.Descriptive.BFScattered
section _Consolidated_006

/-!
# Thinness from countably many back-and-forth classes at every level

A set `K` of codes of countable relational structures is **back-and-forth scattered**
(`BFScattered K`) when, for every countable level `η < ω₁`, the restriction of `CodeBFEquiv η` to
`K` has only countably many classes.  Such a `K` carries no Cantor antichain for isomorphism
(`not_hasCantorAntichainOn_of_bfScattered`, for every relational language), and, for countably
many relation symbols, it is thin: it contains no nonempty perfect set of pairwise
non-isomorphic codes (`isThinOn_of_bfScattered`).  The class `K` is arbitrary; no analyticity,
Borelness or isomorphism invariance of `K` is assumed.

## Main declarations

* `codeBFEquivSetoid L η`: `CodeBFEquiv η` as an equivalence relation on all codes.
* `BFScattered K`: every level `η < ω₁` has countably many classes on `K`; it passes to subsets
  (`BFScattered.mono`).
* `exists_forall_not_codeBFEquiv_of_analyticSet`: an analytic set of pairwise non-isomorphic
  codes is separated pairwise at one level `η < ω₁`.
* `not_hasCantorAntichainOn_of_bfScattered`: no Cantor antichain, with no countability of the
  language.
* `isThinOn_of_bfScattered`: thinness, for countably many relation symbols.
* `bfScattered_of_countable_bfObservations`: observation maps with countably many realized
  values at every level, whose equal values imply `CodeBFEquiv`, give `BFScattered`; with the
  two endpoints `not_hasCantorAntichainOn_of_countable_bfObservations` and
  `isThinOn_of_countable_bfObservations`.  These are adapters over `BFScattered`, not a new
  proof of the separation route.

The form for the models of a sentence, with the hypothesis read through `bfEquivSetoid φ η`, is
`Sentenceω.isThinOnNatModels_of_bfScattered` in `Descriptive/BFScatteredSentence.lean`, kept
apart so that this module does not import the counting theory.

## The proof

Let `f` be a continuous map from Cantor space into `K` sending distinct points to
non-isomorphic codes.

1. The range of `f` is analytic (a continuous image of the Polish space `ℕ → Bool`), so its
   off-diagonal, the pairs of distinct points of the range, is analytic
   (`MeasureTheory.AnalyticSet.offDiag`, in the Hausdorff space of codes), and it contains no
   isomorphic pair (`not_structureIso_of_mem_offDiag`).
2. Uniform back-and-forth separation (`exists_uniform_bfSeparation`) applied to that off-diagonal
   gives one level `η < ω₁` at which no two distinct points of the range are back-and-forth
   equivalent (`exists_forall_not_codeBFEquiv_of_analyticSet`).
3. Hence `x ↦ [f x]`, the class of `f x` in the quotient of `K` by the restriction of
   `codeBFEquivSetoid L η`, is injective.  That quotient is countable by hypothesis, while Cantor
   space is not.

Thinness follows: a perfect antichain in a complete metric space yields a Cantor antichain
(`IsThinOn.of_no_cantorAntichain`).

## Interpretation choices

* **Classes, not codes.**  The hypothesis counts the classes of the restriction of
  `CodeBFEquiv η` to `K` (the quotient of the subtype `K` by the pulled-back relation).  A single
  class can contain uncountably many codes, so this is weaker than countability of `K`.
* **Equivalence convention.**  The level-`η` relation is this library's `CodeBFEquiv η`:
  back-and-forth equivalence of the empty tuples, with single-element extension steps.  No
  comparison with other hierarchies of infinitary equivalence is made or used.
* **Levels.**  The separating level is exactly the one returned by
  `exists_uniform_bfSeparation`: an `Ordinal.{0}` below `Ordinal.omega 1`, with no lift and no
  offset.
* **Countability of the language.**  `[Countable (Σ l, L.Relations l)]` is used once, in
  `isThinOn_of_bfScattered` (and passed on by its adapter
  `isThinOn_of_countable_bfObservations`), to equip the space of codes with a complete metric
  (it is Polish) so that a perfect antichain yields a Cantor antichain.  The Cantor-antichain
  theorem, the separation lemma, the setoid and `BFScattered` need no countability: analyticity
  of the off-diagonal needs only that the space of codes is Hausdorff, and
  `exists_uniform_bfSeparation` assumes no countability; nor do the observation bridge and its
  Cantor-antichain corollary.
* **Observations.**  The observation adapters use only that equal observations imply
  `CodeBFEquiv η` and that the realized values are countable: no measurable structure on the
  target, no invariance, no surjectivity, no countability of the whole target type.
* **No definability of `K`.**  The analytic set fed to the separation theorem is built from the
  Cantor antichain, not from `K`.

## References

* A. Montalbán, *Computable Structure Theory: Beyond the Arithmetic*, draft, Chapter XII,
  §XII.1 (scattered sentences: countably many classes at every countable level).
* A. S. Kechris, *Classical Descriptive Set Theory*, Graduate Texts in Mathematics 156,
  Springer, 1995, §31.A (the boundedness theorem behind `exists_uniform_bfSeparation`).

The composition was offered for upstreaming by a consumer of this library.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w'

namespace FirstOrder.Language

open Cardinal Set MeasureTheory

variable {L : Language.{u, v}} [L.IsRelational]

/-! ### Back-and-forth equivalence of codes as a setoid -/

variable (L) in
/-- **Back-and-forth equivalence at level `η`** on all codes: `CodeBFEquiv η`, an equivalence
relation by reflexivity, symmetry and transitivity of `BFEquiv`. -/
def codeBFEquivSetoid (η : Ordinal.{0}) : Setoid (StructureSpace L) where
  r := CodeBFEquiv η
  iseqv :=
    { refl := fun c ↦ @BFEquiv.refl L ℕ c.toStructure 0 η Fin.elim0
      symm := fun {c d} h ↦ @BFEquiv.symm L ℕ c.toStructure ℕ d.toStructure 0 η
        Fin.elim0 Fin.elim0 h
      trans := fun {c d e} h₁ h₂ ↦ @BFEquiv.trans L ℕ c.toStructure ℕ d.toStructure
        ℕ e.toStructure (n := 0) (α := η) (a := Fin.elim0) (b := Fin.elim0) (c := Fin.elim0)
        h₁ h₂ }

/-- Membership in `codeBFEquivSetoid L η` is `CodeBFEquiv η`. -/
theorem codeBFEquivSetoid_r_iff {η : Ordinal.{0}} {c d : StructureSpace L} :
    (codeBFEquivSetoid L η).r c d ↔ CodeBFEquiv η c d := Iff.rfl

/-- `K` is **back-and-forth scattered**: for every level `η < ω₁`, the restriction of
`CodeBFEquiv η` to `K` has countably many classes.  The count is of classes of the restricted
relation, not of codes; the relation is this library's `CodeBFEquiv η` (single-element
back-and-forth steps from the empty tuples), and no comparison with other hierarchies of
infinitary equivalence is made. -/
def BFScattered (K : Set (StructureSpace L)) : Prop :=
  ∀ η : Ordinal.{0}, η < Ordinal.omega 1 →
    Countable (Quotient ((codeBFEquivSetoid L η).comap (Subtype.val : K → StructureSpace L)))

/-- **`BFScattered` passes to subsets**: at each level the class map of `J` factors through that
of `K`, and equal classes in `K` mean `CodeBFEquiv η` of the underlying codes. -/
theorem BFScattered.mono {J K : Set (StructureSpace L)} (hK : BFScattered K) (hJK : J ⊆ K) :
    BFScattered J := fun η hη ↦
  have := hK η hη
  countable_quotient_of_countable_range _
    (fun x : J ↦ (Quotient.mk _ ⟨x.1, hJK x.2⟩ :
      Quotient ((codeBFEquivSetoid L η).comap (Subtype.val : K → StructureSpace L))))
    -- `Quotient.exact h` is the pulled-back relation on `K`, which unfolds to `CodeBFEquiv η`
    -- of the underlying codes, the relation pulled back to `J`
    (Set.to_countable _) fun _ _ h ↦ by have := Quotient.exact h; exact this

/-! ### Uniform separation of an analytic antichain -/

/-- **The off-diagonal of a pairwise non-isomorphic set of codes has no isomorphic pair.**  The
hypothesis is the antichain clause of `HasPerfectAntichainOn`. -/
theorem not_structureIso_of_mem_offDiag {P : Set (StructureSpace L)}
    (hP : ∀ x ∈ P, ∀ y ∈ P, (structureIsoSetoid L).r x y → x = y) :
    ∀ p ∈ P.offDiag, ¬ (structureIsoSetoid L).r p.1 p.2 :=
  fun _ hp hr ↦ hp.2.2 (hP _ hp.1 _ hp.2.1 hr)

omit [L.IsRelational] in
/-- The space of codes is Hausdorff for every language (a product of discrete spaces); with
countably many relation symbols this also follows from the Polish instance. -/
private theorem t2Space_structureSpace : T2Space (StructureSpace L) :=
  inferInstanceAs (T2Space (StructureSpaceOn L ℕ))

attribute [local instance] t2Space_structureSpace

/-- **One back-and-forth level separates an analytic antichain**: for an analytic set `P` of
pairwise non-isomorphic codes there is `η < ω₁` at which no two distinct points of `P` are
back-and-forth equivalent.  This is `exists_uniform_bfSeparation` for the off-diagonal of `P`,
and the level is the one it returns.  No countability of the relation symbols is assumed. -/
theorem exists_forall_not_codeBFEquiv_of_analyticSet {P : Set (StructureSpace L)}
    (hP : AnalyticSet P) (hanti : ∀ x ∈ P, ∀ y ∈ P, (structureIsoSetoid L).r x y → x = y) :
    ∃ η : Ordinal.{0}, η < Ordinal.omega 1 ∧
      ∀ x ∈ P, ∀ y ∈ P, x ≠ y → ¬ CodeBFEquiv η x y := by
  obtain ⟨η, hη, hsep⟩ :=
    exists_uniform_bfSeparation hP.offDiag (not_structureIso_of_mem_offDiag hanti)
  exact ⟨η, hη, fun x hx y hy hxy ↦ hsep (x, y) (mem_offDiag.mpr ⟨hx, hy, hxy⟩)⟩

/-! ### No Cantor antichain, and thinness -/

/-- Cantor space is uncountable. -/
private theorem not_countable_natBool : ¬ Countable (ℕ → Bool) := by
  rw [← Cardinal.mk_le_aleph0_iff, not_le]
  simp [Cardinal.aleph0_lt_continuum]

/-- **No Cantor antichain on a back-and-forth scattered set**, for every relational language:
the range of a Cantor antichain is analytic, so one level `η < ω₁` separates its points
(`exists_forall_not_codeBFEquiv_of_analyticSet`), and the class map at that level injects Cantor
space into the countable quotient of the restriction to `K`.  No countability of the relation
symbols and no definability of `K` is assumed. -/
theorem not_hasCantorAntichainOn_of_bfScattered {K : Set (StructureSpace L)}
    (hK : BFScattered K) : ¬ HasCantorAntichainOn (structureIsoSetoid L) K := by
  rintro ⟨f, hcont, hmem, hineq⟩
  -- `PolishSpace (ℕ → Bool)` does not synthesize; both parents do
  have : PolishSpace (ℕ → Bool) := PolishSpace.mk
  have hanti : ∀ x ∈ range f, ∀ y ∈ range f, (structureIsoSetoid L).r x y → x = y := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    by_contra hne
    exact hineq a b (fun hab ↦ hne (congrArg f hab)) h
  obtain ⟨η, hη, hsep⟩ :=
    exists_forall_not_codeBFEquiv_of_analyticSet (analyticSet_range_of_polishSpace hcont) hanti
  -- the class map at level `η` is injective on the Cantor copy
  have := hK η hη
  refine not_countable_natBool (Function.Injective.countable
    (f := fun x ↦ (⟦⟨f x, hmem x⟩⟧ :
      Quotient ((codeBFEquivSetoid L η).comap (Subtype.val : K → StructureSpace L)))) ?_)
  intro x y hxy
  by_contra hne
  have hfne : f x ≠ f y := fun h ↦ hineq x y hne (h ▸ (structureIsoSetoid L).refl _)
  exact hsep _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hfne (Quotient.exact hxy)

/-- **Thinness from countably many back-and-forth classes at every level**: with countably many
relation symbols, a back-and-forth scattered set of codes contains no nonempty perfect set of
pairwise non-isomorphic codes.  Countability is used only to give the space of codes a complete
metric, in which a perfect antichain yields a Cantor antichain. -/
theorem isThinOn_of_bfScattered [Countable (Σ l, L.Relations l)] {K : Set (StructureSpace L)}
    (hK : BFScattered K) : IsThinOn (structureIsoSetoid L) K := by
  -- a complete metric compatible with the topology; the statement is unaffected
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpace L)
  exact IsThinOn.of_no_cantorAntichain (not_hasCantorAntichainOn_of_bfScattered hK)

/-! ### Countable observations -/

/-- **Countably many observed values at every level give back-and-forth scatteredness.**  For
each `η < ω₁`, let `obs η : C → Q η` be an observation whose realized values on `C` form a
countable set, and suppose that equal observations at level `η` imply `CodeBFEquiv η`.  Then `C`
is back-and-forth scattered.

Only the forward implication (equal observations imply back-and-forth equivalence) is used; the
converse is not assumed, so `obs η` need not descend to the back-and-forth classes.  At each
level this is `countable_quotient_of_countable_range` for the restriction of
`codeBFEquivSetoid L η` to `C`: the countable set of realized values surjects onto its classes,
each class being hit by the observation of any of its members.

Hypotheses deliberately absent:
* No countability of the relation symbols.
* No measurability or analyticity of `C`.
* No measurable structure on `Q η`, and no measurability of `obs η`.
* No invariance of observations under isomorphism.
* No countability of the whole target type: only its realized image is countable.
* No surjectivity, nonemptiness, sentence recovery, or orbit definability.
* No assertion that equality of observations is equivalent to BF equivalence: only the
  displayed forward implication is needed.

The target universe `w'` is independent of the universes of the language. -/
theorem bfScattered_of_countable_bfObservations (C : Set (StructureSpace L))
    {Q : Ordinal.{0} → Type w'} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (Set.range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C, obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    BFScattered C := fun η hη ↦
  countable_quotient_of_countable_range _ (obs η) (hc η hη) (hobs η hη)

/-- **No Cantor antichain from countable back-and-forth observations**, for every relational
language: `not_hasCantorAntichainOn_of_bfScattered` through
`bfScattered_of_countable_bfObservations`.  The hypotheses on `obs` are those of the bridge, and
none of the hypotheses listed there as absent is assumed; in particular no countability of the
relation symbols. -/
theorem not_hasCantorAntichainOn_of_countable_bfObservations (C : Set (StructureSpace L))
    {Q : Ordinal.{0} → Type w'} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (Set.range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C, obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    ¬ HasCantorAntichainOn (structureIsoSetoid L) C :=
  not_hasCantorAntichainOn_of_bfScattered (bfScattered_of_countable_bfObservations C obs hc hobs)

/-- **Thinness from countable back-and-forth observations**: `isThinOn_of_bfScattered` through
`bfScattered_of_countable_bfObservations`.  Countability of the relation symbols enters only
here, as in `isThinOn_of_bfScattered`: it makes the space of codes Polish, so that a perfect
antichain yields a Cantor antichain.  The bridge and the Cantor-antichain conclusion need no
countability. -/
theorem isThinOn_of_countable_bfObservations [Countable (Σ l, L.Relations l)]
    (C : Set (StructureSpace L)) {Q : Ordinal.{0} → Type w'} (obs : ∀ η, C → Q η)
    (hc : ∀ η < Ordinal.omega 1, (Set.range (obs η)).Countable)
    (hobs : ∀ η < Ordinal.omega 1, ∀ c d : C, obs η c = obs η d → CodeBFEquiv η c.1 d.1) :
    IsThinOn (structureIsoSetoid L) C :=
  isThinOn_of_bfScattered (bfScattered_of_countable_bfObservations C obs hc hobs)

end FirstOrder.Language

end

end _Consolidated_006

-- Source: InfinitaryLogic.Descriptive.CountingDichotomy
section _Consolidated_007

/-!
# Conditional Counting Dichotomy for Models

This file states the Silver–Burgess dichotomy as an explicit hypothesis, defines the
isomorphism equivalence relation on coded ℕ-models, and derives a conditional
counting theorem: for Lω₁ω sentences whose ℕ-models have bounded Scott height,
the number of isomorphism classes is either ≤ ℵ₀ or exactly 2^ℵ₀.

## Main Definitions

- `SilverBurgessDichotomy`: The Silver–Burgess dichotomy for Borel equivalence
  relations on standard Borel spaces.

The isomorphism relation `isoSetoid` this file counts is defined in
`Descriptive/StructureIsoSetoid.lean`, as the restriction of the ambient relation on
`StructureSpace L`.

## Main Results

- `counting_coded_models_dichotomy`: Conditional on `SilverBurgessDichotomy`, for
  any Lω₁ω sentence with bounded Scott height, the number of isomorphism classes
  among coded ℕ-models is either ≤ ℵ₀ or exactly 2^ℵ₀.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v w

namespace FirstOrder

namespace Language

open Cardinal Ordinal

/-- The Silver–Burgess dichotomy for Borel equivalence relations:
on a standard Borel space, a Borel equivalence relation has either
at most countably many classes or exactly continuum-many. -/

def SilverBurgessDichotomy : Prop :=
  ∀ {X : Type w} [MeasurableSpace X] [StandardBorelSpace X]
    (r : Setoid X),
    MeasurableSet {p : X × X | r.r p.1 p.2} →
    (#(Quotient r) ≤ ℵ₀) ∨ (#(Quotient r) = Cardinal.continuum)

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

omit [Countable (Σ l, L.Relations l)] in
/-- The subtype inclusion `↥(ModelsOf φ) × ↥(ModelsOf φ) → StructureSpace L × StructureSpace L`
is measurable. -/
private theorem measurable_subtypeVal_prod (φ : L.Sentenceω) :
    Measurable (fun p : ↥(ModelsOf φ) × ↥(ModelsOf φ) => (p.1.1, p.2.1)) :=
  (measurable_subtypeVal.comp measurable_fst).prodMk
    (measurable_subtypeVal.comp measurable_snd)

/-- The isomorphism relation on coded ℕ-models is measurable when Scott height is bounded.
This lifts `iso_borel_of_bounded_scottHeight` to the subtype `↥(ModelsOf φ)`. -/
private theorem isoSetoid_measurableSet
    {φ : L.Sentenceω} {α : Ordinal.{0}} (hα : α < Ordinal.omega 1)
    (hbound : ∀ (M : Type) [L.Structure M] [Countable M],
      Sentenceω.Realize φ M → scottHeight (L := L) M ≤ α) :
    MeasurableSet {p : ↥(ModelsOf φ) × ↥(ModelsOf φ) | (isoSetoid φ).r p.1 p.2} := by
  have hborel := iso_borel_of_bounded_scottHeight hα hbound
  have hset : {p : ↥(ModelsOf φ) × ↥(ModelsOf φ) | (isoSetoid φ).r p.1 p.2} =
      (fun p : ↥(ModelsOf φ) × ↥(ModelsOf φ) => (p.1.1, p.2.1)) ⁻¹'
        (IsoSet L ∩ (ModelsOf φ ×ˢ ModelsOf φ)) := by
    ext ⟨⟨c₁, hc₁⟩, ⟨c₂, hc₂⟩⟩
    simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_inter_iff,
      Set.mem_prod, IsoSet]
    exact ⟨fun h => ⟨h, hc₁, hc₂⟩, fun ⟨h, _, _⟩ => h⟩
  rw [hset]
  exact (measurable_subtypeVal_prod φ) hborel

/-- Conditional counting theorem for ℕ-models with bounded Scott height:
if the Silver–Burgess dichotomy holds, then for any Lω₁ω sentence whose
ℕ-models all have Scott height ≤ α < ω₁, the number of isomorphism classes
among ℕ-models of φ is either ≤ ℵ₀ or exactly 2^ℵ₀. -/

theorem counting_coded_models_dichotomy
    (silver : SilverBurgessDichotomy.{v})
    {φ : L.Sentenceω} {α : Ordinal.{0}} (hα : α < Ordinal.omega 1)
    (hbound : ∀ (M : Type) [L.Structure M] [Countable M],
      Sentenceω.Realize φ M → scottHeight (L := L) M ≤ α) :
    (#(Quotient (isoSetoid φ)) ≤ ℵ₀) ∨
    (#(Quotient (isoSetoid φ)) = Cardinal.continuum) :=
  silver (isoSetoid φ) (isoSetoid_measurableSet hα hbound)

end Language

end FirstOrder

end

end _Consolidated_007

-- Source: InfinitaryLogic.Descriptive.FiniteCarrier
section _Consolidated_008

/-!
# Finite-Carrier Counting via Permutation Orbits

This file proves that for structures on `Fin n`, isomorphism is the orbit
equivalence relation of `Equiv.Perm (Fin n)`, which is Borel (finite union of
graphs of continuous maps). Combined with the existing ℕ-tier result, this
gives a counting dichotomy for all countable models.

## Main Definitions

- `isoSetoidOn`: Isomorphism setoid on `ModelsOfOn (α := Fin n) φ`.
- `AllCodedIsoClasses`: Disjoint union of iso classes across all carrier tiers.

## Main Results

- `iso_iff_orbit`: Isomorphism of `Fin n`-structures = orbit of `Sym(Fin n)`.
- `isoSetoidOn_measurableSet`: The isomorphism relation on `Fin n`-models is Borel.
- `counting_fin_models_dichotomy`: Per-tier counting dichotomy.
- `allCodedIsoClasses_dichotomy`: Combined counting dichotomy for all countable models.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder

namespace Language

open Cardinal Ordinal

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-! ### Permutation action on finite-carrier structure space -/

/-- `Equiv.Perm (Fin n)` acts on `StructureSpaceOn L (Fin n)` by relabeling:
`(σ • c) ⟨R, v⟩ = c ⟨R, σ.symm ∘ v⟩`. -/
instance permSmul (n : ℕ) : SMul (Equiv.Perm (Fin n)) (StructureSpaceOn L (Fin n)) where
  smul σ c := fun ⟨R, v⟩ => c ⟨R, σ.symm ∘ v⟩

omit [L.IsRelational] [Countable (Σ l, L.Relations l)] in
@[simp]
theorem perm_smul_apply (n : ℕ) (σ : Equiv.Perm (Fin n))
    (c : StructureSpaceOn L (Fin n)) (R : Σ l, L.Relations l) (v : Fin R.1 → Fin n) :
    (σ • c) ⟨R, v⟩ = c ⟨R, σ.symm ∘ v⟩ := rfl

instance permMulAction (n : ℕ) :
    MulAction (Equiv.Perm (Fin n)) (StructureSpaceOn L (Fin n)) where
  one_smul c := by ext ⟨R, v⟩; show c ⟨R, ⇑(1 : Equiv.Perm (Fin n)).symm ∘ v⟩ = c ⟨R, v⟩; congr 1
  mul_smul σ τ c := by
    ext ⟨R, v⟩
    show c ⟨R, ⇑(σ * τ).symm ∘ v⟩ = c ⟨R, ⇑τ.symm ∘ ⇑σ.symm ∘ v⟩
    congr 1

/-! ### Isomorphism = orbit equivalence -/

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Two `Fin n`-structures are L-isomorphic iff they lie in the same `Sym(Fin n)` orbit. -/
theorem iso_iff_orbit (n : ℕ) (c₁ c₂ : StructureSpaceOn L (Fin n)) :
    Nonempty (@Language.Equiv L (Fin n) (Fin n) c₁.toStructure c₂.toStructure) ↔
    ∃ σ : Equiv.Perm (Fin n), σ • c₁ = c₂ := by
  constructor
  · rintro ⟨e⟩
    set σ := @Language.Equiv.toEquiv L (Fin n) (Fin n) c₁.toStructure c₂.toStructure e
    refine ⟨σ, ?_⟩
    ext ⟨⟨l, R⟩, v⟩
    simp only [perm_smul_apply]
    have hrel := @Language.Equiv.map_rel' L (Fin n) (Fin n) c₁.toStructure c₂.toStructure
      e l R (σ.symm ∘ v)
    rw [StructureSpaceOn.relMap_toStructure c₂,
        StructureSpaceOn.relMap_toStructure c₁] at hrel
    simp only [Equiv.toFun_as_coe] at hrel
    have hsimp : (⇑σ) ∘ ⇑σ.symm ∘ v = v := by
      funext i; simp [Function.comp]
    rw [hsimp] at hrel
    cases h₁ : c₁ ⟨⟨l, R⟩, ⇑σ.symm ∘ v⟩ <;>
    cases h₂ : c₂ ⟨⟨l, R⟩, v⟩ <;> simp_all
  · rintro ⟨σ, hσ⟩
    refine ⟨@Language.Equiv.mk L (Fin n) (Fin n) c₁.toStructure c₂.toStructure σ
      (fun f => isEmptyElim f) (fun {l} R v => ?_)⟩
    rw [StructureSpaceOn.relMap_toStructure c₂,
        StructureSpaceOn.relMap_toStructure c₁]
    have := congr_fun hσ ⟨⟨l, R⟩, σ ∘ v⟩
    simp only [perm_smul_apply] at this
    have hsimp : σ.symm ∘ (σ : Fin n → Fin n) ∘ v = v := by
      funext i; simp [Function.comp]
    rw [show (⇑σ.symm ∘ ⇑σ ∘ v) = v from hsimp] at this
    simp only [Equiv.toFun_as_coe] at *
    exact ⟨fun h => by rwa [this], fun h => by rwa [← this]⟩

/-! ### Isomorphism setoid on finite-carrier models -/

/-- **The ambient isomorphism relation at carrier `Fin n`**: two codes are related iff the
structures they decode on `Fin n` are `L`-isomorphic.  Stated on all of
`StructureSpaceOn L (Fin n)`, with no reference to any sentence.

This mirrors `structureIsoSetoid` at the `ℕ` tier, and for the same reason: perfectness of a set
of codes must be a property of the ambient space, not of whichever refinement was chosen to make
one model class Polish. -/
def structureIsoSetoidOn (L : Language.{u, v}) [L.IsRelational] (n : ℕ) :
    Setoid (StructureSpaceOn L (Fin n)) where
  r c₁ c₂ := Nonempty (@Language.Equiv L (Fin n) (Fin n)
    (StructureSpaceOn.toStructure c₁) (StructureSpaceOn.toStructure c₂))
  iseqv :=
    { refl := fun c => ⟨@Language.Equiv.refl L (Fin n) (StructureSpaceOn.toStructure c)⟩
      symm := fun {c₁ c₂} ⟨e⟩ =>
        ⟨@Language.Equiv.symm L (Fin n) (Fin n) c₁.toStructure c₂.toStructure e⟩
      trans := fun {c₁ c₂ c₃} ⟨e₁⟩ ⟨e₂⟩ =>
        ⟨@Language.Equiv.comp L (Fin n) (Fin n) c₁.toStructure c₂.toStructure
          (Fin n) c₃.toStructure e₂ e₁⟩ }

/-- The isomorphism setoid on models of φ with carrier `Fin n`: the ambient relation restricted
along the subtype inclusion.  That is its definition, not a theorem about it. -/
def isoSetoidOn (φ : L.Sentenceω) (n : ℕ) :
    Setoid ↥(ModelsOfOn (α := Fin n) φ) :=
  (structureIsoSetoidOn L n).comap Subtype.val

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Membership in the pulled-back relation is membership in the ambient one. -/
theorem isoSetoidOn_r_iff {φ : L.Sentenceω} {n : ℕ} {c₁ c₂ : ↥(ModelsOfOn (α := Fin n) φ)} :
    (isoSetoidOn φ n).r c₁ c₂ ↔ (structureIsoSetoidOn L n).r c₁.1 c₂.1 := Iff.rfl

/-- `φ` has a perfect set of pairwise non-isomorphic models with carrier `Fin n`.

The finite tier is not decoration: an infinite language can have continuum-many `Fin n` models
while having no `ℕ`-models at all, so a counting dichotomy that only spoke about `ℕ`-models would
miss that case entirely. -/
def Sentenceω.HasPerfectSetOfPairwiseNonisomorphicFinModels (φ : L.Sentenceω) (n : ℕ) : Prop :=
  HasPerfectAntichainOn (structureIsoSetoidOn L n) (ModelsOfOn (α := Fin n) φ)

/-- The ambient half of the finite-tier route: a Cantor antichain on the model class in the
ambient topology gives a perfect set of pairwise non-isomorphic `Fin n`-models.

`StructureSpaceOn L (Fin n)` is metrizable but carries no chosen metric, so the `T2Space` instance
that `HasCantorAntichainOn.hasPerfectAntichainOn` needs is produced here rather than assumed; the
topology is unchanged, so the hypothesis still applies. -/
theorem Sentenceω.hasPerfectSetFin_of_ambient_cantorAntichain {φ : L.Sentenceω} {n : ℕ}
    (h : HasCantorAntichainOn (structureIsoSetoidOn L n) (ModelsOfOn (α := Fin n) φ)) :
    φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpaceOn L (Fin n))
  exact h.hasPerfectAntichainOn

/-- **The bridge to the quotient**: a perfect set of pairwise non-isomorphic `Fin n`-models gives
continuum-many isomorphism classes at that tier.

Mirrors the `ℕ`-tier bridge and for the same reason: the antichain lives in the ambient space
while the quotient is over the subtype, so the transversal is transported through the inclusion —
which is what `isoSetoidOn` being a `comap` licenses. -/
theorem Sentenceω.HasPerfectSetOfPairwiseNonisomorphicFinModels.continuum_le
    {φ : L.Sentenceω} {n : ℕ} (h : φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n) :
    Cardinal.continuum ≤ #(Quotient (isoSetoidOn φ n)) := by
  obtain ⟨P, hperf, hne, hsub, hanti⟩ := h
  have hinj : Function.Injective
      (fun x : P => Quotient.mk (isoSetoidOn φ n) ⟨x.1, hsub x.2⟩) := by
    intro x y hxy
    have hr : (isoSetoidOn φ n).r ⟨x.1, hsub x.2⟩ ⟨y.1, hsub y.2⟩ := Quotient.exact hxy
    exact Subtype.ext (hanti x.1 x.2 y.1 y.2 (isoSetoidOn_r_iff.mp hr))
  -- as at the `ℕ` tier: a metric is needed for the cardinality of a perfect set, and the upgrade
  -- supplies one without changing the topology, so `hperf` survives
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (StructureSpaceOn L (Fin n))
  calc Cardinal.continuum = #P := (hperf.mk_eq_continuum hne).symm
    _ ≤ #(Quotient (isoSetoidOn φ n)) := Cardinal.mk_le_of_injective hinj

/-! ### Isomorphism relation is Borel on finite carriers -/

omit [L.IsRelational] [Countable ((l : ℕ) × L.Relations l)] in
/-- Each orbit map `c ↦ σ • c` is continuous on `StructureSpaceOn L (Fin n)`. -/
theorem continuous_perm_smul (n : ℕ) (σ : Equiv.Perm (Fin n)) :
    Continuous (fun c : StructureSpaceOn L (Fin n) => σ • c) := by
  apply continuous_pi
  intro ⟨R, v⟩
  exact continuous_apply (⟨R, σ.symm ∘ v⟩ : RelQueryOn L (Fin n))

/-- The isomorphism relation on `Fin n`-models is measurable.
It equals `⋃ σ : Perm(Fin n), graph(σ • ·)`, a finite union of closed sets. -/

theorem isoSetoidOn_measurableSet (φ : L.Sentenceω) (n : ℕ) :
    MeasurableSet {p : ↥(ModelsOfOn (α := Fin n) φ) × ↥(ModelsOfOn (α := Fin n) φ) |
      (isoSetoidOn φ n).r p.1 p.2} := by
  -- The relation on the subtype is the preimage of the relation on the full space
  -- under the measurable subtype inclusion.
  -- Step 1: Express the relation as ⋃ σ, {p | σ • p.1.1 = p.2.1}
  have hset : {p : ↥(ModelsOfOn (α := Fin n) φ) × ↥(ModelsOfOn (α := Fin n) φ) |
      (isoSetoidOn φ n).r p.1 p.2} =
    ⋃ σ : Equiv.Perm (Fin n),
      {p | σ • p.1.1 = p.2.1} := by
    ext ⟨⟨c₁, hc₁⟩, ⟨c₂, hc₂⟩⟩
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion]
    exact iso_iff_orbit n c₁ c₂
  rw [hset]
  -- Step 2: Finite union of measurable sets is measurable
  apply MeasurableSet.iUnion
  intro σ
  -- Step 3: Each {p | σ • p.1.1 = p.2.1} is preimage of diagonal under
  --         (p ↦ (σ • p.1.1, p.2.1))
  have hgraph : {p : ↥(ModelsOfOn (α := Fin n) φ) × ↥(ModelsOfOn (α := Fin n) φ) |
      σ • p.1.1 = p.2.1} =
    (fun p : ↥(ModelsOfOn (α := Fin n) φ) × ↥(ModelsOfOn (α := Fin n) φ) =>
      (σ • p.1.1, p.2.1)) ⁻¹' {q : StructureSpaceOn L (Fin n) × StructureSpaceOn L (Fin n) |
        q.1 = q.2} := by
    ext p; simp [Set.mem_ofPred_eq]
  rw [hgraph]
  -- Step 4: The diagonal is closed, hence measurable
  exact isClosed_diagonal.measurableSet.preimage
    (((continuous_perm_smul n σ).comp (continuous_subtypeVal.comp continuous_fst)).measurable.prodMk
      (continuous_subtypeVal.comp continuous_snd).measurable)

/-! ### Per-tier counting dichotomy -/

/-- Per-tier counting dichotomy: for each n, the iso classes among `Fin n`-models
of φ are either ≤ ℵ₀ or = 2^ℵ₀. Does NOT need bounded Scott height. -/
theorem counting_fin_models_dichotomy
    (silver : SilverBurgessDichotomy.{v})
    (φ : L.Sentenceω) (n : ℕ) :
    (#(Quotient (isoSetoidOn φ n)) ≤ ℵ₀) ∨
    (#(Quotient (isoSetoidOn φ n)) = Cardinal.continuum) := by
  have : StandardBorelSpace ↥(ModelsOfOn (α := Fin n) φ) :=
    (modelsOfOn_measurableSet φ).standardBorel
  exact silver (isoSetoidOn φ n) (isoSetoidOn_measurableSet φ n)

/-! ### Combined counting theorem -/

/-- The type of all coded isomorphism classes across all carrier tiers:
ℕ-models plus Fin n-models for each n. -/
def AllCodedIsoClasses (φ : L.Sentenceω) :=
  Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n)

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- **The finite tiers, summed**: their disjoint union has at most `ℵ₀ * bound` classes whenever
each single tier has at most `bound`.

There are countably many tiers, so this is the whole of the cardinal arithmetic the counting
theorems need on the finite side.  Stated once because three of them need it at two different
bounds (`ℵ₀` and `continuum`). -/
theorem mk_sigma_isoSetoidOn_le (φ : L.Sentenceω) (bound : Cardinal.{v})
    (hle : ∀ n, #(Quotient (isoSetoidOn φ n)) ≤ bound) :
    #(Σ n, Quotient (isoSetoidOn φ n)) ≤ ℵ₀ * bound :=
  calc #(Σ n, Quotient (isoSetoidOn φ n))
    = Cardinal.sum (fun n => #(Quotient (isoSetoidOn φ n))) := mk_sigma _
    _ ≤ Cardinal.lift.{v, 0} #ℕ * ⨆ i, Cardinal.lift.{0, v} (#(Quotient (isoSetoidOn φ i))) :=
      sum_le_lift_mk_mul_iSup_lift _
    _ = ℵ₀ * ⨆ i, #(Quotient (isoSetoidOn φ i)) := by
      rw [Cardinal.mk_nat, Cardinal.lift_aleph0]
      congr 1; apply iSup_congr; intro i; exact Cardinal.lift_uzero _
    _ ≤ ℵ₀ * bound := by
      apply mul_le_mul_right
      exact ciSup_le hle

/-- Counting dichotomy for all countable models with bounded Scott height.
The type `AllCodedIsoClasses φ` faithfully represents all isomorphism classes of
countable models of φ (via the bridge theorems `codeModel`, `iso_of_codeModel_eq`,
`codeModel_surjective`).
This theorem states the dichotomy on its cardinality. -/

theorem allCodedIsoClasses_dichotomy
    (silver : SilverBurgessDichotomy.{v})
    {φ : L.Sentenceω} {α : Ordinal.{0}} (hα : α < Ordinal.omega 1)
    (hbound : ∀ (M : Type) [L.Structure M] [Countable M],
      Sentenceω.Realize φ M → scottHeight (L := L) M ≤ α) :
    (#(AllCodedIsoClasses φ) ≤ ℵ₀) ∨
    (#(AllCodedIsoClasses φ) = Cardinal.continuum) := by
  -- Per-tier dichotomies
  have hN := counting_coded_models_dichotomy silver hα hbound
  have hFin := fun n => counting_fin_models_dichotomy silver φ n
  -- Sigma embedding: Quotient (isoSetoidOn φ n₀) ↪ Σ n, Quotient (isoSetoidOn φ n)
  have hEmbed : ∀ n₀, #(Quotient (isoSetoidOn φ n₀)) ≤
      #(Σ n, Quotient (isoSetoidOn φ n)) := fun n₀ =>
    ⟨⟨fun x => ⟨n₀, x⟩, fun a b h => eq_of_heq (Sigma.mk.inj h).2⟩⟩
  -- Case split on whether any tier has continuum-many classes
  by_cases hc : (#(Quotient (isoSetoid φ)) = Cardinal.continuum) ∨
    ∃ n, #(Quotient (isoSetoidOn φ n)) = Cardinal.continuum
  · -- Some tier = continuum → total = continuum
    right
    have hA_le : #(Quotient (isoSetoid φ)) ≤ Cardinal.continuum :=
      hN.elim (·.trans aleph0_le_continuum) le_of_eq
    have hFin_le : ∀ n, #(Quotient (isoSetoidOn φ n)) ≤ Cardinal.continuum :=
      fun n => (hFin n).elim (·.trans aleph0_le_continuum) le_of_eq
    show #(AllCodedIsoClasses φ) = Cardinal.continuum
    apply le_antisymm
    · -- Upper bound
      show #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n)) ≤ Cardinal.continuum
      rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id]
      apply add_le_of_le aleph0_le_continuum hA_le
      calc #(Σ n, Quotient (isoSetoidOn φ n))
        ≤ ℵ₀ * Cardinal.continuum := mk_sigma_isoSetoidOn_le φ _ hFin_le
        _ = Cardinal.continuum := by
          rw [Cardinal.aleph0_mul_eq aleph0_le_continuum]
    · -- Lower bound
      rcases hc with hcA | ⟨n₀, hn₀⟩
      · show Cardinal.continuum ≤ #(AllCodedIsoClasses φ)
        show Cardinal.continuum ≤ #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n))
        rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id]
        calc Cardinal.continuum = #(Quotient (isoSetoid φ)) := hcA.symm
          _ ≤ _ := le_self_add
      · show Cardinal.continuum ≤ #(AllCodedIsoClasses φ)
        show Cardinal.continuum ≤ #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n))
        rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id]
        calc Cardinal.continuum = #(Quotient (isoSetoidOn φ n₀)) := hn₀.symm
          _ ≤ #(Σ n, Quotient (isoSetoidOn φ n)) := hEmbed n₀
          _ ≤ #(Quotient (isoSetoid φ)) + #(Σ n, Quotient (isoSetoidOn φ n)) :=
            self_le_add_left _ _
  · -- No tier = continuum → all ≤ ℵ₀ → total ≤ ℵ₀
    left
    push Not at hc
    obtain ⟨hcA, hcFin⟩ := hc
    have hA_le : #(Quotient (isoSetoid φ)) ≤ ℵ₀ := hN.resolve_right hcA
    have hFin_le : ∀ n, #(Quotient (isoSetoidOn φ n)) ≤ ℵ₀ :=
      fun n => (hFin n).resolve_right (hcFin n)
    show #(Quotient (isoSetoid φ) ⊕ Σ n, Quotient (isoSetoidOn φ n)) ≤ ℵ₀
    rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id]
    apply add_le_of_le le_rfl hA_le
    calc #(Σ n, Quotient (isoSetoidOn φ n))
      ≤ ℵ₀ * ℵ₀ := mk_sigma_isoSetoidOn_le φ _ hFin_le
      _ = ℵ₀ := Cardinal.aleph0_mul_aleph0

/-! ### Bridge theorems: coded classes represent all countable models -/

section Bridge

attribute [local instance] Classical.dec

variable {φ : L.Sentenceω}

-- The generic transport API `encodeViaEquiv` and its lemmas (`toStructure_encodeViaEquiv_eq`,
-- `encodeViaEquiv_models`, `encodeViaEquiv_iso`) were promoted to
-- `Descriptive/CodeTransport.lean` (`StructureSpaceOn` namespace); this section consumes them.
open StructureSpaceOn (encodeViaEquiv encodeViaEquiv_models encodeViaEquiv_iso
  toStructure_encodeViaEquiv_eq)

/-- Map a countable model of φ to its coded iso class.
Uses `finite_or_infinite` to dispatch to the ℕ or `Fin n` tier. -/
noncomputable def codeModel
    {M : Type} [L.Structure M] [Countable M]
    (hφ : Sentenceω.Realize φ M) : AllCodedIsoClasses φ :=
  if hfin : Finite M then
    haveI := Fintype.ofFinite M
    let n := Fintype.card M
    let e : M ≃ Fin n := Fintype.equivFin M
    Sum.inr ⟨n, Quotient.mk (isoSetoidOn φ n)
      ⟨encodeViaEquiv e, encodeViaEquiv_models e hφ⟩⟩
  else
    haveI : Infinite M := not_finite_iff_infinite.mp hfin
    let e : M ≃ ℕ := (nonempty_equiv_of_countable (α := M) (β := ℕ)).some
    Sum.inl (Quotient.mk (isoSetoid φ)
      ⟨encodeViaEquiv e, encodeViaEquiv_models e hφ⟩)

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Branch equation for `codeModel` on a finite carrier.

Stated as a lemma because the unfolded body of `codeModel` is type-correct only at default
transparency (its membership proof needs `ModelsOfOn` unfolded), so `rw`/`simp` cannot select
the branch in place; term-mode `dite_eq_left` can. -/
private theorem codeModel_of_finite {M : Type} [L.Structure M] [Countable M]
    (hφ : Sentenceω.Realize φ M) (hfin : Finite M) :
    codeModel hφ = Sum.inr ⟨@Fintype.card M (Fintype.ofFinite M),
      Quotient.mk (isoSetoidOn φ _)
        ⟨encodeViaEquiv (@Fintype.equivFin M (Fintype.ofFinite M)),
          encodeViaEquiv_models _ hφ⟩⟩ :=
  dite_eq_left hfin

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Branch equation for `codeModel` on an infinite carrier. See `codeModel_of_finite` for why
this is a term-mode lemma rather than a `rw` on the unfolded definition. -/
private theorem codeModel_of_infinite {M : Type} [L.Structure M] [Countable M] [Infinite M]
    (hφ : Sentenceω.Realize φ M) (hfin : ¬Finite M) :
    codeModel hφ = Sum.inl (Quotient.mk (isoSetoid φ)
      ⟨encodeViaEquiv (nonempty_equiv_of_countable (α := M) (β := ℕ)).some,
        encodeViaEquiv_models _ hφ⟩) :=
  dite_eq_right hfin

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Compose L-equivs through encoding bijections to build iso between coded structures. -/
private theorem compose_encoded_iso
    {M N : Type} [L.Structure M] [L.Structure N] {α : Type}
    (e : @Language.Equiv L M N ‹_› ‹_›)
    (eM : M ≃ α) (eN : N ≃ α) :
    Nonempty (@Language.Equiv L α α
      (StructureSpaceOn.toStructure (encodeViaEquiv eM))
      (StructureSpaceOn.toStructure (encodeViaEquiv eN))) := by
  rw [toStructure_encodeViaEquiv_eq, toStructure_encodeViaEquiv_eq]
  -- Goal: Nonempty (@Language.Equiv L α α (inducedStructure eM) (inducedStructure eN))
  -- Build directly using Equiv.mk
  refine ⟨@Language.Equiv.mk L α α (Equiv.inducedStructure eM) (Equiv.inducedStructure eN)
    (eM.symm.trans (e.toEquiv.trans eN))
    (fun f _ => isEmptyElim ((‹L.IsRelational› _).false f))
    (fun {n} R v => ?_)⟩
  simp only [Equiv.inducedStructure_RelMap, Function.comp_def, Equiv.trans_apply,
      Equiv.toFun_as_coe]
  simp_rw [eN.symm_apply_apply]
  constructor
  · intro h; exact (e.map_rel' R (⇑eM.symm ∘ v)).mp (by convert h using 2; rfl)
  · intro h; convert (e.map_rel' R (⇑eM.symm ∘ v)).mpr h using 2; rfl

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- L-isomorphic countable models map to the same coded class. -/
theorem codeModel_eq_of_iso
    {M N : Type} [L.Structure M] [L.Structure N] [Countable M] [Countable N]
    (hφM : Sentenceω.Realize φ M) (hφN : Sentenceω.Realize φ N)
    (e : @Language.Equiv L M N ‹_› ‹_›) :
    codeModel hφM = codeModel hφN := by
  have hequiv := e.toEquiv
  by_cases hfinM : Finite M
  · -- M is finite → N is finite
    have hfinN : Finite N := Finite.of_equiv M hequiv
    have hcard : @Fintype.card M (Fintype.ofFinite M) = @Fintype.card N (Fintype.ofFinite N) :=
      @Fintype.card_congr M N (Fintype.ofFinite M) (Fintype.ofFinite N) hequiv
    rw [codeModel_of_finite hφM hfinM, codeModel_of_finite hφN hfinN]
    have h1 : ∀ (n : ℕ) (f : M ≃ Fin n) (g : N ≃ Fin n)
        (hf : @Sentenceω.Realize L φ _ (StructureSpaceOn.toStructure (encodeViaEquiv f)))
        (hg : @Sentenceω.Realize L φ _ (StructureSpaceOn.toStructure (encodeViaEquiv g))),
        Quotient.mk (isoSetoidOn φ n) ⟨encodeViaEquiv f, hf⟩ =
        Quotient.mk (isoSetoidOn φ n) ⟨encodeViaEquiv g, hg⟩ := by
      intro n f g hf hg
      apply Quotient.sound; show Nonempty _
      exact compose_encoded_iso e _ _
    suffices ∀ m (eqm : m = @Fintype.card M (Fintype.ofFinite M))
        (f : M ≃ Fin m) (g : N ≃ Fin (@Fintype.card N (Fintype.ofFinite N))),
        (Sum.inr ⟨m, Quotient.mk (isoSetoidOn φ m) ⟨encodeViaEquiv f,
            encodeViaEquiv_models f hφM⟩⟩ : AllCodedIsoClasses φ) =
        Sum.inr ⟨@Fintype.card N (Fintype.ofFinite N),
            Quotient.mk (isoSetoidOn φ _) ⟨encodeViaEquiv g,
            encodeViaEquiv_models g hφN⟩⟩ from
      this _ rfl _ _
    intro m eqm f g; subst eqm
    revert f; rw [hcard]; intro f
    congr 2
    exact h1 _ _ _ _ _
  · -- M is infinite → N is infinite
    have : Infinite M := not_finite_iff_infinite.mp hfinM
    have hfinN : ¬Finite N := fun h => hfinM (Finite.of_equiv N hequiv.symm)
    have : Infinite N := not_finite_iff_infinite.mp hfinN
    have hM_eq : codeModel hφM = Sum.inl
        ⟦⟨encodeViaEquiv (nonempty_equiv_of_countable (α := M) (β := ℕ)).some,
          encodeViaEquiv_models _ hφM⟩⟧ :=
      codeModel_of_infinite hφM hfinM
    have hN_eq : codeModel hφN = Sum.inl
        ⟦⟨encodeViaEquiv (nonempty_equiv_of_countable (α := N) (β := ℕ)).some,
          encodeViaEquiv_models _ hφN⟩⟧ :=
      codeModel_of_infinite hφN hfinN
    rw [hM_eq, hN_eq]
    congr 1
    apply Quotient.sound
    show Nonempty _
    exact compose_encoded_iso e _ _

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Models mapping to the same coded class are L-isomorphic.
The proof composes: `M ≃[L] carrier` (from `encodeViaEquiv_iso`), the carrier-carrier
L-isomorphism (extracted from the quotient equality in `h`), and `carrier ≃[L] N`
(from `encodeViaEquiv_iso`). -/
theorem iso_of_codeModel_eq
    {M N : Type} [L.Structure M] [L.Structure N] [Countable M] [Countable N]
    (hφM : Sentenceω.Realize φ M) (hφN : Sentenceω.Realize φ N)
    (h : codeModel hφM = codeModel hφN) :
    Nonempty (@Language.Equiv L M N ‹_› ‹_›) := by
  -- Compose M ≃[L] carrier ≃[L] carrier ≃[L] N via encodeViaEquiv_iso + quotient extraction.
  have compose {α : Type} {instα₁ instα₂ : L.Structure α}
      (iM : @Language.Equiv L M α ‹L.Structure M› instα₁)
      (q : @Language.Equiv L α α instα₁ instα₂)
      (iN : @Language.Equiv L N α ‹L.Structure N› instα₂) :
      Nonempty (@Language.Equiv L M N ‹_› ‹_›) :=
    -- inner : M ≃[L] α (instα₂)
    let inner := @Language.Equiv.comp L M α ‹L.Structure M› instα₁ α instα₂ q iM
    -- outer : M ≃[L] N
    ⟨@Language.Equiv.comp L M α ‹L.Structure M› instα₂ N ‹L.Structure N›
      (@Language.Equiv.symm L N α ‹L.Structure N› instα₂ iN) inner⟩
  by_cases hfinM : Finite M
  · -- Finite M → finite N: same compose pattern, Sigma-dependent extraction.
    have hfinN : Finite N := by
      by_contra hfN
      have : Infinite N := not_finite_iff_infinite.mp hfN
      rw [codeModel_of_finite hφM hfinM, codeModel_of_infinite hφN hfN] at h
      exact absurd h (by simp)
    -- Use the same pattern as codeModel_eq_of_iso finite branch:
    -- generalize over the cardinality and subst to unify Fin types.
    rw [codeModel_of_finite hφM hfinM, codeModel_of_finite hφN hfinN] at h
    have hSigma := Sum.inr.inj h
    have hcard : @Fintype.card M (Fintype.ofFinite M) =
        @Fintype.card N (Fintype.ofFinite N) := congrArg Sigma.fst hSigma
    suffices ∀ (m : ℕ) (eqm : m = @Fintype.card M (Fintype.ofFinite M))
        (f : M ≃ Fin m) (g : N ≃ Fin (@Fintype.card N (Fintype.ofFinite N)))
        (hq : (⟨m, Quotient.mk (isoSetoidOn φ m)
          ⟨encodeViaEquiv f, encodeViaEquiv_models f hφM⟩⟩ : Σ n, Quotient (isoSetoidOn φ n)) =
          ⟨@Fintype.card N (Fintype.ofFinite N), Quotient.mk (isoSetoidOn φ _)
          ⟨encodeViaEquiv g, encodeViaEquiv_models g hφN⟩⟩),
        Nonempty (@Language.Equiv L M N ‹_› ‹_›) by
      exact this _ rfl _ _ hSigma
    intro m eqm f g hq; subst eqm
    revert f hq; rw [hcard]; intro f hq
    have hq' : Quotient.mk (isoSetoidOn φ (@Fintype.card N (Fintype.ofFinite N)))
        ⟨encodeViaEquiv f, encodeViaEquiv_models f hφM⟩ =
        Quotient.mk (isoSetoidOn φ (@Fintype.card N (Fintype.ofFinite N)))
        ⟨encodeViaEquiv g, encodeViaEquiv_models g hφN⟩ :=
      eq_of_heq (Sigma.mk.inj hq).2
    obtain ⟨qIso⟩ := Quotient.exact hq'
    obtain ⟨iM⟩ := encodeViaEquiv_iso (L := L) (M := M) f
    obtain ⟨iN⟩ := encodeViaEquiv_iso (L := L) (M := N) g
    exact compose iM qIso iN
  · -- Infinite M → infinite N
    have : Infinite M := not_finite_iff_infinite.mp hfinM
    have hfinN : ¬Finite N := by
      intro hfN
      rw [codeModel_of_infinite hφM hfinM, codeModel_of_finite hφN hfN] at h
      exact absurd h (by simp)
    have : Infinite N := not_finite_iff_infinite.mp hfinN
    set eM : M ≃ ℕ := (nonempty_equiv_of_countable (α := M) (β := ℕ)).some
    set eN : N ≃ ℕ := (nonempty_equiv_of_countable (α := N) (β := ℕ)).some
    rw [codeModel_of_infinite hφM hfinM, codeModel_of_infinite hφN hfinN] at h
    obtain ⟨qIso⟩ := Quotient.exact (Sum.inl.inj h)
    obtain ⟨iM⟩ := encodeViaEquiv_iso (L := L) (M := M) eM
    obtain ⟨iN⟩ := encodeViaEquiv_iso (L := L) (M := N) eN
    exact compose iM qIso iN

omit [Countable ((l : ℕ) × L.Relations l)] in
/-- Every coded class is realized by some countable model. -/
theorem codeModel_surjective :
    ∀ q : AllCodedIsoClasses φ,
    ∃ (M : Type) (_ : L.Structure M) (_ : Countable M)
      (hφ : Sentenceω.Realize φ M), codeModel hφ = q := by
  -- Helper: given a code c on carrier α, decode it and show codeModel maps back
  -- to the same quotient class (up to the encoding isomorphism).
  intro q
  rcases q with ⟨qN⟩ | ⟨n, qFin⟩
  · -- ℕ branch: decode representative, ℕ with its toStructure is the model.
    refine Quotient.inductionOn qN fun ⟨c, hc⟩ => ?_
    -- Establish c.toStructure as the L.Structure instance on ℕ
    let instN : L.Structure ℕ := c.toStructure
    refine ⟨ℕ, instN, inferInstance, hc, ?_⟩
    -- Goal: codeModel hc = Sum.inl ⟦⟨c, hc⟩⟧
    -- codeModel hc takes dif_neg (Infinite ℕ) branch:
    --   Sum.inl ⟦⟨encodeViaEquiv e, _⟩⟧  where  e := (nonempty_equiv_of_countable).some
    -- We need: ⟦⟨encodeViaEquiv e, _⟩⟧ = ⟦⟨c, hc⟩⟧
    -- Strategy: show codeModel evaluates correctly, then use Quotient.sound
    have hInfN : ¬Finite ℕ := not_finite_iff_infinite.mpr inferInstance
    -- Prove the quotient iso in a standalone have (before unfold)
    set e := (nonempty_equiv_of_countable (α := ℕ) (β := ℕ)).some
    have hiso : @Quotient.mk _ (isoSetoid φ)
        ⟨encodeViaEquiv e, encodeViaEquiv_models e hc⟩ =
        @Quotient.mk _ (isoSetoid φ) ⟨c, hc⟩ := by
      apply Quotient.sound
      -- Need: Nonempty ((encodeViaEquiv e).toStructure ≃[L] c.toStructure)
      -- encodeViaEquiv_iso gives: Nonempty (ℕ_{instN} ≃[L] ℕ_{(encodeViaEquiv e).toStructure})
      -- .symm gives: Nonempty (ℕ_{(encodeViaEquiv e).toStructure} ≃[L] ℕ_{instN})
      -- instN = c.toStructure, so this is what we need
      obtain ⟨iso⟩ := encodeViaEquiv_iso (L := L) (M := ℕ) e
      exact ⟨@Language.Equiv.symm L ℕ ℕ instN
        (StructureSpaceOn.toStructure (encodeViaEquiv e)) iso⟩
    -- Now unfold codeModel and match
    rw [codeModel_of_infinite hc hInfN]
    exact congrArg Sum.inl hiso
  · -- Fin n branch: decode representative, Fin n with its toStructure is the model.
    refine Quotient.inductionOn qFin fun ⟨c, hc⟩ => ?_
    let instFin : L.Structure (Fin n) := c.toStructure
    refine ⟨Fin n, instFin, inferInstance, hc, ?_⟩
    -- Goal: codeModel hc = Sum.inr ⟨n, ⟦⟨c, hc⟩⟧⟩
    -- Fin n is finite, so codeModel takes the dif_pos branch
    -- After unfold: Sum.inr ⟨Fintype.card (Fin n), ⟦⟨encodeViaEquiv (equivFin (Fin n)), _⟩⟧⟩
    -- Need: card (Fin n) = n and quotient equality
    have : Finite (Fin n) := inferInstance
    rw [codeModel_of_finite hc (inferInstance : Finite (Fin n))]
    -- The unfolded codeModel uses Fintype.ofFinite (Fin n) internally.
    -- We need to match Fintype.card with n, handling the diamond.
    -- Use suffices to abstract over the cardinality and subst.
    set ftype := Fintype.ofFinite (Fin n)
    have hcard : @Fintype.card (Fin n) ftype = n :=
      (Subsingleton.elim ftype (Fin.fintype n)) ▸ Fintype.card_fin n
    -- Handle the Sigma dependency: need to transport from card(Fin n) to n
    suffices ∀ (m : ℕ) (eqm : m = @Fintype.card (Fin n) ftype)
        (f : Fin n ≃ Fin m),
        (Sum.inr ⟨m, @Quotient.mk _ (isoSetoidOn φ m)
          ⟨encodeViaEquiv f, encodeViaEquiv_models f hc⟩⟩ : AllCodedIsoClasses φ) =
        Sum.inr ⟨n, @Quotient.mk _ (isoSetoidOn φ n) ⟨c, hc⟩⟩ by
      exact this _ rfl _
    intro m eqm f; subst eqm
    revert f; rw [hcard]; intro f
    -- After revert/rw/intro: f : Fin n ≃ Fin n
    -- Need: Sum.inr ⟨n, ⟦⟨encodeViaEquiv f, _⟩⟧⟩ = Sum.inr ⟨n, ⟦⟨c, hc⟩⟧⟩
    -- Build the quotient iso
    have hqiso : @Quotient.mk _ (isoSetoidOn φ n)
        ⟨encodeViaEquiv f, encodeViaEquiv_models f hc⟩ =
        @Quotient.mk _ (isoSetoidOn φ n) ⟨c, hc⟩ := by
      apply Quotient.sound
      show Nonempty _
      obtain ⟨iso⟩ := encodeViaEquiv_iso (L := L) (M := Fin n) f
      exact ⟨@Language.Equiv.symm L (Fin n) (Fin n) instFin
        (StructureSpaceOn.toStructure (encodeViaEquiv f)) iso⟩
    exact congrArg (fun q => Sum.inr (Sigma.mk n q) : _ → AllCodedIsoClasses φ) hqiso

end Bridge

end Language

end FirstOrder

end

end _Consolidated_008

-- Source: InfinitaryLogic.Descriptive.PerfectSetDichotomy
section _Consolidated_009

/-!
# The perfect-set dichotomy across carrier tiers

Two formulations of the perfect-set dichotomy for a sentence `φ`, and their refutations from
`ℕ`-tier thinness with uncountably many `ℕ`-classes:

* `Sentenceω.PerfectSetDichotomyNat`: countably many `ℕ`-classes, or a perfect set of pairwise
  non-isomorphic `ℕ`-models.  Refuted by `not_perfectSetDichotomyNat_of_thin`.
* `Sentenceω.PerfectSetDichotomyAllCountable`: countably many classes across **all** carrier
  tiers (`AllCodedIsoClasses`), or a perfect set in the `ℕ` tier, or a perfect set in some
  finite tier `Fin n`.  Thinness on the `ℕ` tier says nothing about the finite tiers (a sentence
  with no infinite models can still have continuum many pairwise non-isomorphic one-element
  models), so the refutation needs an explicit finite-tier premise: either no perfect antichain
  in any finite tier (`not_perfectSetDichotomyAllCountable_of_thin_of_finThin`), or the stronger
  and more convenient emptiness of every finite-tier model class, `Fin 0` included
  (`not_perfectSetDichotomyAllCountable_of_thin`).  No new public predicate is introduced.

The cardinal step is the left injection of the `ℕ`-tier quotient into the sum
`AllCodedIsoClasses φ` (`mk_quotient_isoSetoid_le_allCodedIsoClasses`); no equality of
cardinals is needed.  Everything sits below `Conditional/`: no Silver.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

open Cardinal

variable {L : Language.{u, v}} [L.IsRelational] [Countable (Σ l, L.Relations l)]

/-- The `ℕ`-tier perfect-set dichotomy: countably many classes of `ℕ`-models, or a perfect set of
pairwise non-isomorphic `ℕ`-models. -/
def Sentenceω.PerfectSetDichotomyNat (φ : L.Sentenceω) : Prop :=
  #(Quotient (isoSetoid φ)) ≤ ℵ₀ ∨ φ.HasPerfectSetOfPairwiseNonisomorphicNatModels

/-- The all-countable perfect-set dichotomy: countably many classes across all carrier tiers, or
a perfect set of pairwise non-isomorphic models in the `ℕ` tier or in some finite tier. -/
def Sentenceω.PerfectSetDichotomyAllCountable (φ : L.Sentenceω) : Prop :=
  #(AllCodedIsoClasses φ) ≤ ℵ₀ ∨ φ.HasPerfectSetOfPairwiseNonisomorphicNatModels ∨
    ∃ n, φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n

omit [Countable (Σ l, L.Relations l)] in
/-- The `ℕ`-tier classes inject into the classes of all tiers (the left summand). -/
theorem mk_quotient_isoSetoid_le_allCodedIsoClasses (φ : L.Sentenceω) :
    #(Quotient (isoSetoid φ)) ≤ #(AllCodedIsoClasses φ) :=
  Cardinal.mk_le_of_injective (Sum.inl_injective (β := Σ n, Quotient (isoSetoidOn φ n)))

omit [Countable (Σ l, L.Relations l)] in
/-- An empty finite-tier model class carries no perfect set. -/
theorem Sentenceω.not_hasPerfectSetFin_of_modelsOfOn_eq_empty {φ : L.Sentenceω} {n : ℕ}
    (h : ModelsOfOn (α := Fin n) φ = ∅) : ¬ φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n := by
  rintro ⟨P, _, ⟨x, hx⟩, hsub, _⟩
  have := hsub hx
  rw [h] at this
  exact this

omit [Countable (Σ l, L.Relations l)] in
/-- **`ℕ`-tier thinness with uncountably many classes refutes the `ℕ`-tier dichotomy.** -/
theorem Sentenceω.not_perfectSetDichotomyNat_of_thin {φ : L.Sentenceω}
    (hthin : φ.IsThinOnNatModels) (hbig : ℵ₀ < #(Quotient (isoSetoid φ))) :
    ¬ φ.PerfectSetDichotomyNat := by
  rintro (h | h)
  · exact absurd h (not_le.mpr hbig)
  · exact hthin h

omit [Countable (Σ l, L.Relations l)] in
/-- **The all-countable dichotomy is refuted** from `ℕ`-tier thinness, uncountably many `ℕ`-classes,
and no perfect antichain in any finite tier. -/
theorem Sentenceω.not_perfectSetDichotomyAllCountable_of_thin_of_finThin {φ : L.Sentenceω}
    (hthin : φ.IsThinOnNatModels) (hbig : ℵ₀ < #(Quotient (isoSetoid φ)))
    (hfinthin : ∀ n, ¬ φ.HasPerfectSetOfPairwiseNonisomorphicFinModels n) :
    ¬ φ.PerfectSetDichotomyAllCountable := by
  rintro (h | h | ⟨n, h⟩)
  · exact absurd (hbig.trans_le (mk_quotient_isoSetoid_le_allCodedIsoClasses φ)) (not_lt.mpr h)
  · exact hthin h
  · exact hfinthin n h

omit [Countable (Σ l, L.Relations l)] in
/-- **The all-countable dichotomy is refuted** from `ℕ`-tier thinness, uncountably many `ℕ`-classes,
and explicit emptiness of every finite-tier model class (`Fin 0` included). -/
theorem Sentenceω.not_perfectSetDichotomyAllCountable_of_thin {φ : L.Sentenceω}
    (hthin : φ.IsThinOnNatModels) (hbig : ℵ₀ < #(Quotient (isoSetoid φ)))
    (hfin : ∀ n, ModelsOfOn (α := Fin n) φ = ∅) : ¬ φ.PerfectSetDichotomyAllCountable :=
  φ.not_perfectSetDichotomyAllCountable_of_thin_of_finThin hthin hbig fun n =>
    Sentenceω.not_hasPerfectSetFin_of_modelsOfOn_eq_empty (hfin n)

end FirstOrder.Language

end

end _Consolidated_009

-- Source: InfinitaryLogic.Descriptive.SmallVocabulary
section _Consolidated_010

/-!
# A chosen small-vocabulary presentation of a countable relational language

The coded descriptive theorems (`Descriptive/LopezEscobar.lean`, `SentenceRecovery.lean`,
`SentenceObservables.lean`, …) are stated for `L : Language.{0, 0}`, while `StructureSpace L` is
defined for every `L : Language.{u, v}`.  This module supplies a **chosen** presentation of a
countable relational `L` in `Type 0` together with the transport laws that let the small-universe
theorems be applied to `L`:

* `lang L : Language.{0, 0}`: the relation symbols of each arity renamed through `Shrink`
  (a choice: `equivShrink` is not canonical), no function symbols.
* `toLang L : lang L →ᴸ L`: the decoding homomorphism (Mathlib's `LHom` is cross-universe).
* `code`/`decode`: structure codes transported both ways by precomposing the query with the
  renaming; mutually inverse (`decode_code`, `code_decode`), continuous, hence the homeomorphism
  `codeHomeomorph` and measurable maps (`measurable_code`, `measurable_decode`).
* `iso_code_iff`: isomorphism of codes is **preserved and reflected** by `code`; the two
  directions are `code_preserves_iso` and `code_reflects_iso`.

The carrier `ℕ` and the relation interpretations do not change.  Formula transport is in
`Descriptive/SmallVocabularyLift.lean`.  The descriptive consequences are deferred to a separate
transport module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v

namespace FirstOrder.Language

/-- Each arity's relation symbols are countable when their sigma type is. -/
instance instCountableRelationsOfSigma (L : Language.{u, v}) [Countable (Σ n, L.Relations n)]
    (n : ℕ) : Countable (L.Relations n) :=
  (show Function.Injective (fun R : L.Relations n => (⟨n, R⟩ : Σ n, L.Relations n))
    from fun _ _ h => by injection h).countable

namespace SmallVocabulary

variable (L : Language.{u, v}) [L.IsRelational] [Countable (Σ n, L.Relations n)]

/-- The chosen small presentation: relation symbols of each arity shrunk into `Type 0`, no
function symbols. -/
noncomputable def lang : Language.{0, 0} where
  Functions _ := Empty
  Relations n := Shrink.{0} (L.Relations n)

instance : (lang L).IsRelational := fun _ => inferInstanceAs (IsEmpty Empty)

instance (n : ℕ) : Countable ((lang L).Relations n) :=
  (equivShrink.{0, v} (L.Relations n)).symm.injective.countable

instance : Countable (Σ n, (lang L).Relations n) := inferInstance

/-- The renaming of an arity-`n` relation symbol into the small presentation. -/
noncomputable abbrev shrinkRel (n : ℕ) : L.Relations n ≃ (lang L).Relations n :=
  equivShrink.{0, v} (L.Relations n)

/-- **The decoding homomorphism** from the small presentation to `L` (symbols only). -/
noncomputable def toLang : lang L →ᴸ L where
  onFunction := fun {_} f => isEmptyElim f
  onRelation := fun {n} R => (shrinkRel L n).symm R

omit [L.IsRelational] in
@[simp] theorem toLang_onRelation {n : ℕ} (R : (lang L).Relations n) :
    (toLang L).onRelation R = (shrinkRel L n).symm R := rfl

/-! ### Codes -/

/-- A code of `L` read as a code of the small presentation. -/
noncomputable def code (c : StructureSpace L) : StructureSpace (lang L) :=
  fun q => c ⟨⟨q.1.1, (shrinkRel L q.1.1).symm q.1.2⟩, q.2⟩

/-- A code of the small presentation read as a code of `L`. -/
noncomputable def decode (c : StructureSpace (lang L)) : StructureSpace L :=
  fun q => c ⟨⟨q.1.1, shrinkRel L q.1.1 q.1.2⟩, q.2⟩

omit [L.IsRelational] in
@[simp] theorem code_apply (c : StructureSpace L) {n : ℕ} (R : (lang L).Relations n)
    (a : Fin n → ℕ) : code L c ⟨⟨n, R⟩, a⟩ = c ⟨⟨n, (shrinkRel L n).symm R⟩, a⟩ := rfl

omit [L.IsRelational] in
@[simp] theorem decode_apply (c : StructureSpace (lang L)) {n : ℕ} (R : L.Relations n)
    (a : Fin n → ℕ) : decode L c ⟨⟨n, R⟩, a⟩ = c ⟨⟨n, shrinkRel L n R⟩, a⟩ := rfl

omit [L.IsRelational] in
@[simp] theorem decode_code (c : StructureSpace L) : decode L (code L c) = c := by
  funext ⟨⟨n, R⟩, a⟩
  exact congrArg (fun S : L.Relations n => c ⟨⟨n, S⟩, a⟩) ((shrinkRel L n).symm_apply_apply R)

omit [L.IsRelational] in
@[simp] theorem code_decode (c : StructureSpace (lang L)) : code L (decode L c) = c := by
  funext ⟨⟨n, R⟩, a⟩
  exact congrArg (fun S : (lang L).Relations n => c ⟨⟨n, S⟩, a⟩)
    ((shrinkRel L n).apply_symm_apply R)

omit [L.IsRelational] in
theorem code_injective : Function.Injective (code L) :=
  Function.LeftInverse.injective (decode_code L)

omit [L.IsRelational] in
theorem code_surjective : Function.Surjective (code L) :=
  Function.RightInverse.surjective (code_decode L)

omit [L.IsRelational] in
theorem continuous_code : Continuous (code L) :=
  continuous_pi fun _ => continuous_apply _

omit [L.IsRelational] in
theorem continuous_decode : Continuous (decode L) :=
  continuous_pi fun _ => continuous_apply _

omit [L.IsRelational] in
/-- **The code homeomorphism** between the structure spaces of `L` and of its small
presentation. -/
noncomputable def codeHomeomorph : StructureSpace L ≃ₜ StructureSpace (lang L) where
  toFun := code L
  invFun := decode L
  left_inv := decode_code L
  right_inv := code_decode L
  continuous_toFun := continuous_code L
  continuous_invFun := continuous_decode L

omit [L.IsRelational] in
@[simp] theorem codeHomeomorph_apply (c : StructureSpace L) : codeHomeomorph L c = code L c := rfl

omit [L.IsRelational] in
@[simp] theorem codeHomeomorph_symm_apply (c : StructureSpace (lang L)) :
    (codeHomeomorph L).symm c = decode L c := rfl

omit [L.IsRelational] in
theorem measurable_code : Measurable (code L) := (continuous_code L).measurable

omit [L.IsRelational] in
theorem measurable_decode : Measurable (decode L) := (continuous_decode L).measurable

/-! ### Isomorphism is preserved and reflected -/

/-- An isomorphism of the decoded `L`-structures is an isomorphism of the decoded structures of
the codes. -/
theorem code_preserves_iso {a b : StructureSpace L} (h : (structureIsoSetoid L).r a b) :
    (structureIsoSetoid (lang L)).r (code L a) (code L b) := by
  obtain ⟨e⟩ := h
  let e₀ := @Language.Equiv.toEquiv L ℕ ℕ a.toStructure b.toStructure e
  refine ⟨@Language.Equiv.mk (lang L) ℕ ℕ (code L a).toStructure (code L b).toStructure e₀
    (fun f => isEmptyElim f) (fun {n} R x => ?_)⟩
  exact @Language.Equiv.map_rel' L ℕ ℕ a.toStructure b.toStructure e n
    ((shrinkRel L n).symm R) x

/-- An isomorphism of the decoded structures of the codes is an isomorphism of the decoded
`L`-structures. -/
theorem code_reflects_iso {a b : StructureSpace L}
    (h : (structureIsoSetoid (lang L)).r (code L a) (code L b)) : (structureIsoSetoid L).r a b := by
  obtain ⟨e⟩ := h
  let e₀ := @Language.Equiv.toEquiv (lang L) ℕ ℕ (code L a).toStructure (code L b).toStructure e
  refine ⟨@Language.Equiv.mk L ℕ ℕ a.toStructure b.toStructure e₀
    (fun f => isEmptyElim f) (fun {n} R x => ?_)⟩
  have he := @Language.Equiv.map_rel' (lang L) ℕ ℕ
    (code L a).toStructure (code L b).toStructure e n (shrinkRel L n R) x
  change b ⟨⟨n, (shrinkRel L n).symm (shrinkRel L n R)⟩, e₀ ∘ x⟩ = true ↔
    a ⟨⟨n, (shrinkRel L n).symm (shrinkRel L n R)⟩, x⟩ = true at he
  rwa [(shrinkRel L n).symm_apply_apply] at he

/-- **Isomorphism is preserved and reflected** by `code`. -/
theorem iso_code_iff (a b : StructureSpace L) :
    (structureIsoSetoid (lang L)).r (code L a) (code L b) ↔ (structureIsoSetoid L).r a b :=
  ⟨code_reflects_iso L, code_preserves_iso L⟩

end SmallVocabulary

end FirstOrder.Language

end

end _Consolidated_010

-- Source: InfinitaryLogic.Descriptive.SmallVocabularyLift
section _Consolidated_011

/-!
# Lifting formulas of the small presentation back to the original language

`liftFormula` sends a formula of `lang L` to the formula of `L` obtained by decoding each relation
symbol through `toLang L`.  It is a self-contained definition: `BoundedFormulaω.mapLanguage`
takes both languages in the same universe pair, which excludes this case, and that definition is
left unchanged.

* `realize_liftFormula`: the lift holds in `c.toStructure` iff the original holds in
  `(code L c).toStructure`, for every valuation.
* `qrank_liftFormula`: the quantifier rank is unchanged.
* `modelsOf_liftFormula`: `ModelsOf (liftFormula L ψ) = code L ⁻¹' ModelsOf ψ`, with the
  pointwise form `code_mem_modelsOf_iff`.

No lowering of `L`-formulas into the small presentation is provided.  The vocabulary is relational,
so terms are variables.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

universe u v uι u'

namespace FirstOrder.Language.SmallVocabulary

variable (L : Language.{u, v}) [L.IsRelational] [Countable (Σ n, L.Relations n)]

/-- Terms of the small presentation are variables (the vocabulary is relational). -/
def liftTerm {γ : Type u'} : (lang L).Term γ → L.Term γ
  | .var x => .var x
  | .func f _ => isEmptyElim f

omit [L.IsRelational] in
@[simp] theorem liftTerm_var {γ : Type u'} (x : γ) : liftTerm L (.var x
    : (lang L).Term γ) = .var x :=
  rfl

/-- **Lifting a formula** of the small presentation to `L`: decode each relation symbol. -/
noncomputable def liftFormula {ι : Type uι} {γ : Type u'} :
    ∀ {n : ℕ}, (lang L).BoundedFormulaInf ι γ n → L.BoundedFormulaInf ι γ n
  | _, .falsum => .falsum
  | _, .equal t₁ t₂ => .equal (liftTerm L t₁) (liftTerm L t₂)
  | _, .rel R ts => .rel ((toLang L).onRelation R) fun i => liftTerm L (ts i)
  | _, .imp φ ψ => .imp (liftFormula φ) (liftFormula ψ)
  | _, .all φ => .all (liftFormula φ)
  | _, .iSup φs => .iSup fun i => liftFormula (φs i)
  | _, .iInf φs => .iInf fun i => liftFormula (φs i)

theorem realize_liftTerm {γ : Type u'} (c : StructureSpace L) (t : (lang L).Term γ)
    (w : γ → ℕ) :
    @Term.realize L ℕ c.toStructure γ w (liftTerm L t) =
      @Term.realize (lang L) ℕ (code L c).toStructure γ w t := by
  cases t with
  | var x => rfl
  | func f _ => exact isEmptyElim f

/-- **Realization is preserved by lifting**: the lifted formula holds in the decoded structure of
`c` iff the original holds in the decoded structure of its code. -/
theorem realize_liftFormula {ι : Type uι} {γ : Type u'} (c : StructureSpace L) {n : ℕ}
    (φ : (lang L).BoundedFormulaInf ι γ n) (v : γ → ℕ) (xs : Fin n → ℕ) :
    @BoundedFormulaInf.Realize L ι γ ℕ c.toStructure n (liftFormula L φ) v xs ↔
      @BoundedFormulaInf.Realize (lang L) ι γ ℕ (code L c).toStructure n φ v xs := by
  induction φ with
  | falsum => exact Iff.rfl
  | equal t₁ t₂ =>
    change @Term.realize L ℕ c.toStructure _ _ (liftTerm L t₁) =
        @Term.realize L ℕ c.toStructure _ _ (liftTerm L t₂) ↔ _
    rw [realize_liftTerm, realize_liftTerm]
    exact Iff.rfl
  | rel R ts =>
    change c ⟨⟨_, (shrinkRel L _).symm R⟩,
        fun i => @Term.realize L ℕ c.toStructure _ _ (liftTerm L (ts i))⟩ = true ↔
      code L c ⟨⟨_, R⟩, fun i => @Term.realize (lang L) ℕ (code L c).toStructure _ _ (ts i)⟩ = true
    simp only [realize_liftTerm]
    exact Iff.rfl
  | imp φ ψ ihφ ihψ => exact imp_congr (ihφ xs) (ihψ xs)
  | all φ ih => exact forall_congr' fun y => ih (Fin.snoc xs y)
  | iSup φs ih => exact exists_congr fun i => ih i xs
  | iInf φs ih => exact forall_congr' fun i => ih i xs

omit [L.IsRelational] in
/-- **The quantifier rank is preserved by lifting.** -/
theorem qrank_liftFormula {ι : Type uι} {γ : Type u'} {n : ℕ}
    (φ : (lang L).BoundedFormulaInf ι γ n) : (liftFormula L φ).qrank = φ.qrank := by
  induction φ with
  | falsum => rfl
  | equal _ _ => rfl
  | rel _ _ => rfl
  | imp φ ψ ihφ ihψ =>
    change max (liftFormula L φ).qrank (liftFormula L ψ).qrank = max φ.qrank ψ.qrank
    rw [ihφ, ihψ]
  | all φ ih =>
    change Order.succ (liftFormula L φ).qrank = Order.succ φ.qrank
    rw [ih]
  | iSup φs ih =>
    change (⨆ i, (liftFormula L (φs i)).qrank) = ⨆ i, (φs i).qrank
    simp only [ih]
  | iInf φs ih =>
    change (⨆ i, (liftFormula L (φs i)).qrank) = ⨆ i, (φs i).qrank
    simp only [ih]

/-- **Models through the presentation**: the code of `c` models a sentence of the small
presentation iff `c` models its lift. -/
theorem code_mem_modelsOf_iff (c : StructureSpace L) (ψ : (lang L).Sentenceω) :
    code L c ∈ ModelsOf ψ ↔ c ∈ ModelsOf (liftFormula L ψ) :=
  (realize_liftFormula L c ψ Empty.elim Fin.elim0).symm

/-- The models of a lifted sentence are the preimage of the models of the original. -/
theorem modelsOf_liftFormula (ψ : (lang L).Sentenceω) :
    ModelsOf (liftFormula L ψ) = code L ⁻¹' ModelsOf ψ :=
  Set.ext fun c => (code_mem_modelsOf_iff L c ψ).symm

end FirstOrder.Language.SmallVocabulary

end

end _Consolidated_011
