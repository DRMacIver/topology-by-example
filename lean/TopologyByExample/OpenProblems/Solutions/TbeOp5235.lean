/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.WithTopology

/-!
# TBE-OP-5235: normal, not comp normal, LPC, 1st cnt, not separable, Lindelöf, not σ-compact

We prove the row using `OpenExtension (WithDiscreteTopology ℝ) ⊕ ((ℕ → ℝ) × Prop)`. Both summands
are normal, first countable, Lindelöf, and locally path connected. The first summand is not
separable (containing an uncountable discrete open subspace), and the second summand is neither
completely normal nor σ-compact (`ℕ → ℝ` is Baire, Hausdorff, and nowhere locally compact). A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5235

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5235 holds: `OpenExtension (WithDiscreteTopology ℝ) ⊕ ((ℕ → ℝ) × Prop)` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x107NormalAndNotCompletelyNormalAndLocallyPathConneHCDEA7A := by
  have : NormalSpace ((ℕ → ℝ) × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : FirstCountableTopology (OpenExtension (WithDiscreteTopology ℝ)) :=
    OpenExtension.firstCountableTopology_iff.2 inferInstance
  have : LocallyPathConnectedSpace (OpenExtension (WithDiscreteTopology ℝ)) :=
    OpenExtension.locallyPathConnectedSpace_iff.2 inferInstance
  have hnotSep : ¬TopologicalSpace.SeparableSpace (OpenExtension (WithDiscreteTopology ℝ)) :=
    fun h ↦ by
      have hsep : TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ) :=
        OpenExtension.separableSpace_iff.1 h
      obtain ⟨D, hDcnt, hDdense⟩ := hsep.exists_countable_dense
      have huniv : D = Set.univ := Set.eq_univ_of_forall fun x ↦ by
        obtain ⟨y, hyx, hyD⟩ := hDdense.inter_open_nonempty {x} (isOpen_discrete _)
          (Set.singleton_nonempty x)
        exact Set.mem_singleton_iff.1 hyx ▸ hyD
      have : Countable (WithDiscreteTopology ℝ) := Set.countable_univ_iff.1 (by rwa [← huniv])
      have : Countable ℝ := (WithTopology.equiv ℝ ⊥).symm.injective.countable
      exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  refine ⟨OpenExtension (WithDiscreteTopology ℝ) ⊕ ((ℕ → ℝ) × Prop), inferInstance,
    fun h ↦ not_completelyNormalSpace_prod_prop_of_t1_connected (X := ℕ → ℝ)
      (completelyNormalSpace_sum_iff.1 h).2,
    firstCountableTopology_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyPathConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotSep (TopologicalSpace.separableSpace_sum_iff.1 h).1,
    fun h ↦ hnotSigma (sigmaCompactSpace_prod_iff.1 (sigmaCompactSpace_sum_iff.1 h).2).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5235
