/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorPower
public import TopologyByExample.Theorems.BanachCK.PsiMartin

/-!
# Banach-valued functions on Ψ-spaces under Martin's axiom

The scalar isomorphism and square theorems under Martin's axiom hold
for every Banach coefficient space. This identifies all positive finite
powers on the compactifications of two families of the same size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal
open scoped ZeroAtInfty

namespace TopologyByExample.PsiSpace

open BanachCK

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {A B : Set (Set ℕ)} [Infinite A] [Infinite B]
  (hma : SetTheory.MartinsAxiomKappa (#A))
  (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)

include hma hA

/-- Isomorphism for functions vanishing at infinity on equally large families. -/
theorem nonempty_vector_equiv_of_ma (hB : CardinalCharacteristics.IsAlmostDisjointFamily B)
    (he : #A = #B) : Nonempty (C₀(PsiSpace A, E) ≃L[ℝ] C₀(PsiSpace B, E)) :=
  (nonempty_equiv_of_ma hma hA hB he).map (C0.vectorizeEquiv E)

/-- Isomorphism for continuous functions on the compactifications. -/
theorem nonempty_vector_onePoint_equiv_of_ma
    (hB : CardinalCharacteristics.IsAlmostDisjointFamily B) (he : #A = #B) :
    Nonempty (C(OnePoint (PsiSpace A), E) ≃L[ℝ] C(OnePoint (PsiSpace B), E)) :=
  (nonempty_onePoint_equiv_of_ma hma hA hB he).map (vectorizeEquiv E)

/-- The square isomorphism with arbitrary Banach coefficients. -/
theorem nonempty_vector_onePoint_equiv_prod_of_ma :
    let V := C(OnePoint (PsiSpace A), E)
    Nonempty (V ≃L[ℝ] (V × V)) :=
  (nonempty_onePoint_equiv_prod_of_ma hma hA).map (vectorizeSquareEquiv E)

/-- Any two positive finite powers are isomorphic, even across the two families. -/
theorem nonempty_vector_onePoint_equiv_powers_of_ma
    (hB : CardinalCharacteristics.IsAlmostDisjointFamily B) (he : #A = #B)
    (I J : Type*) [Finite I] [Nonempty I] [Finite J] [Nonempty J] :
    Nonempty ((I → C(OnePoint (PsiSpace A), E)) ≃L[ℝ] (J → C(OnePoint (PsiSpace B), E))) := by
  obtain ⟨a⟩ := nonempty_vector_onePoint_equiv_prod_of_ma E hma hA
  obtain ⟨b⟩ := nonempty_vector_onePoint_equiv_prod_of_ma E (he ▸ hma) hB
  obtain ⟨e⟩ := nonempty_vector_onePoint_equiv_of_ma E hma hA hB he
  exact ⟨(((nonempty_power_equiv_of_square a I).some.trans e).trans
    (nonempty_power_equiv_of_square b J).some.symm)⟩

end TopologyByExample.PsiSpace
