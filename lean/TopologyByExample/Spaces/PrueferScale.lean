/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.Spaces.PrueferCrossing
public import TopologyByExample.Spaces.PrueferDevelopment
public import TopologyByExample.Spaces.PrueferPseudo
public import TopologyByExample.Spaces.PsiScale
public import TopologyByExample.Spaces.PsiFullTree
public import TopologyByExample.Spaces.PsiCodes

/-!
# Prüfer surfaces on real copies of graph codes

The binary characteristic functions of the graphs of a bounding scale
give an uncountable λ-set in the Cantor space. On the real axis this
produces a pseudonormal nonmetrizable Moore surface.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace Cardinal CardinalCharacteristics PsiPartitions

/-- Place a family of binary sequences on the axis using ternary Cantor digits. -/
def cantorMap (T : Set Bits) (x : T) : ℝ :=
  (cantorSetHomeomorphNatToBool.symm x.val).val

/-- The Cantor copy of a set of binary sequences. -/
def cantorCopy (T : Set Bits) : Set ℝ := range (cantorMap T)

/-- Passing to the real axis preserves the topology on the chosen subset. -/
theorem isEmbedding_cantorMap (T : Set Bits) : IsEmbedding (cantorMap T) :=
  IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp IsEmbedding.subtypeVal)

/-- The Cantor copy has one centre per sequence. -/
theorem cardinality_cantorCopy (T : Set Bits) : #(cantorCopy T) = #T :=
  mk_range_eq _ (isEmbedding_cantorMap T).injective

/-- The Cantor copy and the original sequence space have the same λ-set property. -/
theorem lambda_cantorCopy (T : Set Bits) : Lambda (cantorCopy T) ↔ LambdaSet T := by
  let e : T ≃ₜ cantorCopy T := (isEmbedding_cantorMap T).toHomeomorph
  constructor
  · intro h S hs
    have hg := (h (e '' S) (hs.image e)).preimage e.continuous
    rwa [preimage_image_eq _ e.injective] at hg
  intro h S hs
  have hg := (h (e.symm '' S) (hs.image e.symm)).preimage e.symm.continuous
  rwa [preimage_image_eq _ e.symm.injective] at hg

/-- The axis set obtained from the characteristic functions of the graphs
of a bounding scale. -/
def scaleCentres (s : Scale) : Set ℝ := cantorCopy s.graphs.codes

/-- The graph codes give a λ-set of cardinality 𝔟 on the real line. -/
theorem scaleCentres_profile (s : Scale) :
    Lambda (scaleCentres s) ∧ #(scaleCentres s) = boundingNumber :=
  ⟨(lambda_cantorCopy _).mpr (s.graphs.lambdaSet s.countablySeparated),
    (cardinality_cantorCopy _).trans (s.graphs.cardinality_codes.trans cardinal_boundingIndex)⟩

/-- A fixed λ-set of uncountable cardinality for the nonmetrizable example. -/
def scaleExample : Set ℝ := scaleCentres Scale.exampleScale

/-- The example is a λ-set. -/
theorem lambda_example : Lambda scaleExample := (scaleCentres_profile _).1

/-- The example has exactly 𝔟 centres. -/
theorem cardinality_example : #scaleExample = boundingNumber := (scaleCentres_profile _).2

/-- The bounding number is uncountable. -/
theorem uncountable_of_bounding {A : Set ℝ} (h : #A = boundingNumber) : ¬A.Countable :=
  fun hc ↦ (aleph0_lt_boundingNumber.trans_eq h.symm).not_ge
    (le_aleph0_iff_set_countable.mpr hc)

/-- The Prüfer surface over any uncountable λ-set refutes metrizability
of locally compact, locally connected, pseudonormal Moore spaces. -/
theorem counterexample {A : Set ℝ} (hu : ¬A.Countable) (hl : Lambda A) :
    Develop.Moore (Space A) ∧ LocallyCompactSpace (Space A) ∧ LocallyConnectedSpace (Space A) ∧
      PseudonormalSpace (Space A) ∧ ¬MetrizableSpace (Space A) := by
  have := locallyPathConnected A
  exact ⟨moore A, locallyCompact A, inferInstance, pseudonormalSpace_iff.mpr hl,
    mt metrizableSpace_iff.mp hu⟩

/-- Taking the Cantor copy of all binary sequences gives continuum many
centres, with failure of the λ-set property. -/
theorem fullCantor_profile : #(cantorCopy univ) = 𝔠 ∧ ¬ Lambda (cantorCopy univ) :=
  ⟨(cardinality_cantorCopy _).trans cardinality_fullTree,
    mt (lambda_cantorCopy _).mp not_lambdaSet_univ⟩

end TopologyByExample.Pruefer
