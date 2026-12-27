/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.DerivedPowers
public import TopologyByExample.Theorems.BanachCK.PsiPermutations
public import TopologyByExample.Theorems.BanachCK.BanachStonePsi

/-!
# Isometry types determined by almost disjoint families

The real C₀ spaces are isometric precisely for families related by a
permutation modulo finite changes, and the same classification holds
after compactifying infinite families. Isometric embeddings of powers
recover an inequality of multiplicities even across distinct families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal
open scoped ZeroAtInfty

namespace TopologyByExample.PsiSpace

open BanachCK

variable {A B : Set (Set ℕ)} (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
  (hb : CardinalCharacteristics.IsAlmostDisjointFamily B)

include ha hb

/-- Metric isometries of C₀ detect exactly permutation equivalence. -/
theorem nonempty_isometryEquiv_iff_permutation :
    Nonempty (C₀(PsiSpace A, ℝ) ≃ᵢ C₀(PsiSpace B, ℝ)) ↔ PermutationEquivalent A B := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have : T2Space (PsiSpace B) := t2Space hb.2
  exact C0.nonempty_isometryEquiv_iff_homeomorph.trans
    (nonempty_homeomorph_iff_permutation ha.1 hb.1)

variable [Infinite A] [Infinite B]

/-- Compactification of both infinite families gives the same isometry criterion. -/
theorem nonempty_isometryEquiv_onePoint_iff_permutation :
    Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃ᵢ C(OnePoint (PsiSpace B), ℝ)) ↔
      PermutationEquivalent A B := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have : T2Space (PsiSpace B) := t2Space hb.2
  exact nonempty_isometryEquiv_iff_homeomorph.trans
    ((nonempty_homeomorph_onePoint_iff ha.1 hb.1).trans
      (nonempty_homeomorph_iff_permutation ha.1 hb.1))

/-- Isometric embeddings of powers cannot decrease the exponent,
even when the almost disjoint families differ. -/
theorem card_le_of_linearIsometry_onePoint {I J : Type*} [Fintype I] [Fintype J]
    (T : (I → C(OnePoint (PsiSpace A), ℝ)) →ₗᵢ[ℝ] (J → C(OnePoint (PsiSpace B), ℝ))) :
    Fintype.card I ≤ Fintype.card J := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have : T2Space (PsiSpace B) := t2Space hb.2
  exact card_le_of_singleton_derived T (second_derived_onePoint ha.1) (second_derived_onePoint hb.1)

/-- Under Martin's axiom, equal cardinality suffices for an isomorphism.
An isometry still requires permutation equivalence. -/
theorem compare_isometric_onePoint_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (he : #A = #B) :
    let E := C(OnePoint (PsiSpace A), ℝ)
    let F := C(OnePoint (PsiSpace B), ℝ)
    Nonempty (E ≃L[ℝ] F) ∧ (Nonempty (E ≃ᵢ F) ↔ PermutationEquivalent A B) :=
  ⟨nonempty_onePoint_equiv_of_ma hma ha hb he,
    nonempty_isometryEquiv_onePoint_iff_permutation ha hb⟩

/-- Under Martin's axiom even powers with different exponents are linearly
isomorphic across the two families, though the larger never embeds isometrically
and linearly into the smaller. -/
theorem compare_distinct_powers_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (he : #A = #B) (I J : Type*) [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    (hlt : Fintype.card J < Fintype.card I) :
    let E := I → C(OnePoint (PsiSpace A), ℝ)
    let F := J → C(OnePoint (PsiSpace B), ℝ)
    Nonempty (E ≃L[ℝ] F) ∧ ¬ Nonempty (E →ₗᵢ[ℝ] F) :=
  ⟨nonempty_vector_onePoint_equiv_powers_of_ma ℝ hma ha hb he I J,
    fun ⟨T⟩ ↦ hlt.not_ge (card_le_of_linearIsometry_onePoint ha hb T)⟩

end TopologyByExample.PsiSpace
