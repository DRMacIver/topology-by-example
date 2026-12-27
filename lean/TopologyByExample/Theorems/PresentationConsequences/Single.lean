/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationConsequences.Euler
public import TopologyByExample.Theorems.OneRelator.Aspherical

/-!
# The Euler test for free and one-relator fundamental groups

For finite posets of height at most two the one-relator asphericity test
works without an Euler assumption. For a trivial defining word the Euler
number must agree with the free presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PresentationHomology

open FinitePoset FiniteT0 EdgePath

variable {I : Type} {X : Type} [TopologicalSpace X] [Finite X] [T0Space X]
  [PathConnectedSpace X] {x : X}

/-- The free presentation on an arbitrary alphabet. -/
theorem free_presents (I : Type*) :
    Presents (FreeGroup.of : I → FreeGroup I) (fun _ : Empty ↦ 1) := by
  refine ⟨by rw [FreeGroup.lift_of_eq_id]; exact surjective_id, fun x ↦ ?_⟩
  have he : Set.range (fun _ : Empty ↦ (1 : FreeGroup I)) = ∅ := by ext; simp
  rw [he, Subgroup.normalClosure_empty, Subgroup.mem_bot, FreeGroup.lift_of_apply]

theorem free_boundary (k : Type*) [CommRing k] (I : Type*) :
    Injective (boundary k (FreeGroup.of : I → FreeGroup I) (fun _ : Empty ↦ 1)) :=
  fun _ _ _ ↦ Subsingleton.elim _ _

variable [Finite I]

/-- The Euler number of every finite aspherical model for a free group. -/
theorem euler_free [AsphericalSpace X] (e : FundamentalGroup X x ≃* FreeGroup I) :
    eulerNumber X = 1 - (Nat.card I : ℤ) := by
  simpa using (free_presents I).euler e (free_boundary ℤ I)

theorem aspherical_free_iff [PartialOrder X] [Topology.IsUpperSet X]
    (e : FundamentalGroup X x ≃* FreeGroup I) (h : HeightTwo X) :
    AsphericalSpace X ↔ eulerNumber X = 1 - (Nat.card I : ℤ) := by
  simpa using (free_presents I).aspherical_iff_euler e (free_boundary ℤ I) h

open OneRelator

/-- A relation given by the identity leaves the group free. -/
def trivialRelation (I : Type*) : Q (1 : FreeGroup I) ≃* FreeGroup I :=
  (MulEquiv.ofBijective (proj (1 : FreeGroup I)) ⟨by
    let f := desc (MonoidHom.id (FreeGroup I)) (r := 1) rfl
    exact LeftInverse.injective (f := proj 1) (g := f) (fun _ ↦ rfl), proj_surjective 1⟩).symm

/-- A finite space with nontrivial single relation can be aspherical only
when the relation is a nonpower and the Euler number agrees. -/
theorem oneRelator_necessary [AsphericalSpace X] {r : FreeGroup I}
    (e : FundamentalGroup X x ≃* Q r) (hr : r ≠ 1) :
    NotPower r ∧ eulerNumber X = 2 - (Nat.card I : ℤ) := by
  have hn := (OneRelator.torsionFreeFundamentalGroupSpace_iff e hr).mp
    torsionFreeFundamentalGroupSpace_of_aspherical
  refine ⟨hn, ?_⟩
  rw [(presents r).euler e (boundary_injective ℤ hr hn), show Nat.card Unit = 1 by simp]
  omega

variable [PartialOrder X] [Topology.IsUpperSet X]

/-- The nontrivial-relation case, without a separate Euler assumption. -/
theorem aspherical_oneRelator_iff {r : FreeGroup I}
    (e : FundamentalGroup X x ≃* Q r) (hr : r ≠ 1) (h : HeightTwo X) :
    AsphericalSpace X ↔ NotPower r ∧ eulerNumber X = 2 - (Nat.card I : ℤ) := by
  refine ⟨fun _ ↦ oneRelator_necessary e hr, fun ⟨hn, he⟩ ↦ ?_⟩
  apply ((presents r).aspherical_iff_euler e (boundary_injective ℤ hr hn) h).mpr
  rw [he, show Nat.card Unit = 1 by simp]
  omega

/-- A total test, covering a dropped relation as well. -/
theorem aspherical_single_iff {r : FreeGroup I} (e : FundamentalGroup X x ≃* Q r)
    (h : HeightTwo X) :
    AsphericalSpace X ↔
      r = 1 ∧ eulerNumber X = 1 - (Nat.card I : ℤ) ∨
      NotPower r ∧ eulerNumber X = 2 - (Nat.card I : ℤ) := by
  by_cases hr : r = 1
  · subst r
    have hn : ¬ NotPower (1 : FreeGroup I) := fun hn ↦ hn.ne_one rfl
    simp only [aspherical_free_iff (e.trans (trivialRelation I)) h, hn,
      false_and, or_false, true_and]
  · rw [aspherical_oneRelator_iff e hr h, or_iff_right (fun hh ↦ hr hh.1)]

/-- A presentation complex with the Euler count of one relation is aspherical
exactly for nonpowers, counting the identity as a proper power. -/
theorem aspherical_single_of_euler {r : FreeGroup I} (e : FundamentalGroup X x ≃* Q r)
    (h : HeightTwo X) (he : eulerNumber X = 2 - (Nat.card I : ℤ)) :
    AsphericalSpace X ↔ NotPower r := by
  rw [aspherical_single_iff e h, and_iff_left he]
  exact or_iff_right (fun hc ↦ by have := hc.2; omega)

end TopologyByExample.PresentationHomology
