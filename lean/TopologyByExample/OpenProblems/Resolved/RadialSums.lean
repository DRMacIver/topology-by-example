/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.RadialSpaces
import TopologyByExample.OpenProblems.Resolved.PeriodicDenseOpen
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Consolidated.Sweep30

/-!
# Two clopen orbits

Adjoin a finite nonempty discrete space to the nontrivial hyperconnected
example. Every homeomorphism preserves its two summands. The new orbit
decides the fixed point property, since some homeomorphism already moves
every point of the original orbit. For failure of countable dense homogeneity
we use Deklan Webster’s two-hole construction in TBE-OP-6285. For the other
two profiles we use the unpunctured space from TBE-OP-6290.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Radial

private theorem isolated (Y : Type) [TopologicalSpace Y] [Finite Y]
    [Nonempty Y] [DiscreteTopology Y]
    {X : Type} [TopologicalSpace X] [T1Space X] [StronglyTwoHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] [StronglyLocallyHomogeneousSpace X]
    (hn : ¬ T2Space X) (hc : ¬ CompactSpace X) (hu : ¬ CountableHomeomorphismGroup X)
    (hg : ¬ CompactOpenHomeoGroup X) (hf : ¬ HomeomorphismFixedPointProperty X) :
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      T1Space Z ∧ ¬ T2Space Z ∧ ¬ CompactSpace Z ∧ ¬ TopologicalSpace.MetrizableSpace Z ∧
      ¬ CountableHomeomorphismGroup Z ∧ ¬ AbelianHomeomorphismGroup Z ∧
      TorsionHomeomorphismGroup Z ∧ ¬ CompactOpenHomeoGroup Z ∧
      ¬ HomogeneousSpace Z ∧ FinitelyManyOrbitsSpace Z ∧ OpenOrbitsSpace Z ∧
      (HomeomorphismFixedPointProperty Z ↔ HomeomorphismFixedPointProperty Y) ∧
      StronglyLocallyHomogeneousSpace Z ∧
      (CountableDenseHomogeneousSpace Z ↔ CountableDenseHomogeneousSpace X) := by
  have : PreconnectedSpace X := by
    by_contra h
    have := stronglyTwoHomogeneous_not_connected_totallySeparated h
    exact hn inferInstance
  have : Nontrivial X := by
    by_contra! hh
    exact hn inferInstance
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : StronglyTwoHomogeneousSpace Y := discrete_stronglyTwoHomogeneous
  have : BihomogeneousSpace Y := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : FiniteHomeomorphismGroup Y := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Y := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : FinitelyManyOrbitsSpace X := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace Y := homogeneous_finitelyManyOrbits
  have : OpenOrbitsSpace X := homogeneous_openOrbits
  have : OpenOrbitsSpace Y := homogeneous_openOrbits
  have : CountableDenseHomogeneousSpace Y := PolishSpaces.countableDenseHomogeneous_of_discrete
  have : StronglyLocallyHomogeneousSpace (X ⊕ Y) := sum_slh_iff.mpr ⟨inferInstance, discrete_slh⟩
  have hinv := sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := X) (Y := Y)
  have hn' : ¬ T2Space (X ⊕ Y) := fun he ↦ hn (t2Space_sum_iff.mp he).1
  refine ⟨X ⊕ Y, inferInstance, inferInstance, hn', fun he ↦ hc (compactSpace_sum_iff.mp he).1,
    fun _ ↦ hn' inferInstance, fun _ ↦ hu (sum_countableHomeo_reflects (X := X) (Y := Y)).1,
    ?_, sum_torsion_of_inv hinv, Solutions.Sweep30DHomeo.not_compactOpenHomeoGroup_sum_left hg,
    sum_not_homogeneous_of_inv hinv, sum_finitelyManyOrbits, sum_openOrbits, ?_, inferInstance,
    ?_⟩
  · intro _
    have : DiscreteTopology (X ⊕ Y) := slh_abelian_t0_discrete
    exact hn' inferInstance
  · exact ⟨fun hz ↦ Classical.byContradiction fun hy ↦ sum_not_hfpp_of_both hf hy hz,
      fun _ ↦ sum_hfpp_of_right_of_inv hinv⟩
  · refine ⟨fun hz ↦ ?_, fun _ ↦ PolishSpaces.sum_countableDenseHomogeneous⟩
    by_cases hs : TopologicalSpace.SeparableSpace X
    · exact (PolishSpaces.sum_cdh_iff_of_connected_nontrivial_totallyDisconnected.mp hz).1
    · exact ⟨fun D _ hD hD' _ _ ↦ (hs ⟨D, hD, hD'⟩).elim⟩

private theorem pair_moves : ¬ HomeomorphismFixedPointProperty (Fin 2) := by
  intro _
  exact zero_ne_one ((discrete_hfpp_subsingleton (X := Fin 2)).elim 0 1)

/-- TBE-OP-6583. Swap the two extra points. -/
public theorem op6583 : HomeomorphismProfile00001000001101001000000 := by
  obtain ⟨X, t, htwo, htor, hc, hn, ht, hu, hg, hf, hl, hD⟩ := PeriodicDenseOpen.op6285
  obtain ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho, hf, h₆, hd⟩ :=
    isolated (Fin 2) hn hc hu hg hf
  exact ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho,
    mt hf.mp pair_moves, h₆, mt hd.mp hD⟩

/-- TBE-OP-6585. Swap the two extra points. -/
public theorem op6585 : HomeomorphismProfile00001000001101101000000 := by
  obtain ⟨X, t, htwo, htor, hc, hn, ht, hu, hg, hf, hl, hD⟩ := op6290
  obtain ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho, hf, h₆, hd⟩ :=
    isolated (Fin 2) hn hc hu hg hf
  exact ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho,
    mt hf.mp pair_moves, h₆, hd.mpr hD⟩

/-- TBE-OP-6591. A single extra point must stay fixed. -/
public theorem op6591 : HomeomorphismProfile00001000001111001000000 := by
  obtain ⟨X, t, htwo, htor, hc, hn, ht, hu, hg, hf, hl, hD⟩ := PeriodicDenseOpen.op6285
  obtain ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho, hf, h₆, hd⟩ :=
    isolated Unit hn hc hu hg hf
  exact ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho,
    hf.mpr ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩, h₆, mt hd.mp hD⟩

/-- TBE-OP-6593. A single extra point must stay fixed. -/
public theorem op6593 : HomeomorphismProfile00001000001111101000000 := by
  obtain ⟨X, t, htwo, htor, hc, hn, ht, hu, hg, hf, hl, hD⟩ := op6290
  obtain ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho, hf, h₆, hd⟩ :=
    isolated Unit hn hc hu hg hf
  exact ⟨Z, u, hz, h₂, h₃, hm, h₄, ha, hp, h₅, hh, hj, ho,
    hf.mpr ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩, h₆, hd.mpr hD⟩

end TopologyByExample.OpenProblems.Resolved.Radial
