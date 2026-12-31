/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.OrdinalExamples

/-!
# Binary gluing on deleted Fort cubes and ordinal initial segments

Schachner's coordinate cover gives a problem about clopens on overlaps. Bergfalk's
binary families use a similar compatibility condition up to finite disagreement.
The propositions below express the underlying mathematical assertions. In the
consistency questions the requested directions are recorded with each assertion.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal OnePoint Set

namespace TopologyByExample.OpenProblems.CondensedTopology

/-- The product of three one-point compactifications of discrete spaces, with the
all-infinity point removed. Each factor can have a different cardinality. -/
abbrev MixedDeletedFortCube (κ : Fin 3 → Cardinal.{0}) :=
  {x : (i : Fin 3) → OnePoint (WithDiscreteTopology (InitialOrdinal (κ i))) //
    ∃ i, x i ≠ ∞}

/-- The coordinate chart in which the `i`th coordinate avoids infinity. -/
def fortChart (κ : Fin 3 → Cardinal.{0}) (i : Fin 3) : Set (MixedDeletedFortCube κ) :=
  {x | x.val i ≠ ∞}

/-- An ambient subset contained in `U` and clopen in its subspace topology. -/
def ClopenIn {X : Type*} [TopologicalSpace X] (U C : Set X) : Prop :=
  C ⊆ U ∧ IsClopen ((Subtype.val : U → X) ⁻¹' C)

/-- Every choice of transition clopens of even parity on the triple overlap
comes from changing the labels on a clopen subset of each chart.
This is the clopen formulation of Schachner, arXiv:2602.02976, Proposition 2.4
in degree one with three factors. -/
def FortCubeClopenGluing (κ : Fin 3 → Cardinal.{0}) : Prop :=
  let U := fortChart κ
  let T := U 0 ∩ U 1 ∩ U 2
  ∀ C₀₁ C₀₂ C₁₂ : Set (MixedDeletedFortCube κ),
    ClopenIn (U 0 ∩ U 1) C₀₁ → ClopenIn (U 0 ∩ U 2) C₀₂ → ClopenIn (U 1 ∩ U 2) C₁₂ →
    symmDiff C₀₁ C₀₂ ∩ T = C₁₂ ∩ T →
    ∃ B : Fin 3 → Set (MixedDeletedFortCube κ), (∀ i, ClopenIn (U i) (B i)) ∧
      C₀₁ = symmDiff (B 0) (B 1) ∩ (U 0 ∩ U 1) ∧
      C₀₂ = symmDiff (B 0) (B 2) ∩ (U 0 ∩ U 2) ∧
      C₁₂ = symmDiff (B 1) (B 2) ∩ (U 1 ∩ U 2)

/-- Schachner, arXiv:2602.02976, Question 6.2, first tuple.
Is gluing consistent for `(ℵ₁, ℵ₂, ℵ₂)`? Is its failure consistent? -/
def FortCubeGluing122 : Prop :=
  FortCubeClopenGluing ![aleph 1, aleph 2, aleph 2]

/-- Schachner, arXiv:2602.02976, Question 6.2, second tuple.
Is gluing consistent for `(ℵ₂, ℵ₂, ℵ₂)`? Is its failure consistent? -/
def FortCubeGluing222 : Prop :=
  FortCubeClopenGluing ![aleph 2, aleph 2, aleph 2]

/-- Schachner, arXiv:2602.02976, Question 6.2, third tuple.
Is gluing consistent for `(ℵ₁, ℵ₂, ℵ₃)`? The paper records consistency of
nonvanishing for this tuple when `2 ^ ℵ₁ ≥ ℵ₃`. -/
def FortCubeGluing123 : Prop :=
  FortCubeClopenGluing ![aleph 1, aleph 2, aleph 3]

/-- A binary function on the smaller initial segment for every increasing pair.
Addition on `Fin 2` is modulo two. -/
abbrev BinaryPairFamily (ι : Type*) [LinearOrder ι] :=
  ∀ a b : ι, a < b → Iio a → Fin 2

/-- For each triple the sum of two restrictions agrees with the third function
outside a finite subset of the smallest initial segment. -/
def IsBinaryTwoCoherent {ι : Type*} [LinearOrder ι] (f : BinaryPairFamily ι) : Prop :=
  ∀ (a b c : ι) (hab : a < b) (hbc : b < c),
    {x : Iio a | f a b hab x + f b c hbc (inclusion (Iio_subset_Iio hab.le) x) ≠
      f a c (hab.trans hbc) x}.Finite

/-- A single choice of labels on the initial segments recovers every pair's
function up to an exceptional finite set that may depend on the pair. -/
def IsBinaryTwoTrivial {ι : Type*} [LinearOrder ι] (f : BinaryPairFamily ι) : Prop :=
  ∃ g : (a : ι) → Iio a → Fin 2, ∀ (a b : ι) (hab : a < b),
    {x : Iio a | f a b hab x ≠ g a x + g b (inclusion (Iio_subset_Iio hab.le) x)}.Finite

/-- Does ZFC prove that a nontrivial binary 2-coherent family exists on `ω₂`?
Bergfalk, arXiv:2410.00607, Question 11.2, asks about both integer and binary
coefficients for each fixed degree greater than one. This is the binary case in
degree two, using arXiv:2008.03386, Definition 7.1 and Theorem 7.2.
Bergfalk and Lambie-Hanson obtain nonvanishing under `V = L`
(arXiv:1902.02736, Corollary 3.27). -/
def NontrivialBinaryTwoCoherentOmegaTwo : Prop :=
  ∃ f : BinaryPairFamily (InitialOrdinal (aleph 2)), IsBinaryTwoCoherent f ∧ ¬ IsBinaryTwoTrivial f

end TopologyByExample.OpenProblems.CondensedTopology
