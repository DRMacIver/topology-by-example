/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Clopen
import Mathlib.Tactic.TypeStar

/-!
# Finite supports of compact open sets

A compact open subset of a product is a cylinder on finitely many
coordinates. If it is clopen, so is the base of the cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Cardinals

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact open subset of a product has finite support. -/
theorem finite_support_of_compact_open {U : Set (ι → X)} (hc : IsCompact U) (ho : IsOpen U) :
    ∃ s : Finset ι, ∀ x ∈ U, ∀ y : ι → X, (∀ i ∈ s, y i = x i) → y ∈ U := by
  classical
  choose I V hv hs using (fun x : U ↦ isOpen_pi_iff.mp ho x.val x.property)
  let W (x : U) := (I x : Set ι).pi (V x)
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover W
    (fun x ↦ isOpen_set_pi (I x).finite_toSet fun i hi ↦ (hv x i hi).1)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, fun i hi ↦ (hv ⟨x, hx⟩ i hi).2⟩)
  refine ⟨F.biUnion I, fun x hx y he ↦ ?_⟩
  obtain ⟨z, hz, hzx⟩ := mem_iUnion₂.mp (hf hx)
  refine hs z fun i hi ↦ ?_
  rw [he i (Finset.mem_biUnion.mpr ⟨z, hz, hi⟩)]
  exact hzx i hi

/-- Clopen sets which are compact are pullbacks from finite subproducts. -/
theorem clopen_of_finite_support {U : Set (ι → X)} (hc : IsCompact U) (ho : IsClopen U) :
    ∃ (s : Finset ι) (V : Set (s → X)), IsClopen V ∧
      (fun x : ι → X ↦ fun i : s ↦ x i.val) ⁻¹' V = U := by
  classical
  rcases eq_empty_or_nonempty U with rfl | ⟨a, _⟩
  · exact ⟨∅, ∅, isClopen_empty, preimage_empty⟩
  obtain ⟨s, hs⟩ := finite_support_of_compact_open hc ho.isOpen
  let ext (y : s → X) (i : ι) := if hi : i ∈ s then y ⟨i, hi⟩ else a i
  have he : Continuous ext := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ s
    · simpa only [ext, dite_eq_left hi] using (continuous_apply (A := fun _ : s ↦ X) ⟨i, hi⟩)
    · simp only [ext, dite_eq_right hi]
      exact continuous_const
  refine ⟨s, ext ⁻¹' U, ho.preimage he, ?_⟩
  ext x
  exact ⟨fun hx ↦ hs (ext fun i ↦ x i.val) hx x fun i hi ↦ by simp [ext, hi],
    fun hx ↦ hs x hx (ext fun i ↦ x i.val) fun i hi ↦ by simp [ext, hi]⟩

end TopologyByExample.Cardinals
