/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionSums
public import TopologyByExample.Theorems.ProjectionGroups
public import TopologyByExample.Theorems.ProjectionEuler
public import TopologyByExample.Theorems.ProjectionMarker
import Mathlib.Tactic.FinCases
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.Refinements

/-!
# Assembling patterns of changes in the 32 properties

Disjoint sum combines the changes on 27 coordinates. A distinguished
connected summand then fixes the remaining five coordinates, with a choice
of Euler characteristic. Finally, doubling toggles the fixed point property
for homeomorphisms while preserving all other answers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.IndependentProjection

/-- A true entry requests a change from the initial answer. The initial
answers are positive except at zero-based indices 10, 13, 15, 17, 23. -/
abbrev Pattern := Fin 32 → Prop

/-- The 27 requirements imposed on the space before adjoining the marker. -/
@[expose] def InputValues (p : Pattern) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ i, i ∉ ({10, 12, 17, 23, 27} : Finset (Fin 32)) →
    (property X i ↔ if i ∈ ({13, 15} : Finset (Fin 32)) then p i else ¬ p i)

/-- A space with finitely many clopen subsets realises the initial requirements.
If the Euler characteristic must vanish in the final space, the input must also
have finite total rational homology. -/
@[expose] def Inputs (p : Pattern) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Finite (Clopens X) ∧
    (¬ p 12 → FiniteRationalHomology X) ∧ InputValues p X

variable {p q : Pattern} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- All 27 initial requirements combine by union of changes. -/
theorem InputValues.union [Finite (Clopens X)] [Finite (Clopens Y)]
    (hp : InputValues p X) (hq : InputValues q Y) :
    InputValues (fun i ↦ p i ∨ q i) (X ⊕ Y) := by
  intro i hi
  have hs : property (X ⊕ Y) i ↔ if i ∈ ({13, 15} : Finset (Fin 32)) then
      property X i ∨ property Y i else property X i ∧ property Y i := by
    by_cases h : i = 31
    · subst i
      exact compactOpenHomeoGroup_sum_iff X Y
    apply sum_property
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi ⊢
    exact ⟨hi.2.1, hi.2.2.2.1, hi.2.2.2.2, h⟩
  rw [hs, hp i hi, hq i hi]
  split <;> simp

/-- Disjoint sum combines any two sets of changes. A request that the Euler
characteristic vanish can survive the union only if both inputs permit it. -/
theorem Inputs.union (hp : Inputs p) (hq : Inputs q) : Inputs (fun i ↦ p i ∨ q i) := by
  obtain ⟨X, tx, fx, ex, hx⟩ := hp
  obtain ⟨Y, ty, fy, ey, hy⟩ := hq
  refine ⟨X ⊕ Y, inferInstance, finiteClopens_sum X Y, fun h ↦ ?_, hx.union hy⟩
  exact sum_finiteRationalHomology_iff.mpr ⟨ex (mt Or.inl h), ey (mt Or.inr h)⟩

open CWComplexes PolishSpaces Cardinal in
/-- The empty space meets each of the 27 unchanged input requirements. -/
theorem inputValues_empty (X : Type) [TopologicalSpace X] [IsEmpty X] :
    InputValues (fun _ ↦ False) X := by
  intro i hi
  fin_cases i
  · exact iff_of_true collectionwiseNormalSpace_of_paracompactSpace not_false
  · exact iff_of_true finiteDimensional_of_isEmpty not_false
  · exact iff_of_true (fun x ↦ isEmptyElim x) not_false
  · exact iff_of_true ⟨fun x ↦ isEmptyElim x⟩ not_false
  · exact iff_of_true closedRetracts_of_t2 not_false
  · have := para_of_lindelof (X := X)
    exact iff_of_true meta_of_para not_false
  · refine iff_of_true (fun N _ ↦ ⟨∅, isClosed_empty, Set.finite_empty.isDiscrete, ?_⟩) not_false
    exact Subsingleton.elim _ _
  · exact iff_of_true ⟨fun _ x ↦ isEmptyElim x⟩ not_false
  · exact iff_of_true subsingleton_abelianFundamentalGroup not_false
  · exact iff_of_true shrinking_of_normal_paracompact not_false
  · exact (hi (by decide)).elim
  · exact iff_of_true ⟨fun x ↦ isEmptyElim x⟩ not_false
  · exact (hi (by decide)).elim
  · refine iff_of_false ?_ not_false
    rintro ⟨⟨h⟩⟩
    exact isEmptyElim h.e
  · refine iff_of_true ?_ not_false
    change #X < 2 ^ 𝔠
    rw [mk_eq_zero_iff.mpr inferInstance]
    exact power_pos _ two_pos
  · refine iff_of_false ?_ not_false
    rintro ⟨s, _, _, h⟩
    rw [mk_eq_zero_iff.mpr inferInstance] at h
    exact continuum_pos.not_ge h
  · exact iff_of_true CompactHausdorff.secondCountable_weightAtMostContinuum not_false
  · exact (hi (by decide)).elim
  · exact iff_of_true (inferInstance : BaireSpace X) not_false
  · exact iff_of_true (fun x ↦ isEmptyElim x) not_false
  · exact iff_of_true ⟨fun x ↦ isEmptyElim x⟩ not_false
  · exact iff_of_true subsingleton_trivialFirstHomology not_false
  · refine iff_of_true ⟨fun U hu ↦ ⟨U, hu, ?_, fun x ↦ isEmptyElim x⟩⟩ not_false
    exact Set.disjoint_left.mpr fun {x} ↦ isEmptyElim x
  · exact (hi (by decide)).elim
  · exact iff_of_true subsingleton_torsionFreeHomology not_false
  · exact iff_of_true WeaklyLindelofSpace.of_lindelof not_false
  · exact iff_of_true (inferInstance : CompletelyNormalSpace X) not_false
  · exact (hi (by decide)).elim
  · exact iff_of_true (inferInstance : CompactlyCoherentSpace X) not_false
  · exact iff_of_true subsingleton_finitelyGeneratedHomology not_false
  · exact iff_of_true countableDimensional_of_isEmpty not_false
  · exact iff_of_true HomeoGroups.subsingleton_compactOpenHomeoGroup not_false

