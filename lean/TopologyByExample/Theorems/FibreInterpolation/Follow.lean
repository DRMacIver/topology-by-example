/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Stability
public import TopologyByExample.Theorems.Consolidated.TbeOp0932

/-!
# Following a smaller continuum in the hyperspace

Every sufficiently nearby continuum contains a subcontinuum in a prescribed
neighbourhood of a proper subcontinuum of the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
  {F K : NonemptyCompacts X}

/-- Lower semicontinuity of the family of smaller continua, by a Whitney level. -/
theorem follow (hn : HasNestedSubcontinua X) (hk : IsConnected (K : Set X)) (hlt : K < F)
    {p : NonemptyCompacts X → Prop} (hp : ∀ᶠ L in 𝓝 K, p L) :
    ∀ᶠ G : NonemptyCompacts X in 𝓝 F, IsConnected (G : Set X) →
      ∃ L ≤ G, IsConnected (L : Set X) ∧ p L := by
  obtain ⟨w, hw, hz, hpos, hm⟩ := exists_whitney_size X
  obtain ⟨q, hq, hlevel⟩ :
      ∃ q : X → NonemptyCompacts X, Continuous q ∧ ∀ x, x ∈ q x ∧
        IsConnected ((q x : NonemptyCompacts X) : Set X) ∧ w (q x) = w K := by
    rcases (hpos K).eq_or_lt with e | h
    · exact ⟨fun x ↦ {x}, NonemptyCompacts.continuous_singleton, fun x ↦
        ⟨by simp, isConnected_singleton, (hz x).trans e⟩⟩
    · exact exists_continuous_level hn w hw hm hz h
        ((hm hlt).trans_le (hm.monotone le_top))
  obtain ⟨a, ha⟩ := K.nonempty
  have e : q a = K := level_unique hn hm (hlevel a).2.1 hk
    ⟨a, (hlevel a).1, ha⟩ (hlevel a).2.2
  have he : ∀ᶠ x in 𝓝 a, p (q x) := (hq.tendsto a).eventually (by rwa [e])
  obtain ⟨V, hv, ho, ha'⟩ := mem_nhds_iff.mp he
  have hh : ∀ᶠ G in 𝓝 F, w K < w G := (hw.tendsto F).eventually (lt_mem_nhds (hm hlt))
  filter_upwards [hit_near (F := F) ho ⟨a, hlt.le ha, ha'⟩, hh] with G hg hg' hgc
  obtain ⟨x, hx, hxv⟩ := hg
  obtain ⟨hxq, hc, heq⟩ := hlevel x
  refine ⟨q x, ?_, hc, hv hxv⟩
  rcases hn _ _ (q x).isCompact hc.2 G.isCompact hgc.2 ⟨x, hxq, hx⟩ with h | h
  · exact h
  · exact (hg'.not_ge ((hm.monotone (show G ≤ q x from h)).trans_eq heq)).elim

end TopologyByExample.FibreInterpolation
