/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Placement
public import TopologyByExample.Theorems.LuzinResolution.Condensation

/-!
# The condensation locus over a prescribed open set

When every part of an open set meets uncountably many sites and
all sites lie inside, the condensation locus is the full inverse
image of the closure on the axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Placed

variable {E U : Set ℝ}

/-- Placed sites satisfy the required axis bound. -/
theorem bounded (h : Placed E U) : ∀ x ∈ E, |x| ≤ 1 :=
  fun _ hx ↦ abs_le.mpr (h.bound (subset_closure (h.sub hx)))

/-- Deleting countably many sites still leaves a dense set in U. -/
theorem dense_after (h : Placed E U) {C : Set E} (hc : C.Countable) :
    closure U ⊆ closure (Subtype.val '' Cᶜ) := by
  refine closure_minimal (fun x hx ↦ mem_closure_iff.mpr fun V ho hv ↦ ?_) isClosed_closure
  by_contra hn
  refine h.many (V ∩ U) inter_subset_right (ho.inter h.isOpen) ⟨x, hv, hx⟩
    ((hc.image Subtype.val).mono ?_)
  rintro y ⟨hy, hy', -⟩
  refine ⟨⟨y, hy⟩, by_contra fun hyc ↦ ?_, rfl⟩
  exact hn ⟨y, hy', ⟨y, hy⟩, hyc, rfl⟩

/-- Precisely the points over the closure of U are condensation
points of the family of exceptional fibres. -/
theorem locus (h : Placed E U) (p : Space E) :
    Condensation p ↔ t p ∈ closure U ∧ v p = 0 := by
  constructor
  · intro hp
    have hcl : p ∈ closure {q : Space E | ∃ x, Over q x} := by
      refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
      by_contra hn
      refine hp V hv (countable_empty.mono ?_)
      rintro x ⟨q, hq, hqx⟩
      exact (hn ⟨q, hq, x, hqx⟩).elim
    have hs : IsClosed {q : Space E | t q ∈ closure U ∧ v q = 0} :=
      (isClosed_closure.preimage continuous_t).inter (isClosed_eq continuous_v continuous_const)
    refine closure_minimal ?_ hs hcl
    rintro q ⟨x, hx⟩
    exact ⟨hx.1.symm ▸ subset_closure (h.sub x.property), hx.2⟩
  rintro ⟨ht, hv⟩ V hV hc
  have hd := h.dense_after hc
  by_cases he : ∃ x, Over p x
  · obtain ⟨x, hx⟩ := he
    have hi : x ∈ interiorSites (sites V)ᶜ :=
      interior_maximal (subset_closure.trans hd) h.isOpen (h.sub x.property)
    have hcl : p ∈ closure Vᶜ := by
      refine hx.forced hi fun y hy _ ↦ ?_
      obtain ⟨q, hq⟩ := exists_over y (h.bounded _ y.property)
      exact ⟨q, fun hq' ↦ hy ⟨q, hq', hq⟩, hq⟩
    obtain ⟨q, hq, hn⟩ := mem_closure_iff_nhds.mp hcl V hV
    exact hn hq
  obtain ⟨ε, hε, hs⟩ := ordinary_box (not_exists.mp he) hV
  obtain ⟨_, hy, y, hy', rfl⟩ := mem_closure_iff_nhds.mp (hd ht)
    (Metric.ball (t p) ε) (Metric.ball_mem_nhds _ hε)
  obtain ⟨q, hq⟩ := exists_over y (h.bounded _ y.property)
  have hu : u p = 0 := abs_eq_zero.mp (le_antisymm ((abs_u p).trans_eq hv) (abs_nonneg _))
  rw [Metric.mem_ball, Real.dist_eq] at hy
  refine hy' ⟨q, hs q (by rw [hq.1]; exact hy) ?_ ?_, hq⟩
  · simpa [hq.u_zero, hu] using hε
  simpa [hq.2, hv] using hε

end Placed

end TopologyByExample.LuzinResolution
