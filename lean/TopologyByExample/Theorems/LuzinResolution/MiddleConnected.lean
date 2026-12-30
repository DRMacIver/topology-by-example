/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleLine
import Mathlib.Topology.Order.IntermediateValue

/-!
# Connected intervals in a midpoint section

Any separation would project to a partition of the real interval with
both pieces returning on both sides. Only sites could lie on the
common boundary. The Luzin condition rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

variable {E J : Set ℝ}

private theorem returns (hj : IsPreconnected J) (hb : J ⊆ Icc (-1 : ℝ) 1)
    {P Q : Set (Space E)} (hq : IsClosed Q) (hs : line E J ⊆ P ∪ Q)
    (hd : ¬(line E J ∩ (P ∩ Q)).Nonempty) :
    Returns (t '' (line E J ∩ P)) J := by
  rintro _ ⟨p, ⟨hp, hp'⟩, rfl⟩ y hy hne
  have hpq : p ∈ Qᶜ := fun h ↦ hd ⟨p, hp, hp', h⟩
  obtain ⟨q, hq, hq', h⟩ := toward hj hb hp (hq.isOpen_compl.mem_nhds hpq) hy hne
  exact ⟨t q, ⟨q, ⟨hq, (hs hq).resolve_right hq'⟩, rfl⟩, h⟩

private theorem projects {P : Set (Space E)} (hc : IsClosed P)
    {p : Space E} (hp : p ∈ line E J) (hx : t p ∉ E)
    (h : t p ∈ closure (t '' (line E J ∩ P))) : p ∈ P := by
  by_contra hn
  obtain ⟨ε, he, hs⟩ := ordinary_line hp hx (hc.isOpen_compl.mem_nhds hn)
  obtain ⟨_, hz, q, ⟨hq, hq'⟩, rfl⟩ := mem_closure_iff_nhds.mp h _
    (Metric.ball_mem_nhds _ he)
  rw [Metric.mem_ball, Real.dist_eq] at hz
  exact hs q hq hz hq'

/-- A closed interval has connected midpoint line. -/
theorem closed_interval (h : Thin E) (hj : IsPreconnected J) (hc : IsClosed J)
    (hb : J ⊆ Icc (-1 : ℝ) 1) : IsPreconnected (line E J) := by
  rw [isPreconnected_closed_iff]
  intro P Q hp hq hs hn hm
  by_contra hd
  have hd' : ¬(line E J ∩ (Q ∩ P)).Nonempty := by rwa [inter_comm Q P]
  have hs' : line E J ⊆ Q ∪ P := by rwa [union_comm Q P]
  refine no_split h hj hc (hn.image t) (hm.image t) ?_ ?_
    (returns hj hb hq hs hd) (returns hj hb hp hs' hd') ?_
  · rw [← image_union, ← inter_union_distrib_left, inter_eq_self_of_subset_left hs]
    exact (positions E hb).symm
  · refine disjoint_left.mpr ?_
    rintro _ ⟨p, ⟨hp, hp'⟩, rfl⟩ ⟨q, ⟨hq, hq'⟩, he⟩
    exact hd ⟨p, hp, hp', (inject E J hq hp he) ▸ hq'⟩
  intro a ha
  have haj := closure_minimal
    (show t '' (line E J ∩ P) ⊆ J from image_subset_iff.mpr fun _ h ↦ position h.1)
    hc ha.1
  have hx := mid_mem E haj (abs_le.mpr (hb haj))
  by_contra hn
  exact hd ⟨_, hx, projects hp hx hn ha.1, projects hq hx hn ha.2⟩

/-- Over every interval, the axis in a midpoint section stays connected. -/
theorem connected (h : Thin E) (hj : IsPreconnected J)
    (hb : J ⊆ Icc (-1 : ℝ) 1) : IsPreconnected (line E J) := by
  refine isPreconnected_of_forall_pair fun p hp q hq ↦ ?_
  have hs := hj.ordConnected.uIcc_subset (position hp) (position hq)
  refine ⟨line E (uIcc (t p) (t q)), ?_, ⟨hp.1, mem_axis.mpr ⟨left_mem_uIcc, level hp⟩⟩,
    ⟨hq.1, mem_axis.mpr ⟨right_mem_uIcc, level hq⟩⟩,
    closed_interval h isPreconnected_uIcc isClosed_uIcc (hs.trans hb)⟩
  exact fun _ hx ↦ ⟨hx.1, mem_axis.mpr ⟨hs (position hx), level hx⟩⟩

end Midpoint

end TopologyByExample.LuzinResolution
