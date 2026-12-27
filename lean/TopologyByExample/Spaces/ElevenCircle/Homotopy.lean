/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ElevenCircle.Reduction
public import TopologyByExample.Spaces.ElevenCircle.Coordinates
public import TopologyByExample.Slices.FiniteT0.BundlePart12

/-!
# The eleven-point order complex and its homology over a commutative ring

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.ElevenCircle

open Set Topology McCord McCord.Realization Pi1Cert.Examples

open MapSearch.FPPModels

/-- The order complex of the eleven-point example has the homotopy type of the circle. -/
def circleEquiv : ContinuousMap.HomotopyEquiv (OfFinite fppCircleElevenCode.Space) Circle :=
  (Classical.choice reduces).trans four.toHomotopyEquiv

/-- A finite fixed-point model of the circle. The realization has the indicated
homotopy type and the McCord map to the finite space is a weak comparison. -/
theorem fixed_circle :
    Fintype.card fppCircleElevenCode.Space = 11 ∧
    FixedPointProperty fppCircleElevenCode.Space ∧
    Nonempty (ContinuousMap.HomotopyEquiv (OfFinite fppCircleElevenCode.Space) Circle) ∧
    Nonempty (WeakComparison (OfFinite fppCircleElevenCode.Space)
      (WithUpperSet fppCircleElevenCode.Space)) := by
  refine ⟨?_, fppCircleEleven_fixedPointProperty, ⟨circleEquiv⟩, ?_⟩
  · rw [Code.card_space]
    rfl
  · let : Fintype fppCircleElevenCode.Space := Fintype.ofFinite _
    exact ⟨weakComparison⟩

private def homology (R : Type) [CommRing R] (n : ℕ)
    (X : Type) [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X] :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (OfFinite X) n := by
  let : Fintype X := Fintype.ofFinite X
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)
  exact (Homeomorph.singularHomologyEquiv R e.symm n).trans
    ((weakComparison (α := X)).homologyEquiv R n).symm

/-- In every degree the four- and eleven-point spaces have isomorphic homology. -/
def homologyEquiv (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R fppCircleElevenCode.Space n ≃ₗ[R] SingularHomology R circle4Code.Space n :=
  (homology R n _).trans
    ((homotopyEquivSingularHomologyEquiv R (Classical.choice reduces) n).trans
      (homology R n _).symm)

/-- The homology in degrees zero and one is free of rank one for nonzero coefficients. -/
theorem low (R : Type) [CommRing R] (n : ℕ) (hn : n ≤ 1) :
    Nonempty (SingularHomology R fppCircleElevenCode.Space n ≃ₗ[R] R) := by
  have := fppCircleEleven_pathConnectedSpace
  interval_cases n
  · exact ⟨pathConnectedSingularHomologyZeroEquiv R⟩
  · exact ⟨(homologyEquiv R 1).trans (CircleProduct.first R)⟩

/-- The second and all higher homology groups vanish. -/
theorem higher (R : Type) [CommRing R] (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (SingularHomology R fppCircleElevenCode.Space n) := by
  cases n with
  | zero => omega
  | succ n =>
    have := CircleProduct.higher R n (by omega)
    exact (homologyEquiv R (n + 1)).toEquiv.subsingleton

end TopologyByExample.FinitePoset.ElevenCircle
