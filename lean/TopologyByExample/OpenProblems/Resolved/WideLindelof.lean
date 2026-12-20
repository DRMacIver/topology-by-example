/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.WideLindelof
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants

/-!
# A regular hereditarily Lindelöf space of large weight under CH

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-2547. The row space witnesses the consistency direction. -/
theorem wideLindelof (ch : continuum.{0} = ℵ₁) :
    PearlTopologyProceedings2.RudinC3RegularHereditarilyLindelofWeightGtC := by
  let X := WideLindelof.Space ch
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  apply lt_of_not_ge
  intro h
  have hne : {κ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, he⟩ := csInf_mem hne
  exact WideLindelof.large ch ⟨B, hb, he.le.trans h⟩

/-- TBE-OP-8057. Regular hereditary Lindelöfness gives perfect normality. -/
theorem widePerfect (ch : continuum.{0} = ℵ₁) : FrontierMined.Curated100Frontier8057 :=
  ⟨WideLindelof.Space ch, inferInstance, inferInstance,
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace, WideLindelof.large ch⟩

/-- TBE-OP-8164. The row space is fully T₄. -/
theorem wideFullyT4 (ch : continuum.{0} = ℵ₁) : FrontierMined.Curated100Frontier8164 := by
  have : ParacompactSpace (WideLindelof.Space ch) :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  refine ⟨WideLindelof.Space ch, inferInstance, ⟨?_, inferInstance⟩, inferInstance,
    WideLindelof.large ch⟩
  have : PerfectlyNormalSpace (WideLindelof.Space ch) :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

/-- TBE-OP-9001. The same space is semiregular. -/
theorem wideSemiregular (ch : continuum.{0} = ℵ₁) : FrontierMined.Curated100Frontier9001 :=
  ⟨WideLindelof.Space ch, inferInstance, inferInstance, inferInstance, WideLindelof.large ch⟩

end TopologyByExample.OpenProblems.Resolved
