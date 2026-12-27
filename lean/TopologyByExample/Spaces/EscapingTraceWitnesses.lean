/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceProfiles
public import TopologyByExample.Spaces.EscapingTraceLines
public import TopologyByExample.Spaces.EscapingTraceMetacompact
public import TopologyByExample.Spaces.EscapingTraceCountability
public import TopologyByExample.Spaces.EscapingTraceIntermediate
public import TopologyByExample.Spaces.EscapingTraceExtension
public import TopologyByExample.Spaces.EscapingTraceSmallExtension
public import TopologyByExample.Operators.CountablePower

/-!
# Adapted realizations of the examples

A development gives the required quasi-development. For the countable
examples and Baire space the clopen bases can be lifted as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X]

theorem complete_developable (h : ∃ G : ℕ → Set (Set X), IsCompleteDevelopment G) :
    Develop.Developable X := by
  obtain ⟨G, hg⟩ := h
  exact hg.developable

theorem quasi_of_developable [Develop.Developable X] : MooreTraces.QuasiDevelopable X := by
  obtain ⟨V, ho, hs⟩ := Develop.Developable.out (X := X)
  refine ⟨fun n ↦ range (V n), fun n ↦ forall_mem_range.mpr fun x ↦ (ho n x).1, ?_⟩
  intro x U hu hx
  obtain ⟨n, hn⟩ := hs x U (hu.mem_nhds hx)
  exact ⟨n, ⟨V n x, mem_range_self x, (ho n x).2⟩, forall_mem_range.mpr hn⟩

theorem metric_covering [MetrizableSpace X] : CountablyParacompactSpace X := by
  have : ParacompactSpace X := paracompactSpace_of_pseudoMetrizableSpace
  infer_instance

theorem nat_scattered : ScatteredSpace ℕ := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  exact ⟨x, hx, {x}, (isOpen_discrete _).mem_nhds rfl, inter_subset_left⟩

theorem baire_zero : ZeroDimensionalSpace (ℕ → ℕ) :=
  zeroDimensionalSpace_pi_nat_iff.mpr inferInstance

theorem rat_zero : ZeroDimensionalSpace ℚ := inferInstance

theorem real_not_total : ¬ TotallyDisconnectedSpace ℝ := by
  intro h
  exact zero_ne_one (isPreconnected_univ.subsingleton (mem_univ (0 : ℝ)) (mem_univ 1))

variable (M : Data X)

theorem Data.quasi_of_adapted [Develop.Developable X] (h : M.Adapted) :
    MooreTraces.QuasiDevelopable M.Space :=
  h.quasi quasi_of_developable

theorem Data.zero_of_adapted [ZeroDimensionalSpace X] (h : M.Adapted) :
    ZeroDimensionalSpace M.Space :=
  h.zero inferInstance

theorem Data.regular_of_adapted [CompletelyRegularSpace X] (h : M.Adapted) :
    CompletelyRegularSpace M.Space :=
  h.regular inferInstance

theorem Data.weight_c [RegularSpace X] : WeightAtMostContinuum M.Space :=
  CompactHausdorff.separable_regular_weightAtMostContinuum

theorem Data.reflection :
    (FirstCountableTopology M.Space ↔ FirstCountableTopology X) ∧
    (WeaklyLocallyCompactSpace M.Space ↔ WeaklyLocallyCompactSpace X) ∧
    (LocallyCompactSpace M.Space ↔ LocallyCompactSpace X) ∧
    (ScatteredSpace M.Space ↔ ScatteredSpace X) :=
  ⟨M.first_iff, M.weakly_locally_compact_iff, M.locally_compact_iff, M.scattered_iff⟩

end TopologyByExample.EscapingTraces
