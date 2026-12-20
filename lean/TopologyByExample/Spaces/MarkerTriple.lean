/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSheetsSpace
public import TopologyByExample.Spaces.FiniteRSWSum

/-!
# Three-sheeted marked examples

Use the same degree and four different roots. The full group of each space
is an uncountable nonabelian group of exponent six. The root controls the
dimension bounds independently of this group calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample.MarkedSheets

/-- The exponent in degree three is exactly six. -/
theorem exponent_three (Z : Type*) [TopologicalSpace Z] [IsCompletelyMetrizableSpace Z]
    [SeparableSpace Z] [Infinite Z] [TotallySeparatedSpace Z] :
    Monoid.exponent (Space Z 3 ≃ₜ Space Z 3) = 6 := by
  rw [exponent_eq (groupEquiv Z 3)]
  apply Nat.dvd_antisymm
  · apply Monoid.exponent_dvd_of_forall_pow_eq_one
    intro g
    have h := pow_card_eq_one (x := g)
    rw [Fintype.card_perm, Fintype.card_fin] at h
    exact h
  let a : Equiv.Perm (Fin 3) := Equiv.swap 0 1
  let b : Equiv.Perm (Fin 3) := Equiv.swap 0 1 * Equiv.swap 1 2
  have ha : orderOf a = 2 := by
    apply orderOf_eq_prime
    · apply Equiv.ext
      unfold a
      decide
    · exact fun h ↦ (by decide : (1 : Fin 3) ≠ 0) (DFunLike.congr_fun h 0)
  have hb : orderOf b = 3 := by
    apply orderOf_eq_prime
    · apply Equiv.ext
      unfold b
      decide
    · exact fun h ↦ (by decide : (1 : Fin 3) ≠ 0) (DFunLike.congr_fun h 0)
  have h := Nat.lcm_dvd (Monoid.order_dvd_exponent a) (Monoid.order_dvd_exponent b)
  rw [ha, hb] at h
  exact h

open FiniteRSW

attribute [local instance] rswSpace_completelyMetrizable rswSpace_totallySeparated
  rswSpace_infinite sum_totallySeparated cut_two_totallySeparated cut_two_infinite

/-- Three copies of the marked tree over the Rubin–Schori–Walsh–Pol space sharing infinity. -/
def MarkerTripleRSW : Type := Space RSWSpace 3

namespace MarkerTripleRSW

instance : TopologicalSpace MarkerTripleRSW := inferInstanceAs (TopologicalSpace (Space RSWSpace 3))

instance : MetricSpace MarkerTripleRSW := inferInstanceAs (MetricSpace (Space RSWSpace 3))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerTripleRSW :=
  inferInstanceAs (IsCompletelyMetrizableSpace (Space RSWSpace 3))

theorem separableSpace : SeparableSpace MarkerTripleRSW :=
  inferInstanceAs (SeparableSpace (Space RSWSpace 3))

theorem nontrivial : Nontrivial MarkerTripleRSW :=
  inferInstanceAs (Nontrivial (Space RSWSpace 3))

theorem hasDispersionPoint : HasDispersionPoint MarkerTripleRSW :=
  inferInstanceAs (HasDispersionPoint (Space RSWSpace 3))

theorem biconnectedSpace : BiconnectedSpace MarkerTripleRSW :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem secondCountableTopology : SecondCountableTopology MarkerTripleRSW :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerTripleRSW :=
  fun h ↦ rswSpace_not_dimAtMostOne (dimAtMostOneSpace_of_space RSWSpace 3 h)

theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace MarkerTripleRSW :=
  fun h ↦ rswSpace_not_finiteDimensional (finiteDimensionalSpace_of_space RSWSpace 3 h)

theorem not_countableDimensionalSpace : ¬CountableDimensionalSpace MarkerTripleRSW :=
  fun h ↦ rswSpace_not_countableDimensional ((countableDimensionalSpace_iff RSWSpace 3).mp h)

