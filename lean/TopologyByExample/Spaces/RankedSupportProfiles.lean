/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportModel
public import TopologyByExample.Theorems.SparseCubeKernels
public import TopologyByExample.Theorems.SparseCubeLocal
public import TopologyByExample.Theorems.CountableBinaryProducts
public import TopologyByExample.Theorems.Refinements

/-!
# Covering and sequence properties of mixed products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSupports

namespace Mixed

variable {J : Type} (k : J → Bool)

/-- All the factors are zero-dimensional. -/
theorem zero : ZeroDimensionalSpace (Mixed k) := by
  have : ∀ j, ZeroDimensionalSpace ↥(rows (rule (k j))) :=
    fun _ ↦ zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  unfold Mixed
  infer_instance

/-- Symmetric difference works when every factor is the ideal. -/
theorem group (h : ∀ j, k j = true) : AdmitsTopologicalGroupStructure (Mixed k) := by
  rw [funext h]
  exact PolishSpaces.admitsTopologicalGroupStructure_of_addGroup (X := J → RankedIdeal.ring)

variable [Countable J]

/-- A clopen partition refines every open cover. -/
theorem ultra : UltraparacompactSpace (Mixed k) := by
  have := lindelof k
  have := zero k
  exact ultra_of_zero_lindelof

/-- For arbitrary mixed products the countable supports yield a W-group embedding. -/
theorem wgroup : EmbedsInWGroup (Mixed k) :=
  PointGames.binary_product (fun j ↦ rows (rule (k j))) (by
    rintro _ x ⟨a, _, rfl⟩
    exact (countable_supp a).mono fun d hd ↦ (code_true a d).mp hd)

/-- The closure of a countable subcover's centres still has a countable base. -/
theorem kernel (U : Mixed k → Set (Mixed k)) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ K : Set (Mixed k), IsClosed K ∧ SecondCountableTopology K ∧ ⋃ x ∈ K, U x = Set.univ := by
  have := lindelof k
  exact (model k).kernel U hu

variable [Nonempty J]

/-- Even a single factor has uncountably many coordinates. -/
theorem uncountable : Uncountable (Index k) := by
  constructor
  intro h
  exact aleph0_lt_continuum.not_ge ((index_card k).symm.trans_le (mk_le_aleph0_iff.mpr h))

/-- Cardinality, density and weight are all the continuum. -/
theorem sizes : #(Mixed k) = 𝔠 ∧ Cardinals.density (Mixed k) = 𝔠 ∧
    Cardinals.weight (Mixed k) = 𝔠 :=
  (model k).sizes (index_card k)

/-- The finite restrictions yield a base of cardinality at most continuum. -/
theorem weight : WeightAtMostContinuum (Mixed k) :=
  ⟨(Cardinals.weight_le_iff aleph0_le_continuum).mp (sizes k).2.2.le⟩

/-- There is an uncountable discrete subspace. -/
theorem not_spread : ¬ CountableSpread (Mixed k) := by
  have := uncountable k
  exact (model k).not_spread

/-- The point of empty supports is not a Gδ. -/
theorem not_gdelta : ¬∀ x : Mixed k, IsGδ ({x} : Set (Mixed k)) := by
  have := uncountable k
  exact (model k).not_gdelta

/-- No compact subset has interior. -/
theorem nowhere : NowhereLocallyCompactSpace (Mixed k) := by
  have := uncountable k
  exact (model k).nowhere

end Mixed

end TopologyByExample.RankedSupports
