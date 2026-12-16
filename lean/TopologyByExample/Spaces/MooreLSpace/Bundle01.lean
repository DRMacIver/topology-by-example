/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.LinearAlgebra.LinearIndependent.Defs
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Spaces.MooreLSpace.Bundle01`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
section _Consolidated_001

/-!
# Hereditarily Lindelöf spaces: criteria and the passage to perfect normality

General topology used for Moore's ZFC L-space, a regular hereditarily Lindelöf space that is
not separable.

## Main statements

* `perfectlyNormalSpace_and_not_separableSpace_and_lindelofSpace`: a regular hereditarily
  Lindelöf space is perfectly normal and Lindelöf; so a non-separable one is perfectly normal,
  not separable and Lindelöf. Perfect normality is
  `TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace`.
* `hereditarilyLindelofSpace_iff_countable_sUnion`: a space is hereditarily Lindelöf iff every
  family of open sets has a countable subfamily with the same union;
  `hereditarilyLindelofSpace_of_isTopologicalBasis`: it suffices to check families of sets of a
  given basis.
* `exists_rightSeparated_of_not_hereditarilyLindelofSpace`: a space that is not hereditarily
  Lindelöf contains a right-separated `ω₁`-sequence, witnessed by basic open sets.
* `not_separableSpace_of_surjective`, `not_separableSpace_of_leftSeparated`,
  `not_separableSpace_range_of_leftSeparated`: an `ω₁`-sequence whose initial segments are not
  dense (for instance a left-separated one) spans a non-separable space.
* `Topology.IsInducing.hereditarilyLindelofSpace`: hereditary Lindelöfness passes along inducing
  maps.

## Implementation notes

The right-separated sequence is built by well-founded recursion on `ω₁`: at stage `α` the sets
`U β` chosen so far form a countable subfamily of the given family, so do not cover its union,
and we pick a point outside them and a member of the family containing it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Perfect normality -/

/-- A regular hereditarily Lindelöf space that is not separable is perfectly normal, not
separable and Lindelöf. -/
theorem perfectlyNormalSpace_and_not_separableSpace_and_lindelofSpace [RegularSpace X]
    [HereditarilyLindelofSpace X] (h : ¬SeparableSpace X) :
    PerfectlyNormalSpace X ∧ ¬SeparableSpace X ∧ LindelofSpace X :=
  ⟨perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, h, inferInstance⟩

/-- A regular hereditarily Lindelöf space in `Type` that is not separable witnesses the
existence of a perfectly normal, non-separable Lindelöf space. -/
theorem exists_perfectlyNormalSpace_not_separableSpace_lindelofSpace {Z : Type}
    [TopologicalSpace Z] [RegularSpace Z] [HereditarilyLindelofSpace Z] (h : ¬SeparableSpace Z) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PerfectlyNormalSpace X ∧ ¬SeparableSpace X ∧ LindelofSpace X :=
  ⟨Z, inferInstance, perfectlyNormalSpace_and_not_separableSpace_and_lindelofSpace h⟩

/-! ### Countable subfamilies -/

/-- A space is hereditarily Lindelöf if and only if every family of open sets has a countable
subfamily with the same union. -/
theorem hereditarilyLindelofSpace_iff_countable_sUnion :
    HereditarilyLindelofSpace X ↔ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) →
      ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = ⋃₀ 𝒰 := by
  refine ⟨fun _ 𝒰 h𝒰 ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨t, htc, ht⟩ := eq_open_union_countable (fun U : 𝒰 ↦ (U : Set X)) fun U ↦ h𝒰 U U.property
    refine ⟨Subtype.val '' t, by simp, htc.image _, ?_⟩
    rw [sUnion_image, ht, sUnion_eq_iUnion]
  · refine HereditarilyLindelofSpace.of_forall_isOpen fun s _ ↦ ?_
    refine isLindelof_of_countable_subcover fun U hUo hsU ↦ ?_
    obtain ⟨𝒱, h𝒱U, h𝒱c, h𝒱⟩ := h (range U) (forall_mem_range.2 hUo)
    choose g hg using fun V : 𝒱 ↦ h𝒱U V.property
    have := h𝒱c.to_subtype
    refine ⟨range g, countable_range g, ?_⟩
    rw [biUnion_range]
    simp_rw [hg, ← sUnion_eq_iUnion, h𝒱, sUnion_range]
    exact hsU

/-- A space is hereditarily Lindelöf as soon as every family of sets of a topological basis has a
countable subfamily with the same union. -/
theorem hereditarilyLindelofSpace_of_isTopologicalBasis {B : Set (Set X)}
    (hB : IsTopologicalBasis B)
    (h : ∀ 𝒰 ⊆ B, ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = ⋃₀ 𝒰) : HereditarilyLindelofSpace X := by
  refine hereditarilyLindelofSpace_iff_countable_sUnion.2 fun 𝒰 h𝒰 ↦ ?_
  set 𝒲 : Set (Set X) := {b ∈ B | ∃ U ∈ 𝒰, b ⊆ U}
  have h𝒲 : ⋃₀ 𝒲 = ⋃₀ 𝒰 := by
    refine subset_antisymm (sUnion_subset fun b hb ↦ ?_) (sUnion_subset fun U hU x hx ↦ ?_)
    · obtain ⟨U, hU, hbU⟩ := hb.2
      exact hbU.trans (subset_sUnion_of_mem hU)
    · obtain ⟨b, hbB, hxb, hbU⟩ := hB.exists_subset_of_mem_open hx (h𝒰 U hU)
      exact mem_sUnion_of_mem hxb ⟨hbB, U, hU, hbU⟩
  obtain ⟨𝒱, h𝒱𝒲, h𝒱c, h𝒱⟩ := h 𝒲 fun _ hb ↦ hb.1
  choose g hg𝒰 hgb using fun b : 𝒱 ↦ (h𝒱𝒲 b.property).2
  have := h𝒱c.to_subtype
  refine ⟨range g, range_subset_iff.2 hg𝒰, countable_range g, subset_antisymm
    (sUnion_mono (range_subset_iff.2 hg𝒰)) ?_⟩
  rw [← h𝒲, ← h𝒱]
  exact sUnion_subset fun b hb ↦ (hgb ⟨b, hb⟩).trans (subset_sUnion_of_mem (mem_range_self _))

/-- If a space is not hereditarily Lindelöf, some family of sets of a given basis has no
countable subfamily with the same union. -/
theorem exists_not_countable_sUnion_of_not_hereditarilyLindelofSpace {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (h : ¬HereditarilyLindelofSpace X) :
    ∃ 𝒰 ⊆ B, ∀ 𝒱 ⊆ 𝒰, 𝒱.Countable → ⋃₀ 𝒱 ≠ ⋃₀ 𝒰 := by
  by_contra! h'
  exact h (hereditarilyLindelofSpace_of_isTopologicalBasis hB h')

/-! ### Right-separated sequences -/

/-- If a space is not hereditarily Lindelöf, then for any basis `B` there are points `x α` and
basic open sets `U α ∋ x α`, indexed by `ω₁`, such that `x β ∉ U α` whenever `α < β`: an
uncountable right-separated sequence. -/
theorem exists_rightSeparated_of_not_hereditarilyLindelofSpace {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (h : ¬HereditarilyLindelofSpace X) :
    ∃ (x : OmegaOne → X) (U : OmegaOne → Set X), (∀ α, U α ∈ B) ∧ (∀ α, x α ∈ U α) ∧
      ∀ α β, α < β → x β ∉ U α := by
  classical
  obtain ⟨𝒰, h𝒰B, h𝒰⟩ := exists_not_countable_sUnion_of_not_hereditarilyLindelofSpace hB h
  -- A default choice, used only to make the recursion total.
  have hp₀ : ∃ p : X × Set X, p.2 ∈ 𝒰 ∧ p.1 ∈ p.2 := by
    by_contra! hp
    refine h𝒰 ∅ (empty_subset _) countable_empty ?_
    rw [sUnion_empty, eq_comm, sUnion_eq_empty]
    exact fun U hU ↦ eq_empty_iff_forall_notMem.2 fun x hx ↦ hp (x, U) hU hx
  let F : OmegaOne → X × Set X := WellFoundedLT.fix fun α g ↦
    if hα : ∃ p : X × Set X, p.2 ∈ 𝒰 ∧ p.1 ∈ p.2 ∧ ∀ β (hβ : β < α), p.1 ∉ (g β hβ).2 then
      hα.choose else hp₀.choose
  have hF (α : OmegaOne) : F α = if hα : ∃ p : X × Set X, p.2 ∈ 𝒰 ∧ p.1 ∈ p.2 ∧
      ∀ β (_ : β < α), p.1 ∉ (F β).2 then hα.choose else hp₀.choose :=
    WellFoundedLT.fix_eq _ α
  have hmem (α : OmegaOne) : (F α).2 ∈ 𝒰 ∧ (F α).1 ∈ (F α).2 := by
    rw [hF α]
    split_ifs with hα
    · exact ⟨hα.choose_spec.1, hα.choose_spec.2.1⟩
    · exact hp₀.choose_spec
  have hex (α : OmegaOne) : ∃ p : X × Set X, p.2 ∈ 𝒰 ∧ p.1 ∈ p.2 ∧
      ∀ β (_ : β < α), p.1 ∉ (F β).2 := by
    have hsub : (fun β ↦ (F β).2) '' Iio α ⊆ 𝒰 := image_subset_iff.2 fun β _ ↦ (hmem β).1
    have hne := h𝒰 _ hsub ((OmegaOne.countable_Iio α).image _)
    obtain ⟨x, hx𝒰, hx⟩ := exists_of_ssubset ((sUnion_mono hsub).ssubset_of_ne hne)
    obtain ⟨U, hU, hxU⟩ := hx𝒰
    exact ⟨(x, U), hU, hxU, fun β hβ hxβ ↦ hx (mem_sUnion_of_mem hxβ (mem_image_of_mem _ hβ))⟩
  refine ⟨fun α ↦ (F α).1, fun α ↦ (F α).2, fun α ↦ h𝒰B (hmem α).1, fun α ↦ (hmem α).2,
    fun α β hαβ ↦ ?_⟩
  have hβ := hF β
  split_ifs at hβ with hex'
  · change (F β).1 ∉ (F α).2
    rw [hβ]
    exact hex'.choose_spec.2.2 α hαβ
  · exact absurd (hex β) hex'

/-- If a space is not hereditarily Lindelöf, there are points `x α` and open sets `U α ∋ x α`,
indexed by `ω₁`, such that `x β ∉ U α` whenever `α < β`. -/
theorem exists_rightSeparated_of_not_hereditarilyLindelofSpace' (h : ¬HereditarilyLindelofSpace X) :
    ∃ (x : OmegaOne → X) (U : OmegaOne → Set X), (∀ α, IsOpen (U α)) ∧ (∀ α, x α ∈ U α) ∧
      ∀ α β, α < β → x β ∉ U α :=
  exists_rightSeparated_of_not_hereditarilyLindelofSpace isTopologicalBasis_opens h

/-- A space with no uncountable right-separated sequence of basic open sets is hereditarily
Lindelöf. -/
theorem hereditarilyLindelofSpace_of_forall_not_rightSeparated {B : Set (Set X)}
    (hB : IsTopologicalBasis B)
    (h : ∀ (x : OmegaOne → X) (U : OmegaOne → Set X), (∀ α, U α ∈ B) → (∀ α, x α ∈ U α) →
      ∃ α β, α < β ∧ x β ∈ U α) :
    HereditarilyLindelofSpace X := by
  by_contra hHL
  obtain ⟨x, U, hUB, hxU, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace hB hHL
  obtain ⟨α, β, hαβ, hβ⟩ := h x U hUB hxU
  exact hsep α β hαβ hβ

omit [TopologicalSpace X] in
/-- The points of a right-separated sequence are distinct. -/
theorem injective_of_rightSeparated {x : OmegaOne → X} {U : OmegaOne → Set X}
    (hxU : ∀ α, x α ∈ U α) (hsep : ∀ α β, α < β → x β ∉ U α) : Function.Injective x := by
  intro α β hαβ
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact hsep α β h (hαβ ▸ hxU α)
  · exact hsep β α h (hαβ ▸ hxU β)

omit [TopologicalSpace X] in
/-- The points of a left-separated sequence are distinct. -/
theorem injective_of_leftSeparated {x : OmegaOne → X} {U : OmegaOne → Set X}
    (hxU : ∀ α, x α ∈ U α) (hsep : ∀ α β, β < α → x β ∉ U α) : Function.Injective x := by
  intro α β hαβ
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact hsep β α h (hαβ ▸ hxU β)
  · exact hsep α β h (hαβ ▸ hxU α)

/-! ### Non-separability -/

/-- If `X` is the image of an `ω₁`-sequence none of whose initial segments `{x β | β ≤ α}` is
dense, then `X` is not separable. -/
theorem not_separableSpace_of_surjective {x : OmegaOne → X} (hx : Function.Surjective x)
    (h : ∀ α, ¬Dense (x '' Iic α)) : ¬SeparableSpace X := by
  intro hS
  obtain ⟨D, hDc, hDd⟩ := hS.exists_countable_dense
  choose g hg using hx
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hDc.image g)
  refine h α (hDd.mono fun d hd ↦ ⟨g d, hα (mem_image_of_mem g hd), hg d⟩)

/-- If `X` is the image of a left-separated `ω₁`-sequence (open sets `U α ∋ x α` with
`x β ∉ U α` whenever `β < α`), then `X` is not separable. -/
theorem not_separableSpace_of_leftSeparated {x : OmegaOne → X} {U : OmegaOne → Set X}
    (hx : Function.Surjective x) (hU : ∀ α, IsOpen (U α)) (hxU : ∀ α, x α ∈ U α)
    (hsep : ∀ α β, β < α → x β ∉ U α) : ¬SeparableSpace X := by
  refine not_separableSpace_of_surjective hx fun α hd ↦ ?_
  obtain ⟨γ, hαγ⟩ := exists_gt α
  obtain ⟨_, hyU, β, hβα, rfl⟩ := hd.inter_open_nonempty (U γ) (hU γ) ⟨x γ, hxU γ⟩
  exact hsep γ β (lt_of_le_of_lt hβα hαγ) hyU

/-- The range of a left-separated `ω₁`-sequence (open sets `U α ∋ x α` with `x β ∉ U α`
whenever `β < α`) is not separable. -/
theorem not_separableSpace_range_of_leftSeparated {x : OmegaOne → X} {U : OmegaOne → Set X}
    (hU : ∀ α, IsOpen (U α)) (hxU : ∀ α, x α ∈ U α) (hsep : ∀ α β, β < α → x β ∉ U α) :
    ¬SeparableSpace (range x) :=
  not_separableSpace_of_leftSeparated (U := fun α ↦ Subtype.val ⁻¹' U α)
    rangeFactorization_surjective (fun α ↦ continuous_subtypeVal.isOpen_preimage _ (hU α))
    hxU hsep

/-! ### Transfer -/

/-- Hereditary Lindelöfness passes to the domain of an inducing map. -/
protected theorem _root_.Topology.IsInducing.hereditarilyLindelofSpace
    [HereditarilyLindelofSpace Y] {f : X → Y} (hf : IsInducing f) :
    HereditarilyLindelofSpace X :=
  ⟨fun _ _ ↦ hf.isLindelof_iff.2 (HereditarilyLindelofSpace.isLindelof _)⟩

/-- A subset of a hereditarily Lindelöf space is hereditarily Lindelöf (as a subspace). -/
theorem hereditarilyLindelofSpace_subtype [HereditarilyLindelofSpace X] (s : Set X) :
    HereditarilyLindelofSpace s :=
  inferInstance

/-- A subspace of a product of regular spaces is regular. -/
example {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] [∀ i, RegularSpace (Z i)]
    (s : Set (∀ i, Z i)) : RegularSpace s :=
  inferInstance


end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.MooreLSpace.Interface
section _Consolidated_002

/-!
# Moore's L-space: the shared interface

Moore's ZFC L-space is a regular, hereditarily Lindelöf, non-separable topology on the countable
ordinals `Ω = ω₁`, pulled back from a power of the circle along the map sending `β` to the point
`α ↦ (c α β + 1) • z α` (for `α < β`), where `z` is a `ℤ`-independent family in the circle and `c`
is Moore's oscillation colouring. This file fixes the definitions shared by the parts of the
proof.

## Main definitions

* `oscList s t l`: the number of consecutive pairs `x, y` of the list `l` with `s x ≤ t x` and
  `t y < s y`.
* `osc e L α β`: Moore's oscillation of `e α` over `e β` along the lower trace `L α β`.
* `CoherentFTO e`: `e` is a coherent sequence of finite-to-one functions.
* `LowerTraceAxioms L`: the properties of the lower trace of walks used by the oscillation
  theorem.
* `OscHypothesis c`: the conclusion of the oscillation theorem used to build the space.
* `UniformKronecker`: a uniform form of Kronecker's theorem on the torus.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- The countable ordinals. -/
abbrev Ω := TopologyByExample.OmegaOne

/-- Oscillation count of `s` over `t` along a list (intended: an ascending list of ordinals):
the number of consecutive pairs `x, y` with `s x ≤ t x` and `t y < s y`. -/
def oscList (s t : Ω → ℕ) : List Ω → ℕ
  | x :: y :: rest => (if s x ≤ t x ∧ t y < s y then 1 else 0) + oscList s t (y :: rest)
  | _ => 0

/-- Moore's `osc(α, β)`: oscillations of `e α` over `e β` along the lower trace `L α β`, listed
in increasing order. -/
noncomputable def osc (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (α β : Ω) : ℕ :=
  oscList (e α) (e β) ((L α β).sort (· ≤ ·))

/-- A coherent sequence of finite-to-one functions (`e a` read on `Iio a`): each `e a` takes each
value only finitely often below `a`, and `e a`, `e μ` differ at only finitely many points below
`μ < a`. -/
structure CoherentFTO (e : Ω → Ω → ℕ) : Prop where
  finite_le : ∀ a n, {γ | γ < a ∧ e a γ ≤ n}.Finite
  finite_ne : ∀ a μ, μ < a → {γ | γ < μ ∧ e a γ ≠ e μ γ}.Finite

/-- The properties of the lower trace `L α β` (for `α ≤ β`) that the oscillation theorem uses:
it is empty on the diagonal, lies below `α` (for `⊥ < α`), is nonempty for `⊥ < α < β`,
concatenates along `α ≤ β ≤ γ` when the pieces are separated (Moore's Fact 1), and at a limit
`δ` the traces `L ξ δ` for `ξ` close to `δ` lie above any given `γ₀ < δ` (Moore's Fact 2). -/
structure LowerTraceAxioms (L : Ω → Ω → Finset Ω) : Prop where
  self : ∀ α, L α α = ∅
  lt : ∀ α β, ⊥ < α → ∀ ξ ∈ L α β, ξ < α
  nonempty : ∀ α β, ⊥ < α → α < β → (L α β).Nonempty
  concat : ∀ α β γ, α ≤ β → β ≤ γ → (∀ x ∈ L β γ, ∀ y ∈ L α β, x < y) →
    L α γ = L α β ∪ L β γ
  limit : ∀ δ, IsSuccLimit δ → ∀ γ₀ < δ, ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ L ξ δ, γ₀ < x

/-- The conclusion of the oscillation theorem used to build the space (Moore's Lemma 4.1, case
`l = 1`, conclusions (1)–(2), with families given as unbounded sets of `k`-tuples): for unbounded
families `A` of `k`-tuples and `B` of ordinals and every `n`, some `a ∈ A` lies below `n + 1`
members `b m` of `B` along which every `c (a i) (b m)` increases by exactly one at each step. -/
def OscHypothesis (c : Ω → Ω → ℕ) : Prop :=
  ∀ (k : ℕ) (A : Set (Fin k → Ω)) (B : Set Ω),
    (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, γ < b) →
    ∀ n : ℕ, ∃ a ∈ A, ∃ b : Fin (n + 1) → Ω, (∀ m, b m ∈ B) ∧ (∀ i m, a i < b m) ∧
      ∀ i m, c (a i) (b m) = c (a i) (b 0) + (m : ℕ)

/-- Uniform Kronecker theorem: for a `ℤ`-independent point `z` of the torus and a nonempty open
set `U`, a bounded number of steps along the orbit of `z` from any starting point `u` reaches
`U`. -/
def UniformKronecker : Prop :=
  ∀ (k : ℕ) (z : Fin k → UnitAddCircle), LinearIndependent ℤ z →
    ∀ U : Set (Fin k → UnitAddCircle), IsOpen U → U.Nonempty →
      ∃ N : ℕ, ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N, u + m • z ∈ U

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.MooreLSpace.ClosingOff
section _Consolidated_003

/-!
# Closing off, reflection, and oscillation along concatenated lists

This file replaces the countable elementary submodels of Moore's proof of the oscillation
theorem by an abstract closing-off argument. A countable ordinal `δ` is closed under a
countable-valued operation `F : Ω → Set Ω` if `F ν` lies below `δ` for every `ν < δ`. Such `δ`
are unbounded, and can be taken to be limits of closed limits. Given parameters with countably
many values of each rank, a closed `δ` above the rank of a parameter reflects unboundedness of
a set and the existence of a witness.

## Main results

* `exists_closedUnder`: unboundedly many limits closed under `F` that are limits of closed limits.
* `reflect_unbounded`, `reflect_witness`: reflection of unboundedness and of witnesses.
* `countable_range_restr`: for a coherent sequence `e`, only countably many restrictions
  `e β ↾ γ` occur.
* `oscList_append`, `sort_union_of_lt`: oscillation along a concatenation, and sorting a union of
  two separated finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- `δ` is closed under the countable-valued operation `F`. -/
def ClosedUnder (F : Ω → Set Ω) (δ : Ω) : Prop := ∀ ν < δ, ∀ x ∈ F ν, x < δ

/-- Closure under a union of operations. -/
theorem closedUnder_union {F G : Ω → Set Ω} {δ : Ω} :
    ClosedUnder (F ⊔ G) δ ↔ ClosedUnder F δ ∧ ClosedUnder G δ :=
  ⟨fun h ↦ ⟨fun ν hν x hx ↦ h ν hν x (Or.inl hx), fun ν hν x hx ↦ h ν hν x (Or.inr hx)⟩,
    fun h ν hν x hx ↦ hx.elim (h.1 ν hν x) (h.2 ν hν x)⟩

/-- The supremum of the iterates of an inflationary map: a limit `δ > γ` such that every
`β < δ` lies below some `x` with `g x < δ`. -/
private theorem exists_iterate_sup (g : Ω → Ω) (hg : ∀ x, x < g x) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ∀ β < δ, ∃ x, β ≤ x ∧ g x < δ := by
  set s : ℕ → Ω := fun n ↦ g^[n] γ
  have hs : ∀ n, s (n + 1) = g (s n) := fun n ↦ Function.iterate_succ_apply' g n γ
  have hbdd : BddAbove (range s) := OmegaOne.bddAbove_of_countable (countable_range s)
  have hlt : ∀ n, s n < ⨆ m, s m := fun n ↦
    (hs n ▸ hg (s n)).trans_le (le_ciSup hbdd (n + 1))
  have key : ∀ β < ⨆ m, s m, ∃ x, β ≤ x ∧ g x < ⨆ m, s m := fun β hβ ↦ by
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 hβ
    exact ⟨s n, hn.le, hs n ▸ hlt (n + 1)⟩
  refine ⟨⨆ m, s m, hlt 0, ?_, key⟩
  refine ⟨fun hmin ↦ (hlt 0).not_ge (hmin.eq_bot ▸ bot_le), isSuccPrelimit_of_succ_lt ?_⟩
  intro β hβ
  obtain ⟨x, hβx, hx⟩ := key β hβ
  exact (succ_le_of_lt (hβx.trans_lt (hg x))).trans_lt hx

/-- Closing off: unboundedly many limits `δ` closed under `F` that are themselves limits of
closed limits. -/
theorem exists_closedUnder (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ' := by
  -- a strict upper bound of `x` and of every `F ν` with `ν ≤ x`
  have hG : ∀ x, ∃ y, x < y ∧ ∀ ν ≤ x, ∀ z ∈ F ν, z < y := fun x ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iic x).biUnion fun ν _ ↦ hF ν)
    obtain ⟨y, hy⟩ := exists_gt (max x b)
    exact ⟨y, (le_max_left _ _).trans_lt hy, fun ν hν z hz ↦
      (hb (mem_biUnion (x := ν) (mem_Iic.2 hν) hz)).trans_lt ((le_max_right _ _).trans_lt hy)⟩
  choose G hGx hGF using hG
  -- closed limits are unbounded
  have hC : ∀ x, ∃ y, x < y ∧ IsSuccLimit y ∧ ClosedUnder F y := fun x ↦ by
    obtain ⟨δ, hxδ, hδ, hcl⟩ := exists_iterate_sup G hGx x
    refine ⟨δ, hxδ, hδ, fun ν hν z hz ↦ ?_⟩
    obtain ⟨y, hνy, hy⟩ := hcl ν hν
    exact (hGF y ν hνy z hz).trans hy
  choose H hxH hHlim hHcl using hC
  obtain ⟨δ, hγδ, hδ, hcl⟩ := exists_iterate_sup H hxH γ
  refine ⟨δ, hγδ, hδ, fun ν hν z hz ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨y, hνy, hy⟩ := hcl ν hν
    exact (hHcl y ν (hνy.trans_lt (hxH y)) z hz).trans hy
  · obtain ⟨y, hβy, hy⟩ := hcl β hβ
    exact ⟨H y, hβy.trans_lt (hxH y), hy, hHlim y, hHcl y⟩

/-- Reflection of unboundedness: a closed `δ` above the rank of `p` that lies in `D p` forces
`D p` to be unbounded. -/
theorem reflect_unbounded {P : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (D : P → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → δ ∈ D p → ¬BddAbove (D p) := by
  classical
  let ub : P → Ω := fun p ↦ if h : BddAbove (D p) then h.some else ⊥
  refine ⟨fun ν ↦ ub '' {p | rk p ≤ ν}, fun ν ↦ (hP ν).image ub, ?_⟩
  intro δ hδ p hp hδp hbdd
  have hub : ub p < δ := hδ (rk p) hp (ub p) ⟨p, show rk p ≤ rk p from le_rfl, rfl⟩
  have : δ ≤ ub p := by
    simp only [ub, hbdd, ↓reduceDIte]
    exact hbdd.some_mem hδp
  exact hub.not_ge this

/-- Reflection of witnesses: a closed `δ` above the rank of `p` sees a witness of rank `< δ`
whenever a witness exists. -/
theorem reflect_witness {P W : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (wr : W → Ω) (S : P → Set W) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → (S p).Nonempty → ∃ w ∈ S p, wr w < δ := by
  classical
  let wp : P → Ω := fun p ↦ if h : (S p).Nonempty then wr h.some else ⊥
  refine ⟨fun ν ↦ wp '' {p | rk p ≤ ν}, fun ν ↦ (hP ν).image wp, ?_⟩
  intro δ hδ p hp hne
  have hw : wp p < δ := hδ (rk p) hp (wp p) ⟨p, show rk p ≤ rk p from le_rfl, rfl⟩
  simp only [wp, hne, ↓reduceDIte] at hw
  exact ⟨hne.some, hne.some_mem, hw⟩

/-- Restriction of `e β` to `Iio γ` (zero elsewhere): the parameters `e β ↾ γ`. -/
noncomputable def restr (e : Ω → Ω → ℕ) (γ β : Ω) : Ω → ℕ := fun α ↦ if α < γ then e β α else 0

/-- Only countably many restrictions `e β ↾ γ` occur. -/
theorem countable_range_restr {e : Ω → Ω → ℕ} (he : CoherentFTO e) (γ : Ω) :
    (range (restr e γ)).Countable := by
  set g := restr e γ γ
  -- the functions differing from `g` only on a given finite set `t` form a countable set
  have hT : ∀ t : Set Ω, t.Finite → {f : Ω → ℕ | ∀ α, f α ≠ g α → α ∈ t}.Countable := by
    intro t ht
    have := ht.to_subtype
    refine (mapsTo_univ (fun f (x : t) ↦ f x) _).countable_of_injOn ?_ countable_univ
    intro f hf f' hf' hff'
    funext α
    by_cases hα : α ∈ t
    · exact congrFun hff' ⟨α, hα⟩
    · rw [not_imp_comm.1 (hf α) hα, not_imp_comm.1 (hf' α) hα]
  refine (((OmegaOne.countable_Iio γ).image (restr e γ)).union
    ((countable_ofPred_finite_subset (OmegaOne.countable_Iio γ)).biUnion
      fun t ht ↦ hT t ht.1)).mono ?_
  rintro _ ⟨β, rfl⟩
  rcases lt_or_ge β γ with hβ | hβ
  · exact Or.inl ⟨β, hβ, rfl⟩
  refine Or.inr (mem_biUnion (x := {α | α < γ ∧ e β α ≠ e γ α}) ⟨?_, fun α hα ↦ hα.1⟩ ?_)
  · rcases hβ.eq_or_lt with rfl | hβ
    · simp
    · exact he.finite_ne β γ hβ
  · intro α hα
    simp only [g, restr] at hα
    split_ifs at hα with h
    · exact ⟨h, hα⟩
    · exact absurd rfl hα

/-- `oscList` across a concatenation: the counts of the two pieces plus the junction term. -/
theorem oscList_append (s t : Ω → ℕ) (l₁ l₂ : List Ω) (y : Ω) :
    oscList s t (l₁ ++ y :: l₂) = oscList s t l₁ + oscList s t (y :: l₂) +
      (match l₁.getLast? with
        | some x => if s x ≤ t x ∧ t y < s y then 1 else 0
        | none => 0) := by
  induction l₁ with
  | nil => simp [oscList]
  | cons x r ih =>
    cases r with
    | nil => simp [oscList, add_comm]
    | cons x' r =>
      rw [List.cons_append, List.cons_append, oscList, ← List.cons_append, ih,
        List.getLast?_cons_cons, oscList]
      ring

/-- Sorting a union of two separated finite sets. -/
theorem sort_union_of_lt (A B : Finset Ω) (h : ∀ x ∈ A, ∀ y ∈ B, x < y) :
    (A ∪ B).sort (· ≤ ·) = A.sort (· ≤ ·) ++ B.sort (· ≤ ·) := by
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) ?_ ?_
  · refine List.pairwise_append.2 ⟨Finset.pairwise_sort _ _, Finset.pairwise_sort _ _, ?_⟩
    intro x hx y hy
    exact (h x (by simpa using hx) y (by simpa using hy)).le
  · rw [List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _)]
    · simp
    · refine List.nodup_append.2 ⟨Finset.sort_nodup _ _, Finset.sort_nodup _ _, ?_⟩
      intro x hx y hy hxy
      subst hxy
      exact (h x (by simpa using hx) x (by simpa using hy)).false

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.MooreLSpace.Kronecker
section _Consolidated_004

/-!
# Kronecker's theorem on simultaneous Diophantine approximation

Let `ι` be a finite type and `θ : ι → ℝ` a family such that `1` and the `θ i` are linearly
independent over `ℚ` (`KroneckerIndependent θ`, stated with integer coefficients; see
`kroneckerIndependent_iff_linearIndependent`). Kronecker's theorem says that the points
`(m θ i mod 1)ᵢ` of the torus `ι → UnitAddCircle` are dense, and in fact every nonempty open set
of the torus contains such a point for infinitely many natural numbers `m`, so the points with
`m ≥ N` are dense for every `N`.

## Main results

* `exists_nsmul_mem_of_isOpen`: the core statement, for a point `a` of the torus at which no
  nontrivial character `torusChar k` takes the value `1`: every nonempty open set contains
  `m • a` for some `m ≥ N`.
* `exists_ge_mem_of_isOpen`, `infinite_setOf_mem`, `dense_image_Ici`, `denseRange_nat`: the same
  for the point `(θ i mod 1)ᵢ` with `KroneckerIndependent θ`.
* `exists_approx`: for every target `t`, `ε > 0` and `N` there are `m ≥ N` and integers `p i`
  with `|m θ i - p i - t i| < ε`.
* `dense_image_Ici_circle`: the multiplicative form on `ι → Circle`.
* `exists_linearIndependent_of_injective`, `exists_linearIndependent_of_mk_le`: families
  `θ : α → ℝ` with `1, θ a` linearly independent over `ℚ`, for any `α` injecting into `ℝ`;
  `kroneckerIndependent_comp` and `kroneckerIndependent_finset` pass to finite subfamilies.

## Proof

We use averages along the orbit instead of Haar measure. For a continuous `f` on the torus `T`
and a point `a` with `torusChar k a ≠ 1` for `k ≠ 0`, consider the averages
`(1 / M) ∑_{m < M} f (m • a + t)`. The functions for which the averages started at any two points
`t, s` are asymptotically equal form a closed subspace of `C(T, ℂ)`. It contains each character:
for `k ≠ 0` the averages are `torusChar k t` times an average of powers of a complex number of
modulus one different from `1`, which tends to zero. The characters span a star subalgebra that
separates points, so by the Stone-Weierstrass theorem this subspace is everything.

Now suppose no `m • a` with `m ≥ N` lies in a nonempty open set `U`. Take a continuous bump
`φ ≥ 0` vanishing outside `U` and positive somewhere. Its averages along the orbit of `0` tend to
zero, hence so do its averages along every orbit. Finitely many translates of `φ` add up to a
function bounded below by a positive constant on the compact torus, and its averages along the
orbit of `0` are bounded below by that constant, a contradiction.

The families of the last part come from a basis of `ℝ` over `ℚ` containing `1`, which has
cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function AddCircle Cardinal

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

variable {ι : Type*} [Fintype ι]

/-- The real numbers `1, θ i` are rationally independent, phrased with integer coefficients: the
only integer vector `k` for which `∑ i, k i * θ i` is an integer is `k = 0`. -/
def KroneckerIndependent (θ : ι → ℝ) : Prop :=
  ∀ k : ι → ℤ, (∃ n : ℤ, ∑ i, (k i : ℝ) * θ i = n) → k = 0

/-! ### Characters of the torus -/

/-- The map `AddCircle.toCircle` turns finite sums into products. -/
theorem toCircle_sum {T : ℝ} {κ : Type*} (s : Finset κ) (f : κ → AddCircle T) :
    toCircle (∑ i ∈ s, f i) = ∏ i ∈ s, toCircle (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih => rw [Finset.sum_insert hj, Finset.prod_insert hj, toCircle_add, ih]

/-- The character `x ↦ exp (2 π i ∑ k i x i)` of the torus `ι → UnitAddCircle`. -/
def torusChar (k : ι → ℤ) : C(ι → UnitAddCircle, ℂ) where
  toFun x := (toCircle (∑ i, k i • x i) : ℂ)
  continuous_toFun := continuous_subtypeVal.comp <| continuous_toCircle.comp <|
    continuous_finsetSum _ fun i _ ↦ (continuous_zsmul (k i)).comp (continuous_apply i)

/-- Unfolding `torusChar`. -/
theorem torusChar_apply (k : ι → ℤ) (x : ι → UnitAddCircle) :
    torusChar k x = (toCircle (∑ i, k i • x i) : ℂ) := rfl

/-- A character is multiplicative. -/
theorem torusChar_add_apply (k : ι → ℤ) (x y : ι → UnitAddCircle) :
    torusChar k (x + y) = torusChar k x * torusChar k y := by
  simp only [torusChar_apply, Pi.add_apply, smul_add, Finset.sum_add_distrib, toCircle_add,
    Circle.coe_mul]

/-- A character turns multiples into powers. -/
theorem torusChar_nsmul_apply (k : ι → ℤ) (m : ℕ) (x : ι → UnitAddCircle) :
    torusChar k (m • x) = torusChar k x ^ m := by
  simp only [torusChar_apply, Pi.smul_apply, smul_comm (k _) m, ← Finset.smul_sum,
    toCircle_nsmul, Circle.coe_pow]

/-- Characters have modulus one. -/
theorem norm_torusChar_apply (k : ι → ℤ) (x : ι → UnitAddCircle) : ‖torusChar k x‖ = 1 :=
  Circle.norm_coe _

/-- The product of two characters is a character. -/
theorem torusChar_add (k l : ι → ℤ) : torusChar (k + l) = torusChar k * torusChar l := by
  ext x
  simp only [ContinuousMap.mul_apply, torusChar_apply, Pi.add_apply, add_smul,
    Finset.sum_add_distrib, toCircle_add, Circle.coe_mul]

/-- The trivial character. -/
theorem torusChar_zero : torusChar (0 : ι → ℤ) = 1 := by
  ext x
  simp [torusChar_apply]

/-- The conjugate of a character is a character. -/
theorem star_torusChar (k : ι → ℤ) : star (torusChar k) = torusChar (-k) := by
  ext x
  simp only [ContinuousMap.star_apply, torusChar_apply, Pi.neg_apply, neg_smul,
    Finset.sum_neg_distrib, toCircle_neg, Circle.coe_inv_eq_conj]
  rfl

/-- The character attached to a coordinate. -/
theorem torusChar_single [DecidableEq ι] (i : ι) (x : ι → UnitAddCircle) :
    torusChar (Pi.single i 1) x = (toCircle (x i) : ℂ) := by
  simp [torusChar_apply, Pi.single_apply]

/-- The star subalgebra of `C(ι → UnitAddCircle, ℂ)` generated by the characters. -/
def torusCharSubalgebra : StarSubalgebra ℂ C(ι → UnitAddCircle, ℂ) where
  toSubalgebra := Algebra.adjoin ℂ (range torusChar)
  star_mem' := by
    change Algebra.adjoin ℂ (range (torusChar (ι := ι))) ≤
      star (Algebra.adjoin ℂ (range (torusChar (ι := ι))))
    refine Algebra.adjoin_le ?_
    rintro - ⟨k, rfl⟩
    exact Algebra.subset_adjoin ⟨-k, (star_torusChar k).symm⟩

/-- The star subalgebra generated by the characters is their linear span. -/
theorem torusCharSubalgebra_coe :
    Subalgebra.toSubmodule (torusCharSubalgebra (ι := ι)).toSubalgebra =
      Submodule.span ℂ (range torusChar) := by
  apply Algebra.adjoin_eq_span_of_subset
  refine Subset.trans ?_ Submodule.subset_span
  intro x hx
  refine Submonoid.closure_induction (fun _ => id) ⟨0, torusChar_zero⟩ ?_ hx
  rintro - - - - ⟨k, rfl⟩ ⟨l, rfl⟩
  exact ⟨k + l, torusChar_add k l⟩

/-- The characters separate the points of the torus. -/
theorem torusCharSubalgebra_separatesPoints : (torusCharSubalgebra (ι := ι)).SeparatesPoints := by
  classical
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := by
    by_contra! h
    exact hxy (funext h)
  refine ⟨_, ⟨torusChar (Pi.single i 1), Algebra.subset_adjoin ⟨_, rfl⟩, rfl⟩, ?_⟩
  dsimp only
  rw [torusChar_single, torusChar_single]
  exact fun h ↦ hi (injective_toCircle one_ne_zero (Circle.coe_inj.mp h))

/-- The linear span of the characters is dense in `C(ι → UnitAddCircle, ℂ)`. -/
theorem span_torusChar_closure_eq_top :
    (Submodule.span ℂ (range (torusChar (ι := ι)))).topologicalClosure = ⊤ := by
  rw [← torusCharSubalgebra_coe]
  exact congr_arg (Subalgebra.toSubmodule <| StarSubalgebra.toSubalgebra ·)
    (ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints _
      torusCharSubalgebra_separatesPoints)

/-! ### Averages along an orbit -/

/-- The average of `f` over the points `m • a + t`, `m < M`. -/
def orbitAvg (a : ι → UnitAddCircle) (f : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : ℂ :=
  (M : ℂ)⁻¹ * ∑ m ∈ Finset.range M, f (m • a + t)

omit [Fintype ι] in
/-- Orbit averages are additive in the function. -/
theorem orbitAvg_add (a : ι → UnitAddCircle) (f g : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : orbitAvg a (f + g) M t = orbitAvg a f M t + orbitAvg a g M t := by
  simp [orbitAvg, Finset.sum_add_distrib, mul_add]

omit [Fintype ι] in
/-- Orbit averages are homogeneous in the function. -/
theorem orbitAvg_smul (a : ι → UnitAddCircle) (c : ℂ) (f : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : orbitAvg a (c • f) M t = c * orbitAvg a f M t := by
  simp only [orbitAvg, ContinuousMap.smul_apply, smul_eq_mul, ← Finset.mul_sum]
  ring

omit [Fintype ι] in
/-- Orbit averages are `1`-Lipschitz in the function, for the sup norm. -/
theorem norm_orbitAvg_sub_le (a : ι → UnitAddCircle) (f g : C(ι → UnitAddCircle, ℂ)) (M : ℕ)
    (t : ι → UnitAddCircle) : ‖orbitAvg a f M t - orbitAvg a g M t‖ ≤ ‖f - g‖ := by
  rcases Nat.eq_zero_or_pos M with rfl | hM
  · simp [orbitAvg]
  rw [orbitAvg, orbitAvg, ← mul_sub, ← Finset.sum_sub_distrib, norm_mul, norm_inv,
    Complex.norm_natCast]
  have hsum : ‖∑ m ∈ Finset.range M, (f (m • a + t) - g (m • a + t))‖ ≤ M * ‖f - g‖ := by
    refine (norm_sum_le _ _).trans ?_
    calc ∑ m ∈ Finset.range M, ‖f (m • a + t) - g (m • a + t)‖
        ≤ ∑ _m ∈ Finset.range M, ‖f - g‖ := Finset.sum_le_sum fun m _ ↦ by
          rw [← ContinuousMap.sub_apply]; exact (f - g).norm_coe_le_norm _
      _ = M * ‖f - g‖ := by simp
  rw [inv_mul_le_iff₀ (by exact_mod_cast hM)]
  exact hsum

/-- The functions whose orbit averages along `a`, started at any two points, are asymptotically
equal. -/
def goodSubmodule (a : ι → UnitAddCircle) : Submodule ℂ C(ι → UnitAddCircle, ℂ) where
  carrier := {f | ∀ t s, Tendsto (fun M ↦ orbitAvg a f M t - orbitAvg a f M s) atTop (𝓝 0)}
  add_mem' {f g} hf hg t s := by
    simpa [orbitAvg_add, add_sub_add_comm] using (hf t s).add (hg t s)
  zero_mem' t s := by simp [orbitAvg]
  smul_mem' c f hf t s := by
    simpa [orbitAvg_smul, ← mul_sub] using (hf t s).const_mul c

omit [Fintype ι] in
/-- `goodSubmodule a` is closed. -/
theorem isClosed_goodSubmodule (a : ι → UnitAddCircle) :
    IsClosed (goodSubmodule a : Set C(ι → UnitAddCircle, ℂ)) := by
  refine isClosed_of_closure_subset fun f hf t s ↦ ?_
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨g, hg, hfg⟩ := Metric.mem_closure_iff.mp hf (ε / 3) (by positivity)
  obtain ⟨M₀, hM₀⟩ := Metric.tendsto_atTop.mp (hg t s) (ε / 3) (by positivity)
  refine ⟨M₀, fun M hM ↦ ?_⟩
  have h1 := norm_orbitAvg_sub_le a f g M t
  have h2 := norm_orbitAvg_sub_le a f g M s
  have h3 := hM₀ M hM
  rw [dist_eq_norm, sub_zero] at h3 ⊢
  rw [dist_eq_norm] at hfg
  have : orbitAvg a f M t - orbitAvg a f M s = (orbitAvg a f M t - orbitAvg a g M t) +
      (orbitAvg a g M t - orbitAvg a g M s) - (orbitAvg a f M s - orbitAvg a g M s) := by ring
  rw [this]
  refine (norm_sub_le _ _).trans_lt ?_
  linarith [norm_add_le (orbitAvg a f M t - orbitAvg a g M t)
    (orbitAvg a g M t - orbitAvg a g M s)]

omit [Fintype ι] in
/-- Averages of the powers of a complex number `w ≠ 1` of modulus one tend to zero. -/
theorem tendsto_geom_avg {w : ℂ} (hw : ‖w‖ = 1) (hw1 : w ≠ 1) :
    Tendsto (fun M : ℕ ↦ (M : ℂ)⁻¹ * ∑ m ∈ Finset.range M, w ^ m) atTop (𝓝 0) := by
  have hpos : 0 < ‖w - 1‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hw1)
  refine squeeze_zero_norm (a := fun M : ℕ ↦ 2 / ‖w - 1‖ * (M : ℝ)⁻¹) (fun M ↦ ?_) ?_
  · rw [geom_sum_eq hw1, norm_mul, norm_div, norm_inv, Complex.norm_natCast]
    have : ‖w ^ M - 1‖ ≤ 2 := (norm_sub_le _ _).trans (by simp [hw]; norm_num)
    calc (M : ℝ)⁻¹ * (‖w ^ M - 1‖ / ‖w - 1‖) ≤ (M : ℝ)⁻¹ * (2 / ‖w - 1‖) := by gcongr
      _ = _ := mul_comm _ _
  · simpa using (tendsto_inv_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (2 / ‖w - 1‖)

/-- Under the hypothesis of Kronecker's theorem every character lies in `goodSubmodule a`. -/
theorem torusChar_mem_goodSubmodule {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) (k : ι → ℤ) :
    torusChar k ∈ goodSubmodule a := by
  intro t s
  by_cases hk : k = 0
  · subst hk
    simp [orbitAvg, torusChar_zero]
  have hw1 : torusChar k a ≠ 1 := fun h ↦ hk (ha k h)
  have key : ∀ u M, orbitAvg a (torusChar k) M u =
      torusChar k u * ((M : ℂ)⁻¹ * ∑ m ∈ Finset.range M, torusChar k a ^ m) := by
    intro u M
    simp only [orbitAvg, torusChar_add_apply, torusChar_nsmul_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun m _ ↦ by ring
  simp_rw [key, ← sub_mul]
  simpa using (tendsto_geom_avg (norm_torusChar_apply k a) hw1).const_mul
    (torusChar k t - torusChar k s)

/-- Under the hypothesis of Kronecker's theorem every continuous function lies in
`goodSubmodule a`. -/
theorem goodSubmodule_eq_top {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) : goodSubmodule a = ⊤ := by
  refine eq_top_iff.mpr ?_
  rw [← span_torusChar_closure_eq_top]
  refine Submodule.topologicalClosure_minimal _ ?_ (isClosed_goodSubmodule a)
  exact Submodule.span_le.mpr (by rintro - ⟨k, rfl⟩; exact torusChar_mem_goodSubmodule ha k)

/-! ### Kronecker's theorem for a point of the torus -/

/-- **Kronecker's theorem**, core form. If `a` is a point of the torus `ι → UnitAddCircle` on
which no nontrivial character is trivial, then every nonempty open set contains `m • a` for
some `m ≥ N`. -/
theorem exists_nsmul_mem_of_isOpen {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) {U : Set (ι → UnitAddCircle)}
    (hU : IsOpen U) (hne : U.Nonempty) (N : ℕ) : ∃ m ≥ N, m • a ∈ U := by
  by_contra! hcon
  obtain ⟨x₀, hx₀⟩ := hne
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU x₀ hx₀
  set φ : (ι → UnitAddCircle) → ℝ := fun x ↦ max 0 (r - dist x x₀) with hφ_def
  have hφc : Continuous φ :=
    continuous_const.max (continuous_const.sub (continuous_id.dist continuous_const))
  have hφ0 : ∀ x, 0 ≤ φ x := fun x ↦ le_max_left _ _
  have hφU : ∀ x, 0 < φ x → x ∈ U := by
    intro x hx
    apply hball
    rw [Metric.mem_ball]
    by_contra! h
    simp [φ, h] at hx
  let f : C(ι → UnitAddCircle, ℂ) := ⟨fun x ↦ (φ x : ℂ), Complex.continuous_ofReal.comp hφc⟩
  have hgood : f ∈ goodSubmodule a := (goodSubmodule_eq_top ha).symm ▸ Submodule.mem_top
  -- The averages of `f` along the orbit of `0` tend to zero.
  have h0 : Tendsto (fun M ↦ orbitAvg a f M 0) atTop (𝓝 0) := by
    have hconst : ∀ M ≥ N, orbitAvg a f M 0 = (M : ℂ)⁻¹ * ∑ m ∈ Finset.range N, f (m • a) := by
      intro M hM
      simp only [orbitAvg, add_zero]
      rw [← Finset.sum_range_add_sum_Ico _ hM, Finset.sum_eq_zero (s := Finset.Ico N M), add_zero]
      intro m hm
      have : φ (m • a) = 0 :=
        le_antisymm (not_lt.mp fun h ↦ hcon m (Finset.mem_Ico.mp hm).1 (hφU _ h)) (hφ0 _)
      simp [f, this]
    have := (tendsto_inv_atTop_nhds_zero_nat (𝕜 := ℂ)).mul_const
      (∑ m ∈ Finset.range N, f (m • a))
    rw [zero_mul] at this
    exact this.congr' ((eventually_ge_atTop N).mono fun M hM ↦ (hconst M hM).symm)
  -- Hence along every orbit.
  have ht : ∀ t, Tendsto (fun M ↦ orbitAvg a f M t) atTop (𝓝 0) := by
    intro t
    simpa using (hgood t 0).add h0
  -- Finitely many translates of the support of `φ` cover the torus.
  have hcover : Set.univ ⊆ ⋃ t, {y | 0 < φ (y + t)} := by
    intro y _
    refine mem_iUnion.mpr ⟨x₀ - y, ?_⟩
    simp [φ, hr]
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun t ↦ {y | 0 < φ (y + t)})
    (fun t ↦ isOpen_lt continuous_const (hφc.comp (continuous_id.add continuous_const))) hcover
  set g : (ι → UnitAddCircle) → ℝ := fun y ↦ ∑ t ∈ F, φ (y + t) with hg_def
  have hgc : Continuous g :=
    continuous_finsetSum _ fun t _ ↦ hφc.comp (continuous_id.add continuous_const)
  have hgpos : ∀ y, 0 < g y := by
    intro y
    obtain ⟨t, htF, hty⟩ := mem_iUnion₂.mp (hF (Set.mem_univ y))
    exact Finset.sum_pos' (fun t _ ↦ hφ0 _) ⟨t, htF, hty⟩
  obtain ⟨y₀, -, hy₀⟩ := isCompact_univ.exists_isMinOn univ_nonempty hgc.continuousOn
  have hident : ∀ M : ℕ, ∑ t ∈ F, orbitAvg a f M t =
      (((M : ℝ)⁻¹ * ∑ m ∈ Finset.range M, g (m • a) : ℝ) : ℂ) := by
    intro M
    simp only [orbitAvg, ← Finset.mul_sum, g, f, ContinuousMap.coe_mk]
    push_cast
    congr 1
    exact Finset.sum_comm
  have hre : Tendsto (fun M : ℕ ↦ (M : ℝ)⁻¹ * ∑ m ∈ Finset.range M, g (m • a)) atTop (𝓝 0) := by
    have hs := tendsto_finsetSum F fun t _ ↦ ht t
    rw [Finset.sum_const_zero] at hs
    have := (Complex.continuous_re.tendsto 0).comp hs
    simpa only [Function.comp_def, hident, Complex.ofReal_re, Complex.zero_re] using this
  have hlow : ∀ M : ℕ, 1 ≤ M → g y₀ ≤ (M : ℝ)⁻¹ * ∑ m ∈ Finset.range M, g (m • a) := by
    intro M hM
    have hM' : (0 : ℝ) < M := by exact_mod_cast hM
    rw [le_inv_mul_iff₀ hM']
    calc (M : ℝ) * g y₀ = ∑ _m ∈ Finset.range M, g y₀ := by simp
      _ ≤ _ := Finset.sum_le_sum fun m _ ↦ hy₀ (Set.mem_univ _)
  have := ge_of_tendsto hre ((eventually_ge_atTop 1).mono hlow)
  linarith [hgpos y₀]

/-- **Kronecker's theorem**, core density form: for every `N`, the multiples `m • a`, `m ≥ N`,
are dense in the torus. -/
theorem dense_image_Ici_nsmul {a : ι → UnitAddCircle}
    (ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0) (N : ℕ) :
    Dense ((fun m : ℕ ↦ m • a) '' Ici N) := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨m, hm, hmU⟩ := exists_nsmul_mem_of_isOpen ha hU hne N
  exact ⟨m • a, hmU, m, hm, rfl⟩

/-! ### Kronecker's theorem for real numbers -/

omit [Fintype ι] in
/-- The multiples of the point `(θ i mod 1)ᵢ` of the torus. -/
theorem nsmul_coe (θ : ι → ℝ) (m : ℕ) :
    m • (fun i ↦ (θ i : UnitAddCircle)) = fun i ↦ ((m * θ i : ℝ) : UnitAddCircle) := by
  funext i
  rw [Pi.smul_apply, ← AddCircle.coe_nsmul, nsmul_eq_mul]

/-- If `1, θ i` are rationally independent, no nontrivial character is trivial at the point
`(θ i mod 1)ᵢ` of the torus. -/
theorem torusChar_coe_eq_one {θ : ι → ℝ} (hθ : KroneckerIndependent θ) (k : ι → ℤ)
    (h : torusChar k (fun i ↦ (θ i : UnitAddCircle)) = 1) : k = 0 := by
  apply hθ k
  rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, ← toCircle_zero] at h
  have h0 := injective_toCircle one_ne_zero h
  have hcoe : ∀ s : Finset ι, ((∑ i ∈ s, (k i : ℝ) * θ i : ℝ) : UnitAddCircle) =
      ∑ i ∈ s, k i • (θ i : UnitAddCircle) := by
    intro s
    classical
    induction s using Finset.induction_on with
    | empty => simp
    | insert j s hj ih =>
      rw [Finset.sum_insert hj, Finset.sum_insert hj, AddCircle.coe_add, ih, ← zsmul_eq_mul,
        AddCircle.coe_zsmul]
  have hsum : ((∑ i, (k i : ℝ) * θ i : ℝ) : UnitAddCircle) = 0 := by
    rw [hcoe, h0]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).mp hsum
  exact ⟨n, by rw [← hn, zsmul_eq_mul, mul_one]⟩

/-- **Kronecker's theorem.** If `1, θ i` are rationally independent, then every nonempty open
subset of the torus `ι → UnitAddCircle` contains the point `(m θ i mod 1)ᵢ` for some `m ≥ N`. -/
theorem exists_ge_mem_of_isOpen {θ : ι → ℝ} (hθ : KroneckerIndependent θ)
    {U : Set (ι → UnitAddCircle)} (hU : IsOpen U) (hne : U.Nonempty) (N : ℕ) :
    ∃ m ≥ N, (fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) ∈ U := by
  obtain ⟨m, hm, hmU⟩ := exists_nsmul_mem_of_isOpen (torusChar_coe_eq_one hθ) hU hne N
  exact ⟨m, hm, nsmul_coe θ m ▸ hmU⟩

/-- **Kronecker's theorem**, infinitely-often form: every nonempty open subset of the torus
contains `(m θ i mod 1)ᵢ` for infinitely many natural numbers `m`. -/
theorem infinite_setOf_mem {θ : ι → ℝ} (hθ : KroneckerIndependent θ)
    {U : Set (ι → UnitAddCircle)} (hU : IsOpen U) (hne : U.Nonempty) :
    {m : ℕ | (fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) ∈ U}.Infinite :=
  Nat.frequently_atTop_iff_infinite.mp <| frequently_atTop.mpr fun N ↦
    exists_ge_mem_of_isOpen hθ hU hne N

/-- **Kronecker's theorem**, density form: for every `N`, the points `(m θ i mod 1)ᵢ` with
`m ≥ N` are dense in the torus. -/
theorem dense_image_Ici {θ : ι → ℝ} (hθ : KroneckerIndependent θ) (N : ℕ) :
    Dense ((fun m : ℕ ↦ fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) '' Ici N) := by
  refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
  obtain ⟨m, hm, hmU⟩ := exists_ge_mem_of_isOpen hθ hU hne N
  exact ⟨_, hmU, m, hm, rfl⟩

/-- **Kronecker's theorem**, density form: the points `(m θ i mod 1)ᵢ`, `m : ℕ`, are dense in
the torus. -/
theorem denseRange_nat {θ : ι → ℝ} (hθ : KroneckerIndependent θ) :
    DenseRange (fun m : ℕ ↦ fun i ↦ ((m * θ i : ℝ) : UnitAddCircle)) :=
  (dense_image_Ici hθ 0).mono (image_subset_range _ _)

/-- **Kronecker's theorem**, approximation form: for every target `t`, every `ε > 0` and every
`N` there are `m ≥ N` and integers `p i` with `|m θ i - p i - t i| < ε` for all `i`. -/
theorem exists_approx {θ : ι → ℝ} (hθ : KroneckerIndependent θ) (t : ι → ℝ) {ε : ℝ}
    (hε : 0 < ε) (N : ℕ) : ∃ m ≥ N, ∃ p : ι → ℤ, ∀ i, |m * θ i - p i - t i| < ε := by
  obtain ⟨m, hm, hmem⟩ := exists_ge_mem_of_isOpen hθ
    (Metric.isOpen_ball (x := fun i ↦ (t i : UnitAddCircle)) (ε := ε))
    (Metric.nonempty_ball.mpr hε) N
  refine ⟨m, hm, fun i ↦ round (m * θ i - t i), fun i ↦ ?_⟩
  have hi := (dist_pi_lt_iff hε).mp (Metric.mem_ball.mp hmem) i
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq] at hi
  convert hi using 2
  ring

/-! ### Kronecker's theorem on the unit circle -/

/-- **Kronecker's theorem** on the unit circle: if no nontrivial monomial `∏ i, z i ^ k i`
equals `1`, then for every `N` the simultaneous powers `(z i ^ m)ᵢ`, `m ≥ N`, are dense in
`ι → Circle`. -/
theorem dense_image_Ici_circle {z : ι → Circle}
    (hz : ∀ k : ι → ℤ, ∏ i, z i ^ k i = 1 → k = 0) (N : ℕ) :
    Dense ((fun m : ℕ ↦ fun i ↦ z i ^ m) '' Ici N) := by
  let e : UnitAddCircle ≃ₜ Circle := homeomorphCircle one_ne_zero
  let a : ι → UnitAddCircle := fun i ↦ e.symm (z i)
  have hza : ∀ i, toCircle (a i) = z i := fun i ↦ by
    rw [← homeomorphCircle_apply one_ne_zero]
    exact e.apply_symm_apply (z i)
  have ha : ∀ k : ι → ℤ, torusChar k a = 1 → k = 0 := by
    intro k hk
    apply hz k
    rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, toCircle_sum] at hk
    simpa only [toCircle_zsmul, hza] using hk
  let Φ : (ι → UnitAddCircle) ≃ₜ (ι → Circle) := Homeomorph.piCongrRight fun _ ↦ e
  have hΦ : ∀ m : ℕ, Φ (m • a) = fun i ↦ z i ^ m := fun m ↦ by
    funext i
    simp only [Φ, Homeomorph.piCongrRight_apply, Pi.smul_apply, e,
      homeomorphCircle_apply, toCircle_nsmul, hza]
  have hD := Φ.isDenseEmbedding.dense_image.mpr (dense_image_Ici_nsmul ha N)
  rw [image_image] at hD
  simpa only [hΦ] using hD

/-! ### Rational independence -/

/-- Linear independence of `1, θ i` over `ℚ` gives `KroneckerIndependent θ`. -/
theorem kroneckerIndependent_of_linearIndependent {θ : ι → ℝ}
    (h : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) : KroneckerIndependent θ := by
  rintro k ⟨n, hn⟩
  rw [Fintype.linearIndependent_iff] at h
  have hk := h (Option.elim' (-(n : ℚ)) fun i ↦ (k i : ℚ)) (by
    rw [Fintype.sum_option]
    simp [Rat.smul_def, hn])
  funext i
  simpa using hk (some i)

/-- Conversely, `KroneckerIndependent θ` gives linear independence of `1, θ i` over `ℚ`. -/
theorem linearIndependent_of_kroneckerIndependent {θ : ι → ℝ} (h : KroneckerIndependent θ) :
    LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  rw [Fintype.sum_option] at hg
  simp only [Option.elim'_none, Option.elim'_some, Rat.smul_def, mul_one] at hg
  set D : ℕ := ∏ o, (g o).den with hD_def
  have hD0 : (D : ℚ) ≠ 0 := by
    rw [hD_def, Nat.cast_prod]
    exact Finset.prod_ne_zero_iff.mpr fun o _ ↦ by exact_mod_cast (g o).den_nz
  have hDint : ∀ o, ∃ z : ℤ, (D : ℚ) * g o = z := by
    intro o
    obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem (fun o ↦ (g o).den) (Finset.mem_univ o)
    refine ⟨c * (g o).num, ?_⟩
    rw [hD_def, hc, Nat.cast_mul, mul_comm ((g o).den : ℚ), mul_assoc, Rat.den_mul_eq_num]
    push_cast
    ring
  choose z hz using hDint
  have hzR : ∀ o, (D : ℝ) * (g o : ℝ) = z o := fun o ↦ by exact_mod_cast hz o
  have hk := h (fun i ↦ z (some i)) ⟨-z none, by
    have : ∑ i, (z (some i) : ℝ) * θ i = D * ∑ i, (g (some i) : ℝ) * θ i := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ ↦ by rw [← hzR, mul_assoc]
    rw [this, eq_neg_of_add_eq_zero_right hg]
    push_cast
    rw [← hzR]
    ring⟩
  have hsome : ∀ i, g (some i) = 0 := fun i ↦ by
    have := hz (some i)
    rw [show z (some i) = 0 from congrFun hk i, Int.cast_zero] at this
    exact (mul_eq_zero.mp this).resolve_left hD0
  intro o
  cases o with
  | some i => exact hsome i
  | none =>
    simp only [hsome, Rat.cast_zero, zero_mul, Finset.sum_const_zero, add_zero] at hg
    exact_mod_cast hg

/-- Rational independence of `1, θ i`, two equivalent formulations. -/
theorem kroneckerIndependent_iff_linearIndependent {θ : ι → ℝ} :
    KroneckerIndependent θ ↔ LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) :=
  ⟨linearIndependent_of_kroneckerIndependent, kroneckerIndependent_of_linearIndependent⟩

/-- A ℚ-linearly independent family `1, θ a` (indexed by an arbitrary type) yields
`KroneckerIndependent` for each finite injectively indexed subfamily. -/
theorem kroneckerIndependent_comp {α : Type*} {θ : α → ℝ}
    (h : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (e : ι → α) (he : Injective e) :
    KroneckerIndependent (θ ∘ e) := by
  apply kroneckerIndependent_of_linearIndependent
  convert h.comp (Option.map e) (Option.map_injective he) using 1
  funext o
  cases o <;> rfl

omit [Fintype ι] in
/-- A ℚ-linearly independent family `1, θ a` yields `KroneckerIndependent` for the subfamily
indexed by any finite set. -/
theorem kroneckerIndependent_finset {α : Type*} {θ : α → ℝ}
    (h : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (s : Finset α) :
    KroneckerIndependent (fun i : s ↦ θ i) :=
  kroneckerIndependent_comp h _ Subtype.val_injective

/-! ### Large independent families -/

/-- For any type `α` injecting into `ℝ` there is a family `θ : α → ℝ` such that `1` together
with the `θ a` is linearly independent over `ℚ`. -/
theorem exists_linearIndependent_of_injective {α : Type*} (f : α → ℝ) (hf : Injective f) :
    ∃ θ : α → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) := by
  obtain ⟨b, -, h1b, hspan, hli⟩ := exists_linearIndepOn_id_extension (K := ℚ)
    (LinearIndepOn.singleton (v := id) (one_ne_zero (α := ℝ))) (subset_univ _)
  have hli' : LinearIndependent ℚ ((↑) : b → ℝ) := hli
  have hb : #b = 𝔠 := by
    rw [← Real.rank_rat_real]
    refine (Module.Basis.mk hli' ?_).mk_eq_rank''
    intro x _
    simpa using hspan (mem_univ x)
  have one_mem : (1 : ℝ) ∈ b := h1b rfl
  have : Infinite b := Cardinal.infinite_iff.mpr (hb ▸ aleph0_le_continuum)
  let c : Set b := {⟨1, one_mem⟩}ᶜ
  have h1 : #({⟨1, one_mem⟩} : Set b) < #b := by
    rw [mk_singleton, hb]
    exact one_lt_aleph0.trans_le aleph0_le_continuum
  have hc : #c = #ℝ := by rw [mk_real, mk_compl_of_infinite _ h1, hb]
  let g : ℝ ≃ c := (Cardinal.eq.mp hc.symm).some
  let θ : α → ℝ := fun x ↦ ((g (f x) : b) : ℝ)
  refine ⟨θ, ?_⟩
  let φ : Option α → b := fun o ↦ Option.elim' ⟨1, one_mem⟩ (fun x ↦ (g (f x) : b)) o
  have hφ : Injective φ := by
    have hne : ∀ x, (g (f x) : b) ≠ ⟨1, one_mem⟩ := fun x ↦ (g (f x)).property
    rintro (_ | x) (_ | y) hxy
    · rfl
    · exact absurd hxy.symm (hne y)
    · exact absurd hxy (hne x)
    · exact congrArg some (hf (g.injective (Subtype.val_injective hxy)))
  convert hli'.comp φ hφ using 1
  funext o
  cases o <;> rfl

/-- For any type `α` of cardinality at most the continuum there is a family `θ : α → ℝ` such
that `1` together with the `θ a` is linearly independent over `ℚ`. -/
theorem exists_linearIndependent_of_mk_le {α : Type} (hα : #α ≤ 𝔠) :
    ∃ θ : α → ℝ, LinearIndependent ℚ (Option.elim' (1 : ℝ) θ) := by
  rw [← mk_real] at hα
  obtain ⟨f⟩ := hα
  exact exists_linearIndependent_of_injective f f.injective

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
section _Consolidated_005

/-!
# Uniform Kronecker theorem and an `ω₁`-indexed independent family in the circle

## Main results

* `torusChar_eq_one_of_linearIndependent`: at a `ℤ`-independent point of the torus, no
  nontrivial character takes the value `1`.
* `uniformKronecker`: for a `ℤ`-independent point `z` of the torus `Fin k → UnitAddCircle` and a
  nonempty open set `U`, there is `N` such that from every starting point `u` some `u + m • z`
  with `m ≤ N` lies in `U`.
* `exists_linearIndependent_omegaOne`: there is a `ℤ`-independent family `Ω → UnitAddCircle`.

## Proof

By Kronecker's theorem (`exists_nsmul_mem_of_isOpen`), for every `u` some `m • z` lies in the
open set `U - u`, so the open sets `{u | u + m • z ∈ U}`, `m ∈ ℕ`, cover the torus. By compactness
finitely many of them do, and `N` is the largest index used. The independent family comes from
`exists_linearIndependent_of_mk_le`: if `1` and the reals `θ α` are independent over `ℚ`, the
points `θ α mod 1` are independent over `ℤ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- At a `ℤ`-independent point of the torus no nontrivial character takes the value `1`. -/
theorem torusChar_eq_one_of_linearIndependent {k : ℕ} {z : Fin k → UnitAddCircle}
    (hz : LinearIndependent ℤ z) (n : Fin k → ℤ) (h : torusChar n z = 1) : n = 0 := by
  rw [torusChar_apply, ← Circle.coe_one, Circle.coe_inj, ← AddCircle.toCircle_zero] at h
  have h0 := AddCircle.injective_toCircle one_ne_zero h
  exact funext (Fintype.linearIndependent_iff.mp hz n h0)

