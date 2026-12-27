/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointPytkeev
public import TopologyByExample.Spaces.IdealPointSums
public import TopologyByExample.Spaces.IdealPointFan

/-!
# Selections of small harmonic weight

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

open FilterTree

private theorem harmonic_tail (x : ℕ → ℕ) (h : ∀ n, 2 ^ n ≤ x n) :
    harmonic.Small (range x) := by
  have hs : Summable (weight ∘ x) := by
    refine Summable.of_nonneg_of_le (fun _ ↦ weight_nonneg _) (fun n ↦ ?_)
      summable_geometric_two
    rw [Function.comp_apply, weight, one_div_pow]
    refine one_div_le_one_div_of_le (by positivity) ?_
    have he : ((2 ^ n : ℕ) : ℝ) ≤ x n := Nat.cast_le.mpr (h n)
    push_cast at he
    linarith
  choose f hf using fun y : range x ↦ y.property
  have hi : Function.Injective f := fun y z hy ↦ Subtype.ext
    ((hf y).symm.trans ((congrArg x hy).trans (hf z)))
  apply (harmonic_small _).mpr
  apply summable_subtype_iff_indicator.mp
  exact (hs.comp_injective hi).congr fun y ↦ congrArg weight (hf y)

theorem harmonic_not_strong : ¬FanTightness .one harmonic.Domain := by
  intro hf
  have hp (n : ℕ) : ¬ harmonic.Small (Ici (2 ^ n)) := by
    intro h
    have hi := small_finset (Finset.range (2 ^ n))
    apply not_small_univ
    apply (hi.union ((harmonic_small _).mp h)).mono
    intro d _
    rcases lt_or_ge d (2 ^ n) with hd | hd
    · exact Or.inl (Finset.mem_range.mpr hd)
    exact Or.inr hd
  obtain ⟨x, hx, he⟩ := harmonic.single_choices hf _ hp
  exact he (harmonic_tail x hx)

theorem harmonic_not_pytkeev : ¬PytkeevSpace harmonic.Domain := by
  intro hp
  obtain ⟨B, hb, hc⟩ := harmonic.pytkeev_iff.mp hp _ harmonic_proper
  choose x hx hx' using fun n ↦ (hb n).2.exists_notMem_finite (finite_Iio (2 ^ n))
  obtain ⟨n, hn⟩ := hc _ (harmonic_tail x fun i ↦ le_of_not_gt (hx' i))
  exact hn (hx n) (mem_range_self n)

end TopologyByExample.IdealPoint
