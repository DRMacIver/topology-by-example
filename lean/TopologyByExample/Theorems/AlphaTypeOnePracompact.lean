/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneSequential
public import TopologyByExample.Theorems.Pracompactness
import all TopologyByExample.Theorems.AlphaTypeOneSequential
import TopologyByExample.Theorems.PseudoRelative

/-!
# Countably pracompact spaces with Fréchet one-point compactifications

An escaping sequence selected from the dense set would have a cluster
point in the ground space and therefore a convergent subsequence there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The ground space must be compact if either separation condition
prevents a convergent sequence from escaping to infinity as well. -/
theorem compact_of_onePoint_pracompact [FrechetUrysohnSpace (OnePoint X)]
    (h : R1Space X ∨ UniqueSequentialLimitsSpace (OnePoint X))
    (hp : CountablyPracompactSpace X) : CompactSpace X := by
  have : FrechetUrysohnSpace X := isOpenEmbedding_coe.isEmbedding.isInducing.frechetUrysohnSpace
  by_contra hn
  have := not_compactSpace_iff.mp hn
  obtain ⟨D, hd, hc⟩ := hp
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _
    (OnePoint.denseRange_coe.dense_image OnePoint.continuous_coe hd ∞)
  choose v hv he using hu
  obtain ⟨x, hx⟩ := hc v hv
  have : RadialMore.Pseudo X := RadialMore.pseudo_seq
  obtain ⟨y, -, φ, hφ, hy⟩ :=
    RadialMore.Pseudo.subsequence_in_open isOpen_univ (mem_univ x) hx
  have hinf : Tendsto (fun n ↦ ((v ∘ φ) n : OnePoint X)) atTop (𝓝 ∞) := by
    simpa only [Function.comp_def, he] using ht.comp hφ.tendsto_atTop
  rcases h with hr | hs
  · exact not_escape_r1 hy hinf
  exact coe_ne_infty y (UniqueSequentialLimitsSpace.eq_of_tendsto
    ((OnePoint.continuous_coe.tendsto y).comp hy) hinf)

end TopologyByExample.Alpha
