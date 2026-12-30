/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveTree.Weight
public import TopologyByExample.Theorems.ProjectiveTree.RealDimension
import TopologyByExample.Theorems.EverySubsetGDeltaDimension
import TopologyByExample.Theorems.CompleteProperties

/-!
# Dimension of an interval-coloured tree

Clopen tests and a single real coordinate suffice to define the
topology. The resulting hereditary upper bound is sharp.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

namespace Data

/-- The interval coordinate and the clopen bit tests generate the topology. -/
theorem real_basis (D : Data unitInterval) :
    ClopenRealBasis (fun x ↦ (D.colour x : ℝ)) := by
  refine ⟨continuous_subtypeVal.comp D.continuous_colour,fun U hu x hx ↦ ?_⟩
  obtain ⟨F,V,hv,hm,hs⟩ := D.rectangle hu hx
  obtain ⟨W,hw,rfl⟩ := isOpen_induced_iff.mp hv
  let C := ⋂ i ∈ F, (fun y ↦ D.code y i) ⁻¹' {D.code x i}
  have hc : IsClopen C := by
    refine isClopen_biInter_finset fun i _ ↦ ?_
    have hi : IsClopen ({D.code x i} : Set Bool) := ⟨isClosed_singleton,isOpen_discrete _⟩
    exact hi.preimage ((continuous_apply i).comp D.continuous_code)
  exact ⟨C,W,hc,hw,⟨mem_iInter₂.mpr fun _ _ ↦ rfl,hm⟩,
    fun y hy ↦ hs y (mem_iInter₂.mp hy.1) hy.2⟩

end Data

variable (ht : ExistsBinarySouslinTree) (ch : 𝔠 = ℵ₁)

/-- Every subspace has covering dimension at most one. -/
theorem hereditary_dim (S : Set (Space ht ch)) : DimAtMostOneSpace S := by
  have := (interval ht ch).hereditarily_lindelof
  exact (interval ht ch).real_basis.hereditary_dim S

/-- The space is countable-dimensional. -/
theorem countable_dimensional : CountableDimensionalSpace (Space ht ch) :=
  (interval ht ch).real_basis.countable_dimensional

/-- The covering dimension is at most one. -/
theorem dim_at_most_one : DimAtMostOneSpace (Space ht ch) := by
  have := (interval ht ch).hereditarily_lindelof
  exact (interval ht ch).real_basis.dim_at_most_one

/-- The covering dimension is exactly one. -/
theorem dimension : CoveringDimLe (Space ht ch) 1 ∧ ¬ CoveringDimLe (Space ht ch) 0 := by
  refine ⟨(dim_at_most_one ht ch).out,fun h ↦ ?_⟩
  have := ultranormal_of_coveringDimLe_zero h
  exact not_strongly_zero_dimensional ht ch strong_of_ultranormal

end TopologyByExample.ProjectiveTree
