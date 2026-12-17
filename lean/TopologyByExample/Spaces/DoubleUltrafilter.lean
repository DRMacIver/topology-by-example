/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle011
public import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Tactic.TypeStar

/-!
# Splitting a free ultrafilter in the Stone–Čech compactification of the naturals

The result is a compact locally compact T₁ space. Its two sheets are compact open sets
with noncompact intersection, yet every convergent sequence is eventually equal to its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Splitting a point of a sequentially discrete T₁ space preserves sequential discreteness. -/
theorem WithOrigins.sequentiallyDiscreteSpace {X I : Type*} [TopologicalSpace X] [T1Space X]
    [SequentiallyDiscreteSpace X] {p : X} : SequentiallyDiscreteSpace (WithOrigins X p I) where
  eventually_eq_of_tendsto u a ha := by
    obtain ⟨x, i, rfl⟩ := exists_mk a
    have ht : Tendsto (proj ∘ u) atTop (𝓝 x) := (continuous_proj.tendsto _).comp ha
    filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht,
      ha.eventually ((isOpen_range_chart i).mem_nhds ⟨x, rfl⟩)] with n hn hi
    obtain ⟨y, hy⟩ := hi
    simp only [Function.comp_apply, ← hy, chart_apply, proj_mk] at hn ⊢
    rw [hn]

namespace DoubleUltrafilter

/-- A fixed ultrafilter extending the cofinite filter. -/
noncomputable def point : Ultrafilter ℕ := Ultrafilter.of cofinite

/-- The chosen point is not principal. -/
theorem point_notMem_range_pure : point ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  rintro ⟨n, hn⟩
  have h : ({n}ᶜ : Set ℕ) ∈ point :=
    Ultrafilter.of_le cofinite (finite_singleton n).compl_mem_cofinite
  rw [← hn] at h
  simp at h

/-- The space formed by doubling the chosen point of the ultrafilter space. -/
abbrev Space := WithOrigins (Ultrafilter ℕ) point Bool

/-- Points are closed on both sheets. -/
theorem t1Space : T1Space Space := inferInstance

/-- The two compact sheets cover the space. -/
theorem compactSpace : CompactSpace Space := WithOrigins.compactSpace

/-- Each point lies on an open, locally compact sheet. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := inferInstance

/-- Either sheet embeds the Stone–Čech compactification of the naturals. -/
theorem containsBetaNat : ContainsBetaNat Space :=
  ⟨WithOrigins.chart false, (WithOrigins.isOpenEmbedding_chart false).isEmbedding⟩

/-- The two compact open sheets have noncompact intersection since the split point is
a limit of the principal ultrafilters. -/
theorem not_coherentSpace : ¬CoherentSpace Space := by
  have h : (𝓝[≠] point).NeBot := by
    apply mem_closure_iff_nhdsWithin_neBot.mp
    refine closure_mono ?_ (denseRange_pure point)
    exact fun _ hx he ↦ point_notMem_range_pure (he ▸ hx)
  exact WithOrigins.not_coherentSpace

/-- Projection to the original space is injective on an open neighbourhood of each point,
and all convergent sequences there are eventually constant. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact WithOrigins.sequentiallyDiscreteSpace

end DoubleUltrafilter

end TopologyByExample
