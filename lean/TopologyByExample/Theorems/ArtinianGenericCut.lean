/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianUnitFixed
public import TopologyByExample.Theorems.ArtinianAttachmentCuts
public import TopologyByExample.Theorems.ArtinianAttachmentProduct
import all TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# A generic cut point in dimension at most one

For a continuous map moving the generic point, the closure of
its image cannot have two disjoint nonempty closed subsets.
Otherwise every other point links to this closure, and deleting
the generic point does not disconnect the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- A compact Artinian T₀ space with a generic point and a cut point
has the fixed-point property in covering dimension at most one. -/
theorem fixed_of_generic_cut [ArtinianSpace X] [T0Space X] [CompactSpace X]
    [hg : HasGenericPoint X] [hc : HasCutPoint X] [hd : DimAtMostOneSpace X] :
    FixedPointProperty X := by
  obtain ⟨p, hp⟩ := hg.out
  obtain ⟨q, hq⟩ := hc
  have he : q = p := by
    by_contra h
    exact hq (ChainAttachment.preconnected_of_links
      (singleton_subset_iff.mpr (show p ∈ ({q} : Set X)ᶜ from Ne.symm h))
      isPreconnected_singleton fun z _ ↦ ⟨p, Ne.symm h, p, mem_singleton _, hp z, specializes_rfl⟩)
  subst q
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f p = p
  · exact ⟨p, h⟩
  let D := closure {f p}
  have hsub : D ⊆ ({p} : Set X)ᶜ := by
    rintro _ hx rfl
    exact h ((specializes_iff_mem_closure.mpr hx).antisymm (hp _)).eq
  obtain ⟨y, hy, hcy⟩ := isClosed_closure.exists_closed_singleton
    (show D.Nonempty from ⟨f p, subset_closure (mem_singleton _)⟩)
  apply fixed_of_specializes hf (a := y)
  by_contra hn
  have hdj : Disjoint {y} (closure {f y}) :=
    disjoint_singleton_left.mpr (mt specializes_iff_mem_closure.mpr hn)
  have hfy : closure {f y} ⊆ D :=
    closure_minimal (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp ((hp y).map hf)))
      isClosed_closure
  refine hq (ChainAttachment.preconnected_of_links hsub isPreconnected_singleton.closure ?_)
  intro t ht
  refine ⟨t, ht, ?_⟩
  by_contra! ha
  have ht' : Disjoint D (closure {t}) := disjoint_left.mpr fun x hx hx' ↦
    ha x hx specializes_rfl (specializes_iff_mem_closure.mpr hx')
  exact ChainAttachment.three hcy isClosed_closure isClosed_closure hdj
    (ht'.mono_left (singleton_subset_iff.mpr hy)) (ht'.mono_left hfy) p
    ⟨y, mem_singleton _, hp _⟩ ⟨f y, subset_closure (mem_singleton _), hp _⟩
    ⟨t, subset_closure (mem_singleton _), hp _⟩ hd

end TopologyByExample.ArtinianSpace
