/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailQuotients

/-!
# A small point-separating family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {Z : Type} [TopologicalSpace Z] [T35Space Z] {κ : Cardinal.{0}}

theorem detectors (hw : weight Z ≤ κ) :
    ∃ (J : Type) (f : J → Z → unitInterval), #J ≤ κ ∧ (∀ j, Continuous (f j)) ∧
      ∀ x y, (∀ j, f j x = f j y) → x = y := by
  obtain ⟨B, hb, hs⟩ := exists_basis_mk_le_weight Z
  let D (p : B × B) (g : Z → unitInterval) :=
    ∀ x ∈ p.1.val, ∀ y ∈ p.2.val, g x ≠ g y
  have h (p : B × B) : ∃ g : Z → unitInterval, Continuous g ∧
      ((∃ f, Continuous f ∧ D p f) → D p g) := by
    by_cases h' : ∃ f, Continuous f ∧ D p f
    · obtain ⟨f, hf, he⟩ := h'
      exact ⟨f, hf, fun _ ↦ he⟩
    exact ⟨fun _ ↦ 0, continuous_const, fun he ↦ (h' he).elim⟩
  choose g hg ht using h
  have hk := (aleph0_le_weight Z).trans hw
  refine ⟨B × B, g, ?_,
    hg, fun x y hxy ↦ ?_⟩
  · rw [mk_prod, lift_id]
    exact mul_le_of_le hk (hs.trans hw) (hs.trans hw)
  by_contra hn
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x {y}
    isClosed_singleton hn
  have hne : f x ≠ f y := by
    rw [h0, h1 (mem_singleton y)]
    exact zero_ne_one
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨A, ha, hx', hA⟩ :=
    hb.exists_subset_of_mem_open (show x ∈ f ⁻¹' U from hx) (hu.preimage hf)
  obtain ⟨C, hc, hy', hC⟩ :=
    hb.exists_subset_of_mem_open (show y ∈ f ⁻¹' V from hy) (hv.preimage hf)
  refine ht (⟨A, ha⟩, ⟨C, hc⟩) ⟨f, hf, ?_⟩ _ hx' _ hy' (hxy _)
  intro u hu v hv he
  exact disjoint_left.mp hd (show f v ∈ U from he ▸ (show f u ∈ U from hA hu)) (hC hv)

end TopologyByExample.OrdinalTail
