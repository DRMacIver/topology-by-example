/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneFinite
public import TopologyByExample.Theorems.BanachCK.BanachStoneSums
public import TopologyByExample.Theorems.BanachCK.PsiHomeomorph
public import TopologyByExample.Theorems.BanachCK.TensorPsi

/-!
# Isometric obstructions for function spaces on Ψ-spaces

For every infinite almost disjoint family, compactification changes
the isometry type but preserves the isomorphism type. Under Martin's
axiom, the positive finite powers on the compactification also have a
single linear isomorphism type, while their isometry types are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal
open scoped ZeroAtInfty

namespace TopologyByExample.PsiSpace

open Banach BanachCK

variable {A : Set (Set ℕ)} (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)

include ha in
/-- In ZFC the powers are bi-Lipschitz equivalent, with linearly isometric
duals, while isometric embeddings recover their multiplicities. -/
theorem compare_isometric_powers (I J : Type*) [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] :
    let E := I → C(OnePoint (PsiSpace A), ℝ)
    let F := J → C(OnePoint (PsiSpace A), ℝ)
    BiLipschitzEquivalent E F ∧ Nonempty ((E →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (F →L[ℝ] ℝ)) ∧
      (Nonempty (E →ₗᵢ[ℝ] F) ↔ Fintype.card I ≤ Fintype.card J) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have := finiteRank_onePoint A
  have := infinite_onePoint A
  exact compare_powers_of_finiteRank _ I J

variable [Infinite A]

/-- An infinite set of added points prevents compactness. -/
theorem noncompactSpace_of_infinite (A : Set (Set ℕ)) [Infinite A] :
    NoncompactSpace (PsiSpace A) := by
  apply not_compactSpace_iff.mp
  intro hc
  obtain ⟨s, hs, -⟩ := compact_cover (A := A) isCompact_univ
  exact Set.infinite_univ (s.finite_toSet.subset fun a _ ↦ hs a (Set.mem_univ _))

include ha

/-- Compactifying an infinite almost disjoint family preserves the
linear isomorphism type of the real C₀ space but changes its isometry type. -/
theorem compare_isometric_compactification :
    Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃L[ℝ] C₀(PsiSpace A, ℝ)) ∧
      ¬ Nonempty (C(OnePoint (PsiSpace A), ℝ) ≃ᵢ C₀(PsiSpace A, ℝ)) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  obtain ⟨a⟩ := ‹Infinite A›.nonempty
  exact ⟨nonempty_onePoint_equiv ha.2 a (ha.1 a a.property),
    not_isometryEquiv_zeroAtInfty (not_compactSpace_iff.mpr (noncompactSpace_of_infinite A))⟩

/-- Under Martin's axiom the positive powers are linearly isomorphic.
Equality of exponents remains necessary and sufficient for isometry. -/
theorem compare_isometric_powers_of_ma (hma : SetTheory.MartinsAxiomKappa (#A))
    (I J : Type*) [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] :
    let E := I → C(OnePoint (PsiSpace A), ℝ)
    let F := J → C(OnePoint (PsiSpace A), ℝ)
    Nonempty (E ≃L[ℝ] F) ∧ (Nonempty (E ≃ᵢ F) ↔ Fintype.card I = Fintype.card J) := by
  have : T2Space (PsiSpace A) := t2Space ha.2
  have := finiteRank_onePoint A
  have : ScatteredSpace (OnePoint (PsiSpace A)) :=
    scatteredSpace_of_finiteCantorBendixsonRankSpace
  exact ⟨nonempty_vector_onePoint_equiv_powers_of_ma ℝ hma ha ha rfl I J,
    nonempty_isometryEquiv_powers_iff⟩

end TopologyByExample.PsiSpace
