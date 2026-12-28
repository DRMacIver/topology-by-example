/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsWalks

/-!
# Cuts and successor points of a γℕ compactification

In the Nyikos–Soukup–Veličković compactification the isolated labels and the
successor stages form a perfectly normal open subspace. Each ordinal cut is clopen.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths

open Set Filter Topology TopologicalSpace GammaNSpace
open scoped _root_.OnePoint

/-- The compactified tower. -/
abbrev Base (A : OmegaOne → Set ℕ) := OnePoint (GammaN A)

/-- A label in the dense set of isolated points. -/
def pt (A : OmegaOne → Set ℕ) (n : ℕ) : Base A := ↑(nat n : GammaN A)

/-- A point of the ordinal remainder. -/
def stage (A : OmegaOne → Set ℕ) (α : OmegaOne) : Base A := ↑(idx α : GammaN A)

/-- The low side of the cut at α. -/
def low (A : OmegaOne → Set ℕ) (α : OmegaOne) : Set (Base A) :=
  ((↑) : GammaN A → Base A) '' downSet A α

/-- The open part on which the fibres can be nonconstant. -/
def active (A : OmegaOne → Set ℕ) : Set (Base A) :=
  range (pt A) ∪ range (fun α ↦ stage A (Order.succ α))

variable {A : OmegaOne → Set ℕ}

/-- Different natural numbers give different vertices. -/
theorem pt_injective : Function.Injective (pt A) :=
  OnePoint.coe_injective.comp nat_injective

private theorem coe_low (y : GammaN A) (α : OmegaOne) :
    (y : Base A) ∈ low A α ↔ y ∈ downSet A α := by
  constructor
  · rintro ⟨z, hz, he⟩
    exact OnePoint.coe_injective he ▸ hz
  exact mem_image_of_mem _

/-- The cut on isolated points is the corresponding tower level. -/
@[simp] theorem pt_low {n : ℕ} {α : OmegaOne} : pt A n ∈ low A α ↔ n ∈ A α := by
  rw [pt, coe_low]
  simp [downSet]

/-- The ordinal part of the cut is an initial interval. -/
@[simp] theorem stage_low {β α : OmegaOne} : stage A β ∈ low A α ↔ β ≤ α := by
  rw [stage, coe_low]
  simp [downSet]

/-- The point at infinity lies above every cut. -/
@[simp] theorem infty_not_low (α : OmegaOne) : (∞ : Base A) ∉ low A α := by
  rintro ⟨x, -, he⟩
  exact OnePoint.coe_ne_infty x he

/-- Ordinal points are distinct from the natural labels. -/
@[simp] theorem stage_ne_pt (β : OmegaOne) (n : ℕ) : stage A β ≠ pt A n :=
  fun e ↦ idx_ne_nat _ _ (OnePoint.coe_injective e)

/-- A low side is open and compact in the Hausdorff compactification. -/
theorem low_clopen (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    [T2Space (Base A)] (α : OmegaOne) : IsClopen (low A α) :=
  ⟨((isCompact_downSet h α).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_downSet h α)⟩

/-- Each natural label is isolated. -/
theorem pt_open (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) (n : ℕ) :
    IsOpen ({pt A n} : Set (Base A)) := by
  simpa only [image_singleton, pt] using
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_singleton_nat h n)

/-- Between consecutive cuts there is only one ordinal point. -/
theorem successor_slice (α : OmegaOne) :
    low A (Order.succ α) \ low A α ⊆ range (pt A) ∪ {stage A (Order.succ α)} := by
  rintro x ⟨hx, hn⟩
  obtain ⟨y, hy, rfl⟩ := hx
  cases y with
  | nat n => exact Or.inl ⟨n, rfl⟩
  | idx β =>
    right
    have h₁ : β ≤ Order.succ α := (idx_mem_basic.mp hy).2
    have h₂ : α < β := lt_of_not_ge fun h ↦ hn (stage_low.mpr h)
    exact congrArg (stage A) (le_antisymm h₁ (Order.succ_le_of_lt h₂))

/-- The ordinal part of the open subspace is relatively closed discrete. -/
theorem isolate (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) [T2Space (Base A)]
    (x : Base A) (hx : x ∈ active A) :
    ∃ V : Set (Base A), IsOpen V ∧ x ∈ V ∧ V ⊆ range (pt A) ∪ {x} := by
  rcases hx with ⟨n, rfl⟩ | ⟨α, rfl⟩
  · exact ⟨_, pt_open h n, rfl, subset_union_right⟩
  exact ⟨_, (low_clopen h _).isOpen.sdiff (low_clopen h _).isClosed,
    ⟨stage_low.mpr le_rfl, fun hx ↦ (Order.lt_succ α).not_ge (stage_low.mp hx)⟩,
    successor_slice α⟩

/-- The nonconstant fibres are confined to an open subspace. -/
theorem active_open (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) [T2Space (Base A)] :
    IsOpen (active A) := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, ho, hv, hs⟩ := isolate h x hx
  exact mem_of_superset (ho.mem_nhds hv) (hs.trans (union_subset subset_union_left
    (singleton_subset_iff.mpr hx)))

/-- First countability holds away from the point at infinity. -/
theorem active_first (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) :
    FirstCountableTopology (active A) := by
  have := GammaNSpace.firstCountableTopology h
  refine ⟨fun x ↦ ?_⟩
  have he : ∃ y : GammaN A, (y : Base A) = x.val := by
    rcases x.property with ⟨n, e⟩ | ⟨α, e⟩
    · exact ⟨nat n, e⟩
    exact ⟨idx _, e⟩
  obtain ⟨y, hy⟩ := he
  rw [nhds_subtype_eq_comap, ← hy, ← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
  infer_instance

/-- Every subset of the open part is a Gδ by adjoining the countable labels. -/
theorem active_perfect (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A) [T2Space (Base A)]
    [CompletelyNormalSpace (Base A)] : PerfectlyNormalSpace (active A) := by
  let D : Set (active A) := Subtype.val ⁻¹' range (pt A)
  have hd : D.Countable := (countable_range _).preimage Subtype.val_injective
  refine ⟨fun S _ ↦ ?_⟩
  have ho : IsOpen (S ∪ D) := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨V, hop, hv, hs⟩ := isolate h x.val x.property
    refine mem_of_superset ((hop.preimage continuous_subtypeVal).mem_nhds hv) ?_
    intro y hy
    rcases hs hy with hy | hy
    · exact Or.inr hy
    exact (Subtype.ext (show y.val = x.val from hy) : y = x).symm ▸ hx
  have he : S = (S ∪ D) ∩ (D \ S)ᶜ := by grind
  rw [he]
  exact ho.isGδ.inter (hd.mono sdiff_subset).isGδ_compl

end TopologyByExample.OpenProblems.Resolved.TowerPaths