theorem not_weaklyInfiniteDimensionalSpace : ¬WeaklyInfiniteDimensionalSpace MarkerTripleRSW :=
  fun h ↦ rswSpace_not_weaklyInfiniteDimensional
    (weaklyInfiniteDimensionalSpace_of_space RSWSpace 3 h)

theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup MarkerTripleRSW :=
  fun h ↦ (by decide : ¬3 ≤ 2) ((abelianHomeomorphismGroup_iff RSWSpace 3).mp h)

theorem not_rigidSpace : ¬RigidSpace MarkerTripleRSW :=
  MarkedSheets.not_rigidSpace RSWSpace 3

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerTripleRSW :=
  MarkedSheets.not_finiteHomeomorphismGroup RSWSpace 3

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerTripleRSW :=
  MarkedSheets.not_countableHomeomorphismGroup RSWSpace 3

theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup MarkerTripleRSW :=
  MarkedSheets.torsionHomeomorphismGroup RSWSpace 3

theorem compactOpenHomeoGroup : CompactOpenHomeoGroup MarkerTripleRSW :=
  MarkedSheets.compactOpenHomeoGroup RSWSpace 3

theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace MarkerTripleRSW :=
  MarkedSheets.not_finitelyManyOrbitsSpace RSWSpace 3

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerTripleRSW :=
  MarkedSheets.not_homogeneousSpace RSWSpace 3

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerTripleRSW :=
  MarkedSheets.not_countableDenseHomogeneousSpace RSWSpace 3

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerTripleRSW :=
  MarkedSheets.homeomorphismFixedPointProperty RSWSpace 3

theorem fixedPointProperty : FixedPointProperty MarkerTripleRSW :=
  MarkedSheets.fixedPointProperty RSWSpace 3

/-- The full action on the puncture, including uniqueness of every lifted permutation. -/
theorem sheet_action :
    ∃ Φ : (MarkerTripleRSW ≃ₜ MarkerTripleRSW) ≃*
      LocallyConstant (MarkerSpace.W RSWSpace) (Equiv.Perm (Fin 3)),
      ∀ (e : MarkerTripleRSW ≃ₜ MarkerTripleRSW) (x : MarkerSpace.W RSWSpace) (i : Fin 3),
        e (NormInfinityExtension.incl (treeMap RSWSpace 3) (x, i)) =
          NormInfinityExtension.incl (treeMap RSWSpace 3) (x, Φ e x i) :=
  ⟨groupEquiv RSWSpace 3, groupEquiv_apply RSWSpace 3⟩

/-- The exact common period is six. -/
theorem exponent_eq_six : Monoid.exponent (MarkerTripleRSW ≃ₜ MarkerTripleRSW) = 6 :=
  exponent_three RSWSpace

end MarkerTripleRSW

/-- Three copies of the marked tree over the sum of finite sections sharing infinity. -/
def MarkerTripleSum : Type := Space SumSpace 3

namespace MarkerTripleSum

instance : TopologicalSpace MarkerTripleSum := inferInstanceAs (TopologicalSpace (Space SumSpace 3))

instance : MetricSpace MarkerTripleSum := inferInstanceAs (MetricSpace (Space SumSpace 3))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerTripleSum :=
  inferInstanceAs (IsCompletelyMetrizableSpace (Space SumSpace 3))

theorem separableSpace : SeparableSpace MarkerTripleSum :=
  inferInstanceAs (SeparableSpace (Space SumSpace 3))

theorem nontrivial : Nontrivial MarkerTripleSum :=
  inferInstanceAs (Nontrivial (Space SumSpace 3))

theorem hasDispersionPoint : HasDispersionPoint MarkerTripleSum :=
  inferInstanceAs (HasDispersionPoint (Space SumSpace 3))

theorem biconnectedSpace : BiconnectedSpace MarkerTripleSum :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem secondCountableTopology : SecondCountableTopology MarkerTripleSum :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerTripleSum :=
  fun h ↦ not_finiteDimensional
    (@PolishSpaces.dimAtMostOne_finiteDimensional _ _ (dimAtMostOneSpace_of_space SumSpace 3 h))

theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace MarkerTripleSum :=
  fun h ↦ not_finiteDimensional (finiteDimensionalSpace_of_space SumSpace 3 h)

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerTripleSum :=
  (countableDimensionalSpace_iff SumSpace 3).mpr inferInstance

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerTripleSum :=
  have := countableDimensionalSpace
  have := secondCountableTopology
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup MarkerTripleSum :=
  fun h ↦ (by decide : ¬3 ≤ 2) ((abelianHomeomorphismGroup_iff SumSpace 3).mp h)

theorem not_rigidSpace : ¬RigidSpace MarkerTripleSum :=
  MarkedSheets.not_rigidSpace SumSpace 3

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerTripleSum :=
  MarkedSheets.not_finiteHomeomorphismGroup SumSpace 3

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerTripleSum :=
  MarkedSheets.not_countableHomeomorphismGroup SumSpace 3

theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup MarkerTripleSum :=
  MarkedSheets.torsionHomeomorphismGroup SumSpace 3

theorem compactOpenHomeoGroup : CompactOpenHomeoGroup MarkerTripleSum :=
  MarkedSheets.compactOpenHomeoGroup SumSpace 3

theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace MarkerTripleSum :=
  MarkedSheets.not_finitelyManyOrbitsSpace SumSpace 3

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerTripleSum :=
  MarkedSheets.not_homogeneousSpace SumSpace 3

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerTripleSum :=
  MarkedSheets.not_countableDenseHomogeneousSpace SumSpace 3

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerTripleSum :=
  MarkedSheets.homeomorphismFixedPointProperty SumSpace 3

theorem fixedPointProperty : FixedPointProperty MarkerTripleSum :=
  MarkedSheets.fixedPointProperty SumSpace 3

/-- The full action on the puncture, including uniqueness of every lifted permutation. -/
theorem sheet_action :
    ∃ Φ : (MarkerTripleSum ≃ₜ MarkerTripleSum) ≃*
      LocallyConstant (MarkerSpace.W SumSpace) (Equiv.Perm (Fin 3)),
      ∀ (e : MarkerTripleSum ≃ₜ MarkerTripleSum) (x : MarkerSpace.W SumSpace) (i : Fin 3),
        e (NormInfinityExtension.incl (treeMap SumSpace 3) (x, i)) =
          NormInfinityExtension.incl (treeMap SumSpace 3) (x, Φ e x i) :=
  ⟨groupEquiv SumSpace 3, groupEquiv_apply SumSpace 3⟩

/-- The exact common period is six. -/
theorem exponent_eq_six : Monoid.exponent (MarkerTripleSum ≃ₜ MarkerTripleSum) = 6 :=
  exponent_three SumSpace

end MarkerTripleSum

/-- Three copies of the marked tree over the two-coordinate section sharing infinity. -/
def MarkerTripleCut : Type := Space (Cut 2) 3

namespace MarkerTripleCut

instance : TopologicalSpace MarkerTripleCut := inferInstanceAs (TopologicalSpace (Space (Cut 2) 3))

instance : MetricSpace MarkerTripleCut := inferInstanceAs (MetricSpace (Space (Cut 2) 3))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerTripleCut :=
  inferInstanceAs (IsCompletelyMetrizableSpace (Space (Cut 2) 3))

theorem separableSpace : SeparableSpace MarkerTripleCut :=
  inferInstanceAs (SeparableSpace (Space (Cut 2) 3))

theorem nontrivial : Nontrivial MarkerTripleCut :=
  inferInstanceAs (Nontrivial (Space (Cut 2) 3))

theorem hasDispersionPoint : HasDispersionPoint MarkerTripleCut :=
  inferInstanceAs (HasDispersionPoint (Space (Cut 2) 3))

