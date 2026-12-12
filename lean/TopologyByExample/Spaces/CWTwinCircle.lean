/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTwinCells
public import TopologyByExample.Theorems.CWThetaDim

/-!
# The twin-tailed circle

Attaching two intervals to distinct points of the circle leaves the homotopy type
unchanged. A half-turn interchanges the intervals, so the resulting nonhomogeneous
graph admits a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open CWComplexes FinGraph

/-- The first bit indexes the two halves. In each half the second bit distinguishes
the branch point from the tip, or the circle arc from the tail. -/
abbrev twinGraph : FinGraph where
  V := Bool × Bool
  E := Bool × Bool
  src e := (e.1, false)
  tgt e := if e.2 then (e.1, true) else (!e.1, false)

/-- A circle with a pair of tails attached at opposite points. -/
abbrev TwinTailedCircle := twinGraph.Space

namespace TwinTailedCircle

private def branch (i : Bool) : TwinTailedCircle := Space.vtx (i, false)

private lemma fromZero (t : I) : Joined (0 : I) t :=
  ⟨⟨⟨fun s ↦ s * t, continuous_id.mul continuous_const⟩, zero_mul _, one_mul _⟩⟩

private lemma joinEdge (e : twinGraph.E) :
    Joined (branch e.1) (Space.vtx (twinGraph.tgt e)) := by
  simpa only [edge_zero, edge_one, branch] using
    (fromZero 1).map (continuous_edge (G := twinGraph) e)

private lemma joinBranch : ∀ i, Joined (branch false) (branch i)
  | false => Joined.refl _
  | true => joinEdge (false, false)

private lemma joinAll : ∀ x : TwinTailedCircle, Joined (branch false) x
  | .vtx (i, false) => joinBranch i
  | .vtx (i, true) => (joinBranch i).trans (joinEdge (i, true))
  | .edgePt e r => by
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    have h := (fromZero t).map (continuous_edge (G := twinGraph) e)
    rw [edge_zero, edge_of_mem_Ioo e (t := t) r.property.1 r.property.2] at h
    exact (joinBranch e.1).trans h

/-- Paths from a common branch point connect the whole graph. -/
instance instPathConnectedSpace : PathConnectedSpace TwinTailedCircle :=
  ⟨⟨branch false⟩, fun x y ↦ (joinAll x).symm.trans (joinAll y)⟩

/-- The graph has four vertices and four edges. -/
theorem cwComplexSpace : CWComplexSpace TwinTailedCircle := twinGraph.cwComplexSpace

/-- Finite graph realizations have covering dimension at most one. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace TwinTailedCircle := twinGraph.dimAtMostOneSpace

/-- The graph has the homotopy type of a circle. -/
theorem homotopyEquivCircle :
    Nonempty (ContinuousMap.HomotopyEquiv TwinTailedCircle Circle) := by
  have : Nonempty twinGraph.V := ⟨(false, false)⟩
  obtain ⟨_, ⟨h⟩⟩ := FinGraph.homotopyEquiv_bouquet_card _ twinGraph rfl
  have hr : Fintype.card twinGraph.E + 1 - Fintype.card twinGraph.V = 1 := by decide
  rw [hr] at h
  exact ⟨h.trans bouquetFinOneHomeomorphCircle.toHomotopyEquiv⟩

/-- The Euler characteristic vanishes. -/
theorem eulerCharacteristicZeroSpace : EulerCharacteristicZeroSpace TwinTailedCircle := by
  obtain ⟨h⟩ := homotopyEquivCircle
  exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv h).mpr
    CWManifolds.circle_eulerCharacteristicZero

/-- The tails end in vertices of degree one, precluding homogeneity. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace TwinTailedCircle := by
  intro h
  have hns : ¬Subsingleton TwinTailedCircle := fun hs ↦
    (show branch false ≠ branch true by simp [branch]) (hs.elim _ _)
  have hdeg := (twinGraph.deg_eq_two_of_homogeneous hns).2 (false, true)
  exact (show twinGraph.deg (false, true) ≠ 2 by decide) hdeg

private def turn : TwinTailedCircle → TwinTailedCircle
  | .vtx (i, j) => .vtx (!i, j)
  | .edgePt (i, j) r => .edgePt (!i, j) r

private lemma turn_edge (i j : Bool) (t : I) :
    turn (twinGraph.edge (i, j) t) = twinGraph.edge (!i, j) t := by
  rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
  · rw [edge_zero, edge_zero]
    rfl
  · rw [edge_one, edge_one]
    cases j <;> rfl
  · rw [edge_of_mem_Ioo _ h₀ h₁, edge_of_mem_Ioo _ h₀ h₁]
    rfl

private lemma continuous_turn : Continuous turn := by
  rw [FinGraph.continuous_iff]
  rintro ⟨i, j⟩
  rw [show turn ∘ twinGraph.edge (i, j) = twinGraph.edge (!i, j) from funext (turn_edge i j)]
  exact continuous_edge _

private lemma involutive_turn : Function.Involutive turn := by
  rintro (⟨i, j⟩ | ⟨⟨i, j⟩, r⟩) <;> simp [turn]

/-- Rotation of the circle by a half-turn, exchanging the tails. -/
private def halfTurn : TwinTailedCircle ≃ₜ TwinTailedCircle where
  toFun := turn
  invFun := turn
  left_inv := involutive_turn
  right_inv := involutive_turn
  continuous_toFun := continuous_turn
  continuous_invFun := continuous_turn

/-- The half-turn has no fixed point. -/
theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty TwinTailedCircle := by
  intro h
  obtain ⟨x, hx⟩ := h.out halfTurn
  change turn x = x at hx
  rcases x with ⟨i, j⟩ | ⟨⟨i, j⟩, r⟩ <;> cases i <;> cases hx

end TwinTailedCircle

end TopologyByExample
