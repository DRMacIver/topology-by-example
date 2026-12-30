/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Sign

/-!
# No arc joins a bridge to its first mark

At the two ends of a monotone arc exactly one endpoint is approached
from below. The lower germs at the endpoints must therefore differ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Pattern

open scoped unitInterval

variable {J : Type} (P : Pattern J) {p : I → P.Space}

/-- If the path approaches a point from below, no other point
of an embedded copy of the interval has that same lower germ. -/
theorem left_limit (hp : IsEmbedding p) {s t : I} (he : P.enter (p s) = P.enter (p t))
    {V : Set I} (hv : V ∈ 𝓝 s) {f : I → ℝ} (hz : f s = 0) (hc : ContinuousOn f V)
    (hk : ∀ u ∈ V, p u = P.turn (p s) (f u))
    (hn : ∀ u ∈ V, u ≠ s → f u < 0) : s = t := by
  let g (u : I) := P.enter (p s) + f u
  have hg : Tendsto g (𝓝[≠] s) (𝓝[<] (P.enter (p t))) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have h : ContinuousAt g s := continuousAt_const.add (hc.continuousAt hv)
      have hm : g s = P.enter (p t) := by unfold g; rw [hz, add_zero, he]
      rw [← hm]
      exact h.continuousWithinAt
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds hv] with u hu hu'
    change P.enter (p s) + f u < P.enter (p t)
    rw [he]
    exact add_lt_of_neg_right _ (hn u hu' hu)
  have h : Tendsto id (𝓝[≠] s) (𝓝 t) := by
    rw [hp.isInducing.tendsto_nhds_iff]
    refine ((P.below (p t)).comp hg).congr' ?_
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds hv] with u hu hu'
    exact ((hk u hu').trans (P.negative _ (hn u hu' hu))).symm
  exact tendsto_nhds_unique (tendsto_id.mono_left nhdsWithin_le_nhds) h

/-- The endpoints of an embedded arc cannot be approached from
the same side of the same real coordinate. -/
theorem different (hp : IsEmbedding p) : P.enter (p 0) ≠ P.enter (p 1) := by
  intro he
  obtain ⟨V, hv, f, hz, hc, hk, hf | hf⟩ := P.local_lift hp.continuous hp.injective 0
  · obtain ⟨W, hw, g, hz', hd, he', hg | hg⟩ := P.local_lift hp.continuous hp.injective 1
    · apply one_ne_zero (α := I)
      refine P.left_limit hp he.symm hw hz' hd he' ?_
      intro u hu hn
      rw [← hz']
      exact hg hu (mem_of_mem_nhds hw) (lt_of_le_of_ne (le_top : u ≤ (1 : I)) hn)
    exact P.one_direction hp.continuous hp.injective (s := 0) (t := 1)
      ⟨V, hv, p 0, f, hc, hk, hf⟩ ⟨W, hw, p 1, g, hd, he', hg⟩
  apply zero_ne_one (α := I)
  refine P.left_limit hp he hv hz hc hk ?_
  intro u hu hn
  rw [← hz]
  exact hf (mem_of_mem_nhds hv) hu (lt_of_le_of_ne (bot_le : (0 : I) ≤ u) hn.symm)

/-- Some two points are not joined by an embedded arc. -/
theorem not_arc_connected [Nonempty J] : ¬ ArcConnectedSpace P.Space := by
  intro h
  let b : J × ℕ := (Classical.arbitrary J, 0)
  obtain ⟨q, hq⟩ := h.exists_arc _ _ (P.rows.apart (P.rows.mark b) b)
  apply P.different hq
  rw [q.source, q.target]
  rfl

/-- No embedded arc joins any bridge to its first mark. -/
theorem no_arcs [Nonempty J] : ¬ ArcConnectedSpace P.Space ∧
    ∀ (b : J × ℕ) (q : Path (P.rows.joint b) (P.rows.point b)), ¬ IsEmbedding q := by
  refine ⟨P.not_arc_connected, fun b q hq ↦ P.different hq ?_⟩
  rw [q.source, q.target]
  rfl

end Pattern

end TopologyByExample.LineBridges
