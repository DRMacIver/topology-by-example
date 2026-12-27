/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Ordered
public import TopologyByExample.Theorems.MeanChainable.NoFold
public import TopologyByExample.Theorems.MeanChainable.Parallel
import Mathlib.Tactic.Linarith

/-!
# Local connectedness forced by a mean

Apply the fold obstruction to parallel excursions near a point of failure
of local connectedness. The choice of orientation is made twice, first
for the coarse readings of the limit pair and then for the middle turn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {X : Type*} [MetricSpace X] [CompactSpace X] (m : Mean X)

/-- Choose a scale and an orientation in which the two reference values
are far apart. -/
theorem Mean.coarse_levels (h : IntervalCharts X) {a b : X} (hne : a ≠ b)
    (hp : Parallel a b) :
    ∃ Q : Levels X, Continuous Q.q ∧ (∀ x, 0 ≤ Q.q x) ∧ Parallel Q.a Q.b ∧ Fits m Q := by
  have hd := dist_pos.mpr hne
  obtain ⟨η, hη, hsmall, hm⟩ := m.near_diagonal hd
  obtain ⟨q, hq, hn, hclose⟩ := h.coarse hη
  have hgap : 100 < |q a - q b| := lt_of_not_ge fun he ↦ by
    have hh := hclose a b he
    linarith
  rcases le_total (q a) (q b) with ha | hb
  · rw [abs_of_nonpos (sub_nonpos.mpr ha)] at hgap
    exact ⟨⟨q, a, b, by linarith⟩, hq, hn, hp, η, hη, hsmall, hclose, hm⟩
  · rw [abs_of_nonneg (sub_nonneg.mpr hb)] at hgap
    rw [dist_comm a b] at hsmall hm
    exact ⟨⟨q, b, a, by linarith⟩, hq, hn, hp.symm, η, hη, hsmall, hclose, hm⟩

include m

theorem Mean.no_parallel [PreconnectedSpace X] (h : IntervalCharts X)
    {a b : X} (hne : a ≠ b) (hp : Parallel a b) : False := by
  obtain ⟨Q, hq, hn, hP, hm⟩ := m.coarse_levels h hne hp
  obtain ⟨B, hB⟩ := (isCompact_range hq).bddAbove
  obtain ⟨N, hN⟩ := exists_nat_gt B
  have hb (x : X) : 0 ≤ Q.q x ∧ Q.q x < N := ⟨hn x, (hB (mem_range_self x)).trans_lt hN⟩
  obtain ⟨K, hc, hconn, hd, hl, hh⟩ := hP.excursions hq (2 * (2 * N + 1))
  obtain ⟨s, hs, hctrl, f, hf⟩ := h.alternating hq hc hconn hd hl hh
  rcases hf.long_fold hq hs hb with hF | hF
  · exact hF.elim (hm.no_fold hs hctrl)
  · exact hF.elim (hm.rev.no_fold hs hctrl.rev)

/-- A compact connected metric space with fine interval charts and a mean
is locally connected. -/
theorem Mean.locallyConnected [ConnectedSpace X] (h : IntervalCharts X) :
    LocallyConnectedSpace X := by
  by_contra hn
  obtain ⟨a, b, hne, hp⟩ := exists_parallel hn
  exact m.no_parallel h hne hp

end TopologyByExample.MeanChainable