theorem biconnectedSpace : BiconnectedSpace MarkerTripleCut :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem secondCountableTopology : SecondCountableTopology MarkerTripleCut :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem not_dimAtMostOneSpace : ¬DimAtMostOneSpace MarkerTripleCut :=
  fun h ↦ not_coveringDimLe 1 (dimAtMostOneSpace_of_space (Cut 2) 3 h).out

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerTripleCut :=
  finiteDimensionalSpace_of_cover (Cut 2) 3 (finite_cover 2)

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerTripleCut :=
  (countableDimensionalSpace_iff (Cut 2) 3).mpr inferInstance

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerTripleCut :=
  have := countableDimensionalSpace
  have := secondCountableTopology
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup MarkerTripleCut :=
  fun h ↦ (by decide : ¬3 ≤ 2) ((abelianHomeomorphismGroup_iff (Cut 2) 3).mp h)

theorem not_rigidSpace : ¬RigidSpace MarkerTripleCut :=
  MarkedSheets.not_rigidSpace (Cut 2) 3

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerTripleCut :=
  MarkedSheets.not_finiteHomeomorphismGroup (Cut 2) 3

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerTripleCut :=
  MarkedSheets.not_countableHomeomorphismGroup (Cut 2) 3

theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup MarkerTripleCut :=
  MarkedSheets.torsionHomeomorphismGroup (Cut 2) 3

theorem compactOpenHomeoGroup : CompactOpenHomeoGroup MarkerTripleCut :=
  MarkedSheets.compactOpenHomeoGroup (Cut 2) 3

theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace MarkerTripleCut :=
  MarkedSheets.not_finitelyManyOrbitsSpace (Cut 2) 3

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerTripleCut :=
  MarkedSheets.not_homogeneousSpace (Cut 2) 3

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerTripleCut :=
  MarkedSheets.not_countableDenseHomogeneousSpace (Cut 2) 3

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerTripleCut :=
  MarkedSheets.homeomorphismFixedPointProperty (Cut 2) 3

theorem fixedPointProperty : FixedPointProperty MarkerTripleCut :=
  MarkedSheets.fixedPointProperty (Cut 2) 3

/-- The full action on the puncture, including uniqueness of every lifted permutation. -/
theorem sheet_action :
    ∃ Φ : (MarkerTripleCut ≃ₜ MarkerTripleCut) ≃*
      LocallyConstant (MarkerSpace.W (Cut 2)) (Equiv.Perm (Fin 3)),
      ∀ (e : MarkerTripleCut ≃ₜ MarkerTripleCut) (x : MarkerSpace.W (Cut 2)) (i : Fin 3),
        e (NormInfinityExtension.incl (treeMap (Cut 2) 3) (x, i)) =
          NormInfinityExtension.incl (treeMap (Cut 2) 3) (x, Φ e x i) :=
  ⟨groupEquiv (Cut 2) 3, groupEquiv_apply (Cut 2) 3⟩

/-- The exact common period is six. -/
theorem exponent_eq_six : Monoid.exponent (MarkerTripleCut ≃ₜ MarkerTripleCut) = 6 :=
  exponent_three (Cut 2)

end MarkerTripleCut

/-- Three copies of the marked tree over the natural numbers sharing infinity. -/
def MarkerTripleNat : Type := Space ℕ 3

namespace MarkerTripleNat

instance : TopologicalSpace MarkerTripleNat := inferInstanceAs (TopologicalSpace (Space ℕ 3))

instance : MetricSpace MarkerTripleNat := inferInstanceAs (MetricSpace (Space ℕ 3))

theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace MarkerTripleNat :=
  inferInstanceAs (IsCompletelyMetrizableSpace (Space ℕ 3))

theorem separableSpace : SeparableSpace MarkerTripleNat :=
  inferInstanceAs (SeparableSpace (Space ℕ 3))

theorem nontrivial : Nontrivial MarkerTripleNat :=
  inferInstanceAs (Nontrivial (Space ℕ 3))

