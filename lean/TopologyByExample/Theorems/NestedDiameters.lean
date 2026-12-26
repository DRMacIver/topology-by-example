/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Order.Basic

/-!
# Shrinking compact sets and continuous selections

For a decreasing sequence of compact sets, uniqueness of a possible limit
alone implies shrinking. If each finite stage depends locally constantly on
a parameter, the common point varies continuously. Different parameters may
require different depths to reach a given diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {C : ℕ → Set X}

/-- For a decreasing sequence of compact sets, having at most one common
point is equivalent to the diameters tending to zero. Empty sets are allowed. -/
theorem tendsto_diam_iff_subsingleton_iInter (ha : Antitone C)
    (hc : ∀ n, IsCompact (C n)) :
    Tendsto (fun n ↦ diam (C n)) atTop (𝓝 0) ↔ (⋂ n, C n).Subsingleton := by
  constructor
  · intro h x hx y hy
    by_contra hne
    obtain ⟨n, hn⟩ := (h.eventually (gt_mem_nhds (dist_pos.mpr hne))).exists
    exact hn.not_ge (dist_le_diam_of_mem (hc n).isBounded (mem_iInter.mp hx n)
      (mem_iInter.mp hy n))
  intro h
  apply tendsto_order.mpr
  refine ⟨fun _ hb ↦ Eventually.of_forall (fun _ ↦ hb.trans_le diam_nonneg), ?_⟩
  intro ε hε
  let D (n : ℕ) := C n ×ˢ C n ∩ {p : X × X | ε / 2 ≤ dist p.1 p.2}
  have hk (n : ℕ) : IsCompact (D n) :=
    ((hc n).prod (hc n)).inter_right
      (isClosed_le continuous_const (continuous_fst.dist continuous_snd))
  have hd (n : ℕ) : D (n + 1) ⊆ D n :=
    fun _ hp ↦ ⟨⟨ha (Nat.le_succ n) hp.1.1, ha (Nat.le_succ n) hp.1.2⟩, hp.2⟩
  have hemp : ∃ n, ¬(D n).Nonempty := by
    by_contra! hn
    obtain ⟨⟨x, y⟩, hxy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      D hd hn (hk 0) (fun n ↦ (hk n).isClosed)
    have heq : x = y :=
      h (mem_iInter.mpr fun n ↦ (mem_iInter.mp hxy n).1.1)
        (mem_iInter.mpr fun n ↦ (mem_iInter.mp hxy n).1.2)
    have hle : ε / 2 ≤ dist x y := (mem_iInter.mp hxy 0).2
    rw [heq, dist_self] at hle
    exact (half_pos hε).not_ge hle
  obtain ⟨n, hn⟩ := hemp
  filter_upwards [eventually_ge_atTop n] with m hm
  refine lt_of_le_of_lt (diam_le_of_forall_dist_le (half_pos hε).le ?_) (half_lt_self hε)
  intro x hx y hy
  exact le_of_not_gt fun hlt ↦ hn ⟨(x, y), ⟨ha hm hx, ha hm hy⟩, hlt.le⟩

/-- A selection from decreasing compact sets with unique intersection
is continuous if each finite stage is locally constant. -/
theorem continuous_of_nested_selection {Y : Type*} [TopologicalSpace Y]
    {S : Y → ℕ → Set X} {f : Y → X} (ha : ∀ y, Antitone (S y))
    (hc : ∀ y n, IsCompact (S y n)) (hu : ∀ y, (⋂ n, S y n).Subsingleton)
    (hl : ∀ y n, ∀ᶠ z in 𝓝 y, S z n = S y n) (hf : ∀ y n, f y ∈ S y n) :
    Continuous f := by
  rw [continuous_iff_continuousAt]
  intro y
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  have ht := (tendsto_diam_iff_subsingleton_iInter (ha y) (hc y)).mpr (hu y)
  obtain ⟨n, hn⟩ := (ht.eventually (gt_mem_nhds hε)).exists
  filter_upwards [hl y n] with z he
  exact lt_of_le_of_lt (dist_le_diam_of_mem (hc y n).isBounded (he ▸ hf z n) (hf y n)) hn

/-- Continuous coding by nested compact sets, with no prescribed rate of shrinking. -/
theorem exists_continuous_nested_selection {Y : Type*} [TopologicalSpace Y]
    {S : Y → ℕ → Set X} (ha : ∀ y, Antitone (S y)) (hc : ∀ y n, IsCompact (S y n))
    (hne : ∀ y n, (S y n).Nonempty) (hu : ∀ y, (⋂ n, S y n).Subsingleton)
    (hl : ∀ y n, ∀ᶠ z in 𝓝 y, S z n = S y n) :
    ∃ f : Y → X, Continuous f ∧ ∀ y n, f y ∈ S y n := by
  have he (y : Y) : (⋂ n, S y n).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (S y)
      (fun n ↦ ha y (Nat.le_succ n)) (hne y) (hc y 0) (fun n ↦ (hc y n).isClosed)
  choose f hf using he
  have hm (y n) := mem_iInter.mp (hf y) n
  exact ⟨f, continuous_of_nested_selection ha hc hu hl hm, hm⟩

end TopologyByExample
