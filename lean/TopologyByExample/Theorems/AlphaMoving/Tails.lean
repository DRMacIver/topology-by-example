/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Basic
public import TopologyByExample.Theorems.AlphaChoice.Cutoffs

/-!
# Constant and moving limits for tails

Here both kinds of rows have to be treated, even when both are
infinite. Uniformly controllable sets of rows form an ideal without
any hypotheses on the limits of the individual rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X} {I J : Set ℕ}

/-- Take the larger cutoff wherever the two sets of rows overlap. -/
theorem UniformTails.union (h : UniformTails x s I) (h' : UniformTails x s J) :
    UniformTails x s (I ∪ J) := by
  obtain ⟨d, hd⟩ := h
  obtain ⟨e, he⟩ := h'
  refine ⟨fun i ↦ max (d i) (e i), fun U hu ↦ ?_⟩
  filter_upwards [hd U hu, he U hu] with i hi hi' hm j hj
  exact hm.elim (fun h ↦ hi h j (le_trans (le_max_left _ _) hj))
    fun h ↦ hi' h j (le_trans (le_max_right _ _) hj)

/-- It suffices to work on strictly increasing reindexings. -/
theorem UniformTails.of_subsequence (h : ∀ r : ℕ → ℕ, StrictMono r → (∀ i, r i ∈ I) →
    UniformTails x (s ∘ r) univ) : UniformTails x s I := by
  rcases I.finite_or_infinite with hi | hi
  · obtain ⟨N, hn⟩ := hi.bddAbove
    exact ⟨fun _ ↦ 0, fun _ _ ↦ (eventually_gt_atTop N).mono fun _ hi hm ↦
      (hi.not_ge (hn hm)).elim⟩
  let r := Nat.nth (· ∈ I)
  have hr : StrictMono r := Nat.nth_strictMono hi
  have he : range r = I := Nat.range_nth_of_infinite hi
  obtain ⟨d, hd⟩ := h r hr (fun i ↦ he ▸ mem_range_self i)
  refine ⟨d ∘ invFun r, fun U hu ↦ ?_⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hd U hu)
  filter_upwards [eventually_ge_atTop (r N)] with i hi hm
  obtain ⟨j, rfl⟩ := (he.symm ▸ hm : i ∈ range r)
  rw [comp_apply, leftInverse_invFun hr.injective j]
  exact hn j (hr.le_iff_le.mp hi) trivial

/-- The unrestricted tail condition splits into exactly two parts. -/
theorem movingTails_iff :
    (∀ (z : ℕ → X) (s : ℕ → ℕ → X), Tendsto z atTop (𝓝 x) →
      (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → UniformTails x s univ) ↔
    Selects .one x ∧ MovingTails x := by
  refine ⟨fun h ↦ ⟨one_iff_uniform.mpr fun s hs ↦ ?_, fun _ _ _ ↦ h _ _⟩,
    fun ⟨h, hm⟩ z s hz hs ↦ ?_⟩
  · obtain ⟨d, hd⟩ := h _ s tendsto_const_nhds hs
    exact ⟨d, fun U hu ↦ (hd U hu).mono fun _ hi ↦ hi trivial⟩
  rw [← union_compl_self {i | z i = x}]
  apply UniformTails.union
  · refine .of_subsequence fun r _ he ↦ ?_
    obtain ⟨d, hd⟩ := h.uniform (s := s ∘ r) fun i ↦ (show z (r i) = x from he i) ▸ hs (r i)
    exact ⟨d, fun U hu ↦ (hd U hu).mono fun _ hi _ ↦ hi⟩
  exact .of_subsequence fun r hr he ↦ hm (z := z ∘ r) he (hz.comp hr.tendsto_atTop) fun _ ↦ hs _

end TopologyByExample.Alpha
