/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSupports
public import TopologyByExample.Theorems.GridProperties

/-!
# Each support bound is nowhere dense

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable [Infinite I] [∀ i, Nontrivial (X i)]

theorem escapes_bound (n : ℕ) {x : Space b} {U : Set (Space b)} (hu : U ∈ 𝓝 x) :
    ∃ y ∈ U, y.val ∉ bound b n := by
  obtain ⟨S, hf, V, _, hm, he⟩ := cylinder hu
  obtain ⟨D, hd, hD, ht⟩ := hf.infinite_compl.exists_subset_ncard_eq (n + 1)
  choose v hv using fun i ↦ exists_ne (b i)
  let y := replaceAt x D hD v
  refine ⟨y, he _ fun i hi ↦ ?_, fun h ↦ ?_⟩
  · rw [show y.val i = x.val i from replaceAt_out x hD v (fun hn ↦ hd hn hi)]
    exact hm _
  have hs : D ⊆ supp y := by
    intro i hi
    exact fun h ↦ hv i ((replaceAt_in x hD v hi).symm.trans h)
  have hn : D.ncard ≤ n := Nat.cast_le.mp (D.ncard_le_encard.trans
    ((encard_le_encard hs).trans h))
  exact Nat.not_succ_le_self n (ht.ge.trans hn)

theorem meagre [∀ i, T1Space (X i)] :
    IsMeagre (univ : Set (Space b)) := by
  let B (n : ℕ) : Set (Space b) := Subtype.val ⁻¹' bound b n
  have h (n) : IsNowhereDense (B n) := by
    rw [((closed_bound n).preimage continuous_subtypeVal).isNowhereDense_iff]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨y, hy, hn⟩ := escapes_bound n (mem_interior_iff_mem_nhds.mp hx)
    exact hn hy
  exact (isMeagre_iUnion fun n ↦ (h n).isMeagre).mono
    fun x _ ↦ mem_iUnion.mpr ⟨(supp x).ncard, mem_bound x⟩

theorem no_isolated : ¬ HasIsolatedPoint (Space b) := by
  rintro ⟨x, hx⟩
  obtain ⟨y, h, hn⟩ := escapes_bound (supp x).ncard (hx.mem_nhds (mem_singleton x))
  exact hn ((show y = x from h).symm ▸ mem_bound x)

end TopologyByExample.WeakProduct
