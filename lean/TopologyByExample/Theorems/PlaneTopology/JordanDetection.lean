/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanHomotopy
public import TopologyByExample.Theorems.CircleSummands
import TopologyByExample.Slices.FiniteT0.PromotedCorePart03

/-!
# First homology detects unfilled Jordan curves

For an arbitrary plane subset there is a dichotomy. Either every Jordan
curve is filled, all homotopy groups in positive degrees vanish and
there is no positive singular homology, or the circle is a retract.
Thus finite fundamental groups or vanishing of first homology over any
single nonzero coefficient ring already imply the full vanishing result.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {S : Set ℂ}

/-- In arbitrary plane sets the absence of a circle retract is exactly
the condition of filling every Jordan curve. -/
theorem fillsJordanCurves_iff_no_circle_retract :
    FillsJordanCurves S ↔ ¬∃ i : C(Circle, S), ∃ r : C(S, Circle), Function.LeftInverse r i := by
  constructor
  · rintro h ⟨i, r, hr⟩
    exact not_finiteFundamentalGroupSpace_of_circle_retract i r hr h.finiteFundamentalGroup
  intro h
  by_contra hn
  obtain ⟨r, i, hi⟩ := exists_sphere_retraction_of_not_fillsJordanCurves hn
  obtain ⟨e⟩ := isJordanCurve_iff.mp (isJordanCurve_sphere (0 : ℂ) one_pos)
  exact h ⟨i.comp e.symm.toContinuousMap, e.toContinuousMap.comp r,
    fun x ↦ (congrArg e (hi (e.symm x))).trans (e.apply_symm_apply x)⟩

/-- Finite fundamental groups at every point detect the Jordan condition. -/
theorem fillsJordanCurves_iff_finiteFundamentalGroupSpace :
    FillsJordanCurves S ↔ FiniteFundamentalGroupSpace S := by
  refine ⟨fun h ↦ h.finiteFundamentalGroup, fun hf ↦
    fillsJordanCurves_iff_no_circle_retract.mpr ?_⟩
  rintro ⟨i, r, hr⟩
  exact not_finiteFundamentalGroupSpace_of_circle_retract i r hr hf

/-- First homology over any nonzero commutative coefficient ring detects
the Jordan condition in every plane set. -/
theorem fillsJordanCurves_iff_subsingleton_firstHomology (R : Type) [CommRing R] [Nontrivial R] :
    FillsJordanCurves S ↔ Subsingleton (SingularHomology R S 1) := by
  refine ⟨fun h ↦ h.subsingleton_singularHomology R 0, fun hs ↦
    fillsJordanCurves_iff_no_circle_retract.mpr ?_⟩
  rintro ⟨i, r, hr⟩
  have := nontrivial_firstHomology_of_circle_retract i r hr R
  exact not_subsingleton _ hs

/-- In particular the integral first homology test suffices. -/
theorem fillsJordanCurves_iff_trivialFirstHomologySpace :
    FillsJordanCurves S ↔ TrivialFirstHomologySpace S :=
  ⟨fun h ↦ h.trivialFirstHomology, fun h ↦
    (fillsJordanCurves_iff_subsingleton_firstHomology ℤ).mpr h.out⟩

/-- Simple connectivity amounts to path connectedness and the Jordan condition. -/
theorem simplyConnectedSpace_iff_pathConnectedSpace_and_fillsJordanCurves :
    SimplyConnectedSpace S ↔ PathConnectedSpace S ∧ FillsJordanCurves S := by
  constructor
  · intro h
    exact ⟨inferInstance, fillsJordanCurves_iff_finiteFundamentalGroupSpace.mpr
      ⟨fun _ ↦ inferInstance⟩⟩
  rintro ⟨hp, h⟩
  exact simplyConnectedSpace_of_subsingleton_fundamentalGroup h.subsingleton_fundamentalGroup

/-- All three notions of acyclicity agree for plane subsets. -/
theorem rationallyAcyclicSpace_iff_simplyConnectedSpace_plane :
    RationallyAcyclicSpace S ↔ SimplyConnectedSpace S := by
  rw [simplyConnectedSpace_iff_pathConnectedSpace_and_fillsJordanCurves]
  refine ⟨fun h ↦ ⟨h.pathConnected,
    (fillsJordanCurves_iff_subsingleton_firstHomology ℚ).mpr (h.vanish 1 le_rfl)⟩, ?_⟩
  rintro ⟨hp, h⟩
  refine ⟨hp, ?_⟩
  rintro (_ | n) hn
  · omega
  exact h.subsingleton_singularHomology ℚ n

/-- Integral acyclicity is also equivalent to simple connectivity in the plane. -/
theorem acyclicSpace_iff_simplyConnectedSpace_plane :
    AcyclicSpace S ↔ SimplyConnectedSpace S := by
  rw [simplyConnectedSpace_iff_pathConnectedSpace_and_fillsJordanCurves]
  exact ⟨fun h ↦ ⟨h.pathConnected,
    (fillsJordanCurves_iff_subsingleton_firstHomology ℤ).mpr (h.vanish 1 le_rfl)⟩,
    fun ⟨hp, h⟩ ↦ h.acyclic_iff.mpr hp⟩

end TopologyByExample
