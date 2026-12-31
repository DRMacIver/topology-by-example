/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Correct
import Mathlib.Tactic.Linarith

/-!
# Finishing a connection with a short interpolation

Choose the interpolation interval near the terminal time. A correction
is needed only if that terminal time belongs to the prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

open Sweep

variable {l : ℝ}

variable {γ η : ℝ → Shift} {f g : Pt ≃ₜ Pt}

theorem left_window {P : ℝ → Prop} (hu : u < v) (hβ : 0 < β)
    (he : ∀ᶠ t in 𝓝 v, P t) :
    ∃ l r, u < l ∧ l < r ∧ r < v ∧ v - l < β ∧ ∀ t ∈ Icc l v, P t := by
  obtain ⟨δ, hδ, hh⟩ := Metric.eventually_nhds_iff.mp he
  obtain ⟨l, hl, hl'⟩ := exists_between
    (max_lt hu (max_lt (sub_lt_self v hβ) (sub_lt_self v hδ)))
  obtain ⟨r, hr, hr'⟩ := exists_between hl'
  obtain ⟨hu', hh', hδ'⟩ := (show u < l ∧ v - β < l ∧ v - δ < l by
    simpa only [max_lt_iff] using hl)
  refine ⟨l, r, hu', hr, hr', by linarith, fun t ht ↦ hh ?_⟩
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [ht.1, ht.2]

theorem end_choice (hb : IsClosed B) (hk : IsClosed K)
    (hp : Good K B β v p) (hq : Good K B β v q) :
    ∀ᶠ t in 𝓝 v, (axis v ∈ K → atShift t p ∉ B ∧ atShift t q ∉ B) ∧
      (axis v ∉ K → axis t ∉ K) := by
  by_cases hv : axis v ∈ K
  · filter_upwards [(axial_continuous p).continuousAt (hb.isOpen_compl.mem_nhds (hp.avoids hv)),
      (axial_continuous q).continuousAt (hb.isOpen_compl.mem_nhds (hq.avoids hv))]
        with t ht ht'
    exact ⟨fun _ ↦ ⟨ht, ht'⟩, fun hn ↦ (hn hv).elim⟩
  filter_upwards [axis_continuous.continuousAt (hk.isOpen_compl.mem_nhds hv)] with t ht
  exact ⟨fun h ↦ (hv h).elim, fun _ ↦ ht⟩

theorem connect (hk : IsCompact K) (hd : Sparse D) (ho : IsOpen O)
    (hs : Buffer K O β) (hβ : 0 < β) (hu : u < v)
    (hp : ∀ t ∈ Icc u v, Good K (J '' D) β t p) (hq : Good K (J '' D) β v q)
    (hn : p ≠ q) :
    ∃ l r, u < l ∧ l < r ∧ r < v ∧ ∃ g : Pt ≃ₜ Pt, Adjustment (slab O u v) g ∧
      (∀ x, dist (g x) x < 10 * β) ∧
      ∀ t ∈ Icc u v, axis t ∈ K → g (atShift t (join l r p q t)) ∉ J '' D := by
  have hp' := hp v ⟨hu.le, le_rfl⟩
  obtain ⟨l, r, hl, hr, hr', ht, hh⟩ := left_window hu hβ
    (end_choice (hd.compact.image J.continuous).isClosed hk.isClosed hp' hq)
  refine ⟨l, r, hl, hr, hr', ?_⟩
  by_cases hv : axis v ∈ K
  · obtain ⟨g, hg, hx, he, ha⟩ := correct hd ho hs hβ hv hp'.bounded hq.bounded hn
      hl hr hr' ht (((hh _ ⟨le_rfl, (hr.trans hr').le⟩).1 hv).1)
      (((hh _ ⟨hr.le, hr'.le⟩).1 hv).2)
    refine ⟨g, hg, hx, fun t hu hk ↦ ?_⟩
    rcases le_total t l with h | h
    · rw [he t (.inl h), join_left hr h]
      exact (hp _ hu).avoids hk
    rcases le_total t r with h' | h'
    · exact ha _ ⟨h, h'⟩
    rw [he t (.inr h'), join_right hr h']
    exact ((hh _ ⟨h, hu.2⟩).1 hv).2
  refine ⟨Homeomorph.refl _, .refl _, fun x ↦ (dist_self x).trans_lt (by positivity),
    fun t hu hk ↦ ?_⟩
  rcases le_total t l with h | h
  · rw [join_left hr h]
    exact (hp _ hu).avoids hk
  exact ((hh _ ⟨h, hu.2⟩).2 hv hk).elim

theorem Link.step (hk : IsCompact K) (hd : Sparse D) (ho : IsOpen O)
    (hs : Buffer K O β) (hβ : 0 < β) (hu : u < v)
    (hp : ∀ t ∈ Icc u v, Good K (J '' D) β t p) (hq : Good K (J '' D) β v q) :
    Link K (J '' D) O β u v p q := by
  by_cases hn : p = q
  · rw [← hn]
    exact .constant hβ hu.le hp
  obtain ⟨l, r, hl, hr, hr', g, hg, hx, he⟩ := connect hk hd ho hs hβ hu hp hq hn
  exact ⟨join l r p q, g, hu.le, join_continuous .., join_rules ..,
    (hp u ⟨le_rfl, hu.le⟩).bounded.joined hq.bounded _ _,
    fun t ht ↦ join_left hr (ht.trans hl.le) _ _, fun t ht ↦ join_right hr (hr'.le.trans ht) _ _,
    hg, hx, he⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
