/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5243: T1, not Urysohn, connected, not path conn, 1st cnt, not sep, Lindelöf, not σ-compact

We prove the row using `(LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare`. All three factors
are T1, connected, and first countable; `LineWithOrigins Bool × (ℕ → ℝ)` is second countable hence
Lindelöf, and multiplying by the compact `LexicographicSquare` preserves Lindelöfness. The first
factor is not T2 (hence not Urysohn), the second is not σ-compact, and the third is neither
separable nor path connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5243

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5243 holds: `(LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA8x115T1AndNotUrysohnAndConnectedAndNotPathConnectedAH9489FB := by
  have : T1Space (LineWithOrigins Bool) := LineWithOrigins.t1Space
  have : FirstCountableTopology (LineWithOrigins Bool) := LineWithOrigins.firstCountableTopology
  have : SecondCountableTopology (LineWithOrigins Bool) :=
    LineWithOrigins.secondCountableTopology
  have : PathPreconnectedSpace (LineWithOrigins Bool) := LineWithOrigins.pathPreconnectedSpace
  have : PreconnectedSpace (LineWithOrigins Bool) := inferInstance
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  refine ⟨(LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare, inferInstance,
    inferInstance, inferInstance,
    inferInstance,
    fun h ↦ LexicographicSquare.not_pathPreconnectedSpace (pathPreconnectedSpace_prod_iff.1 h).2,
    fun h ↦ LexicographicSquare.not_separableSpace
      (separableSpace_of_prod_right (X := LineWithOrigins Bool × (ℕ → ℝ))),
    fun h ↦ hnotSigma (sigmaCompactSpace_prod_iff.1 (sigmaCompactSpace_prod_iff.1 h).1).2,
    inferInstance,
    fun _ ↦ LineWithOrigins.not_t2Space (I := Bool) (t2Space_prod_iff.1 (t2Space_prod_iff.1
      (inferInstance : T2Space ((LineWithOrigins Bool × (ℕ → ℝ)) × LexicographicSquare))).1).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5243
