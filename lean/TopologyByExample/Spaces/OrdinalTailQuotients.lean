/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailRestricted
public import TopologyByExample.Cardinals.Basic

/-!
# Homomorphic images admitting a small topology

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I] [WellFoundedLT I] {κ : Cardinal.{0}}

theorem hom_bound {H Z : Type} [Group H] [TopologicalSpace Z] [T1Space Z]
    (f : Space I →* H) (g : H → Z) (hg : Function.Injective g)
    (hf : Continuous (g ∘ f)) (hw : weight Z ≤ κ) : #(range f) ≤ κ := by
  have hk := (aleph0_le_weight Z).trans hw
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight Z
  let v := g (f 1)
  have test (b : B) : ∃ K : Set (WithTop I), K.Countable ∧
      (v ∈ b.val → box (1 : Space I) K ⊆ (g ∘ f) ⁻¹' b.val) := by
    by_cases hv : v ∈ b.val
    · obtain ⟨K, hk, hs⟩ := basic ((hf.isOpen_preimage _ (hb.isOpen b.property)).mem_nhds
        (show 1 ∈ (g ∘ f) ⁻¹' b.val from hv))
      exact ⟨K, hk, fun _ ↦ hs⟩
    exact ⟨∅, countable_empty, fun h ↦ (hv h).elim⟩
  choose K hK hs using test
  have hm : #(⋃ b, K b) ≤ κ := (mk_iUnion_le K).trans
    (mul_le_of_le hk (hc.trans hw) (ciSup_le' fun b ↦ (hK b).le_aleph0.trans hk))
  apply test_bound hk hm
  intro x y hxy
  suffices heq : g (f (x⁻¹ * y)) = g (f 1) by
    have := hg heq
    rwa [map_mul, map_inv, map_one, inv_mul_eq_one] at this
  by_contra hn
  obtain ⟨b, hB, hv, hu⟩ := hb.exists_subset_of_mem_open
    (show v ∈ {g (f (x⁻¹ * y))}ᶜ from Ne.symm hn) isClosed_singleton.isOpen_compl
  refine hu (hs ⟨b, hB⟩ hv (show x⁻¹ * y ∈ box 1 (K ⟨b, hB⟩) from ?_)) rfl
  change Agree (x.val ∆ y.val) ∅ _
  intro i hi
  simp only [mem_symmDiff, hxy i (mem_iUnion.mpr ⟨_, hi⟩), notMem_empty]
  tauto

end TopologyByExample.OrdinalTail
