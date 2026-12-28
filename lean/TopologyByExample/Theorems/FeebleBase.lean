/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness

/-!
# Countable pracompactness from a countable base

Shrink each member of a countable base so it is contained in or disjoint
from each earlier member. The resulting open sets allow us to transfer
clustering from sequences of sets to sequences of selected points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FeeblyCompactSpace

variable {X : Type*} [TopologicalSpace X]

private theorem decide_open (B : ℕ → Set X) (ho : ∀ n, IsOpen (B n)) (n : ℕ)
    {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ W ⊆ U, IsOpen W ∧ W.Nonempty ∧ ∀ k < n, (B k ∩ W).Nonempty → W ⊆ B k := by
  induction n generalizing U with
  | zero => exact ⟨U, Subset.rfl, hu, hn, by simp⟩
  | succ n ih =>
    by_cases he : (B n ∩ U).Nonempty
    · obtain ⟨W, hs, hw, hm, h⟩ := ih ((ho n).inter hu) he
      refine ⟨W, hs.trans inter_subset_right, hw, hm, fun k hk hx ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
      · exact h k hk hx
      exact hs.trans inter_subset_left
    obtain ⟨W, hs, hw, hm, h⟩ := ih hu hn
    refine ⟨W, hs, hw, hm, fun k hk hx ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hk | rfl
    · exact h k hk hx
    exact (he (hx.mono (inter_subset_inter_right _ hs))).elim

/-- Every feebly compact second-countable space is countably pracompact. -/
theorem pracompact_of_secondCountable [SecondCountableTopology X] (h : FeeblyCompactSpace X) :
    CountablyPracompactSpace X := by
  cases isEmpty_or_nonempty X with
  | inl _ => exact ⟨univ, dense_univ, fun u _ ↦ isEmptyElim (u 0)⟩
  | inr hX =>
    let C := {U ∈ countableBasis X | U.Nonempty}
    have hc : C.Countable := (countable_countableBasis X).mono (fun _ h ↦ h.1)
    have hb := isBasis_countableBasis X
    obtain ⟨p⟩ := hX
    obtain ⟨V, hv, hp, _⟩ := hb.exists_subset_of_mem_open (mem_univ p) isOpen_univ
    obtain ⟨B, he⟩ := hc.exists_eq_range ⟨V, hv, p, hp⟩
    have hm (n) : B n ∈ C := he.symm ▸ mem_range_self n
    have ho (n) : IsOpen (B n) := hb.isOpen (hm n).1
    choose W hs hw hn hd using fun n ↦ decide_open B ho n (ho n) (hm n).2
    choose x hx using hn
    refine ⟨range x, dense_iff_inter_open.mpr ?_, ?_⟩
    · rintro U hu ⟨y, hy⟩
      obtain ⟨A, ha, hya, hsub⟩ := hb.exists_subset_of_mem_open hy hu
      obtain ⟨n, rfl⟩ := (he ▸ (show A ∈ C from ⟨ha, y, hya⟩) : A ∈ range B)
      exact ⟨_, hsub (hs n (hx n)), mem_range_self n⟩
    intro u hu
    choose f hf using hu
    by_cases hr : ∃ i, ∃ᶠ k in atTop, f k = i
    · obtain ⟨i, hi⟩ := hr
      refine ⟨x i, mapClusterPt_iff_frequently.mpr fun S hS ↦ hi.mono fun k hk ↦ ?_⟩
      rw [← hf, hk]
      exact mem_of_mem_nhds hS
    obtain ⟨y, hy⟩ := h (W ∘ f) (fun _ ↦ hw _) (fun n ↦ ⟨x (f n), hx (f n)⟩)
    refine ⟨y, mapClusterPt_iff_frequently.mpr fun S hS ↦ ?_⟩
    obtain ⟨U, hsU, hu, hU⟩ := mem_nhds_iff.mp hS
    obtain ⟨A, ha, hya, hsub⟩ := hb.exists_subset_of_mem_open hU hu
    obtain ⟨n, rfl⟩ := (he ▸ (show A ∈ C from ⟨ha, y, hya⟩) : A ∈ range B)
    have ht : ∀ᶠ k in atTop, n < f k := by
      have hev : ∀ᶠ k in atTop, ∀ i ∈ Iic n, f k ≠ i :=
        (finite_Iic n).eventually_all.mpr fun i _ ↦ not_frequently.mp (fun h ↦ hr ⟨i, h⟩)
      exact hev.mono fun k hk ↦ lt_of_not_ge fun he ↦ hk _ he rfl
    refine ((hy _ ((ho n).mem_nhds hya)).and_eventually ht).mono fun k hk ↦ ?_
    rw [← hf]
    exact hsU (hsub (hd _ n hk.2 hk.1 (hx _)))

end TopologyByExample.FeeblyCompactSpace
