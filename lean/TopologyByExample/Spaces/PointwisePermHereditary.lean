/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermSwapping
public import TopologyByExample.Spaces.PointwisePermMetrizable

/-!
# Failure of complete normality

For an uncountable index set, take swaps on an infinite sequence of
disjoint pairs and swaps outside the sequence. Each family misses the
closure of the other but the two have no disjoint open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable (d : Data)

theorem not_completely_normal (hi : ¬ Countable d.I) : ¬ CompletelyNormalSpace d.Space := by
  classical
  obtain ⟨e⟩ := d.sequence_points
  let A := range (d.swapping e)
  let B := {g | ∃ x ∉ range e, ∃ y ∉ range e, x ≠ y ∧ g = d.transposition x y}
  have ha : Disjoint (closure A) B := by
    apply disjoint_left.mpr
    rintro _ h ⟨x, hx, y, -, hne, rfl⟩
    have hm : A ⊆ d.window x x := by
      rintro _ ⟨n, rfl⟩
      change d.act (d.swapping e n) x = x
      rw [swapping, act_transposition, swap_apply_of_ne_of_ne]
      · exact fun he ↦ hx ⟨_, he.symm⟩
      · exact fun he ↦ hx ⟨_, he.symm⟩
    exact hne ((closure_minimal hm (d.window_clopen _ _).1 h :
      d.act (d.transposition x y) x = x).symm.trans (d.transposition_apply _ _))
  have hb : Disjoint A (closure B) := by
    apply disjoint_left.mpr
    rintro _ ⟨n, rfl⟩ h
    let t := e (n, false)
    have hm : B ⊆ d.window t t := by
      rintro _ ⟨x, hx, y, hy, -, rfl⟩
      change d.act (d.transposition x y) t = t
      rw [act_transposition, swap_apply_of_ne_of_ne]
      · exact fun he ↦ hx ⟨_, he⟩
      · exact fun he ↦ hy ⟨_, he⟩
    have he : d.act (d.swapping e n) t = t := closure_minimal hm (d.window_clopen _ _).1 h
    exact (show (n, true) ≠ (n, false) by simp) (e.injective ((d.swapped e n).symm.trans he))
  intro hn
  obtain ⟨U, V, ho, hv, hu, hm, hd⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal ha hb)
  choose F hf using fun n ↦ d.refine (ho.mem_nhds (hu (mem_range_self n)))
  let T := range e ∪ ⋃ n, (F n : Set d.I)
  have ht : T.Countable := (countable_range _).union
    (countable_iUnion fun n ↦ (F n).countable_toSet)
  have fresh (S : Set d.I) (hs : S.Countable) : ∃ x, x ∉ S := by
    by_contra! h
    exact hi (countable_univ_iff.mp (hs.mono fun i _ ↦ h i))
  obtain ⟨x, hx⟩ := fresh T ht
  obtain ⟨y, hy⟩ := fresh _ (ht.insert x)
  have hy' : y ∉ T := mt Or.inr hy
  have hb' : d.transposition x y ∈ B :=
    ⟨x, mt Or.inl hx, y, mt Or.inl hy', fun he ↦ hy (Or.inl he.symm), rfl⟩
  obtain ⟨D, hD⟩ := d.refine (hv.mem_nhds (hm hb'))
  obtain ⟨n, hn⟩ := (d.swapping_avoids e D).exists
  have skip {z} (hz : z ∉ T) : z ∉ F n := fun h ↦ hz (Or.inr (mem_iUnion.mpr ⟨n, h⟩))
  have h₁ := hf n (d.swap_mem (skip hx) (skip hy') _)
  have h₂ : d.transposition x y * d.swapping e n ∈ V := hD (d.swap_mem hn.1 hn.2 _)
  have he : d.swapping e n * d.transposition x y = d.transposition x y * d.swapping e n := by
    apply d.act_injective
    rw [act_mul, act_mul, swapping, act_transposition, act_transposition]
    apply commutes
    refine disjoint_left.mpr fun z hz hz' ↦ ?_
    have hm : z ∈ range e := by
      rcases eq_or_eq_of_swap_apply_ne_self hz with h | h
      · exact ⟨_, h.symm⟩
      exact ⟨_, h.symm⟩
    rcases eq_or_eq_of_swap_apply_ne_self hz' with rfl | rfl
    · exact hx (Or.inl hm)
    exact hy' (Or.inl hm)
  exact disjoint_left.mp hd h₁ (he.symm ▸ h₂)

theorem completely_normal_iff : CompletelyNormalSpace d.Space ↔ Countable d.I := by
  refine ⟨fun h ↦ by_contra fun hi ↦ d.not_completely_normal hi h, fun h ↦ ?_⟩
  have := d.metric_iff.mpr h
  infer_instance

end Data

end TopologyByExample.PointwisePerm
