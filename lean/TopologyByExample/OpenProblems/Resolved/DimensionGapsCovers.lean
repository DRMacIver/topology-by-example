/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsPull
import Mathlib.Tactic

/-!
# Flat covering projections

Use the products and listings of graph covers of TBE-OP-0172. Coordinate
maps are themselves flat covers. A listing gives enough coordinates to send
one specified vertex to any desired lift.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A : Graph} {C D : Cover A}

/-- The projection defined by a map over the identity is a covering when
the domain is a connected cover. -/
def betweenCovers (g : Cover.Map C D id) : Cover D.E where
  E := C.E
  f := g
  onto := Cover.Map.onto (CEpi.id _) g
  hom := g.hom
  lift x y h := by
    have e : A.adj (C x) (D y) := by
      have eq : D (g x) = C x := g.comm x
      rw [← eq]
      exact D.hom h
    obtain ⟨u, ⟨hu, he⟩, huniq⟩ := C.lift x (D y) e
    refine ⟨u, ⟨hu, D.lift_unique (g.hom hu) h ((g.comm u).trans he)⟩, ?_⟩
    rintro z ⟨hz, rfl⟩
    exact huniq _ ⟨hz, (g.comm z).symm⟩

/-- A cover flat over the base is also flat over any intermediate cover. -/
theorem Flat.over {C D : Cover A} (hc : Flat C) (g : Cover.Map C D id) :
    Flat (betweenCovers g) := by
  intro x y z h k e
  have h₁ : D (g x) = C x := g.comm x
  have h₂ : D (g z) = C z := g.comm z
  apply hc _ _ _ h k
  rw [← h₁, ← h₂]
  exact D.hom e

/-- The component of a pair of lifts is a joint refinement of the two covers. -/
theorem joint_flat (hc : Flat C) (hd : Flat D) :
    Joint (proj C) (proj D) .covering .covering := by
  intro x y e
  let u : (C.product D).V := ⟨(x, y), e⟩
  let U := (C.product D).component u
  let p : Cover.Map U C id := ⟨fun z ↦ z.val.val.1, fun h ↦ h.1, fun _ ↦ rfl⟩
  let q : Cover.Map U D id := ⟨fun z ↦ z.val.val.2, fun h ↦ h.2, fun z ↦ z.val.property.symm⟩
  have hU : Flat U := by
    intro a b c h k l
    refine ⟨hc _ _ _ h.1 k.1 l, hd _ _ _ h.2 k.2 ?_⟩
    rw [← a.val.property, ← c.val.property]
    exact l
  refine ⟨U.E, _, _, Has.cov (betweenCovers p) (hU.over p), Has.cov (betweenCovers q) (hU.over q),
    fun z ↦ z.val.property, ?_, ⟨u, (C.product D).base u⟩, rfl, rfl⟩
  exact fun _ _ h k ↦ Subtype.ext (Subtype.ext (Prod.ext h k))

/-- A single flat cover dominates a given cover with every prescription
at any one vertex. -/
theorem Flat.listing (hc : Flat C) :
    ∃ D : Cover A, Flat D ∧ D.Rich C := by
  classical
  let x := Classical.arbitrary C.E.V
  let u : C.lists.V := ⟨(C x, fun y ↦ if C y = C x then y else x),
    fun y ↦ by dsimp; split <;> first | assumption | rfl,
    fun y hy ↦ ⟨y, ite_eq_left hy⟩⟩
  let U := C.lists.component u
  let π (i : C.E.V) : Cover.Map U C id :=
    ⟨fun z ↦ z.val.val.2 i, fun h ↦ h i, fun z ↦ z.val.property.1 i⟩
  refine ⟨U, ?_, ?_⟩
  · intro a b c h k e i
    refine hc _ _ _ (h i) (k i) ?_
    rw [a.val.property.1 i, c.val.property.1 i]
    exact e
  · intro v y hy
    obtain ⟨i, hi⟩ := v.val.property.2 y hy.symm
    exact ⟨π i, hi⟩

end TopologyByExample.OpenProblems.Resolved.SquareTower
