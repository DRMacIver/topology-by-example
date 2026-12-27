/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FewPowers
public import TopologyByExample.Theorems.BanachCK.PsiSeparable
import TopologyByExample.OpenProblems.Resolved.BanachMartinAnswers
import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2Part02
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# A ZFC example distinguishing all finite powers of a continuous function space

Apply the scalar plus separable-range criterion to the uncountable
almost disjoint family supplied by the solution of TBE-OP-0752.
No cardinal bound below the continuum is imposed on this example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set Topology TopologicalSpace BanachCK Banach

/-- The example from TBE-OP-0752 has scalar plus separable-range operators. -/
public theorem exists_psi_scalar_plus_separable :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ ¬Countable A ∧
      HasScalarPlusSeparableOperators ℝ C(OnePoint (PsiSpace A), ℝ) := by
  obtain ⟨A, K, _, p, ha, hu, _, _, he, ho⟩ := TbeOp0752.proved
  obtain ⟨e⟩ := homeo_compactification he
  refine ⟨A, ha, fun h ↦ hu (countable_coe_iff.mp h), ?_⟩
  have h : HasScalarPlusSeparableOperators ℝ C(K, ℝ) := by
    have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
    have : SecondCountableTopology (OnePoint ℕ) :=
      secondCountableTopology_of_countable_of_locallyCompact_of_t2
    intro T
    obtain ⟨c, i, hi, -, hr⟩ := ho T (boundedLinearCK T)
    refine ⟨c, (isSeparable_range (continuousLinearMap hi).continuous).mono ?_⟩
    rintro _ ⟨f, rfl⟩
    obtain ⟨g, hg⟩ := hr f
    refine ⟨g, ContinuousMap.ext fun x ↦ ?_⟩
    exact (sub_eq_iff_eq_add'.mpr (hg x)).symm
  exact h.of_equiv (compEquiv e)

/-- In ZFC there is a compactified Ψ-space on which no linear embedding
decreases the number of factors and no dense-range bounded linear map
increases it. Thus all finite powers are mutually non-isomorphic. -/
public theorem exists_psi_distinct_finite_powers :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧ ¬Countable A ∧
      let E := C(OnePoint (PsiSpace A), ℝ)
      ∀ m n : ℕ, (∀ T : (Fin m → E) →L[ℝ] (Fin n → E),
        (IsEmbedding T → m ≤ n) ∧ (DenseRange T → n ≤ m)) ∧
        (Nonempty ((Fin m → E) ≃L[ℝ] (Fin n → E)) ↔ m = n) := by
  obtain ⟨A, ha, hu, h⟩ := exists_psi_scalar_plus_separable
  have : T2Space (PsiSpace A) := PsiSpace.t2Space ha.2
  have hn : ¬SeparableSpace C(OnePoint (PsiSpace A), ℝ) :=
    fun hs ↦ hu (PsiSpace.separableSpace_onePoint_iff_countable.mp hs)
  refine ⟨A, ha, hu, fun m n ↦ ⟨fun T ↦ ⟨fun ht ↦ ?_, fun ht ↦ ?_⟩, ?_⟩⟩
  · simpa only [Fintype.card_fin] using h.card_le_of_isEmbedding hn T ht
  · simpa only [Fintype.card_fin] using h.card_le_of_denseRange hn T ht
  constructor
  · rintro ⟨e⟩
    simpa only [Fintype.card_fin] using h.card_eq_of_equiv hn e
  rintro rfl
  exact ⟨ContinuousLinearEquiv.refl _ _⟩

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
