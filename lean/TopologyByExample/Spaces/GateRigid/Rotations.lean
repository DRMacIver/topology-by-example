/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Paths
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Homotopy.Basic

/-!
# Simultaneous rotations of the cylinder coordinates

Rotate the second coordinate once and the first twice. Every such
rotation preserves each fibre and is homotopic to the identity.
A single permanently restricted cell detects the rotation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.GateRigid

open Gate Function ContinuousMap
open scoped unitInterval NNReal

/-- Rotation of one cell. -/
def rotate (z : Circle) (m : Cell) : Cell := (z ^ 2 * m.1, (z : ℂ) * m.2)

theorem allowed_rotate {j : Index} {x : Parameters} {m : Cell}
    (h : Allowed j x m) (z : Circle) : Allowed j x (rotate z m) := by
  rcases h with h | h
  · exact .inl h
  exact .inr (by simp [rotate, h, mul_pow])

/-- Simultaneous, possibly different, rotations in all cells. -/
def turn (r : Index → Circle) (b : B) : B :=
  ⟨(projection b, fun j => rotate (r j) (coordinate j b)),
    fun j => allowed_rotate (b.property j) _⟩

theorem continuous_turn {Z : Type*} [TopologicalSpace Z] {r : Z → Index → Circle} {b : Z → B}
    (hr : Continuous r) (hb : Continuous b) : Continuous (fun z => turn (r z) (b z)) := by
  apply isEmbedding_val.continuous_iff.mpr
  apply (projection.continuous.comp hb).prodMk
  apply continuous_pi
  intro j
  have h := (continuous_apply j).comp hr
  have k := (coordinate j).continuous.comp hb
  exact ((h.pow 2).mul k.fst).prodMk ((continuous_subtypeVal.comp h).mul k.snd)

@[simp] theorem turn_one (b : B) : turn 1 b = b := by
  apply Subtype.ext
  refine Prod.ext rfl (funext fun j => ?_)
  change rotate 1 (coordinate j b) = coordinate j b
  simp [rotate]

theorem turn_mul (r s : Index → Circle) (b : B) :
    turn r (turn s b) = turn (r * s) b := by
  apply Subtype.ext
  refine Prod.ext rfl (funext fun j => ?_)
  change rotate (r j) (rotate (s j) (coordinate j b)) = rotate (r j * s j) (coordinate j b)
  simp [rotate, mul_pow, mul_assoc]

/-- A rotation of the whole thickening, over the parameter space. -/
def rotations (r : Index → Circle) : B ≃ₜ B where
  toFun := turn r
  invFun := turn r⁻¹
  left_inv b := by rw [turn_mul, inv_mul_cancel, turn_one]
  right_inv b := by rw [turn_mul, mul_inv_cancel, turn_one]
  continuous_toFun := continuous_turn continuous_const continuous_id
  continuous_invFun := continuous_turn continuous_const continuous_id

/-- Every rotation is joined to the identity by rotations. -/
theorem rotations_homotopic (r : Index → Circle) :
    (ContinuousMap.id B).Homotopic (rotations r).toContinuousMap := by
  obtain ⟨p⟩ := PathConnectedSpace.joined (1 : Index → Circle) r
  refine ⟨⟨⟨fun x => turn (p x.1) x.2,
    continuous_turn (p.continuous.comp continuous_fst) continuous_snd⟩, ?_, ?_⟩⟩
  · intro b
    change turn (p 0) b = b
    rw [p.source, turn_one]
  intro b
  change turn (p 1) b = turn r b
  rw [p.target]

/-- The diagonal rotation action is free. -/
theorem free_rotation {z : Circle} {b : B} (h : turn (fun _ => z) b = b) : z = 1 := by
  let j : Index := (0, 1, 0, 0)
  have hn : ¬ Inside j (projection b) := by
    intro h
    have : ((1 : ℚ) : ℝ) ≤ ((0 : ℚ) : ℝ) := h.1.trans h.2
    norm_num at this
  obtain ⟨u, hu⟩ := (mem_range_rim _).mpr (restricted hn)
  have ht : (z : ℂ) * (coordinate j b).2 = (coordinate j b).2 :=
    congrArg (fun x => (coordinate j x).2) h
  rw [← hu] at ht
  apply Subtype.ext
  exact mul_right_cancel₀ (show (u : ℂ) ≠ 0 from Circle.coe_ne_zero u)
    (ht.trans (one_mul _).symm)

/-- A fixed-point-free homeomorphism in the homotopy class of the identity. -/
theorem fixedPointFree_rotation :
    ∃ e : B ≃ₜ B, (ContinuousMap.id B).Homotopic e.toContinuousMap ∧ ∀ b, e b ≠ b := by
  exact ⟨rotations (fun _ => -1), rotations_homotopic _, fun _ h =>
    Circle.neg_ne_self 1 (free_rotation h)⟩

/-- The rigid parameter space does not have the fixed-point property for
homeomorphisms. -/
theorem not_homeomorphismFixedPoint : ¬HomeomorphismFixedPointProperty B := by
  obtain ⟨e, -, he⟩ := fixedPointFree_rotation
  intro h
  obtain ⟨b, hb⟩ := h.out e
  exact he b hb

end TopologyByExample.GateRigid
