/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiBounds
public import TopologyByExample.Spaces.PsiDelta
public import TopologyByExample.Spaces.PsiDevelopment
public import TopologyByExample.Spaces.PsiFullTree
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Scale graphs, coded branches and the full binary tree

The same family can be indexed in many ways. Equality of ranges suffices
to apply the scale and branch results independently of the labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PsiPartitions.Data

open Cardinal CardinalCharacteristics Set

variable {I : Type} (A : Data I)

/-- An indexed copy of the graph family of a bounding scale. -/
def ScaleGraphs : Prop := ∃ s : Scale, range A.trace = range s.graphs.trace

/-- The branch family on the characteristic functions of the graphs. -/
def ScaleBranches : Prop := ∃ s : Scale, range A.trace = range (branches s.graphs.codes).trace

/-- The branch family on the entire Cantor space. -/
def FullTree : Prop := range A.trace = range (branches univ).trace

/-- Size is unchanged on reindexing. -/
theorem size_of_range_eq {J : Type} (B : Data J) (h : range A.trace = range B.trace) :
    #I = #J := by
  rw [← mk_range_eq A.trace A.injective, h, mk_range_eq B.trace B.injective]

/-- A presentation as a graph space gives both the size and the countable
partitioner property. -/
theorem scaleGraphs_profile (h : A.ScaleGraphs) : #I = boundingNumber ∧ A.CountablySeparated := by
  obtain ⟨s, he⟩ := h
  refine ⟨(A.size_of_range_eq s.graphs he).trans cardinal_boundingIndex,
    A.pseudonormalSpace_iff.mp ?_⟩
  change PseudonormalSpace (PsiSpace (range A.trace))
  rw [he]
  exact s.pseudonormalSpace

/-- The family of graph codes yields a branch space with the same size
and countable partitioner property as the original graph space. -/
theorem scaleBranches_profile (h : A.ScaleBranches) :
    #I = boundingNumber ∧ A.CountablySeparated := by
  obtain ⟨s, he⟩ := h
  refine ⟨(A.size_of_range_eq _ he).trans
    (s.graphs.cardinality_codes.trans cardinal_boundingIndex), A.pseudonormalSpace_iff.mp ?_⟩
  change PseudonormalSpace (PsiSpace (range A.trace))
  rw [he]
  exact (branches.pseudonormalSpace_iff _).mpr (s.graphs.lambdaSet s.countablySeparated)

