/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrdinalExamples

/-!
# Binary coherence on ordinal initial segments

Bergfalk's binary families on the initial segments of an ordinal satisfy a compatibility
condition up to finite disagreement. The question is whether every such family on `ω₂`
comes from a single choice of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.OpenProblems.CondensedTopology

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
