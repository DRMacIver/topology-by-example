/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Partitioning an open subset of the line at prescribed cuts

Successive finite sets of cuts yield nested interval partitions. Retain an interval as soon as
it lies in the open set. The only points that can be missed are cuts.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set Topology Function
noncomputable section

private def cuts (e : ℕ → ℝ) (n : ℕ) : Finset ℝ :=
  (Finset.Iic n).image e

private theorem cuts_mono (e : ℕ → ℝ) : Monotone (cuts e) :=
  fun _ _ h ↦ Finset.image_subset_image (Finset.Iic_subset_Iic.mpr h)

private theorem mem_cuts (e : ℕ → ℝ) {i n : ℕ} (h : i ≤ n) : e i ∈ cuts e n :=
  Finset.mem_image_of_mem _ (Finset.mem_Iic.mpr h)

private structure Gap (s : Finset ℝ) (U : Set ℝ) (a b : ℝ) : Prop where
  left_mem : a ∈ s
  right_mem : b ∈ s
  lt : a < b
  avoids : ∀ t ∈ s, t ∉ Ioo a b
  inside : Ioo a b ⊆ U

private theorem Gap.nested {s t : Finset ℝ} {U : Set ℝ} {a b c d z : ℝ}
    (h : Gap s U a b) (k : Gap t U c d) (hst : s ⊆ t)
    (hz : z ∈ Ioo a b) (hz' : z ∈ Ioo c d) : a ≤ c ∧ d ≤ b := by
  constructor
  · by_contra! hh
    exact k.avoids a (hst h.left_mem) ⟨hh, hz.1.trans hz'.2⟩
  · by_contra! hh
    exact k.avoids b (hst h.right_mem) ⟨hz'.1.trans hz.2, hh⟩

private theorem exists_gap {s : Finset ℝ} {U : Set ℝ} {u v x : ℝ} (hu : u ∈ s)
    (hv : v ∈ s) (hx : x ∉ s) (huv : x ∈ Ioo u v) (hU : Ioo u v ⊆ U) :
    ∃ a b, Gap s U a b ∧ x ∈ Ioo a b := by
  classical
  let L := s.filter (· < x)
  let R := s.filter (x < ·)
  have hl : L.Nonempty := ⟨u, Finset.mem_filter.mpr ⟨hu, huv.1⟩⟩
  have hr : R.Nonempty := ⟨v, Finset.mem_filter.mpr ⟨hv, huv.2⟩⟩
  have ha := Finset.mem_filter.mp (L.max'_mem hl)
  have hb := Finset.mem_filter.mp (R.min'_mem hr)
  refine ⟨L.max' hl, R.min' hr, ⟨ha.1, hb.1, ha.2.trans hb.2, ?_, ?_⟩, ha.2, hb.2⟩
  · intro z hz hz'
    rcases lt_trichotomy z x with h | rfl | h
    · exact hz'.1.not_ge (L.le_max' z (Finset.mem_filter.mpr ⟨hz, h⟩))
    · exact hx hz
    · exact hz'.2.not_ge (R.min'_le z (Finset.mem_filter.mpr ⟨hz, h⟩))
  · exact (Ioo_subset_Ioo (L.le_max' u (Finset.mem_filter.mpr ⟨hu, huv.1⟩))
      (R.min'_le v (Finset.mem_filter.mpr ⟨hv, huv.2⟩))).trans hU

private def Selected (e : ℕ → ℝ) (U : Set ℝ) (n : ℕ) (a b : ℝ) : Prop :=
  Gap (cuts e n) U a b ∧ ∀ m < n, ∀ c d, Gap (cuts e m) U c d →
    Disjoint (Ioo a b) (Ioo c d)

private theorem exists_selected {e : ℕ → ℝ} (he : DenseRange e) {U : Set ℝ} (ho : IsOpen U)
    {x : ℝ} (hx : x ∈ U) (hx' : x ∉ range e) :
    ∃ n a b, Selected e U n a b ∧ x ∈ Ioo a b := by
  classical
  have hex : ∃ n, ∃ a b, Gap (cuts e n) U a b ∧ x ∈ Ioo a b := by
    obtain ⟨p, q, ⟨hpx, hxq⟩, hpq⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := he.exists_between hpx
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := he.exists_between hxq
    refine ⟨max i j, exists_gap (mem_cuts e (le_max_left i j))
      (mem_cuts e (le_max_right i j)) ?_ ⟨hi.2, hj.1⟩ ((Ioo_subset_Ioo hi.1.le hj.2.le).trans hpq)⟩
    rintro h
    obtain ⟨k, _, hk⟩ := Finset.mem_image.mp h
    exact hx' ⟨k, hk⟩
  obtain ⟨a, b, hab, hx''⟩ := Nat.find_spec hex
  refine ⟨Nat.find hex, a, b, ⟨hab, ?_⟩, hx''⟩
  intro m hm c d hcd
  apply disjoint_left.mpr
  intro z hz hz'
  have h := hcd.nested hab (cuts_mono e hm.le) hz' hz
  exact Nat.find_min hex hm ⟨c, d, hcd, Ioo_subset_Ioo h.1 h.2 hx''⟩

private theorem selected_disjoint {e : ℕ → ℝ} {U : Set ℝ} {n m : ℕ} {a b c d : ℝ}
    (h : Selected e U n a b) (k : Selected e U m c d) (hne : (a, b) ≠ (c, d)) :
    Disjoint (Ioo a b) (Ioo c d) := by
  rcases lt_trichotomy n m with hnm | rfl | hmn
  · exact (k.2 _ hnm _ _ h.1).symm
  · apply disjoint_left.mpr
    intro z hz hz'
    have h₁ := h.1.nested k.1 (by rfl) hz hz'
    have h₂ := k.1.nested h.1 (by rfl) hz' hz
    exact hne (Prod.ext (le_antisymm h₁.1 h₂.1) (le_antisymm h₂.2 h₁.2))
  · exact h.2 _ hmn _ _ k.1

/-- An open real set partitions into bounded intervals off a countable dense set of allowed cuts.
Both endpoints belong to the prescribed dense set. -/
theorem exists_interval_partition {S U : Set ℝ} (hS : Dense S) (hU : IsOpen U) :
    ∃ (E : Set ℝ) (J : Set (ℝ × ℝ)), E.Countable ∧ E ⊆ S ∧ J.Countable ∧
      (∀ p ∈ J, p.1 ∈ E ∧ p.2 ∈ E ∧ p.1 < p.2 ∧ Ioo p.1 p.2 ⊆ U) ∧
      (∀ p ∈ J, ∀ q ∈ J, p ≠ q → Disjoint (Ioo p.1 p.2) (Ioo q.1 q.2)) ∧
      U \ E ⊆ ⋃ p ∈ J, Ioo p.1 p.2 := by
  classical
  obtain ⟨E, hES, hEc, hEd⟩ := hS.exists_countable_dense_subset
  obtain ⟨e, rfl⟩ := hEc.exists_eq_range hEd.nonempty
  let J : Set (ℝ × ℝ) := {p | ∃ n, Selected e U n p.1 p.2}
  have hends : ∀ p ∈ J, p.1 ∈ range e ∧ p.2 ∈ range e ∧ p.1 < p.2 ∧ Ioo p.1 p.2 ⊆ U := by
    rintro p ⟨n, h⟩
    have hs {a} (ha : a ∈ cuts e n) : a ∈ range e := by
      obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp ha
      exact mem_range_self k
    exact ⟨hs h.1.left_mem, hs h.1.right_mem, h.1.lt, h.1.inside⟩
  refine ⟨range e, J, hEc, hES, (hEc.prod hEc).mono (fun p hp ↦ ?_), hends, ?_, ?_⟩
  · exact ⟨(hends p hp).1, (hends p hp).2.1⟩
  · rintro p ⟨_, hp⟩ q ⟨_, hq⟩ hpq
    exact selected_disjoint hp hq hpq
  · rintro x ⟨hx, hx'⟩
    obtain ⟨n, a, b, h, hab⟩ := exists_selected hEd hU hx hx'
    exact mem_iUnion₂.mpr ⟨(a, b), ⟨n, h⟩, hab⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

