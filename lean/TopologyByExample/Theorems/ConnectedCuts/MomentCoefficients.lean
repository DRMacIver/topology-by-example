/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Zeta

/-!
# Moments and complementary coefficients

At stage n summing the moments on subsets of T cancels the contribution
of every vector meeting T. The remaining vectors are exactly those
appearing in the coefficient indexed by the complement of T in n.
The inverse relation follows by the same binary transform.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem sum_common (s t : Finset ℕ) (c : Scalar) :
    (∑ u ∈ s.powerset, if u ⊆ t then c else 0) =
      if Disjoint t s then c else 0 := by
  have he : s.powerset.filter (· ⊆ t) = (t ∩ s).powerset := by
    ext u
    rw [Finset.mem_filter, Finset.mem_powerset, Finset.mem_powerset, Finset.subset_inter_iff]
    exact and_comm
  rw [← Finset.sum_filter, he, Finset.sum_const, Finset.card_powerset]
  by_cases h : Disjoint t s
  · rw [ite_eq_left h, Finset.disjoint_iff_inter_eq_empty.mp h]
    simp
  · rw [ite_eq_right h]
    exact even_power _ (fun h' ↦ h (Finset.disjoint_iff_inter_eq_empty.mpr
      (Finset.card_eq_zero.mp h')))

/-- The full array of moments at one stage. -/
def stage (n : ℕ) (f : Full) : Array := fun s ↦ atStage n s f

theorem zeta_stage (n : ℕ) (f : Full) (s : Finset ℕ) :
    zeta (stage n f) s = coeff f (Finset.range n \ s) := by
  rw [zeta_apply]
  simp only [stage, stage_cube]
  rw [Finset.sum_comm]
  change _ = zeta (f ∘ vector) (Finset.range n \ s)
  rw [zeta_on_larger (Finset.sdiff_subset (s := Finset.range n) (t := s))]
  refine Finset.sum_congr rfl fun t ht ↦ ?_
  rw [sum_common]
  simp only [Finset.subset_sdiff, Finset.mem_powerset.mp ht, true_and, comp_apply]

theorem stage_zeta (n : ℕ) (f : Full) (s : Finset ℕ) :
    atStage n s f = ∑ u ∈ s.powerset, coeff f (Finset.range n \ u) := by
  change stage n f s = _
  rw [← zeta_twice (stage n f) s, zeta_apply]
  exact Finset.sum_congr rfl fun u _ ↦ zeta_stage _ _ _

theorem vanish_iff {n k : ℕ} {f : Full} :
    Vanish f k n ↔ ∀ s ⊆ Finset.range n, n - s.card ≤ k → coeff f s = 0 := by
  constructor
  · intro h s hs hk
    have he := zeta_stage n f (Finset.range n \ s)
    rw [Finset.sdiff_sdiff_eq_self hs] at he
    rw [← he, zeta_apply]
    apply Finset.sum_eq_zero
    intro t ht
    apply h
    have hc := Finset.card_le_card (Finset.mem_powerset.mp ht)
    rw [Finset.card_sdiff_of_subset hs, Finset.card_range] at hc
    exact hc.trans hk
  · intro h t ht
    by_cases hn : t ⊆ Finset.range n
    · rw [stage_zeta]
      refine Finset.sum_eq_zero fun u hu ↦ h _ Finset.sdiff_subset ?_
      have h' := Finset.mem_powerset.mp hu
      have hc := Finset.card_le_card h'
      rw [Finset.card_sdiff_of_subset (h'.trans hn), Finset.card_range]
      omega
    · exact stage_outside hn f

end Moment

end TopologyByExample.ConnectedCuts.Boolean
