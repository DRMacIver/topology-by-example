/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Homotopy groups of totally path disconnected spaces

A continuous map from a cube into a totally path disconnected space is constant.
In positive dimension the cube has a boundary point, so a based loop of any such dimension
is determined by its basepoint. This gives triviality of all positive homotopy groups,
including the fundamental group, without assumptions on the number of path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.TotallyPathDisconnectedSpace

variable {X : Type*} [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Every cubical loop with at least one coordinate is constant. -/
theorem genLoop_eq_basepoint {ι : Type*} [Nonempty ι] {x : X}
    (f : GenLoop ι X x) (y : ι → unitInterval) : f y = x := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have h := PathConnectedSpace.joined y (fun _ ↦ 0)
  exact (eq_of_joined _ _ (h.map f.val.continuous)).trans
    (f.property _ ⟨Classical.arbitrary ι, Or.inl rfl⟩)

/-- The homotopy groups in all positive dimensions are trivial. -/
theorem subsingleton_homotopyGroup {ι : Type*} [Nonempty ι] (x : X) :
    Subsingleton (HomotopyGroup ι X x) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun f g ↦ ?_⟩
  have he : f = g := GenLoop.ext f g fun y ↦
    (genLoop_eq_basepoint f y).trans (genLoop_eq_basepoint g y).symm
  rw [he]

/-- A totally path disconnected space is aspherical. -/
theorem asphericalSpace : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  exact subsingleton_homotopyGroup x

/-- Each fundamental group of a totally path disconnected space is trivial. -/
theorem subsingleton_fundamentalGroup (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup (ι := Fin 1) x
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- A totally path disconnected space has abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_fundamentalGroup x).elim _ _⟩

/-- A totally path disconnected space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_fundamentalGroup x
  exact Finite.of_subsingleton

/-- A totally path disconnected space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_fundamentalGroup x).elim _ _⟩

end TopologyByExample.TotallyPathDisconnectedSpace
