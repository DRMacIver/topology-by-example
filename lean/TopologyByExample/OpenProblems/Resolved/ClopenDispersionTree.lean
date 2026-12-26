/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.ClopenTreeNormal
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.TinyBundle019

/-!
# From failure of clopen separation to failure of countable dispersion

Starting with two points inseparable by clopen sets, the tree of copies
gives a nondegenerate connected space, preserving full normality and
anticompactness. Take uncountably many disjoint copies of the resulting
space. Every countable set misses a whole copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

/-- For fully normal anticompact spaces, the existence of two points
inseparable by clopen sets is equivalent to the existence of an example
without a countable dispersion set. -/
public theorem op9177_iff_op8942 : Curated100Frontier9177 ↔ Curated100Frontier8942 := by
  constructor
  · rintro ⟨X, t, hac, ⟨hf, ht⟩, hn⟩
    have : ParacompactSpace X := FullyT4Space.paracompactSpace
    obtain ⟨a, b, hne, h⟩ : ∃ a b : X, a ≠ b ∧ ∀ V : Set X, IsClopen V → a ∈ V → b ∈ V := by
      by_contra! hs
      exact hn (totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ hs x y hxy)
    let Y := ClopenTree.Space a b
    have : T1Space Y := ClopenTree.t1Space hne
    have : AnticompactSpace Y := ClopenTree.anticompactSpace hne
    have : PreconnectedSpace Y := ClopenTree.preconnectedSpace hne h
    have hd : ¬ TotallyDisconnectedSpace Y := by
      intro _
      have he : (ClopenTree.Space.root : Y) = ClopenTree.Space.vertex [] :=
        isPreconnected_univ.subsingleton (mem_univ _) (mem_univ _)
      cases he
    let : TopologicalSpace ℝ := ⊥
    have : DiscreteTopology ℝ := ⟨rfl⟩
    refine ⟨ℝ × Y, inferInstance, ?_, ⟨ClopenTree.fullyT4Space_prod hne, inferInstance⟩,
      SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left
        (not_countable (α := ℝ)) hd⟩
    refine ⟨fun K hk ↦ ?_⟩
    have hl := (hk.image continuous_fst).finite_of_discrete
    have hr := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_snd)
    exact (hl.prod hr).subset fun p hp ↦
      ⟨mem_image_of_mem Prod.fst hp, mem_image_of_mem Prod.snd hp⟩
  · rintro ⟨X, t, hac, hf, hn⟩
    exact ⟨X, t, hac, hf, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