/-- The empty space provides the input for the empty union of changes. -/
theorem Inputs.empty : Inputs (fun _ ↦ False) := by
  let : TopologicalSpace Empty := ⊥
  refine ⟨Empty, inferInstance, finiteClopens_of_preconnected Empty, fun _ ↦ ?_,
    inputValues_empty _⟩
  exact ⟨⟨0, fun n _ ↦ CWComplexes.isEmpty_singularHomology_subsingleton ℚ n⟩, fun n ↦ by
    have := CWComplexes.isEmpty_singularHomology_subsingleton ℚ (X := Empty) n
    exact CWComplexes.module_finite_of_subsingleton⟩

/-- A marker is a connected space distinguished from every clopen subspace
of the input. Its 27 initial coordinates cause no changes. -/
@[expose] def IsMarker (M X : Type) [TopologicalSpace M] [TopologicalSpace X] : Prop :=
  ConnectedSpace M ∧ MarkerAvoids M X ∧ ¬ FinitelyManyOrbitsSpace M ∧
    HomeomorphismFixedPointProperty M ∧ ¬ NowhereLocallyCompactSpace M ∧
    InputValues (fun _ ↦ False) M

/-- Markers can be chosen with any prescribed integer Euler characteristic. -/
@[expose] def Markers : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [Finite (Clopens X)] (z : ℤ),
    ∃ (M : Type) (_ : TopologicalSpace M), IsMarker M X ∧ HasEuler M z

private theorem property_double (X : Type) [TopologicalSpace X] [Finite (Clopens X)]
    (i : Fin 32) (hi : i ≠ 27) : property (X ⊕ X) i ↔ property X i := by
  by_cases he : i = 12
  · subst i
    exact euler_double_iff X
  by_cases ho : i = 23
  · subst i
    exact (finitelyManyOrbits_sum_iff X X).trans and_self_iff
  by_cases hg : i = 31
  · subst i
    exact (compactOpenHomeoGroup_sum_iff X X).trans and_self_iff
  rw [sum_property X X i (by simp [he, ho, hi, hg])]
  simp

private theorem marker_answers (hx : InputValues p X) (he : EulerCharacteristicZeroSpace X ↔ ¬ p 12)
    (ho : ¬ FinitelyManyOrbitsSpace X) (hs : ¬ StronglyLocallyHomogeneousSpace X)
    (hl : ¬ NowhereLocallyCompactSpace X) (h11 : ¬ p 10) (h18 : ¬ p 17) (h24 : ¬ p 23)
    (i : Fin 32) (hi : i ≠ 27) :
    property X i ↔ if i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) then p i else ¬ p i := by
  by_cases hloc : i = 10
  · subst i
    exact iff_of_false hl h11
  by_cases heuler : i = 12
  · subst i
    exact he
  by_cases hslh : i = 17
  · subst i
    exact iff_of_false hs h18
  by_cases horb : i = 23
  · subst i
    exact iff_of_false ho h24
  rw [hx i (by simp [hloc, heuler, hslh, horb, hi])]
  simp [hloc, hslh, horb]

/-- A marker corrects the Euler characteristic and forces the three fixed
negative answers. The existence of a fixed point for every homeomorphism can
then be switched off by doubling the whole sum. -/
theorem InputValues.finish {M : Type} [TopologicalSpace M] [Finite (Clopens X)]
    (hx : InputValues p X) (hm : IsMarker M X)
    (he : EulerCharacteristicZeroSpace (M ⊕ X) ↔ ¬ p 12) (h11 : ¬ p 10) (h18 : ¬ p 17)
    (h24 : ¬ p 23) :
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ i,
      property X i ↔ if i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) then p i else ¬ p i := by
  obtain ⟨hc, ha, ho, hf, hl, hv⟩ := hm
  have := finiteClopens_of_preconnected M
  have := finiteClopens_sum M X
  obtain ⟨horb, hslh, hfix, hloc⟩ := ha.profile ho hf hl
  have hs : InputValues p (M ⊕ X) := by simpa only [false_or] using hv.union hx
  have ans := marker_answers hs he horb hslh hloc h11 h18 h24
  by_cases h : p 27
  · refine ⟨(M ⊕ X) ⊕ (M ⊕ X), inferInstance, fun i ↦ ?_⟩
    by_cases hi : i = 27
    · subst i
      exact iff_of_false (not_hfpp_double _) (not_not.mpr h)
    exact (property_double _ i hi).trans (ans i hi)
  refine ⟨M ⊕ X, inferInstance, fun i ↦ ?_⟩
  by_cases hi : i = 27
  · subst i
    exact iff_of_true hfix h
  exact ans i hi

/-- A family realising every Euler characteristic on a single distinguished
component suffices to complete a request. -/
theorem Inputs.finish (hp : Inputs p) (hm : Markers) (h11 : ¬ p 10) (h18 : ¬ p 17)
    (h24 : ¬ p 23) :
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ i,
      property X i ↔ if i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) then p i else ¬ p i := by
  obtain ⟨X, tx, fx, ex, hx⟩ := hp
  obtain ⟨M, tm, h, he⟩ :=
    exists_euler_sum_iff (P := fun M _ ↦ IsMarker M X) (hm X) (¬ p 12) ex
  exact hx.finish h he h11 h18 h24

end TopologyByExample.IndependentProjection
