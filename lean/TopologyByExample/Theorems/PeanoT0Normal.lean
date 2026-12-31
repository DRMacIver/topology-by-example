/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.ClosedPointQuotient
public import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.TypeStar

/-!
# Path connectedness of second-countable compact normal locally connected spaces

Every compact `T₀` pseudonormal space admits a continuous retraction `r : X → C` onto its Hausdorff
subspace of closed points such that every point specialises to its image. If the space is also
connected, locally connected, and second countable, then `C` is a Peano continuum and hence path
connected; lifting paths along the specialisations shows that `X` itself is path connected. Passing
to the Kolmogorov quotient removes the `T₀` hypothesis for normal spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

private theorem joined_of_specializes {X : Type*} [TopologicalSpace X] {x y : X}
    (hxy : x ⤳ y) : Joined x y := by
  classical
  refine ⟨⟨⟨fun t ↦ if (t : ℝ) = 1 then y else x, ?_⟩, ?_, ?_⟩⟩
  · refine continuous_def.mpr fun U hUo ↦ ?_
    by_cases hy : y ∈ U
    · have hx : x ∈ U := hxy.mem_open hUo hy
      have heq : (fun t : unitInterval ↦ if (t : ℝ) = 1 then y else x) ⁻¹' U = univ := by
        ext t
        simp only [mem_preimage, mem_univ, iff_true]
        split_ifs <;> assumption
      rw [heq]
      exact isOpen_univ
    · by_cases hx : x ∈ U
      · have heq : (fun t : unitInterval ↦ if (t : ℝ) = 1 then y else x) ⁻¹' U =
            {t : unitInterval | (t : ℝ) ≠ 1} := by
          ext t
          simp only [mem_preimage, mem_ofPred_eq]
          split_ifs with h
          · simp [h, hy]
          · simp [h, hx]
        rw [heq]
        exact isOpen_ne.preimage continuous_subtypeVal
      · have heq : (fun t : unitInterval ↦ if (t : ℝ) = 1 then y else x) ⁻¹' U = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          split_ifs <;> assumption
        rw [heq]
        exact isOpen_empty
  · simp [zero_ne_one]
  · simp

/-- Every `T₀` compact pseudonormal connected locally connected second-countable space is path
connected. -/
theorem t0_compact_pseudonormal_connected_locallyConnected_secondCountable_pathPreconnected
    {X : Type*} [TopologicalSpace X] [T0Space X] [CompactSpace X] [PseudonormalSpace X]
    [PreconnectedSpace X] [LocallyConnectedSpace X] [SecondCountableTopology X] :
    PathPreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with he | hne
  · exact pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (.inl he)
  obtain ⟨h⟩ := ClosedPointRetraction.of_pseudonormal (X := X)
    fun x ↦ closedPoint_of_compact_closure_singleton x isClosed_closure.isCompact
  have : Nonempty (ClosedPointRetraction.Points X) := ⟨h.r hne.some⟩
  have : T2Space (ClosedPointRetraction.Points X) := h.t2
  have : CompactSpace (ClosedPointRetraction.Points X) := h.surjective.compactSpace h.continuous
  have : PreconnectedSpace (ClosedPointRetraction.Points X) := h.preconnected
  have : LocallyConnectedSpace (ClosedPointRetraction.Points X) := h.locallyConnected
  have : SecondCountableTopology (ClosedPointRetraction.Points X) :=
    (⟨rfl⟩ :
      IsInducing (Subtype.val : ClosedPointRetraction.Points X → X)).secondCountableTopology
  have : NormalSpace (ClosedPointRetraction.Points X) := inferInstance
  have : MetrizableSpace (ClosedPointRetraction.Points X) :=
    metrizableSpace_of_t3_secondCountable (ClosedPointRetraction.Points X)
  have : ConnectedSpace (ClosedPointRetraction.Points X) := ⟨inferInstance⟩
  obtain ⟨g, hg⟩ := (Peano.hahn_mazurkiewicz (X := ClosedPointRetraction.Points X)).mpr
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩
  have : PathConnectedSpace unitInterval :=
    ⟨⟨0⟩, fun x y ↦ ⟨⟨⟨fun t ↦ ⟨(1 - (t : ℝ)) * x + (t : ℝ) * y,
        add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) x.property.1)
          (mul_nonneg t.property.1 y.property.1),
        by nlinarith [t.property.1, t.property.2, x.property.2, y.property.2]⟩,
      Continuous.subtype_mk
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)) _⟩,
      by ext; simp, by ext; simp⟩⟩⟩
  have hpcC : PathConnectedSpace (ClosedPointRetraction.Points X) :=
    hg.pathConnectedSpace g.continuous
  have hpcX : PathConnectedSpace X := by
    refine ⟨⟨hne.some⟩, fun x y ↦ ?_⟩
    exact (joined_of_specializes (h.specializes x)).trans
      (((hpcC.joined (h.r x) (h.r y)).map continuous_subtypeVal).trans
        (joined_of_specializes (h.specializes y)).symm)
  exact pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (.inr hpcX)

/-- Every compact normal connected locally connected second-countable space is path connected. -/
theorem compact_normal_connected_locallyConnected_secondCountable_pathPreconnected
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [NormalSpace X]
    [PreconnectedSpace X] [LocallyConnectedSpace X] [SecondCountableTopology X] :
    PathPreconnectedSpace X := by
  have : T0Space (SeparationQuotient X) := KolmogorovQuotient.t0Space
  have : CompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.compactSpace_iff.mpr inferInstance
  have : NormalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.normalSpace_iff.mpr inferInstance
  have : PseudonormalSpace (SeparationQuotient X) := PseudonormalSpace.of_normal
  have : PreconnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.preconnectedSpace_iff.mpr inferInstance
  have : LocallyConnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyConnectedSpace_iff.mpr inferInstance
  have : SecondCountableTopology (SeparationQuotient X) :=
    KolmogorovQuotient.secondCountableTopology_iff.mpr inferInstance
  exact KolmogorovQuotient.pathPreconnectedSpace_iff.mp
    t0_compact_pseudonormal_connected_locallyConnected_secondCountable_pathPreconnected

end TopologyByExample