/-- At the bounding number there are uncountably many labels. -/
theorem uncountable_of_bounding {J : Type} (h : #J = boundingNumber) : Uncountable J :=
  aleph0_lt_mk_iff.mp (aleph0_lt_boundingNumber.trans_eq h.symm)

/-- At the continuum there are uncountably many labels. -/
theorem uncountable_of_continuum {J : Type} (h : #J = 𝔠) : Uncountable J :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq h.symm)

/-- The entire tree has continuum many branches. -/
theorem fullTree_size (h : A.FullTree) : #I = 𝔠 :=
  (A.size_of_range_eq _ h).trans cardinality_fullTree

/-- All branches together fail the λ-set criterion. -/
theorem fullTree_not_pseudonormal (h : A.FullTree) : ¬ PseudonormalSpace A.Space := by
  change ¬ PseudonormalSpace (PsiSpace (range A.trace))
  rw [show range A.trace = _ from h]
  exact not_pseudonormalSpace_fullTree

/-- The antichain obstruction for the full tree. -/
theorem fullTree_not_pseudocompact (h : A.FullTree) : ¬ PseudocompactSpace A.Space := by
  change ¬ PseudocompactSpace (PsiSpace (range A.trace))
  rw [show range A.trace = _ from h]
  exact branches.not_pseudocompactSpace _

/-- If the labels have size continuum then the tips give a closed discrete
subspace of that size. -/
theorem closed_discrete_continuum (h : #I = 𝔠) :
    ∃ E : Set A.Space, IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  ⟨range A.tip, A.closed_discrete.1, A.closed_discrete.2,
    h.ge.trans_eq (mk_range_eq A.tip A.injective_tip).symm⟩

/-- Every indexed Ψ-space has at most continuum many points. -/
theorem cardinality_le : #A.Space ≤ 𝔠 := by
  have hi : #I ≤ 𝔠 := (mk_le_of_injective A.injective).trans_eq mk_set_nat
  rw [A.cardinality]
  exact (add_le_add le_rfl hi).trans_eq
    (Cardinal.add_eq_right aleph0_le_continuum aleph0_le_continuum)

/-- At uncountable cardinalities the example space and its labels have the
same size. -/
theorem cardinality_of_uncountable (h : Uncountable I) : #A.Space = #I :=
  A.cardinality_infinite

/-- The basic neighbourhoods, including the isolated singletons, are compact open. -/
theorem compactOpenBasis : PrespectralSpace A.Space := by
  constructor
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro (n | a) U hx hu
  · exact ⟨_, ⟨PsiSpace.isOpen_singleton_nat n, isCompact_singleton⟩, rfl,
      singleton_subset_iff.mpr hx⟩
  obtain ⟨F, hf⟩ := PsiSpace.exists_basic_subset hu hx
  exact ⟨_, ⟨PsiSpace.isOpen_basic a F, PsiSpace.isCompact_basic a F⟩,
    PsiSpace.mem_basic a F, hf⟩

/-- The branch family on scale graph codes has exactly 𝔟 labels. -/
theorem size_scale_codes (s : Scale) : #s.graphs.codes = boundingNumber :=
  s.graphs.cardinality_codes.trans cardinal_boundingIndex

variable (h : #I = boundingNumber)
include h

/-- A family with 𝔟 labels gives exactly 𝔟 points. -/
theorem cardinality_bounding : #A.Space = boundingNumber :=
  (A.cardinality_of_uncountable (uncountable_of_bounding h)).trans h

/-- When 𝔟 is ℵ₁ the space has cardinality ℵ₁. -/
theorem cardinality_aleph_one (hb : boundingNumber = ℵ₁) : #A.Space = ℵ₁ :=
  (A.cardinality_bounding h).trans hb

/-- When 𝔟 exceeds ℵ₁ the space does too. -/
theorem not_cardinality_aleph_one (hb : boundingNumber ≠ ℵ₁) : #A.Space ≠ ℵ₁ :=
  fun he ↦ hb ((A.cardinality_bounding h).symm.trans he)

/-- Under CH the space has cardinality continuum. -/
theorem cardinality_continuum (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : #A.Space = 𝔠 :=
  (A.cardinality_bounding h).trans (bounding_dominating_eq_of_ch hc).1

/-- Under CH the space is not smaller than continuum. -/
theorem not_cardinality_less (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ #A.Space < 𝔠 :=
  (A.cardinality_continuum h hc).ge.not_gt

/-- In the small bounding number case with large continuum the space has
cardinality strictly below continuum. -/
theorem cardinality_less (hb : boundingNumber = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #A.Space < 𝔠 :=
  (A.cardinality_aleph_one h hb).trans_lt (lt_of_le_of_ne aleph_one_le_continuum hc.symm)

/-- The small bounding number case with large continuum excludes size continuum. -/
theorem not_cardinality_continuum (hb : boundingNumber = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    #A.Space ≠ 𝔠 := (A.cardinality_less h hb hc).ne

/-- Under CH the tips have size continuum. -/
theorem closed_discrete_of_ch (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ E : Set A.Space, IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  A.closed_discrete_continuum (h.trans (bounding_dominating_eq_of_ch hc).1)

/-- A space smaller than continuum cannot contain a closed discrete set of
size continuum. -/
theorem no_closed_discrete_continuum (hb : boundingNumber = ℵ₁) (hc : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    ¬ ∃ E : Set A.Space, IsClosed E ∧ IsDiscrete E ∧ 𝔠 ≤ #E :=
  fun ⟨E, _, _, he⟩ ↦ (A.cardinality_less h hb hc).not_ge (he.trans (mk_set_le E))

end TopologyByExample.PsiPartitions.Data