/-- **Uniform Kronecker theorem.** -/
theorem uniformKronecker : UniformKronecker := by
  intro k z hz U hU hne
  have hchar := torusChar_eq_one_of_linearIndependent hz
  obtain ⟨x, hx⟩ := hne
  have hcov : univ ⊆ ⋃ m : ℕ, {u : Fin k → UnitAddCircle | u + m • z ∈ U} := by
    intro u _
    have hU' : IsOpen ((u + ·) ⁻¹' U) := hU.preimage (continuous_const.add continuous_id)
    obtain ⟨m, -, hm⟩ := exists_nsmul_mem_of_isOpen hchar hU' ⟨x - u, by simpa using hx⟩ 0
    exact mem_iUnion.mpr ⟨m, hm⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _
    (fun m ↦ hU.preimage (continuous_id.add continuous_const)) hcov
  refine ⟨t.sup id, fun u ↦ ?_⟩
  obtain ⟨m, hmt, hm⟩ := mem_iUnion₂.mp (ht (mem_univ u))
  exact ⟨m, Finset.le_sup (f := id) hmt, hm⟩

/-- An `ω₁`-indexed `ℤ`-independent family in the circle. -/
theorem exists_linearIndependent_omegaOne : ∃ z : Ω → UnitAddCircle, LinearIndependent ℤ z := by
  have hmk : Cardinal.mk Ω ≤ Cardinal.continuum := by
    change Cardinal.mk (Ordinal.omega.{0} 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨θ, hθ⟩ := exists_linearIndependent_of_mk_le hmk
  refine ⟨fun α ↦ (θ α : UnitAddCircle), linearIndependent_iff'.mpr fun s g hsum i hi ↦ ?_⟩
  have hsum' : ((∑ j ∈ s, (g j : ℝ) * θ j : ℝ) : UnitAddCircle) = 0 := by
    rw [← hsum, QuotientAddGroup.mk_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [← zsmul_eq_mul, AddCircle.coe_zsmul]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hsum'
  have hk := kroneckerIndependent_finset hθ s (fun j ↦ g j) ⟨n, by
    rw [Finset.sum_coe_sort s (fun j ↦ (g j : ℝ) * θ j), ← hn, zsmul_one]⟩
  exact congrFun hk ⟨i, hi⟩

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.MooreLSpace.Oscillation
section _Consolidated_006

/-!
# Moore's oscillation theorem

For a coherent sequence of finite-to-one functions `e` and a lower trace `L` satisfying
`LowerTraceAxioms`, the colouring `osc e L` satisfies `OscHypothesis`: for unbounded families
`A` of `k`-tuples and `B` of countable ordinals and every `n`, there are `a ∈ A` and
`b 0, …, b n ∈ B` above `a` with `osc (a i) (b m) = osc (a i) (b 0) + m`.

## Main results

* `exists_stepEq`, `exists_stepGt`: Moore's Lemma 4.2, for the relations `=` and `>`, at every
  limit `δ` closed under a suitable countable-valued operation.
* `exists_pickBelow`: the final elementarity step of Moore's Lemma 4.1.
* `exists_chain`: the chain `(a m, b m)` above `δ` along which oscillation increases by one.
* `oscHypothesis_of`: the oscillation theorem.

## Proof

We follow Moore's proof of Lemmas 4.1 and 4.2, with the countable elementary submodels replaced
by the closing-off and reflection lemmas of `ClosingOff`. Every reflection uses one parameter
type `Param k`: two ordinals, a natural number, a tuple of restrictions `e β ↾ θ`, one more
restriction, and a finite set below `θ`; by `countable_range_restr` the valid parameters of each
rank form a countable set. The `>` step does not form Moore's set `E`: the ordinal `γ₀` it needs
is taken to be a closed limit below `δ`, at which Moore's Claim 4.3 holds by reflection. The
chain is built by iterating one stage (an `=` step followed by a `>` step), along which the
oscillation count rises by exactly one.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-! ### Lists -/

section Lists

variable {s t s' t' : Ω → ℕ}

/-- `oscList` depends only on the values of `s` and `t` on the list. -/
theorem oscList_congr {l : List Ω} (hs : ∀ x ∈ l, s' x = s x) (ht : ∀ x ∈ l, t' x = t x) :
    oscList s' t' l = oscList s t l := by
  induction l with
  | nil => rfl
  | cons x r ih =>
    cases r with
    | nil => rfl
    | cons y r =>
      simp only [List.mem_cons, forall_eq_or_imp] at hs ht
      rw [oscList, oscList, hs.1, ht.1, hs.2.1, ht.2.1,
        ih (by simpa using hs.2) (by simpa using ht.2)]

/-- No oscillation along a list on which `s ≤ t` everywhere. -/
theorem oscList_eq_zero_of_le {l : List Ω} (h : ∀ x ∈ l, s x ≤ t x) : oscList s t l = 0 := by
  induction l with
  | nil => rfl
  | cons x r ih =>
    cases r with
    | nil => rfl
    | cons y r =>
      simp only [List.mem_cons, forall_eq_or_imp] at h
      rw [oscList, ih (by simpa using h.2)]
      simp [not_lt.2 h.2.1]

/-- No oscillation along a list on which `t < s` everywhere. -/
theorem oscList_eq_zero_of_lt {l : List Ω} (h : ∀ x ∈ l, t x < s x) : oscList s t l = 0 := by
  induction l with
  | nil => rfl
  | cons x r ih =>
    cases r with
    | nil => rfl
    | cons y r =>
      simp only [List.mem_cons, forall_eq_or_imp] at h
      rw [oscList, ih (by simpa using h.2)]
      simp [not_le.2 h.1]

/-- A junction whose left point has `t < s` is not counted. -/
theorem oscList_append_of_last_gt {l₁ : List Ω} (l₂ : List Ω)
    (h : ∀ x, l₁.getLast? = some x → t x < s x) :
    oscList s t (l₁ ++ l₂) = oscList s t l₁ + oscList s t l₂ := by
  cases l₂ with
  | nil => simp [oscList]
  | cons y r =>
    rw [oscList_append]
    cases hx : l₁.getLast? with
    | none => simp
    | some x => simp [(h x hx).not_ge]

/-- A junction from a point with `s ≤ t` to a point with `t < s` is counted once. -/
theorem oscList_append_of_last_le {l₁ : List Ω} {x y : Ω} (r : List Ω)
    (hx : l₁.getLast? = some x) (hxst : s x ≤ t x) (hy : t y < s y) :
    oscList s t (l₁ ++ y :: r) = oscList s t l₁ + oscList s t (y :: r) + 1 := by
  rw [oscList_append, hx]
  simp [hxst, hy]

/-- The last element of a sorted finset is its maximum. -/
theorem getLast?_sort {S : Finset Ω} {x : Ω} (h : (S.sort (· ≤ ·)).getLast? = some x) :
    x ∈ S ∧ ∀ y ∈ S, y ≤ x := by
  refine ⟨by simpa using List.mem_of_getLast? h, fun y hy ↦ ?_⟩
  obtain ⟨ys, hys⟩ := List.getLast?_eq_some_iff.1 h
  have hp := Finset.pairwise_sort S (· ≤ ·)
  have hy' : y ∈ S.sort (· ≤ ·) := by simpa using hy
  rw [hys] at hp hy'
  rcases List.mem_append.1 hy' with hy' | hy'
  · exact (List.pairwise_append.1 hp).2.2 y hy' x (by simp)
  · rw [List.mem_singleton.1 hy']

end Lists

/-! ### Ordinals and the lower trace -/

/-- A finite set below a limit `δ` lies strictly below some `γ < δ`. -/
theorem exists_gt_of_finite {δ : Ω} (hδ : IsSuccLimit δ) {S : Set Ω} (hS : S.Finite)
    (hSδ : ∀ x ∈ S, x < δ) : ∃ γ < δ, ∀ x ∈ S, x < γ := by
  obtain ⟨β, hβ, hSβ⟩ := OmegaOne.exists_lt_forall_le_of_finite hδ.bot_lt hS hSδ
  exact ⟨succ β, hδ.succ_lt hβ, fun x hx ↦ lt_succ_of_le (hSβ x hx)⟩

/-- The field `lt` of `LowerTraceAxioms`, in the form used here. -/
theorem LowerTraceAxioms.lt_of_mem {L : Ω → Ω → Finset Ω} (hL : LowerTraceAxioms L)
    {α β ξ : Ω} (hα : ⊥ < α) (hξ : ξ ∈ L α β) : ξ < α :=
  hL.lt α β hα ξ hξ

/-- For `δ ≤ β`, `e β` and `e δ` differ only at finitely many points below `δ`. -/
theorem CoherentFTO.finite_ne' {e : Ω → Ω → ℕ} (he : CoherentFTO e) {δ β : Ω} (h : δ ≤ β) :
    {ξ | ξ < δ ∧ e β ξ ≠ e δ ξ}.Finite := by
  rcases h.eq_or_lt with rfl | h
  · simp
  · exact he.finite_ne β δ h

/-! ### Parameters for the reflection arguments -/

/-- Parameters `(θ, γ, n, f, g, s)` for the reflection arguments: `f` a tuple and `g` a single
restriction to `θ`, and `s` a finite set below `θ`. -/
abbrev Param (k : ℕ) := Ω × Ω × ℕ × (Fin k → Ω → ℕ) × (Ω → ℕ) × Finset Ω

/-- A parameter is valid if its functions are restrictions to `θ` and its finite set lies
below `θ`. -/
def ParamValid (e : Ω → Ω → ℕ) {k : ℕ} (p : Param k) : Prop :=
  (∀ i, p.2.2.2.1 i ∈ range (restr e p.1)) ∧ p.2.2.2.2.1 ∈ range (restr e p.1) ∧
    ∀ x ∈ p.2.2.2.2.2, x < p.1

/-- The rank of a parameter. -/
noncomputable def paramRank {k : ℕ} (p : Param k) : Ω := max p.1 p.2.1

/-- There are countably many finite sets of ordinals below `θ`. -/
theorem countable_finset_lt (θ : Ω) : {s : Finset Ω | ∀ x ∈ s, x < θ}.Countable :=
  ((countable_ofPred_finite_subset (OmegaOne.countable_Iio θ)).preimage
    Finset.coe_injective).mono fun s hs ↦
      show (s : Set Ω).Finite ∧ (s : Set Ω) ⊆ Iio θ from ⟨s.finite_toSet, fun x hx ↦ hs x hx⟩

/-- Valid parameters of rank at most `ν` form a countable set. -/
theorem countable_param {e : Ω → Ω → ℕ} (he : CoherentFTO e) {k : ℕ} (ν : Ω) :
    {p : Param k | ParamValid e p ∧ paramRank p ≤ ν}.Countable := by
  refine ((OmegaOne.countable_Iic ν).biUnion fun θ _ ↦
    (countable_singleton θ).prod ((OmegaOne.countable_Iic ν).prod (countable_univ.prod
      ((countable_pi fun _ ↦ countable_range_restr he θ).prod
        ((countable_range_restr he θ).prod (countable_finset_lt θ)))))).mono ?_
  rintro ⟨θ, γ, n, f, g, s⟩ ⟨⟨hf, hg, hs⟩, hr⟩
  simp only [paramRank, max_le_iff] at hr
  exact mem_biUnion (x := θ) hr.1 ⟨rfl, hr.2, trivial, hf, hg, hs⟩

/-- `reflect_unbounded` for valid parameters. -/
theorem reflect_unbounded_param {e : Ω → Ω → ℕ} (he : CoherentFTO e) {k : ℕ}
    (D : Param k → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, ParamValid e p → paramRank p < δ → δ ∈ D p →
        ¬BddAbove (D p) := by
  obtain ⟨F, hF, h⟩ := reflect_unbounded (P := {p : Param k // ParamValid e p})
    (fun q ↦ paramRank q.val)
    (fun ν ↦ ((countable_param he ν).preimage Subtype.val_injective).mono
      fun q hq ↦ show ParamValid e q.val ∧ paramRank q.val ≤ ν from ⟨q.property, hq⟩)
    (fun q ↦ D q.val)
  exact ⟨F, hF, fun δ hδ p hp ↦ h δ hδ ⟨p, hp⟩⟩

/-- `reflect_witness` for valid parameters. -/
theorem reflect_witness_param {e : Ω → Ω → ℕ} (he : CoherentFTO e) {k : ℕ} {W : Type*}
    (wr : W → Ω) (S : Param k → Set W) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, ParamValid e p → paramRank p < δ → (S p).Nonempty →
        ∃ w ∈ S p, wr w < δ := by
  obtain ⟨F, hF, h⟩ := reflect_witness (P := {p : Param k // ParamValid e p})
    (fun q ↦ paramRank q.val)
    (fun ν ↦ ((countable_param he ν).preimage Subtype.val_injective).mono
      fun q hq ↦ show ParamValid e q.val ∧ paramRank q.val ≤ ν from ⟨q.property, hq⟩)
    wr (fun q ↦ S q.val)
  exact ⟨F, hF, fun δ hδ p hp ↦ h δ hδ ⟨p, hp⟩⟩

/-- A restriction lies in the range of the restriction map. -/
theorem restr_mem_range (e : Ω → Ω → ℕ) (θ β : Ω) : restr e θ β ∈ range (restr e θ) :=
  ⟨β, rfl⟩

/-- Equal restrictions to `θ` agree below `θ`. -/
theorem eq_of_restr_eq {e : Ω → Ω → ℕ} {θ β β' ξ : Ω} (h : restr e θ β' = restr e θ β)
    (hξ : ξ < θ) : e β' ξ = e β ξ := by
  have := congrFun h ξ
  simpa [restr, hξ] using this

variable (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) {k : ℕ} (A : Set (Fin k → Ω)) (B : Set Ω)

/-- Agreement of `e β'` with `e β` up to and including the top of `L δ b`. -/
def AgreeUpTo (δ b β β' : Ω) : Prop := ∀ ξ, (∃ x ∈ L δ b, ξ ≤ x) → e β' ξ = e β ξ

/-- Moore's Lemma 4.2, relation `=`, at `δ` (case `l = 1`, without `μ`). -/
def StepEq (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ b ∈ B, δ ≤ b →
    ∃ a' ∈ A, (∀ i, δ ≤ a' i) ∧ ∃ b' ∈ B, δ ≤ b' ∧
      (∀ i, AgreeUpTo e L δ b (a i) (a' i)) ∧ AgreeUpTo e L δ b b b' ∧
      ∃ Lp : Finset Ω, Lp.Nonempty ∧ (∀ x ∈ L δ b, ∀ y ∈ Lp, x < y) ∧
        L δ b' = L δ b ∪ Lp ∧ ∀ ξ ∈ Lp, ∀ i, e (a' i) ξ = e b' ξ

/-- Moore's Lemma 4.2, relation `>`, at `δ`. -/
def StepGt (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ b ∈ B, δ ≤ b →
    ∃ a' ∈ A, (∀ i, δ ≤ a' i) ∧ ∃ b' ∈ B, δ ≤ b' ∧
      (∀ i, AgreeUpTo e L δ b (a i) (a' i)) ∧ AgreeUpTo e L δ b b b' ∧
      ∃ Lp : Finset Ω, Lp.Nonempty ∧ (∀ x ∈ L δ b, ∀ y ∈ Lp, x < y) ∧
        L δ b' = L δ b ∪ Lp ∧ ∀ ξ ∈ Lp, ∀ i, e b' ξ < e (a' i) ξ

/-- The final elementarity step of Lemma 4.1: a member of `A` below `δ`, above `γ`, agreeing
with a given member above `δ` below `θ`. -/
def PickBelow (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ γ < δ, ∀ θ < δ,
    ∃ a' ∈ A, (∀ i, γ < a' i ∧ a' i < δ) ∧ ∀ i, ∀ ξ < θ, e (a' i) ξ = e (a i) ξ

/-- The `=` step at a closed limit `δ`. -/
theorem exists_stepEq (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ → StepEq e L A B δ := by
  obtain ⟨F, hF, h⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ a' ∈ A, (∀ i, δ' ≤ a' i) ∧ ∃ b' ∈ B, δ' ≤ b' ∧
      (∀ i, restr e p.1 (a' i) = p.2.2.2.1 i) ∧ restr e p.1 b' = p.2.2.2.2.1 ∧
      L δ' b' = p.2.2.2.2.2 ∧ (∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x) ∧
      ∀ i ξ, p.1 < ξ → ξ < δ' → e (a' i) ξ = e b' ξ}
  refine ⟨F, hF, fun δ hδ hcl a ha haδ b hb hbδ ↦ ?_⟩
  have hδ0 : ⊥ < δ := hδ.bot_lt
  -- a bound `γ₀ < δ` above `L δ b` and above the disagreements of `e (a i)`, `e b` with `e δ`
  obtain ⟨γ₀, hγ₀δ, hγ₀⟩ := exists_gt_of_finite hδ
    (S := (⋃ i, {ξ | ξ < δ ∧ e (a i) ξ ≠ e δ ξ}) ∪ {ξ | ξ < δ ∧ e b ξ ≠ e δ ξ} ∪ ↑(L δ b))
    (((finite_iUnion fun i ↦ he.finite_ne' (haδ i)).union (he.finite_ne' hbδ)).union
      (L δ b).finite_toSet)
    (by
      rintro x ((hx | hx) | hx)
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
        exact hi.1
      · exact hx.1
      · exact hL.lt_of_mem hδ0 hx)
  obtain ⟨γ, hγδ, hγ⟩ := hL.limit δ hδ γ₀ hγ₀δ
  have hLb : ∀ x ∈ L δ b, x < γ₀ := fun x hx ↦ hγ₀ x (Or.inr hx)
  have hagree : ∀ i ξ, γ₀ < ξ → ξ < δ → e (a i) ξ = e b ξ := by
    intro i ξ h1 h2
    have h3 : e (a i) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm h1 (hγ₀ ξ (Or.inl (Or.inl (mem_iUnion.2 ⟨i, h2, hne⟩))))
    have h4 : e b ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm h1 (hγ₀ ξ (Or.inl (Or.inr ⟨h2, hne⟩)))
    rw [h3, h4]
  set p : Param k := (γ₀, γ, 0, fun i ↦ restr e γ₀ (a i), restr e γ₀ b, L δ b)
  have hp : ParamValid e p :=
    ⟨fun i ↦ restr_mem_range e γ₀ (a i), restr_mem_range e γ₀ b, hLb⟩
  have hunb := h δ hcl p hp (max_lt hγ₀δ hγδ)
    ⟨a, ha, haδ, b, hb, hbδ, fun i ↦ rfl, rfl, rfl, hγ, hagree⟩
  obtain ⟨δ', ⟨a', ha', ha'δ', b', hb', hb'δ', hra', hrb', hLb', hlim', hag'⟩, hδδ'⟩ :=
    not_bddAbove_iff.1 hunb δ
  have hLp : ∀ x ∈ L δ δ', γ₀ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγδ hδδ' x hx, hL.lt_of_mem hδ0 hx⟩
  have hcat : L δ b' = L δ b ∪ L δ δ' := by
    rw [hL.concat δ δ' b' hδδ'.le hb'δ' (fun x hx y hy ↦ ?_), Finset.union_comm, hLb']
    rw [hLb'] at hx
    exact (hLb x hx).trans (hLp y hy).1
  refine ⟨a', ha', fun i ↦ hδδ'.le.trans (ha'δ' i), b', hb', hδδ'.le.trans hb'δ',
    fun i ξ ⟨x, hx, hξx⟩ ↦ eq_of_restr_eq (hra' i) (hξx.trans_lt (hLb x hx)),
    fun ξ ⟨x, hx, hξx⟩ ↦ eq_of_restr_eq hrb' (hξx.trans_lt (hLb x hx)),
    L δ δ', hL.nonempty δ δ' hδ0 hδδ', fun x hx y hy ↦ (hLb x hx).trans (hLp y hy).1, hcat,
    fun ξ hξ i ↦ hag' i ξ (hLp ξ hξ).1 ((hLp ξ hξ).2.trans hδδ')⟩

/-- The `>` step: needs `δ` to be a limit of closed limits (the set `E` of Moore's proof). -/
theorem exists_stepGt (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
        (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
        StepGt e L A B δ := by
  obtain ⟨F₁, hF₁, h₁⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ a₁ ∈ A, (∀ i, δ' ≤ a₁ i) ∧ (∀ i, restr e p.1 (a₁ i) = p.2.2.2.1 i) ∧
      ∀ i ξ, p.1 ≤ ξ → ξ < δ' → p.2.2.1 < e (a₁ i) ξ}
  obtain ⟨F₂, hF₂, h₂⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ b' ∈ B, δ' ≤ b' ∧ restr e p.1 b' = p.2.2.2.2.1 ∧ L δ' b' = p.2.2.2.2.2 ∧
      ∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x}
  -- Moore's Claim 4.3: every limit `ν` closed under `F₁` has the property `E(ν)`
  have hE : ∀ ν, IsSuccLimit ν → ClosedUnder F₁ ν → ∀ a₀ ∈ A, (∀ i, ν ≤ a₀ i) →
      ∀ ν₀ < ν, ∀ ε n, ∃ a₁ ∈ A, (∀ i, ε ≤ a₁ i) ∧
        (∀ i ξ, ξ < ν₀ → e (a₁ i) ξ = e (a₀ i) ξ) ∧ ∀ i ξ, ν ≤ ξ → ξ < ε → n < e (a₁ i) ξ := by
    intro ν hν hcl a₀ ha₀ ha₀ν ν₀ hν₀ ε n
    obtain ⟨ν₁, hν₁ν, hν₁⟩ := exists_gt_of_finite hν
      (S := insert ν₀ (⋃ i, {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n}))
      ((finite_iUnion fun i ↦ (he.finite_le (a₀ i) n).subset (t := {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n})
        fun ξ hξ ↦ ⟨hξ.1.trans_le (ha₀ν i), hξ.2⟩).insert ν₀)
      (by
        rintro x (rfl | hx)
        · exact hν₀
        · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          exact hi.1)
    have hν₀₁ : ν₀ < ν₁ := hν₁ ν₀ (mem_insert _ _)
    set p : Param k := (ν₁, ⊥, n, fun i ↦ restr e ν₁ (a₀ i), restr e ν₁ ν₁, ∅)
    have hp : ParamValid e p :=
      ⟨fun i ↦ restr_mem_range e ν₁ (a₀ i), restr_mem_range e ν₁ ν₁, by simp [p]⟩
    have hunb := h₁ ν hcl p hp (max_lt hν₁ν hν.bot_lt)
      ⟨a₀, ha₀, ha₀ν, fun i ↦ rfl, fun i ξ h1 h2 ↦ by
        by_contra hle
        exact absurd h1 (not_le.2 (hν₁ ξ (mem_insert_of_mem _
          (mem_iUnion.2 ⟨i, h2, not_lt.1 hle⟩))))⟩
    obtain ⟨δ', ⟨a₁, ha₁, ha₁δ', hra₁, hgt⟩, hεδ'⟩ := not_bddAbove_iff.1 hunb ε
    exact ⟨a₁, ha₁, fun i ↦ hεδ'.le.trans (ha₁δ' i),
      fun i ξ hξ ↦ eq_of_restr_eq (hra₁ i) (hξ.trans hν₀₁),
      fun i ξ h1 h2 ↦ hgt i ξ (hν₁ν.le.trans h1) (h2.trans hεδ')⟩
  refine ⟨F₁ ⊔ F₂, fun ν ↦ (hF₁ ν).union (hF₂ ν), fun δ hδ hcl hcof a ha haδ b hb hbδ ↦ ?_⟩
  have hδ0 : ⊥ < δ := hδ.bot_lt
  obtain ⟨β₀, hβ₀δ, hβ₀⟩ := exists_gt_of_finite hδ (L δ b).finite_toSet
    (fun x hx ↦ hL.lt_of_mem hδ0 hx)
  obtain ⟨γ₀, hβ₀γ₀, hγ₀δ, hγ₀lim, hγ₀cl⟩ := hcof β₀ hβ₀δ
  obtain ⟨γ, hγδ, hγ⟩ := hL.limit δ hδ γ₀ hγ₀δ
  have hLb : ∀ x ∈ L δ b, x < γ₀ := fun x hx ↦ (hβ₀ x hx).trans hβ₀γ₀
  set p : Param k := (γ₀, γ, 0, fun _ ↦ restr e γ₀ γ₀, restr e γ₀ b, L δ b)
  have hp : ParamValid e p :=
    ⟨fun _ ↦ restr_mem_range e γ₀ γ₀, restr_mem_range e γ₀ b, hLb⟩
  have hunb := h₂ δ (closedUnder_union.1 hcl).2 p hp (max_lt hγ₀δ hγδ)
    ⟨b, hb, hbδ, rfl, rfl, hγ⟩
  obtain ⟨δ', ⟨b', hb', hb'δ', hrb', hLb', hlim'⟩, hδδ'⟩ := not_bddAbove_iff.1 hunb δ
  have hLp : ∀ x ∈ L δ δ', γ₀ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγδ hδδ' x hx, hL.lt_of_mem hδ0 hx⟩
  have hcat : L δ b' = L δ b ∪ L δ δ' := by
    rw [hL.concat δ δ' b' hδδ'.le hb'δ' (fun x hx y hy ↦ ?_), Finset.union_comm, hLb']
    rw [hLb'] at hx
    exact (hLb x hx).trans (hLp y hy).1
  obtain ⟨a', ha', ha'δ, hag, hgt⟩ := hE γ₀ hγ₀lim (closedUnder_union.1 hγ₀cl).1 a ha
    (fun i ↦ hγ₀δ.le.trans (haδ i)) β₀ hβ₀γ₀ δ ((L δ δ').sup (e b'))
  refine ⟨a', ha', ha'δ, b', hb', hδδ'.le.trans hb'δ',
    fun i ξ ⟨x, hx, hξx⟩ ↦ hag i ξ (hξx.trans_lt (hβ₀ x hx)),
    fun ξ ⟨x, hx, hξx⟩ ↦ eq_of_restr_eq hrb' (hξx.trans_lt (hLb x hx)),
    L δ δ', hL.nonempty δ δ' hδ0 hδδ', fun x hx y hy ↦ (hLb x hx).trans (hLp y hy).1, hcat,
    fun ξ hξ i ↦ (Finset.le_sup hξ).trans_lt (hgt i ξ (hLp ξ hξ).1.le (hLp ξ hξ).2)⟩

/-- The pick-below step at a closed `δ`. -/
theorem exists_pickBelow (he : CoherentFTO e) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧ ∀ δ, ClosedUnder F δ → PickBelow e A δ := by
  obtain ⟨F, hF, h⟩ := reflect_witness_param he (k := k) (fun w : Fin k → Ω ↦ Finset.univ.sup w)
    (fun p ↦ {a' | a' ∈ A ∧ (∀ i, p.2.1 < a' i) ∧ ∀ i, restr e p.1 (a' i) = p.2.2.2.1 i})
  refine ⟨F, hF, fun δ hδ a ha haδ γ hγ θ hθ ↦ ?_⟩
  obtain ⟨a', ⟨ha', hγa', hra'⟩, hsup⟩ :=
    h δ hδ (θ, γ, 0, fun i ↦ restr e θ (a i), restr e θ θ, ∅)
      ⟨fun i ↦ restr_mem_range e θ (a i), restr_mem_range e θ θ, by simp⟩ (max_lt hθ hγ)
      ⟨a, ha, fun i ↦ hγ.trans_le (haδ i), fun i ↦ rfl⟩
  exact ⟨a', ha', fun i ↦ ⟨hγa' i, (Finset.le_sup (Finset.mem_univ i)).trans_lt hsup⟩,
    fun i ξ hξ ↦ eq_of_restr_eq (hra' i) hξ⟩

/-! ### The chain -/

variable {e L} in
/-- Agreement up to a larger trace implies agreement up to a smaller one. -/
theorem AgreeUpTo.mono {δ b b' β β' : Ω} (h : AgreeUpTo e L δ b' β β')
    (hs : L δ b ⊆ L δ b') : AgreeUpTo e L δ b β β' :=
  fun ξ ⟨x, hx, hξ⟩ ↦ h ξ ⟨x, hs hx, hξ⟩

variable {e L} in
/-- Agreement up to the same trace is transitive. -/
theorem AgreeUpTo.trans {δ b β β' β'' : Ω} (h : AgreeUpTo e L δ b β β')
    (h' : AgreeUpTo e L δ b β' β'') : AgreeUpTo e L δ b β β'' :=
  fun ξ hξ ↦ (h' ξ hξ).trans (h ξ hξ)

variable {e L} in
/-- Agreement at a point of the trace. -/
theorem AgreeUpTo.of_mem {δ b β β' ξ : Ω} (h : AgreeUpTo e L δ b β β') (hξ : ξ ∈ L δ b) :
    e β' ξ = e β ξ :=
  h ξ ⟨ξ, hξ, le_rfl⟩

/-- The invariant of a stage of the chain: membership, lying above `δ`, and `e b < e (a i)` at
the top of `L δ b`. -/
def ChainGood (δ : Ω) (a : Fin k → Ω) (b : Ω) : Prop :=
  a ∈ A ∧ (∀ i, δ ≤ a i) ∧ b ∈ B ∧ δ ≤ b ∧
    ∀ i, ∃ x ∈ L δ b, (∀ y ∈ L δ b, y ≤ x) ∧ e b x < e (a i) x

/-- The relation between an earlier stage `(a, b)` and a later stage `(a', b')` of the chain. -/
def ChainRel (δ : Ω) (a : Fin k → Ω) (b : Ω) (a' : Fin k → Ω) (b' : Ω) : Prop :=
  L δ b ⊆ L δ b' ∧ (∀ x ∈ L δ b, ∀ y ∈ L δ b' \ L δ b, x < y) ∧
    (∀ i, AgreeUpTo e L δ b (a i) (a' i)) ∧ AgreeUpTo e L δ b b b'

/-- `ChainRel` is reflexive. -/
theorem chainRel_refl (δ : Ω) (a : Fin k → Ω) (b : Ω) : ChainRel e L δ a b a b :=
  ⟨subset_rfl, fun _ _ _ hy ↦ absurd (Finset.mem_sdiff.1 hy).1 (Finset.mem_sdiff.1 hy).2,
    fun _ _ _ ↦ rfl, fun _ _ ↦ rfl⟩

/-- `ChainRel` is transitive. -/
theorem ChainRel.trans {δ b b' b'' : Ω} {a a' a'' : Fin k → Ω} (h : ChainRel e L δ a b a' b')
    (h' : ChainRel e L δ a' b' a'' b'') : ChainRel e L δ a b a'' b'' := by
  obtain ⟨hs, hsep, ha, hb⟩ := h
  obtain ⟨hs', hsep', ha', hb'⟩ := h'
  refine ⟨hs.trans hs', fun x hx y hy ↦ ?_, fun i ↦ (ha i).trans ((ha' i).mono hs),
    hb.trans (hb'.mono hs)⟩
  obtain ⟨hy, hyn⟩ := Finset.mem_sdiff.1 hy
  by_cases hy' : y ∈ L δ b'
  · exact hsep x hx y (Finset.mem_sdiff.2 ⟨hy', hyn⟩)
  · exact hsep' x (hs hx) y (Finset.mem_sdiff.2 ⟨hy, hy'⟩)

/-- After a `>` step, `e b' < e (a' i)` holds at the top of `L δ b'`. -/
theorem exists_max_of_gt {δ b b' : Ω} {a' : Fin k → Ω} {Lp : Finset Ω} (hne : Lp.Nonempty)
    (hsep : ∀ x ∈ L δ b, ∀ y ∈ Lp, x < y) (hcat : L δ b' = L δ b ∪ Lp)
    (hgt : ∀ ξ ∈ Lp, ∀ i, e b' ξ < e (a' i) ξ) :
    ∀ i, ∃ x ∈ L δ b', (∀ y ∈ L δ b', y ≤ x) ∧ e b' x < e (a' i) x := by
  intro i
  obtain ⟨x, hx, hxmax⟩ := Lp.exists_max_image id hne
  refine ⟨x, hcat ▸ Finset.mem_union_right _ hx, fun y hy ↦ ?_, hgt x hx i⟩
  rw [hcat] at hy
  rcases Finset.mem_union.1 hy with hy | hy
  · exact (hsep y hy x hx).le
  · exact hxmax y hy

/-- The first stage of the chain: a `>` step from any members above `δ`. -/
theorem chain_base {δ : Ω} (hGt : StepGt e L A B δ) {a₀ : Fin k → Ω} (ha₀ : a₀ ∈ A)
    (ha₀δ : ∀ i, δ ≤ a₀ i) {b₀ : Ω} (hb₀ : b₀ ∈ B) (hb₀δ : δ ≤ b₀) :
    ∃ a b, ChainGood e L A B δ a b := by
  obtain ⟨a, ha, haδ, b, hb, hbδ, -, -, Lp, hne, hsep, hcat, hgt⟩ :=
    hGt a₀ ha₀ ha₀δ b₀ hb₀ hb₀δ
  exact ⟨a, b, ha, haδ, hb, hbδ, exists_max_of_gt e L hne hsep hcat hgt⟩

/-- The sorted list of a nonempty finset is nonempty. -/
theorem sort_ne_nil {S : Finset Ω} (h : S.Nonempty) : S.sort (· ≤ ·) ≠ [] := by
  obtain ⟨x, hx⟩ := h
  exact List.ne_nil_of_mem ((Finset.mem_sort _).2 hx)

/-- One stage of the chain: an `=` step followed by a `>` step raises the count by one. -/
theorem chain_step {δ : Ω} (hEq : StepEq e L A B δ) (hGt : StepGt e L A B δ)
    {a : Fin k → Ω} {b : Ω} (h : ChainGood e L A B δ a b) :
    ∃ a' b', ChainGood e L A B δ a' b' ∧ ChainRel e L δ a b a' b' ∧
      ∀ i, oscList (e (a' i)) (e b') ((L δ b').sort (· ≤ ·)) =
        oscList (e (a i)) (e b) ((L δ b).sort (· ≤ ·)) + 1 := by
  obtain ⟨ha, haδ, hb, hbδ, hmax⟩ := h
  obtain ⟨a₁, ha₁, ha₁δ, b₁, hb₁, hb₁δ, hag₁, hbg₁, L₁, hL₁ne, hsep₁, hcat₁, heq₁⟩ :=
    hEq a ha haδ b hb hbδ
  obtain ⟨a₂, ha₂, ha₂δ, b₂, hb₂, hb₂δ, hag₂, hbg₂, L₂, hL₂ne, hsep₂, hcat₂, hgt₂⟩ :=
    hGt a₁ ha₁ ha₁δ b₁ hb₁ hb₁δ
  have hsub₁ : L δ b ⊆ L δ b₁ := hcat₁ ▸ Finset.subset_union_left
  have hsub₂ : L δ b₁ ⊆ L δ b₂ := hcat₂ ▸ Finset.subset_union_left
  have hagA : ∀ i, AgreeUpTo e L δ b (a i) (a₂ i) := fun i ↦ (hag₁ i).trans ((hag₂ i).mono hsub₁)
  have hagB : AgreeUpTo e L δ b b b₂ := hbg₁.trans (hbg₂.mono hsub₁)
  have hL₁sub : L₁ ⊆ L δ b₁ := hcat₁ ▸ Finset.subset_union_right
  have hL₁eq : ∀ i, ∀ x ∈ L₁, e (a₂ i) x = e b₂ x := fun i x hx ↦ by
    rw [(hag₂ i).of_mem (hL₁sub hx), hbg₂.of_mem (hL₁sub hx), heq₁ x hx i]
  refine ⟨a₂, b₂, ⟨ha₂, ha₂δ, hb₂, hb₂δ, exists_max_of_gt e L hL₂ne hsep₂ hcat₂ hgt₂⟩,
    ⟨hsub₁.trans hsub₂, fun x hx y hy ↦ ?_, hagA, hagB⟩, fun i ↦ ?_⟩
  · obtain ⟨hy, hyn⟩ := Finset.mem_sdiff.1 hy
    rw [hcat₂, hcat₁] at hy
    rcases Finset.mem_union.1 hy with hy | hy
    · rcases Finset.mem_union.1 hy with hy | hy
      · exact absurd hy hyn
      · exact hsep₁ x hx y hy
    · exact hsep₂ x (hsub₁ hx) y hy
  have hs₂ : ∀ x ∈ L δ b ∪ L₁, ∀ y ∈ L₂, x < y := hcat₁ ▸ hsep₂
  rw [hcat₂, hcat₁, sort_union_of_lt _ _ hs₂, sort_union_of_lt _ _ hsep₁]
  obtain ⟨y₂, r₂, hr₂⟩ := List.exists_cons_of_ne_nil (sort_ne_nil hL₂ne)
  cases hx₁ : (L₁.sort (· ≤ ·)).getLast? with
  | none => exact absurd (List.getLast?_eq_none_iff.1 hx₁) (sort_ne_nil hL₁ne)
  | some x₁ =>
  have hx₁L : x₁ ∈ L₁ := by simpa using List.mem_of_getLast? hx₁
  have hy₂L : y₂ ∈ L₂ := by
    rw [← Finset.mem_sort (· ≤ ·), hr₂]
    exact List.mem_cons_self
  rw [hr₂, oscList_append_of_last_le r₂ (x := x₁) (by simp [hx₁]) (hL₁eq i x₁ hx₁L).le
      (hgt₂ y₂ hy₂L i),
    oscList_eq_zero_of_lt (l := y₂ :: r₂) (fun x hx ↦ hgt₂ x
      (by rw [← hr₂] at hx; simpa using hx) i),
    oscList_append_of_last_gt _ (fun x hx ↦ ?_),
    oscList_eq_zero_of_le (l := L₁.sort (· ≤ ·)) (fun x hx ↦ (hL₁eq i x (by simpa using hx)).le),
    oscList_congr (s := e (a i)) (t := e b) (fun x hx ↦ (hagA i).of_mem (by simpa using hx))
      (fun x hx ↦ hagB.of_mem (by simpa using hx))]
  obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
  obtain ⟨x', hx'L, hx'max, hx'gt⟩ := hmax i
  have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
  subst hxx'
  rw [(hagA i).of_mem hxL, hagB.of_mem hxL]
  exact hx'gt

/-- The chain `(a m, b m)` above `δ` (proof of Lemma 4.1, items 1–5). -/
theorem exists_chain {δ : Ω} (hEq : StepEq e L A B δ) (hGt : StepGt e L A B δ)
    (a₀ : Fin k → Ω) (ha₀ : a₀ ∈ A) (ha₀δ : ∀ i, δ ≤ a₀ i) (b₀ : Ω) (hb₀ : b₀ ∈ B)
    (hb₀δ : δ ≤ b₀) (n : ℕ) :
    ∃ (a : Fin (n + 1) → Fin k → Ω) (b : Fin (n + 1) → Ω),
      (∀ m, a m ∈ A ∧ (∀ i, δ ≤ a m i) ∧ b m ∈ B ∧ δ ≤ b m) ∧
      (∀ m m', m ≤ m' → L δ (b m) ⊆ L δ (b m') ∧
        (∀ x ∈ L δ (b m), ∀ y ∈ L δ (b m') \ L δ (b m), x < y)) ∧
      (∀ m m', m ≤ m' → (∀ i, AgreeUpTo e L δ (b m) (a m i) (a m' i)) ∧
        AgreeUpTo e L δ (b m) (b m) (b m')) ∧
      (∀ m i, ∃ x ∈ L δ (b m), (∀ y ∈ L δ (b m), y ≤ x) ∧ e (b m) x < e (a m i) x) ∧
      (∀ m i, oscList (e (a m i)) (e (b m)) ((L δ (b m)).sort (· ≤ ·)) =
        oscList (e (a 0 i)) (e (b 0)) ((L δ (b 0)).sort (· ≤ ·)) + (m : ℕ)) := by
  classical
  have hstep : ∀ p : (Fin k → Ω) × Ω, ∃ q : (Fin k → Ω) × Ω,
      ChainGood e L A B δ p.1 p.2 → ChainGood e L A B δ q.1 q.2 ∧
        ChainRel e L δ p.1 p.2 q.1 q.2 ∧
        ∀ i, oscList (e (q.1 i)) (e q.2) ((L δ q.2).sort (· ≤ ·)) =
          oscList (e (p.1 i)) (e p.2) ((L δ p.2).sort (· ≤ ·)) + 1 := by
    intro p
    by_cases hp : ChainGood e L A B δ p.1 p.2
    · obtain ⟨a', b', h⟩ := chain_step e L A B hEq hGt hp
      exact ⟨(a', b'), fun _ ↦ h⟩
    · exact ⟨p, fun h ↦ absurd h hp⟩
  choose f hf using hstep
  obtain ⟨a', b', hg⟩ := chain_base e L A B hGt ha₀ ha₀δ hb₀ hb₀δ
  set seq : ℕ → (Fin k → Ω) × Ω := fun m ↦ f^[m] (a', b')
  have hsucc : ∀ m, seq (m + 1) = f (seq m) := fun m ↦ Function.iterate_succ_apply' f m _
  have hgood : ∀ m, ChainGood e L A B δ (seq m).1 (seq m).2 := by
    intro m
    induction m with
    | zero => exact hg
    | succ m ih =>
      rw [hsucc]
      exact (hf _ ih).1
  have hrel : ∀ m m', m ≤ m' → ChainRel e L δ (seq m).1 (seq m).2 (seq m').1 (seq m').2 := by
    intro m m' hmm'
    induction m', hmm' using Nat.le_induction with
    | base => exact chainRel_refl e L δ _ _
    | succ m' _ ih =>
      rw [hsucc]
      exact ih.trans e L (hf _ (hgood m')).2.1
  have hcount : ∀ m i,
      oscList (e ((seq m).1 i)) (e (seq m).2) ((L δ (seq m).2).sort (· ≤ ·)) =
        oscList (e ((seq 0).1 i)) (e (seq 0).2) ((L δ (seq 0).2).sort (· ≤ ·)) + m := by
    intro m i
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [hsucc, (hf _ (hgood m)).2.2 i, ih]
      omega
  refine ⟨fun m ↦ (seq m).1, fun m ↦ (seq m).2, fun m ↦ ?_, fun m m' h ↦ ?_,
    fun m m' h ↦ ?_, fun m ↦ (hgood m).2.2.2.2, fun m i ↦ hcount m i⟩
  · obtain ⟨h1, h2, h3, h4, -⟩ := hgood m
    exact ⟨h1, h2, h3, h4⟩
  · exact ⟨(hrel m m' h).1, (hrel m m' h).2.1⟩
  · exact ⟨(hrel m m' h).2.2.1, (hrel m m' h).2.2.2⟩

/-- **Moore's oscillation theorem**, in the form used to build the space. -/
theorem oscHypothesis_of (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    OscHypothesis (osc e L) := by
  intro k A B hA hB n
  obtain ⟨F₁, hF₁, h₁⟩ := exists_stepEq e L A B he hL
  obtain ⟨F₂, hF₂, h₂⟩ := exists_stepGt e L A B he hL
  obtain ⟨F₃, hF₃, h₃⟩ := exists_pickBelow e A he
  obtain ⟨δ, -, hδ, hcl, hcof⟩ := exists_closedUnder (F₁ ⊔ F₂ ⊔ F₃)
    (fun ν ↦ ((hF₁ ν).union (hF₂ ν)).union (hF₃ ν)) ⊥
  have hcl₁₂ := (closedUnder_union.1 hcl).1
  have hEq := h₁ δ hδ (closedUnder_union.1 hcl₁₂).1
  have hGt := h₂ δ hδ (closedUnder_union.1 hcl₁₂).2 (fun β hβ ↦ by
    obtain ⟨δ', h1, h2, h3, h4⟩ := hcof β hβ
    exact ⟨δ', h1, h2, h3, (closedUnder_union.1 (closedUnder_union.1 h4).1).2⟩)
  have hPick := h₃ δ (closedUnder_union.1 hcl).2
  have hδ0 : ⊥ < δ := hδ.bot_lt
  obtain ⟨a₀, ha₀, ha₀δ⟩ := hA δ
  obtain ⟨b₀, hb₀, hb₀δ⟩ := hB δ
  obtain ⟨a, b, hmem, hsub, hagr, hmax, hcnt⟩ := exists_chain e L A B hEq hGt a₀ ha₀
    (fun i ↦ (ha₀δ i).le) b₀ hb₀ hb₀δ.le n
  -- a bound `γ₀ < δ` above `L δ (b n)` and the disagreements of the `e (b m)` with `e δ`
  obtain ⟨γ₀, hγ₀δ, hγ₀⟩ := exists_gt_of_finite hδ
    (S := (⋃ m, {ξ | ξ < δ ∧ e (b m) ξ ≠ e δ ξ}) ∪ ↑(L δ (b (Fin.last n))))
    ((finite_iUnion fun m ↦ he.finite_ne' (hmem m).2.2.2).union (L δ _).finite_toSet)
    (by
      rintro x (hx | hx)
      · obtain ⟨m, hm⟩ := mem_iUnion.1 hx
        exact hm.1
      · exact hL.lt_of_mem hδ0 hx)
  obtain ⟨γ, hγδ, hγ⟩ := hL.limit δ hδ γ₀ hγ₀δ
  obtain ⟨a', ha', ha'δ, ha'eq⟩ :=
    hPick (a (Fin.last n)) (hmem _).1 (hmem _).2.1 γ hγδ γ₀ hγ₀δ
  refine ⟨a', ha', b, fun m ↦ (hmem m).2.2.1, fun i m ↦ (ha'δ i).2.trans_le (hmem m).2.2.2, ?_⟩
  have hLbm : ∀ m, ∀ x ∈ L δ (b m), x < γ₀ := fun m x hx ↦
    hγ₀ x (Or.inr ((hsub m (Fin.last n) (Fin.le_last m)).1 hx))
  have hbm : ∀ m, ∀ ξ, γ₀ < ξ → ξ < δ → e (b m) ξ = e δ ξ := fun m ξ h1 h2 ↦ by
    by_contra hne
    exact lt_asymm h1 (hγ₀ ξ (Or.inl (mem_iUnion.2 ⟨m, h2, hne⟩)))
  have key : ∀ i m, osc e L (a' i) (b m) =
      oscList (e (a 0 i)) (e (b 0)) ((L δ (b 0)).sort (· ≤ ·)) + m +
        oscList (e (a' i)) (e δ) ((L (a' i) δ).sort (· ≤ ·)) := by
    intro i m
    have ha'0 : ⊥ < a' i := bot_le.trans_lt (ha'δ i).1
    have hLa : ∀ y ∈ L (a' i) δ, γ₀ < y ∧ y < δ := fun y hy ↦
      ⟨hγ (a' i) (ha'δ i).1 (ha'δ i).2 y hy, (hL.lt_of_mem ha'0 hy).trans (ha'δ i).2⟩
    have hsep : ∀ x ∈ L δ (b m), ∀ y ∈ L (a' i) δ, x < y := fun x hx y hy ↦
      (hLbm m x hx).trans (hLa y hy).1
    have hcat : L (a' i) (b m) = L δ (b m) ∪ L (a' i) δ := by
      rw [hL.concat (a' i) δ (b m) (ha'δ i).2.le (hmem m).2.2.2 hsep, Finset.union_comm]
    have hagm : ∀ x ∈ L δ (b m), e (a' i) x = e (a m i) x := fun x hx ↦ by
      rw [ha'eq i x (hLbm m x hx)]
      exact ((hagr m (Fin.last n) (Fin.le_last m)).1 i).of_mem hx
    unfold osc
    rw [hcat, sort_union_of_lt _ _ hsep, oscList_append_of_last_gt _ (fun x hx ↦ ?_),
      oscList_congr (s := e (a m i)) (t := e (b m)) (fun x hx ↦ hagm x (by simpa using hx))
        (fun _ _ ↦ rfl),
      hcnt m i,
      oscList_congr (l := (L (a' i) δ).sort (· ≤ ·)) (s := e (a' i)) (t := e δ)
        (fun _ _ ↦ rfl)
        (fun y hy ↦ hbm m y (hLa y (by simpa using hy)).1 (hLa y (by simpa using hy)).2)]
    obtain ⟨hxL, hxmax⟩ := getLast?_sort hx
    obtain ⟨x', hx'L, hx'max, hx'gt⟩ := hmax m i
    have hxx' : x = x' := le_antisymm (hx'max x hxL) (hxmax x' hx'L)
    subst hxx'
    rw [hagm x hxL]
    exact hx'gt
  intro i m
  rw [key i m, key i 0, Fin.val_zero]
  omega

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.MooreLSpace.Walks
section _Consolidated_007

/-!
# Walks on the countable ordinals and the lower trace

We fix a C-sequence on `Ω = ω₁`: `cSeq α` consists of `⊥` and the running maxima of an
enumeration of the ordinals below `α`. It lies below `α` (for `⊥ < α`), is cofinal in `α`, and
meets every initial segment `Iio γ`, `γ < α`, in a finite set. The walk from `β` down to `α < β`
steps to `step α β`, the least element of `cSeq β` that is at least `α`. The lower trace
`lowerTrace α β` collects, along the walk, the maxima `maxBelow α β` of `cSeq β` below `α`,
keeping only those not exceeded later; it satisfies `LowerTraceAxioms`.

## Main results

* `lowerTrace_of_lt`: the unfolding equation of `lowerTrace`.
* `lowerTraceAxioms`: the lower trace satisfies `LowerTraceAxioms`.
* `coherentFTO_coherentSeq`: the library's coherent sequence satisfies `CoherentFTO`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

open TopologyByExample.OmegaOne

/-- The library's coherent sequence satisfies the interface. -/
theorem coherentFTO_coherentSeq : CoherentFTO coherentSeq :=
  ⟨finite_coherentSeq_le, fun _ _ h ↦ finite_coherentSeq_ne h⟩

/-- The running maxima of the enumeration `enumIio α`. -/
noncomputable def runMax (α : Ω) (n : ℕ) : Ω :=
  (Finset.range (n + 1)).sup' (by simp) (fun j ↦ enumIio α j)

theorem enumIio_le_runMax (α : Ω) {j n : ℕ} (h : j ≤ n) : enumIio α j ≤ runMax α n :=
  Finset.le_sup' (fun j ↦ enumIio α j) (Finset.mem_range.2 (Nat.lt_succ_of_le h))

theorem runMax_mono (α : Ω) : Monotone (runMax α) := fun _ _ h ↦
  Finset.sup'_mono _ (Finset.range_subset_range.2 (Nat.succ_le_succ h)) _

/-- A C-sequence: `⊥` together with the running maxima of an enumeration of `Iio α`. -/
noncomputable def cSeq (α : Ω) : Set Ω :=
  insert ⊥ (range (runMax α))

/-- The C-sequence of `α` lies below `α`, for `⊥ < α`. -/
theorem cSeq_subset {α : Ω} (hα : ⊥ < α) : cSeq α ⊆ Iio α := by
  rintro _ (rfl | ⟨n, rfl⟩)
  · exact hα
  · exact (Finset.sup'_lt_iff _).2 fun j _ ↦ enumIio_lt ⟨⊥, hα⟩ j

/-- The C-sequence of `β` is cofinal below `β`. -/
theorem exists_cSeq_ge {α β : Ω} (h : α < β) : ∃ c ∈ cSeq β, α ≤ c := by
  obtain ⟨j, hj⟩ := exists_enumIio_eq h
  exact ⟨runMax β j, mem_insert_of_mem _ (mem_range_self j), hj ▸ enumIio_le_runMax β le_rfl⟩

/-- The C-sequence of `α` meets each initial segment `Iio γ`, `γ < α`, in a finite set. -/
theorem finite_cSeq_inter {α γ : Ω} (h : γ < α) : (cSeq α ∩ Iio γ).Finite := by
  obtain ⟨j, hj⟩ := exists_enumIio_eq h
  refine ((Finset.range j).finite_toSet.image (runMax α)).insert ⊥ |>.subset ?_
  rintro _ ⟨rfl | ⟨k, rfl⟩, hk⟩
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ⟨k, Finset.mem_range.2 ?_, rfl⟩
    by_contra hjk
    exact (hj ▸ enumIio_le_runMax α le_rfl |>.trans (runMax_mono α (not_lt.1 hjk))).not_gt hk

/-- `⊥` belongs to every C-sequence. -/
theorem bot_mem_cSeq (α : Ω) : ⊥ ∈ cSeq α := mem_insert _ _

/-- One step of the walk from `β` down to `α`: `min (C β \ α)`. -/
noncomputable def step (α β : Ω) : Ω := sInf {c ∈ cSeq β | α ≤ c}

theorem step_mem {α β : Ω} (h : α < β) : step α β ∈ {c ∈ cSeq β | α ≤ c} :=
  csInf_mem (exists_cSeq_ge h)

theorem step_le {α β c : Ω} (hc : c ∈ cSeq β) (hac : α ≤ c) : step α β ≤ c :=
  csInf_le (OrderBot.bddBelow _) ⟨hc, hac⟩

/-- A step of the walk goes strictly down. -/
theorem step_lt {α β : Ω} (h : α < β) : step α β < β :=
  cSeq_subset (bot_le.trans_lt h) (step_mem h).1

/-- A step of the walk towards `α` does not go below `α`. -/
theorem le_step {α β : Ω} (h : α < β) : α ≤ step α β :=
  (step_mem h).2

/-- `max (C β ∩ α)` (for `⊥ < α`; junk value `⊥` otherwise). -/
noncomputable def maxBelow (α β : Ω) : Ω := sSup (cSeq β ∩ Iio α)

theorem maxBelow_mem {α β : Ω} (hα : ⊥ < α) (h : α < β) : maxBelow α β ∈ cSeq β ∩ Iio α :=
  Set.Nonempty.csSup_mem ⟨⊥, bot_mem_cSeq β, hα⟩ (finite_cSeq_inter h)

theorem le_maxBelow {α β c : Ω} (h : α < β) (hc : c ∈ cSeq β) (hca : c < α) :
    c ≤ maxBelow α β :=
  le_csSup (finite_cSeq_inter h).bddAbove ⟨hc, hca⟩

/-- The lower trace of the walk from `β` to `α`, by well-founded recursion on `β`. -/
noncomputable def lowerTrace : Ω → Ω → Finset Ω := fun α ↦
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then
      have hs : step α β < β := step_lt h
      insert (maxBelow α β) ((rec (step α β) hs).filter (maxBelow α β ≤ ·))
    else ∅

/-- The unfolding equation of the lower trace. -/
theorem lowerTrace_of_lt {α β : Ω} (h : α < β) :
    lowerTrace α β =
      insert (maxBelow α β) ((lowerTrace α (step α β)).filter (maxBelow α β ≤ ·)) := by
  rw [lowerTrace, WellFounded.fix_eq, dite_eq_left_iff.mpr fun h' ↦ (h' h).elim]

/-- The lower trace is empty unless `α < β`. -/
theorem lowerTrace_of_not_lt {α β : Ω} (h : ¬α < β) : lowerTrace α β = ∅ := by
  rw [lowerTrace, WellFounded.fix_eq, dite_eq_right_iff.mpr fun h' ↦ (h h').elim]

theorem maxBelow_mem_lowerTrace {α β : Ω} (h : α < β) :
    maxBelow α β ∈ lowerTrace α β := by
  rw [lowerTrace_of_lt h]
  exact Finset.mem_insert_self _ _

/-- The least element of the lower trace is `maxBelow α β`. -/
theorem min_lowerTrace {α β : Ω} (h : α < β) :
    ∀ x ∈ lowerTrace α β, maxBelow α β ≤ x := by
  rw [lowerTrace_of_lt h]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact le_rfl
  · exact (Finset.mem_filter.1 hx).2

theorem lowerTrace_self (α : Ω) : lowerTrace α α = ∅ :=
  lowerTrace_of_not_lt (lt_irrefl α)

theorem lowerTrace_lt {α : Ω} (hα : ⊥ < α) (β : Ω) : ∀ ξ ∈ lowerTrace α β, ξ < α := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    by_cases h : α < β
    · rw [lowerTrace_of_lt h]
      intro ξ hξ
      rcases Finset.mem_insert.1 hξ with rfl | hξ
      · exact (maxBelow_mem hα h).2
      · exact ih _ (step_lt h) ξ (Finset.mem_filter.1 hξ).1
    · simp [lowerTrace_of_not_lt h]

theorem lowerTrace_nonempty {α β : Ω} (h : α < β) :
    (lowerTrace α β).Nonempty :=
  ⟨_, maxBelow_mem_lowerTrace h⟩

/-- Moore's Fact 1 for `⊥ < α`: lower traces concatenate along `α ≤ β ≤ γ` when separated. -/
theorem lowerTrace_concat_of_bot_lt {α β γ : Ω} (hα : ⊥ < α) (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ lowerTrace β γ, ∀ y ∈ lowerTrace α β, x < y) :
    lowerTrace α γ = lowerTrace α β ∪ lowerTrace β γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases hαβ.eq_or_lt with rfl | hαβ
    · rw [lowerTrace_self, Finset.empty_union]
    rcases hβγ.eq_or_lt with rfl | hβγ
    · rw [lowerTrace_self, Finset.union_empty]
    have hβ : ⊥ < β := hα.trans hαβ
    set m := maxBelow β γ with hm
    have hmA : ∀ y ∈ lowerTrace α β, m < y := hsep m (maxBelow_mem_lowerTrace hβγ)
    have hmα : m < α :=
      (hmA _ (maxBelow_mem_lowerTrace hαβ)).trans (maxBelow_mem hα hαβ).2
    have hmem := maxBelow_mem hβ hβγ
    -- `cSeq γ` has no element in `[α, β)`.
    have hgap : ∀ c ∈ cSeq γ, c < β → c < α := fun c hc hcβ ↦
      (le_maxBelow hβγ hc hcβ).trans_lt hmα
    have hmax : maxBelow α γ = m :=
      le_antisymm (le_maxBelow hβγ (maxBelow_mem hα (hαβ.trans hβγ)).1
          ((maxBelow_mem hα (hαβ.trans hβγ)).2.trans hαβ))
        (le_maxBelow (hαβ.trans hβγ) hmem.1 hmα)
    have hstep : step α γ = step β γ := by
      have h1 := step_mem (hαβ.trans hβγ)
      have h2 := step_mem hβγ
      refine le_antisymm (step_le h2.1 (hαβ.le.trans h2.2)) (step_le h1.1 ?_)
      by_contra hlt
      exact (hgap _ h1.1 (not_le.1 hlt)).not_ge h1.2
    set γ₁ := step β γ
    have hsep' : ∀ x ∈ lowerTrace β γ₁, ∀ y ∈ lowerTrace α β, x < y := by
      intro x hx y hy
      by_cases hxm : m ≤ x
      · refine hsep x ?_ y hy
        rw [lowerTrace_of_lt hβγ]
        exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hx, hxm⟩)
      · exact (not_le.1 hxm).trans (hmA y hy)
    have ih' := ih γ₁ (step_lt hβγ) (le_step hβγ) hsep'
    rw [lowerTrace_of_lt (hαβ.trans hβγ), hmax, hstep, ih', lowerTrace_of_lt hβγ, ← hm]
    ext x
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_union]
    constructor
    · rintro (rfl | ⟨hx | hx, hmx⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hx
      · exact Or.inr (Or.inr ⟨hx, hmx⟩)
    · rintro (hx | rfl | ⟨hx, hmx⟩)
      · exact Or.inr ⟨Or.inl hx, (hmA x hx).le⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨Or.inr hx, hmx⟩

/-- Moore's Fact 2: at a limit `δ`, the traces `L ξ δ` for `ξ` close to `δ` lie above `γ₀`. -/
theorem lowerTrace_limit (δ : Ω) (hδ : IsSuccLimit δ) (γ₀ : Ω) (hγ₀ : γ₀ < δ) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ lowerTrace ξ δ, γ₀ < x := by
  obtain ⟨c, hc, hsc⟩ := exists_cSeq_ge (hδ.succ_lt hγ₀)
  refine ⟨c, cSeq_subset (bot_le.trans_lt hγ₀) hc, fun ξ hcξ hξδ x hx ↦ ?_⟩
  exact (lt_succ γ₀).trans_le
    (hsc.trans ((le_maxBelow hξδ hc hcξ).trans (min_lowerTrace hξδ x hx)))

/-- Moore's Fact 1: lower traces concatenate along `α ≤ β ≤ γ` when separated. At `α = ⊥`
the separation hypothesis fails unless a piece is empty, since `lowerTrace ⊥ β ⊆ {⊥}`. -/
theorem lowerTrace_concat {α β γ : Ω} (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ lowerTrace β γ, ∀ y ∈ lowerTrace α β, x < y) :
    lowerTrace α γ = lowerTrace α β ∪ lowerTrace β γ := by
  rcases (bot_le : ⊥ ≤ α).lt_or_eq with hα | rfl
  · exact lowerTrace_concat_of_bot_lt hα hαβ hβγ hsep
  rcases hαβ.eq_or_lt with rfl | hαβ
  · rw [lowerTrace_self, Finset.empty_union]
  rcases hβγ.eq_or_lt with rfl | hβγ
  · rw [lowerTrace_self, Finset.union_empty]
  have hbot : maxBelow ⊥ β = ⊥ := by simp [maxBelow]
  have := hsep _ (maxBelow_mem_lowerTrace hβγ) _ (maxBelow_mem_lowerTrace hαβ)
  exact absurd (this.trans_eq hbot) not_lt_bot

/-- The lower trace satisfies the interface. -/
theorem lowerTraceAxioms : LowerTraceAxioms lowerTrace where
  self := lowerTrace_self
  lt _ β hα := lowerTrace_lt hα β
  nonempty _ _ _ h := lowerTrace_nonempty h
  concat _ _ _ hαβ hβγ hsep := lowerTrace_concat hαβ hβγ hsep
  limit := lowerTrace_limit

end TopologyByExample.OpenProblems.Solutions.MooreLSpace

end

end _Consolidated_007
