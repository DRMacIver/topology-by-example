/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Homotopy.Contractible

/-!
# An extension by one point with cocountable neighbourhoods

Keep the original space open and let the new point have as its open
neighbourhoods the complements of countable closed subsets of that space.
Any cover has a member omitting only countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CountableTip

/-- Add one point to the original space. -/
def Space (X : Type) := Option X

variable {X : Type}

/-- Inclusion of the original points. -/
def old (x : X) : Space X := some x

/-- The added point. -/
def tip : Space X := none

instance : Nonempty (Space X) := ⟨tip⟩

theorem old_injective : Function.Injective (old (X := X)) := fun _ _ h ↦ Option.some.inj h

@[simp] theorem old_ne_tip (x : X) : old x ≠ tip := by intro h; cases h

@[simp] theorem tip_ne_old (x : X) : tip ≠ old x := (old_ne_tip x).symm

theorem compl_range_old : ((range old)ᶜ : Set (Space X)) = {tip} := by
  ext z
  cases z with
  | none => exact iff_of_true (by rintro ⟨x, h⟩; exact old_ne_tip x h) rfl
  | some x => exact iff_of_false (fun h ↦ h (mem_range_self x)) (old_ne_tip x)

variable [TopologicalSpace X]

instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (tip ∈ U → (old ⁻¹' U)ᶜ.Countable)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun h ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨U, hu, ht⟩
      exact ((hs U hu).2 ht).mono (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hu)))

/-- Openness is tested on the original copy, with a countability condition at the tip. -/
theorem isOpen_iff {s : Set (Space X)} :
    IsOpen s ↔ IsOpen (old ⁻¹' s) ∧ (tip ∈ s → (old ⁻¹' s)ᶜ.Countable) := Iff.rfl

/-- Every original open set remains open in the extension. -/
theorem old_embedding : IsOpenEmbedding (old (X := X)) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    old_injective fun U hu ↦ ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ old_injective]
  · rintro ⟨x, _, hx⟩
    exact (old_ne_tip x hx).elim

instance [T1Space X] : T1Space (Space X) where
  t1 z := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff, preimage_compl, compl_compl]
    cases z with
    | none =>
      have h : old ⁻¹' ({tip} : Set (Space X)) = ∅ := by ext; simp
      change IsOpen (old ⁻¹' {tip})ᶜ ∧ (tip ∈ ({tip}ᶜ : Set (Space X)) → _)
      rw [h]
      exact ⟨by simp, fun ht ↦ (ht rfl).elim⟩
    | some x =>
      have h : old ⁻¹' {old x} = {x} := by ext; simp [old_injective.eq_iff]
      change IsOpen (old ⁻¹' {old x})ᶜ ∧ (tip ∈ ({old x}ᶜ : Set (Space X)) →
        (old ⁻¹' {old x}).Countable)
      rw [h]
      exact ⟨isClosed_singleton.isOpen_compl, fun _ ↦ countable_singleton x⟩

instance : LindelofSpace (Space X) := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun U ho hc ↦ ?_⟩
  choose g hg using fun x ↦ mem_iUnion.mp (hc (mem_univ x))
  have h := (ho _).2 (hg tip)
  refine ⟨insert (g tip) ((g ∘ old) '' (old ⁻¹' U (g tip))ᶜ), (h.image _).insert _, ?_⟩
  intro z _
  by_cases hz : z ∈ U (g tip)
  · exact mem_iUnion₂.mpr ⟨g tip, mem_insert _ _, hz⟩
  cases z with
  | none => exact (hz (hg tip)).elim
  | some x => exact mem_iUnion₂.mpr ⟨g (old x), Or.inr ⟨x, hz, rfl⟩, hg _⟩

/-- The remainder is a singleton and hence contractible. -/
theorem contractible : ContractibleSpace ((range old)ᶜ : Set (Space X)) := by
  rw [compl_range_old]
  infer_instance

end TopologyByExample.CountableTip