theorem hasDispersionPoint : HasDispersionPoint MarkerTripleNat :=
  inferInstanceAs (HasDispersionPoint (Space ℕ 3))

theorem biconnectedSpace : BiconnectedSpace MarkerTripleNat :=
  @HasDispersionPoint.biconnectedSpace _ _ hasDispersionPoint

theorem secondCountableTopology : SecondCountableTopology MarkerTripleNat :=
  have := separableSpace
  UniformSpace.secondCountable_of_separable _

theorem dimAtMostOneSpace : DimAtMostOneSpace MarkerTripleNat :=
  dimAtMostOneSpace_of_discrete ℕ 3

theorem finiteDimensionalSpace : FiniteDimensionalSpace MarkerTripleNat :=
  @PolishSpaces.dimAtMostOne_finiteDimensional _ _ dimAtMostOneSpace

theorem countableDimensionalSpace : CountableDimensionalSpace MarkerTripleNat :=
  have := dimAtMostOneSpace
  have := secondCountableTopology
  PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

theorem weaklyInfiniteDimensionalSpace : WeaklyInfiniteDimensionalSpace MarkerTripleNat :=
  have := countableDimensionalSpace
  have := secondCountableTopology
  PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

theorem not_abelianHomeomorphismGroup : ¬AbelianHomeomorphismGroup MarkerTripleNat :=
  fun h ↦ (by decide : ¬3 ≤ 2) ((abelianHomeomorphismGroup_iff ℕ 3).mp h)

theorem not_rigidSpace : ¬RigidSpace MarkerTripleNat :=
  MarkedSheets.not_rigidSpace ℕ 3

theorem not_finiteHomeomorphismGroup : ¬FiniteHomeomorphismGroup MarkerTripleNat :=
  MarkedSheets.not_finiteHomeomorphismGroup ℕ 3

theorem not_countableHomeomorphismGroup : ¬CountableHomeomorphismGroup MarkerTripleNat :=
  MarkedSheets.not_countableHomeomorphismGroup ℕ 3

theorem torsionHomeomorphismGroup : TorsionHomeomorphismGroup MarkerTripleNat :=
  MarkedSheets.torsionHomeomorphismGroup ℕ 3

theorem compactOpenHomeoGroup : CompactOpenHomeoGroup MarkerTripleNat :=
  MarkedSheets.compactOpenHomeoGroup ℕ 3

theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace MarkerTripleNat :=
  MarkedSheets.not_finitelyManyOrbitsSpace ℕ 3

theorem not_homogeneousSpace : ¬HomogeneousSpace MarkerTripleNat :=
  MarkedSheets.not_homogeneousSpace ℕ 3

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MarkerTripleNat :=
  MarkedSheets.not_countableDenseHomogeneousSpace ℕ 3

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty MarkerTripleNat :=
  MarkedSheets.homeomorphismFixedPointProperty ℕ 3

theorem fixedPointProperty : FixedPointProperty MarkerTripleNat :=
  MarkedSheets.fixedPointProperty ℕ 3

/-- The full action on the puncture, including uniqueness of every lifted permutation. -/
theorem sheet_action :
    ∃ Φ : (MarkerTripleNat ≃ₜ MarkerTripleNat) ≃*
      LocallyConstant (MarkerSpace.W ℕ) (Equiv.Perm (Fin 3)),
      ∀ (e : MarkerTripleNat ≃ₜ MarkerTripleNat) (x : MarkerSpace.W ℕ) (i : Fin 3),
        e (NormInfinityExtension.incl (treeMap ℕ 3) (x, i)) =
          NormInfinityExtension.incl (treeMap ℕ 3) (x, Φ e x i) :=
  ⟨groupEquiv ℕ 3, groupEquiv_apply ℕ 3⟩

/-- The exact common period is six. -/
theorem exponent_eq_six : Monoid.exponent (MarkerTripleNat ≃ₜ MarkerTripleNat) = 6 :=
  exponent_three ℕ

end MarkerTripleNat

end TopologyByExample.MarkedSheets
