/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Strip
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Stopping a graph just beyond the crossing

A bump in the base parameter makes the first motion take place in
a prescribed neighbourhood of a single guide segment. The second
strip then misses the crossing point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {a b h t : ℝ}
  {l r : ℝ → ℝ} {U : Set X}

/-- The vertical guide from the starting graph to the contact point. -/
def guide (e : V → X) (l : ℝ → ℝ) (t h : ℝ) : Set X :=
  (fun z ↦ e (t, 0, z)) '' Icc (l t) h

private theorem beyond (he : Continuous e) (hu : IsOpen U)
    (hs : guide e l t h ⊆ U) (hl : l t ≤ h) (hr : h < r t) :
    ∃ u ∈ Ioo h (r t), guide e l t u ⊆ U := by
  have hc : Continuous fun z ↦ e (t, 0, z) := by fun_prop
  have hm := (hu.preimage hc).mem_nhds (x := h) (hs ⟨h, ⟨hl, le_rfl⟩, rfl⟩)
  obtain ⟨v, hv, hv'⟩ := exists_Ico_subset_of_mem_nhds hm ⟨_, hr⟩
  obtain ⟨u, hu', hu''⟩ := exists_between (lt_min hv hr)
  refine ⟨u, ⟨hu', hu''.trans_le (min_le_right ..)⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  rcases le_total z h with hz' | hz'
  · exact hs ⟨z, ⟨hz.1, hz'⟩, rfl⟩
  exact hv' ⟨hz', hz.2.trans_lt (hu''.trans_le (min_le_left ..))⟩

private theorem stop (hl : Continuous l) (hr : Continuous r) (hle : ∀ s, l s ≤ r s)
    (he : Continuous e) (hu : IsOpen U) (ht : guide e l t h ⊆ U)
    (h₁ : l t < h) (h₂ : h < r t) :
    ∃ m : ℝ → ℝ, Continuous m ∧ (∀ s, m s ∈ Icc (l s) (r s)) ∧ h < m t ∧
      ∀ s, l s < m s → guide e l s (m s) ⊆ U := by
  obtain ⟨u, ⟨hu', hu''⟩, hsub⟩ := beyond he hu ht h₁.le h₂
  let p (s) := max (l s) (min (r s) u)
  have hp : Continuous p := by unfold p; fun_prop
  have hlo (s) : l s ≤ p s := le_max_left _ _
  have hhi (s) : p s ≤ r s := max_le (hle _) (min_le_left _ _)
  have heq : p t = u := by
    unfold p
    rw [min_eq_right hu''.le, max_eq_right (h₁.trans hu').le]
  let W := {s : ℝ | guide e l s (p s) ⊆ U}
  have hw : IsOpen W := by
    have hco : Continuous fun s : ℝ ↦ (s, (0 : ℝ), (0 : ℝ)) := by fun_prop
    have ho := (intervals_open hl hp hlo (hu.preimage he)).preimage hco
    simpa [W, guide, image_subset_iff, subset_def] using ho
  have ht' : t ∈ W := by
    change guide e l t (p t) ⊆ U
    rwa [heq]
  obtain ⟨θ, h₀, hθ, hb⟩ := exists_continuous_zero_one_of_isClosed hw.isClosed_compl
    (isClosed_singleton (x := t)) (disjoint_left.mpr fun _ hn hx ↦ hn (hx.symm ▸ ht'))
  let m (s) := l s + θ s * (p s - l s)
  have hm (s) : m s ∈ Icc (l s) (p s) := by
    refine ⟨le_add_of_nonneg_right (mul_nonneg (hb s).1 (sub_nonneg.mpr (hlo _))), ?_⟩
    exact (add_le_add_right (mul_le_of_le_one_left (sub_nonneg.mpr (hlo s))
      (hb s).2) _).trans_eq (add_sub_cancel _ _)
  refine ⟨m, by unfold m; fun_prop, fun s ↦ ⟨(hm s).1, (hm s).2.trans (hhi _)⟩, ?_, ?_⟩
  · unfold m
    rw [show θ t = 1 from hθ rfl, one_mul, add_sub_cancel, heq]
    exact hu'
  intro s hs
  have hs' : s ∈ W := by
    by_contra hn
    exact hs.ne (by simp [m, show θ s = 0 from h₀ hn])
  rintro _ ⟨z, hz, rfl⟩
  exact hs' ⟨z, ⟨hz.1, hz.2.trans (hm s).2⟩, rfl⟩

/-- Split a graph motion into one confined to the guide neighbourhood
and one starting above the contact. -/
theorem Heights.middle (H : Heights a b l r) (he : Continuous e) (hu : IsOpen U)
    (ht : t ∈ Icc a b) (hs : guide e l t h ⊆ U) (hh : h ∈ Ioo (l t) (r t)) :
    ∃ m : ℝ → ℝ, Heights a b l m ∧ Heights a b m r ∧ h < m t ∧
      ∀ s ∈ Icc a b, l s < m s → guide e l s (m s) ⊆ U := by
  obtain ⟨L, R, hL, hR, hle, hl, hr, -⟩ := H.extend
  have hguide : guide e L t h ⊆ U := by simpa [guide, hl ht] using hs
  obtain ⟨m, hm, hb, hmt, hsub⟩ := stop hL hR hle he hu hguide
    (by rw [hl ht]; exact hh.1) (by rw [hr ht]; exact hh.2)
  have heq (s) (hs : s ∈ Icc a b) : m s ∈ Icc (l s) (r s) := by
    rw [← hl hs, ← hr hs]
    exact hb _
  have hend (s) (hs : s ∈ Icc a b) (hx : l s = r s) : l s = m s ∧ m s = r s :=
    ⟨le_antisymm (heq _ hs).1 ((heq _ hs).2.trans_eq hx.symm),
      le_antisymm (heq _ hs).2 (hx.symm.trans_le (heq _ hs).1)⟩
  have ha := hend a ⟨le_rfl, H.le⟩ H.left
  have hb' := hend b ⟨H.le, le_rfl⟩ H.right
  refine ⟨m, ⟨H.le, H.lower, hm.continuousOn, fun _ h ↦ (heq _ h).1, ha.1, hb'.1⟩,
    ⟨H.le, hm.continuousOn, H.upper, fun _ h ↦ (heq _ h).2, ha.2, hb'.2⟩, hmt, ?_⟩
  intro s hs hlt
  simpa [guide, hl hs] using hsub s ((hl hs).trans_lt hlt)

end TopologyByExample.FixedPointIndex.Crossing
