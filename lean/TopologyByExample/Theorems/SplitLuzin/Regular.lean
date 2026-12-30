/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Consequences
public import TopologyByExample.Theorems.SplitLuzin.Motions
public import TopologyByExample.Theorems.SplitLuzin.RegularOpen
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SeparationVariants

/-!
# Semiregular and strongly locally homogeneous subspaces are countable

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ} (h : IsLuzinSet S)

include h

/-- Every subspace has a countable set meeting all of its nonempty
regular open sets. -/
theorem regular_open (A : Set (Twin S)) :
    ∃ D : Set A, D.Countable ∧
      ∀ V : Set A, IsOpen V → V.Nonempty → (D ∩ interior (closure V)).Nonempty := by
  have := hereditarilyLindelof h
  have : CountableSpread (Twin S) := countableSpread_of_hereditarilyLindelof
  have : CountableSpread A := countableSpread_of_embedding .subtypeVal
  have : CountableSetsClosed A := by
    constructor
    intro E he
    have hc := (countable_closed.out _ (he.image Subtype.val)).preimage
      (continuous_subtypeVal (p := (· ∈ A)))
    rwa [preimage_image_eq _ Subtype.val_injective] at hc
  let p : A → ℝ := real ∘ Subtype.val
  refine meets_regular_open (p := p) (continuous_real.comp continuous_subtypeVal)
    (fun _ hn ↦ (preimage_meagre h hn.isMeagre).preimage Subtype.val_injective) ?_
  intro U hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  have hs : p '' (Subtype.val ⁻¹' V) ⊆ real '' V := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.val, hx, rfl⟩
  refine ((closure_gap h hv).preimage (Subtype.val_injective (p := (· ∈ A)))).mono ?_
  intro x hx
  exact ⟨closure_mono hs hx.1, hx.2⟩

/-- Semiregularity and strong local homogeneity separately force
countability, even for subspaces that retain only one twin per label. -/
theorem countable_if (A : Set (Twin S))
    (ha : SemiregularSpace A ∨ StronglyLocallyHomogeneousSpace A) : A.Countable := by
  have : TotallySeparatedSpace (Twin S) := separated
  obtain ⟨D, hd, hr⟩ := regular_open h A
  have hd' : Dense D := by
    rcases ha with h | h
    · exact dense_of_semiregular hr
    exact dense_of_supported hr
  have hc := (countable_closed.out _ (hd.image Subtype.val)).preimage
    (continuous_subtypeVal (p := (· ∈ A)))
  rw [preimage_image_eq _ Subtype.val_injective] at hc
  have he : D = univ := hc.closure_eq.symm.trans hd'.closure_eq
  rw [he, countable_univ_iff, countable_coe_iff] at hd
  exact hd

theorem not_countable_dimensional : ¬ CountableDimensionalSpace (Twin S) := by
  rintro ⟨A, ha, hz⟩
  have hc (n : ℕ) : (A n).Countable := by
    have := hz n
    exact countable_if h (A n) (.inl inferInstance)
  have hd := countable_iUnion hc
  rw [ha, countable_univ_iff] at hd
  exact h.not_countable_type (Function.Surjective.countable
    (show Surjective (Twin.label (S := S)) from fun a ↦ ⟨⟨a, true⟩, rfl⟩))

theorem not_supported : ¬ StronglyLocallyHomogeneousSpace (Twin S) := by
  intro hs
  have := hereditarilyLindelof h
  have := countable_closed (S := S)
  have := separated (S := S)
  have : CountableSpread (Twin S) := countableSpread_of_hereditarilyLindelof
  obtain ⟨D, hd, hr⟩ := meets_regular_open continuous_real
    (fun _ hm ↦ preimage_meagre h hm.isMeagre) (fun _ ho ↦ closure_gap h ho)
  have hc := countable_closed.out D hd
  have he : D = univ := hc.closure_eq.symm.trans (dense_of_supported hr).closure_eq
  rw [he, countable_univ_iff] at hd
  exact h.not_countable_type (Function.Surjective.countable
    (show Surjective (Twin.label (S := S)) from fun a ↦ ⟨⟨a, true⟩, rfl⟩))

end TopologyByExample.SplitLuzin
