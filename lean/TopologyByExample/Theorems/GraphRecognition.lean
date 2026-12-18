/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphRank
public import TopologyByExample.Theorems.CurveRankAbelian
import all TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.PeanoRecognitionExtraCircle

/-!
# Recognising finite graphs and circles in the absence of cut points

The two alternatives on the ambient space give compact models of dimension
at most one for finite families of paths, homotopies and chains. The conclusion
concerns the topology of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.GraphRecognition

open CurveRank PolishSpaces CWComplexes

variable {X : Type*} [TopologicalSpace X] [Nontrivial X] [PreconnectedSpace X]
  [LocallyPathConnectedSpace X]

/-- Four sufficient conditions for the finite graph conclusion. -/
theorem graph_of_alternatives (ht : Test X) (hc : ¬HasCutPoint X)
    (h : FinitelyGeneratedFundamentalGroupSpace X ∨ FinitelyGeneratedHomologySpace X ∨
      EulerCharacteristicZeroSpace X ∨ AbelianFundamentalGroupSpace X) :
    ∃ G : FinGraph, Nonempty (X ≃ₜ G.Space) := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  apply finiteGraph ht hc
  rcases h with h | h | h | h
  · have := fg_first_of_fg_pi (X := X)
    exact bound ht ℤ
  · have := h.fg 1
    exact bound ht ℤ
  · obtain ⟨_, _, hfg, _⟩ := h.out
    have := hfg 1
    exact bound ht ℚ
  · exact bound_of_unique fun e f he hf ↦
      equal_of_abelian ht e f he hf (PathConnectedSpace.joined _ _)

/-- The two rank-one tests give a circle, even without an ambient Hausdorff assumption. -/
theorem circle_of_alternatives (ht : Test X) (hc : ¬HasCutPoint X)
    (h : AbelianFundamentalGroupSpace X ∨ EulerCharacteristicZeroSpace X) :
    Nonempty (X ≃ₜ Circle) := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have huniq : ∀ e f : C(Circle, X), Injective e → Injective f → range e = range f := by
    intro e f he hf
    rcases h with ha | hχ
    · exact equal_of_abelian ht e f he hf (PathConnectedSpace.joined _ _)
    · exact equal_of_euler ht e f he hf
  obtain ⟨G, ⟨g⟩⟩ := finiteGraph ht hc (bound_of_unique huniq)
  have : T2Space X := g.isEmbedding.t2Space
  obtain ⟨e, he⟩ := contains_circle_of_no_cutPoint hc
  have hs : Surjective e := by
    by_contra hn
    obtain ⟨f, hf, hne, -⟩ := extra_circle hc e he hn
    exact hne (huniq f e hf he).subset
  let b := Equiv.ofBijective e ⟨he, hs⟩
  exact ⟨(e.continuous.homeoOfEquivCompactToT2 (f := b)).symm⟩

private theorem compactCW (ht : Test X) (hc : ¬HasCutPoint X)
    (h : FinitelyGeneratedFundamentalGroupSpace X ∨ FinitelyGeneratedHomologySpace X) :
    CompactSpace X ∧ CWComplexSpace X := by
  obtain ⟨G, ⟨e⟩⟩ := graph_of_alternatives ht hc (h.imp_right Or.inl)
  have := G.cwComplexSpace
  exact ⟨e.symm.compactSpace, cwComplexSpace_of_homeomorph e.symm⟩

section Weak

variable [WeakHausdorffSpace X] [DimAtMostOneSpace X]

/-- Finite generation of the fundamental group gives compactness. -/
theorem weak_pi_compact [FinitelyGeneratedFundamentalGroupSpace X] (hc : ¬HasCutPoint X) :
    CompactSpace X := (compactCW of_weak hc (.inl inferInstance)).1

/-- Finite generation of the fundamental group gives a CW structure. -/
theorem weak_pi_cw [FinitelyGeneratedFundamentalGroupSpace X] (hc : ¬HasCutPoint X) :
    CWComplexSpace X := (compactCW of_weak hc (.inl inferInstance)).2

/-- Finite generation of homology gives compactness. -/
theorem weak_homology_compact [FinitelyGeneratedHomologySpace X] (hc : ¬HasCutPoint X) :
    CompactSpace X := (compactCW of_weak hc (.inr inferInstance)).1

/-- Finite generation of homology gives a CW structure. -/
theorem weak_homology_cw [FinitelyGeneratedHomologySpace X] (hc : ¬HasCutPoint X) :
    CWComplexSpace X := (compactCW of_weak hc (.inr inferInstance)).2

/-- An abelian fundamental group suffices to recognise the circle. -/
theorem weak_abelian_circle [AbelianFundamentalGroupSpace X] (hc : ¬HasCutPoint X) :
    Nonempty (X ≃ₜ Circle) := circle_of_alternatives of_weak hc (.inl inferInstance)

/-- Euler characteristic zero suffices to recognise the circle. -/
theorem weak_euler_circle [EulerCharacteristicZeroSpace X] (hc : ¬HasCutPoint X) :
    Nonempty (X ≃ₜ Circle) := circle_of_alternatives of_weak hc (.inr inferInstance)

end Weak

section Dispersion

variable [UniqueSequentialLimitsSpace X] [HasCountableDispersionSet X]

/-- Finite generation of the fundamental group gives compactness. -/
theorem dispersion_pi_compact [FinitelyGeneratedFundamentalGroupSpace X] (hc : ¬HasCutPoint X) :
    CompactSpace X := (compactCW of_dispersion hc (.inl inferInstance)).1

/-- Finite generation of the fundamental group gives a CW structure. -/
theorem dispersion_pi_cw [FinitelyGeneratedFundamentalGroupSpace X] (hc : ¬HasCutPoint X) :
    CWComplexSpace X := (compactCW of_dispersion hc (.inl inferInstance)).2

/-- Finite generation of homology gives compactness. -/
theorem dispersion_homology_compact [FinitelyGeneratedHomologySpace X] (hc : ¬HasCutPoint X) :
    CompactSpace X := (compactCW of_dispersion hc (.inr inferInstance)).1

/-- Finite generation of homology gives a CW structure. -/
theorem dispersion_homology_cw [FinitelyGeneratedHomologySpace X] (hc : ¬HasCutPoint X) :
    CWComplexSpace X := (compactCW of_dispersion hc (.inr inferInstance)).2

/-- An abelian fundamental group suffices to recognise the circle. -/
theorem dispersion_abelian_circle [AbelianFundamentalGroupSpace X] (hc : ¬HasCutPoint X) :
    Nonempty (X ≃ₜ Circle) := circle_of_alternatives of_dispersion hc (.inl inferInstance)

/-- Euler characteristic zero suffices to recognise the circle. -/
theorem dispersion_euler_circle [EulerCharacteristicZeroSpace X] (hc : ¬HasCutPoint X) :
    Nonempty (X ≃ₜ Circle) := circle_of_alternatives of_dispersion hc (.inr inferInstance)

end Dispersion

end TopologyByExample.GraphRecognition
