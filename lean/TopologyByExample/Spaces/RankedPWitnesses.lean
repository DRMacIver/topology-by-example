/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPFamily

/-!
# Simultaneous witnesses for countably many cylinder tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type}

/-- Realized patterns on a countable set of coordinates use at most continuum many witnesses. -/
theorem witnesses (F : Set (ℕ → Label A)) (K : Set (Label A))
    (hk : K.Countable) : ∃ C : Set (Label A), #C ≤ 𝔠 ∧
      ∀ t ∈ F, (∀ i, t i ∉ K) → ∃ u ∈ F, range u ⊆ C ∧
        (∀ i, u i ∉ K) ∧ ∀ i, Agree (supp (u i)) (supp (t i)) K := by
  let pat (t : ℕ → Label A) : ℕ → Set K := fun i ↦ {k | k.val ∈ supp (t i)}
  let T := pat '' {t ∈ F | ∀ i, t i ∉ K}
  have hT : #T ≤ 𝔠 := by
    apply (mk_set_le T).trans
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_set]
    exact (power_le_power_right ((power_le_power_left two_ne_zero
      (le_aleph0_iff_set_countable.mpr hk)).trans_eq two_power_aleph0)).trans_eq
        continuum_power_aleph0
  have exists_rep (p : T) : ∃ u ∈ F, (∀ i, u i ∉ K) ∧ pat u = p.val := by
    obtain ⟨u, ⟨hu, h⟩, he⟩ := p.property
    exact ⟨u, hu, h, he⟩
  choose u hu hmiss he using exists_rep
  refine ⟨⋃ p, range (u p), family_le hT (fun _ ↦ countable_le (countable_range _)),
    fun t ht h ↦ ?_⟩
  let p : T := ⟨pat t, t, ⟨ht, h⟩, rfl⟩
  refine ⟨u p, hu p, subset_iUnion (fun q ↦ range (u q)) p, hmiss p, fun i k hK ↦ ?_⟩
  exact Set.ext_iff.mp (congrFun (he p) i) ⟨k, hK⟩

/-- Approximation by tuples inside a given set which avoid each prescribed countable set. -/
def Approximates (F : Set (ℕ → Label A)) (M : Set (Label A)) (b : ℕ → Label A) : Prop :=
  ∀ K : Set (Label A), K.Countable → ∃ u ∈ F, range u ⊆ M ∧ (∀ i, u i ∉ K) ∧
    ∀ i, Agree (supp (u i)) (supp (b i)) K

theorem approx_hull (F : Set (ℕ → Label A)) :
    ∃ M : Set (Label A), #M ≤ 𝔠 ∧ ∀ t ∈ F, (∀ i, t i ∉ M) → (∀ i, Valid (t i)) →
      ∃ b, (∀ i, rank (b i) = rank (t i) ∧ Valid (b i)) ∧ Approximates F M b := by
  choose! f hf hw using witnesses F
  let g (K : Set (Label A)) := f K ∪ ⋃ a ∈ K, supp a
  obtain ⟨M, hM, hcl⟩ := closed_hull g fun K hk ↦
    union_le (hf K hk) (indexed_le (countable_le hk) fun _ _ ↦ supp_small _)
  refine ⟨M, hM, fun t ht h hv ↦ ?_⟩
  choose b hr hb hvalid using fun i ↦ truncate (hv i) M
  refine ⟨b, fun i ↦ ⟨hr i, hvalid i⟩, fun K hk ↦ ?_⟩
  obtain ⟨u, hu, huf, hmiss, heq⟩ := hw (K ∩ M) (hk.mono inter_subset_left)
    t ht (fun i h' ↦ h i h'.2)
  have sub : range u ⊆ M :=
    huf.trans (subset_union_left.trans (hcl _ ⟨hk.mono inter_subset_left, inter_subset_right⟩))
  refine ⟨u, hu, sub, fun i hi ↦ hmiss i ⟨hi, sub (mem_range_self _)⟩, fun i k hK ↦ ?_⟩
  have hs : supp (u i) ⊆ M := fun j hj ↦
    hcl {u i} ⟨countable_singleton _, singleton_subset_iff.mpr (sub (mem_range_self _))⟩
      (Or.inr (mem_biUnion (mem_singleton _) hj))
  rw [hb i]
  by_cases hm : k ∈ M
  · rw [heq i k ⟨hK, hm⟩, mem_inter_iff, and_iff_left hm]
  exact ⟨fun h' ↦ (hm (hs h')).elim, fun h' ↦ (hm h'.2).elim⟩

end TopologyByExample.RankedP
