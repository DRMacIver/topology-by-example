/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Baire.Lemmas

/-!
# The finite-support cube with one extra point

At the new point, neighbourhoods include the full tail of the filtration by finite
coordinate cubes. This forces maps moving the new point to obey a strong restriction
on their image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.PilotTail

/-- The finite-support points of the Hilbert cube. -/
abbrev Y := {x : ℕ → I // (support x).Finite}

/-- The points supported on the first n coordinates. -/
def E (n : ℕ) : Set Y := {x | ∀ i : ℕ, n ≤ i → x.val i = 0}

/-- The finite-support cube with a point at infinity. -/
inductive Space where
  | vertex
  | pt (x : Y)

open Space

/-- Initial cubes increase with the index. -/
lemma E_mono : Monotone E := fun _ _ h _ hx i hi ↦ hx i (h.trans hi)

/-- Every finite support lies in an initial coordinate block. -/
lemma exists_E (x : Y) : ∃ n, x ∈ E n := by
  obtain ⟨n, hn⟩ := x.property.bddAbove
  refine ⟨n + 1, fun i hi ↦ ?_⟩
  by_contra h
  exact (Nat.not_succ_le_self n) (hi.trans (hn h))

/-- The old part is open and neighbourhoods of the vertex include a full tail. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ (vertex ∈ U → ∃ n, ∀ x : Y, x ∉ E n → pt x ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1, fun hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 hx.1
    obtain ⟨m, hm⟩ := hv.2 hx.2
    exact ⟨max n m, fun x h ↦ ⟨hn x (fun h' ↦ h (E_mono (le_max_left _ _) h')),
      hm x (fun h' ↦ h (E_mono (le_max_right _ _) h'))⟩⟩
  isOpen_sUnion Us hu := by
    constructor
    · rw [sUnion_eq_biUnion, preimage_iUnion]
      exact isOpen_iUnion fun U ↦ by
        rw [preimage_iUnion]
        exact isOpen_iUnion fun hU ↦ (hu U hU).1
    · rintro ⟨U, hU, hx⟩
      obtain ⟨n, hn⟩ := (hu U hU).2 hx
      exact ⟨n, fun y hy ↦ mem_sUnion_of_mem (hn y hy) hU⟩

/-- Open set criterion for the space. -/
theorem isOpen_iff (U : Set Space) : IsOpen U ↔ IsOpen (pt ⁻¹' U) ∧
    (vertex ∈ U → ∃ n, ∀ x : Y, x ∉ E n → pt x ∈ U) := Iff.rfl

/-- Injectivity of the canonical inclusion. -/
lemma pt_injective : Injective pt := fun _ _ h ↦ Space.pt.inj h

/-- The finite-support part retains its topology and is open. -/
theorem isOpenEmbedding_pt : IsOpenEmbedding pt := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun U hu ↦ ((isOpen_iff U).mp hu).1) pt_injective ?_
  intro U hu
  rw [isOpen_iff, preimage_image_eq _ pt_injective]
  exact ⟨hu, by simp⟩

/-- Initial coordinate cubes are closed in the finite-support part. -/
theorem isClosed_E (n : ℕ) : IsClosed (E n) := by
  have h : E n = ⋂ i : ℕ, ⋂ _ : n ≤ i, {x : Y | x.val i = 0} := by
    ext x
    simp [E]
  rw [h]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const

/-- The canonical tail neighbourhood. -/
theorem isOpen_tail (n : ℕ) : IsOpen (pt '' E n)ᶜ := by
  rw [isOpen_iff, preimage_compl, preimage_image_eq _ pt_injective]
  refine ⟨(isClosed_E n).isOpen_compl, fun _ ↦ ⟨n, fun x hx h ↦ ?_⟩⟩
  obtain ⟨y, hy, he⟩ := h
  exact hx (pt_injective he ▸ hy)

end TopologyByExample.PilotTail
