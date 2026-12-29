/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.MetricSpace.Basic

/-!
# A compact patch for projected contacts

Collect only the source points that can participate in a contact
after a sufficiently small change of the target. A closed protected
set free of projected contacts is disjoint from the resulting patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {Y X : Type} [TopologicalSpace Y] [MetricSpace X]

/-- Capture all sufficiently close pairs having equal projection
with the first point in a compact part of the unprotected region. -/
theorem projected_patch {A B N : Set Y} (ha : IsCompact A) (hb : IsCompact B)
    (hn : IsClosed N) {u v : Y → X} (hu : Continuous u) (hv : Continuous v)
    {p : Y → ℝ} (hp : Continuous p)
    (h : ∀ x ∈ A, x ∈ N → ∀ y ∈ B, p x = p y → u x ≠ v y) :
    ∃ (K : Set Y) (δ : ℝ), IsCompact K ∧ K ⊆ A ∧ Disjoint K N ∧ 0 < δ ∧
      ∀ x ∈ A, ∀ y ∈ B, p x = p y → dist (u x) (v y) < δ → x ∈ K := by
  let R := (A ×ˢ B) ∩ {q : Y × Y | p q.1 = p q.2}
  let C := R ∩ Prod.fst ⁻¹' N
  let d (q : Y × Y) := dist (u q.1) (v q.2)
  have hd : Continuous d := (hu.comp continuous_fst).dist (hv.comp continuous_snd)
  have hr : IsCompact R := (ha.prod hb).inter_right
    (isClosed_eq (hp.comp continuous_fst) (hp.comp continuous_snd))
  have hc : IsCompact C := hr.inter_right (hn.preimage continuous_fst)
  have hgap : ∃ δ : ℝ, 0 < δ ∧ ∀ q ∈ C, δ < d q := by
    rcases C.eq_empty_or_nonempty with he | he
    · exact ⟨1, one_pos, by simp [he]⟩
    obtain ⟨q, hq, hm⟩ := hc.exists_isMinOn he hd.continuousOn
    have hpos : 0 < d q := dist_pos.mpr
      (h q.1 hq.1.1.1 hq.2 q.2 hq.1.1.2 hq.1.2)
    exact ⟨_, half_pos hpos, fun z hz ↦ (half_lt_self hpos).trans_le (hm hz)⟩
  obtain ⟨δ, hδ, hδ'⟩ := hgap
  have hk := (hr.inter_right (isClosed_le hd (continuous_const (y := δ)))).image
    (continuous_fst (X := Y) (Y := Y))
  refine ⟨_, δ, hk, ?_, Set.disjoint_left.mpr ?_, hδ, fun x hx y hy he hl ↦ ?_⟩
  · rintro _ ⟨q, hq, rfl⟩
    exact hq.1.1.1
  · rintro _ ⟨q, hq, rfl⟩ hx
    exact (hδ' q ⟨hq.1, hx⟩).not_ge hq.2
  exact ⟨(x, y), ⟨⟨⟨hx, hy⟩, he⟩, hl.le⟩, rfl⟩

end TopologyByExample.FixedPointIndex
