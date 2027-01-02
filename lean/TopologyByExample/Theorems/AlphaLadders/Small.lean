/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLadders.Metric
public import TopologyByExample.Spaces.LadderSystemIsolatedComplement
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Small subspaces with a winning neighbourhood strategy

Two conditions govern the W-game on small subspaces of a one-point
compactification. Small parts of the puncture must be metrizable and
their closures must stay small. Neither requirement concerns the added
point itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace OnePoint Cardinal

namespace TopologyByExample.WSpace

open LadderSystems

variable {X : Type} [TopologicalSpace X] [LocallyCountableSpace X] {κ : Cardinal}

private theorem cover_dense [MetrizableSpace X] {D : Set X}
    (hk : ℵ₀ ≤ κ) (hd : Dense D) (hs : #D ≤ κ) : #X ≤ κ := by
  obtain ⟨B, hb, hp⟩ := pointCountable_of_metric (X := X)
  let S (x : X) := ⋃₀ {U ∈ B | x ∈ U ∧ U.Countable}
  have hc (x : X) : (S x).Countable := by
    unfold S
    refine Set.Countable.sUnion ?_ ?_
    · apply (hp x).mono
      intro U h
      exact ⟨h.1, h.2.1⟩
    exact fun _ h ↦ h.2.2
  have he : (⋃ x ∈ D, S x) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨A, ha, hs'⟩ := LocallyCountableSpace.out y
    obtain ⟨U, hu, hy, hu'⟩ := hb.mem_nhds_iff.mp ha
    obtain ⟨x, hx, hxd⟩ := mem_closure_iff.mp (hd y) _ (hb.isOpen hu) hy
    exact mem_iUnion₂.mpr ⟨x, hxd, mem_sUnion.mpr ⟨U, ⟨hu, hx, hs'.mono hu'⟩, hy⟩⟩
  rw [← mk_univ, ← he]
  exact (mk_biUnion_le S D).trans (mul_le_of_le hk hs
    (ciSup_le' fun x ↦ (le_aleph0_iff_set_countable.mpr (hc x)).trans hk))

/-- In a locally countable space a metrizable closure adds at most
countably many points per generator. -/
theorem small_closure (hk : ℵ₀ ≤ κ) {D : Set X} (hs : #D ≤ κ)
    [MetrizableSpace (closure D)] : #(closure D) ≤ κ := by
  have := locallyCountable_subspace (closure D)
  have hd := (denseRange_inclusion_iff (subset_closure (s := D))).mpr Subset.rfl
  exact cover_dense hk hd (mk_range_le.trans hs)

variable [T2Space X] [LocallyCompactSpace X] [FirstCountableTopology X]

/-- Small W-subspaces of the compactification correspond to
metrizable closures of small subsets of the puncture. -/
theorem small_iff_closure (hk : ℵ₀ ≤ κ) :
    (∀ P : Set (OnePoint X), #P ≤ κ → WSpace P) ↔
      ∀ D : Set X, #D ≤ κ → MetrizableSpace (closure D) := by
  constructor
  · intro h D hd
    let P := insert ∞ (((↑) : X → OnePoint X) '' D)
    have hp : #P ≤ κ := mk_insert_le.trans
      (add_le_of_le hk (mk_image_le.trans hd) (one_le_aleph0.trans hk))
    have he : ((↑) : X → OnePoint X) ⁻¹' P = D := by
      ext x
      change (↑x : OnePoint X) ∈ insert ∞ (((↑) : X → OnePoint X) '' D) ↔ _
      rw [mem_insert_iff, or_iff_right (coe_ne_infty x)]
      exact ⟨by rintro ⟨z, hz, he⟩; exact coe_injective he ▸ hz, mem_image_of_mem _⟩
    exact he ▸ (onePoint_subspace_metric (P := P) (mem_insert _ _)).mp (h P hp)
  intro h P hp
  let Q := insert ∞ P
  have hs : #Q ≤ κ := mk_insert_le.trans (add_le_of_le hk hp (one_le_aleph0.trans hk))
  have := (onePoint_subspace_metric (P := Q) (mem_insert _ _)).mpr
    (h _ ((mk_preimage_of_injective _ _ coe_injective).trans hs))
  exact of_inducing (IsEmbedding.inclusion (subset_insert ∞ P)).isInducing

/-- The W-property on small subspaces splits into a bound on closure
size and metrizability on small subspaces of the puncture. -/
theorem small_iff_metric (hk : ℵ₀ ≤ κ) :
    (∀ P : Set (OnePoint X), #P ≤ κ → WSpace P) ↔
      (∀ D : Set X, #D ≤ κ → MetrizableSpace D) ∧
        ∀ D : Set X, #D ≤ κ → #(closure D) ≤ κ := by
  rw [small_iff_closure hk]
  exact ⟨fun h ↦ ⟨fun D hd ↦ by
    have := h D hd
    exact (IsEmbedding.inclusion (subset_closure (s := D))).metrizableSpace,
    fun D hd ↦ by
      have := h D hd
      exact small_closure hk hd⟩, fun h D hd ↦ h.1 _ (h.2 D hd)⟩

end TopologyByExample.WSpace
