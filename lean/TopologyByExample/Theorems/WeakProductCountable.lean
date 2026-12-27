/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductNormality

/-!
# Markers at points of countable character

Intersect the first n basic neighbourhoods and remove a closed
neighbourhood lying in the next basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {Y : Type} [TopologicalSpace Y] [RegularSpace Y] (p : Y)

theorem countable_markers [(𝓝 p).IsCountablyGenerated] : Nonempty (Markers p ℕ) := by
  classical
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens p).exists_antitone_subbasis
  choose W hw hc hs using fun n ↦ exists_mem_nhds_isClosed_subset (hb.mem n)
  let P (n : ℕ) := (⋂ m ∈ Finset.range n, U m) \ W n
  refine ⟨⟨P, ?_, ?_, ?_, ?_⟩⟩
  · exact fun n ↦ (isOpen_biInter_finset fun m _ ↦ (hu m).2).sdiff (hc n)
  · exact fun n ↦ mem_of_superset (hw n) fun _ h₁ h₂ ↦ h₂.2 h₁
  · intro y
    by_cases hy : ∃ k, y ∉ U k
    · obtain ⟨k, hk⟩ := hy
      refine (Finset.range (k + 1)).finite_toSet.subset fun n hn ↦ ?_
      exact Finset.mem_range.mpr (Nat.lt_succ_of_le (le_of_not_gt fun h ↦
        hk (mem_iInter₂.mp hn.1 k (Finset.mem_range.mpr h))))
    refine Set.finite_empty.subset fun n hn ↦ ?_
    obtain ⟨k, hk⟩ := hb.mem_iff.mp (hw n)
    exact (hy ⟨k, fun h ↦ hn.2 (hk h)⟩).elim
  intro V hv
  obtain ⟨k, hk⟩ := hb.mem_iff.mp hv
  refine ⟨Finset.range (k + 1), fun y hy ↦ hk ?_⟩
  by_contra hn
  have h : ∃ m, y ∉ U m := ⟨k, hn⟩
  refine hy (Nat.find h) (Finset.mem_range.mpr (Nat.lt_succ_of_le
    (Nat.find_min' h hn))) ⟨mem_iInter₂.mpr ?_, fun h' ↦ Nat.find_spec h (hs _ h')⟩
  exact fun _ hm ↦ not_not.mp (Nat.find_min h (Finset.mem_range.mp hm))

open Cardinal in
theorem transfer_countable {I : Type} [Infinite I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] [∀ i, T3Space (X i)] [∀ i, Nontrivial (X i)]
    {a b : ∀ i, X i} [∀ i, (𝓝 (b i)).IsCountablyGenerated]
    (h : NormalSpace (Space a)) : NormalSpace (Space b) :=
  transfer (mk_nat.le.trans (aleph0_le_mk I)) (fun i ↦ (countable_markers (b i)).some) h

end TopologyByExample.WeakProduct
