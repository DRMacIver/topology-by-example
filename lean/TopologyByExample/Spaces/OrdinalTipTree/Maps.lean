/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipTree.Levels

/-!
# Local behaviour of maps reaching the tips of the ordinal tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open scoped unitInterval

variable {Z : Type*} [TopologicalSpace Z] [FirstCountableTopology Z]
  {g : Z → Space} {t : Z} {a : OmegaOne}

/-- A sequence tending to a tip is eventually either on the corresponding ray or
in the set of tips. A counterexample would have a closed range off both. -/
theorem near_tip (hg : Continuous g) (ht : g t = tip a) :
    g ⁻¹' (range (ray a) ∪ range tip) ∈ 𝓝 t := by
  let W := range (ray a) ∪ range tip
  by_contra h
  have hm : t ∈ closure (g ⁻¹' W)ᶜ := mem_closure_iff_nhds.mpr fun U hu ↦ by
    by_contra h'
    exact h (mem_of_superset hu fun y hy ↦ by by_contra hy'; exact h' ⟨y, hy, hy'⟩)
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff_seq_limit.mp hm
  have conv : Tendsto (g ∘ x) atTop (𝓝 (tip a)) := ht ▸ (hg.tendsto t).comp hx'
  have none (n) : g (x n) ∉ W := hx n
  have closed : IsClosed (range (g ∘ x)) := by
    refine (isClosed_iff _).mpr ⟨Set.Subsingleton.isClosed ?_, fun b ↦ ?_⟩
    · rintro b ⟨n, en⟩ _ _
      exact (none n (.inr ⟨b, en.symm⟩)).elim
    have ev : ∀ᶠ n in atTop, (g ∘ x) n ∉ range (ray b) := by
      by_cases hab : a = b
      · subst b
        exact .of_forall fun n hn ↦ none n (.inl hn)
      · exact conv.eventually ((ray_closed b).isClosed_range.isOpen_compl.mem_nhds
          (show tip a ∉ range (ray b) from fun h ↦ hab (tip_mem h)))
    obtain ⟨N, hN⟩ := eventually_atTop.mp ev
    refine Set.Finite.isClosed (Set.Finite.subset
      (((Set.finite_Iio N).image (g ∘ x)).preimage (ray_injective b).injOn) ?_)
    rintro u ⟨n, en⟩
    exact ⟨n, lt_of_not_ge fun h ↦ hN n h ⟨u, en.symm⟩, en⟩
  obtain ⟨n, en⟩ := closed.mem_of_tendsto conv (Eventually.of_forall fun n ↦ mem_range_self n)
  exact none n (.inr ⟨a, en.symm⟩)

/-- A connected neighbourhood meeting a tip in this union is confined
to the corresponding ray. -/
theorem near_ray [LocallyConnectedSpace Z] (hg : Continuous g) (ht : g t = tip a) :
    ∀ᶠ s in 𝓝 t, g s ∈ range (ray a) := by
  obtain ⟨U, hU, hUo, htU, hUc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance t _ (near_tip hg ht)
  filter_upwards [hUo.mem_nhds htU] with s hs
  rcases hU hs with h | ⟨b, hb⟩
  · exact h
  by_cases h : b = a
  · exact ⟨1, h ▸ hb⟩
  obtain ⟨V, hv, hbv, hav⟩ := exists_isClopen_of_totally_separated h
  have hsub : g '' U ⊆ tip '' V ∪ (tip '' Vᶜ ∪ range (ray a)) := by
    rintro _ ⟨u, hu, rfl⟩
    rcases hU hu with hr | ⟨d, hd⟩
    · exact .inr (.inr hr)
    by_cases hdv : d ∈ V
    · exact .inl ⟨d, hdv, hd⟩
    · exact .inr (.inl ⟨d, hdv, hd⟩)
  obtain ⟨_, _, ⟨d, hd, rfl⟩, hd'⟩ := isPreconnected_closed_iff.mp
    (hUc.isPreconnected.image g hg.continuousOn) _ _
    (tip_closed.isClosedMap V hv.isClosed)
    ((tip_closed.isClosedMap Vᶜ hv.isOpen.isClosed_compl).union (ray_closed a).isClosed_range)
    hsub ⟨g s, ⟨s, hs, rfl⟩, b, hbv, hb⟩ ⟨tip a, ⟨t, htU, ht⟩, .inr ⟨1, rfl⟩⟩
  rcases hd' with ⟨e, he, he'⟩ | hd'
  · exact (he (tip_injective he'.symm ▸ hd)).elim
  · exact (hav (tip_mem hd' ▸ hd)).elim

end

end TopologyByExample.OrdinalTipTree
