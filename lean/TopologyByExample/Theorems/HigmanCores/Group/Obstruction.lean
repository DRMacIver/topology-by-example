/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Equivalence
public import TopologyByExample.Theorems.HigmanCores.Group.Euler
public import TopologyByExample.Spaces.HigmanAspherical
public import TopologyByExample.Theorems.PresentationHomology.Space

/-!
# The Euler obstruction for every contracted diagram

Two path-connected finite aspherical spaces with the same
fundamental group have equal rational Betti numbers, hence equal Euler
numbers. The aspherical finite Higman model has Euler number one and
the forty contracted diagrams have Euler number three.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FiniteT0

open FinitePoset

/-- Comparing the rational homology of two aspherical finite spaces
through a common group gives equality of their Euler numbers. -/
theorem euler_eq_of_common_group {X Y G : Type} [Group G]
    [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X] [AsphericalSpace X]
    [TopologicalSpace Y] [Finite Y] [T0Space Y] [PathConnectedSpace Y] [AsphericalSpace Y]
    {x : X} {y : Y} (e : FundamentalGroup X x ≃* G) (f : FundamentalGroup Y y ≃* G) :
    eulerNumber X = eulerNumber Y := by
  rw [← ratEulerSum_eq_eulerNumber (le_max_left (Nat.card X) (Nat.card Y)),
    ← ratEulerSum_eq_eulerNumber (le_max_right (Nat.card X) (Nat.card Y))]
  unfold ratEulerSum
  apply Finset.sum_congr rfl
  intro n _
  have ex := PresentationHomology.coverIso ℚ (regularUniversalCoverOfFiniteT0 x) e n
  have ey := PresentationHomology.coverIso ℚ (regularUniversalCoverOfFiniteT0 y) f n
  rw [ex.toLinearEquiv.finrank_eq, ey.toLinearEquiv.finrank_eq]

end TopologyByExample.FiniteT0

namespace TopologyByExample.FinitePoset.HigmanCores

open EdgeLabels FiniteT0 GroupCert HigmanAspherical

set_option maxRecDepth 6000 in
-- Evaluate the upper-height recursion on the 161-point comparison model.
private theorem reference_euler : eulerNumber hopCode.Space = 1 := by
  rw [Code.eulerNumber_space]
  decide +kernel

/-- Any path-connected finite aspherical model of Higman's group has
Euler characteristic one. -/
theorem euler_of_higman {X : Type} [TopologicalSpace X] [Finite X] [T0Space X]
    [PathConnectedSpace X] [AsphericalSpace X] {x : X}
    (e : FundamentalGroup X x ≃* higmanPres.Group) : eulerNumber X = 1 := by
  obtain ⟨y⟩ := (inferInstance : Nonempty hopCode.Space)
  exact (euler_eq_of_common_group e ((hopPi1 y).trans higmanPresEquiv.symm)).trans reference_euler

/-- Each of the forty contracted diagrams fails asphericity. -/
theorem not_aspherical (i : Fin 40) : ¬ AsphericalSpace (Core i) := by
  intro h
  let _ := connected i
  have he := euler_of_higman (fundamentalGroup i (root i))
  rw [euler] at he
  exact (by decide : (3 : ℤ) ≠ 1) he

end TopologyByExample.FinitePoset.HigmanCores
