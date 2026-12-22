/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCircleDetection
public import TopologyByExample.Theorems.WeakNoCircle
public import TopologyByExample.Theorems.QuotientDimensionOne
import all TopologyByExample.Theorems.QuotientDimensionOne
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.CWCompact1D

/-!
# Detecting circles by homology without normality

In dimension at most one, embedded circles in a weak Hausdorff space
are detected by homology on compact subspaces. This gives a criterion
for finiteness of every fundamental group. Passing to the Kolmogorov
quotient also gives the criterion for preregular spaces, where one must
distinguish embeddings from arbitrary continuous injections.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace DendriteCriteria

variable [WeakHausdorffSpace X] [DimAtMostOneSpace X]

/-- In dimension at most one, vanishing first homology gives finite
fundamental groups at all basepoints. -/
theorem weak_finite_of_trivial [h : TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_pi_of_weak_no_circle (PolishSpaces.weak_no_circle_of_vanishing ℤ h.out)

/-- Vanishing of rational homology also suffices. -/
theorem weak_finite_of_rational [h : RationallyAcyclicSpace X] :
    FiniteFundamentalGroupSpace X :=
  finite_pi_of_weak_no_circle (PolishSpaces.weak_no_circle_of_vanishing ℚ (h.vanish 1 le_rfl))

/-- The circle test for first homology in a weak Hausdorff space. -/
theorem weak_trivial_iff : TrivialFirstHomologySpace X ↔ NoSimpleClosedCurve X := by
  refine ⟨fun h ↦ PolishSpaces.weak_no_circle_of_vanishing ℤ h.out, fun h ↦ ?_⟩
  have := finite_pi_of_weak_no_circle h
  have := MonotoneLight.torsionFree (X := X)
  exact HighLeverage.finiteFundamentalGroup_torsionFreeFundamentalGroup_implies_trivialFirstHomology

end DendriteCriteria

namespace KolmogorovQuotient

/-- Vanishing first integral homology passes both ways through the quotient. -/
theorem trivialFirstHomologySpace_iff :
    TrivialFirstHomologySpace (SeparationQuotient X) ↔ TrivialFirstHomologySpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  exact (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e).symm

/-- Finiteness of fundamental groups passes both ways through the quotient. -/
theorem finiteFundamentalGroupSpace_iff :
    FiniteFundamentalGroupSpace (SeparationQuotient X) ↔ FiniteFundamentalGroupSpace X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  constructor
  · exact fun h ↦ ⟨fun x ↦ by
      have := h.out (e x)
      exact Finite.of_injective _ (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).injective⟩
  · exact fun h ↦ ⟨fun x ↦ by
      have := h.out (e.symm x)
      exact Finite.of_injective _
        (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e.symm x).injective⟩

/-- A circle embeds in a space precisely when it embeds in the Kolmogorov
quotient, which is Hausdorff in the preregular case. -/
theorem no_circle_iff [R1Space X] :
    NoSimpleClosedCurve (SeparationQuotient X) ↔ ∀ f : C(Circle, X), ¬ IsEmbedding f := by
  constructor
  · intro h f hf
    apply h ⟨SeparationQuotient.mk ∘ f, SeparationQuotient.continuous_mk.comp f.continuous⟩
    exact fun _ _ he ↦ Inseparable.eq
      (hf.isInducing.inseparable_iff.mp (SeparationQuotient.mk_eq_mk.mp he))
  · intro h f hf
    exact h ⟨mkSection ∘ f, continuous_mkSection.comp f.continuous⟩
      (isEmbedding_mkSection.comp (f.continuous.isClosedEmbedding hf).isEmbedding)

variable [R1Space X] [DimAtMostOneSpace X]

/-- A preregular space of dimension at most one with vanishing first homology
has finite fundamental groups. -/
theorem r1_finite_of_trivial [h : TrivialFirstHomologySpace X] :
    FiniteFundamentalGroupSpace X := by
  have := quotient_weak (X := X)
  have := quotient_dim (X := X)
  have := trivialFirstHomologySpace_iff.mpr h
  exact finiteFundamentalGroupSpace_iff.mp DendriteCriteria.weak_finite_of_trivial

/-- Rational acyclicity gives the same finiteness criterion. -/
theorem r1_finite_of_rational [h : RationallyAcyclicSpace X] :
    FiniteFundamentalGroupSpace X := by
  have := quotient_weak (X := X)
  have := quotient_dim (X := X)
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  have := (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h
  exact finiteFundamentalGroupSpace_iff.mp DendriteCriteria.weak_finite_of_rational

/-- For a preregular space, the circle test concerns embedded circles. -/
theorem r1_trivial_iff :
    TrivialFirstHomologySpace X ↔ ∀ f : C(Circle, X), ¬ IsEmbedding f := by
  have := quotient_weak (X := X)
  have := quotient_dim (X := X)
  exact trivialFirstHomologySpace_iff.symm.trans
    (DendriteCriteria.weak_trivial_iff.trans no_circle_iff)

end KolmogorovQuotient

end TopologyByExample
