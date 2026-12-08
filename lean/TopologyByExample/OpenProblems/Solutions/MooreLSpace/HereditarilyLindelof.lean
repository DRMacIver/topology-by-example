/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Separation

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
David R. MacIver, who reviews it and is responsible for it.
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
