/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Rails
public import TopologyByExample.Theorems.FixedPointCubical.Geometric
public import TopologyByExample.Theorems.FixedPointCubical.Sphere
public import TopologyByExample.Theorems.FixedPointCubical.Down

/-!
# Geometric edge and face data of a finite mesh on a closed wall

Collect a secondary lattice neighbourhood and a choice of steps.
Only steps based on incident vertices will be used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

/-- A closed wall of Euler value two, carried on a chosen grid. -/
structure Tiling (S : Set Pt) (h : ℝ) where
  /-- A compact neighbourhood providing space for the auxiliary cubical mesh. -/
  region : Set Pt
  sphere : Sphere id S
  carried : Grid.Carried id region h S
  /-- Steps between adjacent vertices, extended to permutations. -/
  s : Steps (Vertices id region h)
  fits : carried.grid.mesh.Fits s

namespace Tiling

variable (A : Tiling S h)

/-- Sites of the surrounding three-dimensional grid. -/
abbrev Sites := Vertices id A.region h

/-- Marked faces. -/
abbrev q : Marks A.Sites := Layout.marks (Grid.figures id A.region h S)

/-- Active vertices. -/
abbrev N := Node A.s A.q

/-- Edges. -/
abbrev E := Seg A.s A.q

/-- Faces. -/
abbrev F := Chosen A.q

theorem finite : Finite A.Sites := A.carried.grid.finite

include A in
theorem pos : 0 < h := A.carried.grid.pos

theorem layout : Layout A.carried.grid.mesh A.s (Grid.figures id A.region h S) :=
  A.carried.layout A.fits

theorem genuine : A.s.Genuine A.q := A.layout.genuine

theorem paired : A.s.Paired A.q := by
  apply A.layout.paired
  exact A.layout.closed_of_wall fun v hv ↦
    A.sphere.without id_sheet _ ((A.carried.wall.model _).here.mpr hv)

theorem simple : A.s.Simple A.q :=
  (A.carried.closed A.fits A.sphere.connected (A.sphere.without id_sheet)).2.mp A.sphere.value

theorem joined : A.s.FaceJoined A.q := A.carried.joined A.fits A.sphere.connected.isPreconnected

/-- Lower endpoint of the edge. -/
abbrev foot (e : A.E) : A.N := A.s.start A.q e

/-- Upper endpoint of the edge. -/
abbrev head (e : A.E) : A.N := A.s.stop A.q e

/-- Geometric position of an active vertex. -/
abbrev pt (v : A.N) : Pt := v.val.val

/-- The axis of a marked edge. -/
abbrev axis (e : A.E) : Axis := e.val.1

theorem pt_inj : Function.Injective A.pt :=
  fun _ _ e ↦ Subtype.ext (Subtype.ext e)

theorem mem (v : A.N) : A.pt v ∈ S :=
  (A.carried.wall.model _).here.mpr (A.layout.node_iff.mp v.property)

theorem lattice (v : A.N) : Lattice h (A.pt v) := v.val.property.2

theorem at_vertex (ha : a ∈ S) (hl : Lattice h a) : ∃ v : A.N, A.pt v = a := by
  let v : A.Sites := ⟨a, A.carried.subset ha, hl⟩
  exact ⟨⟨v, A.layout.node_iff.mpr ((A.carried.wall.model _).here.mp ha)⟩, rfl⟩

theorem coord (v : A.Sites) (hv : v.val ∈ S) (i) :
    (A.s i v).val = v.val + stride h i := by
  obtain ⟨hs, ho⟩ := A.carried.grid.axis (A.fits.forward (A.carried.room hv) i)
  ext j
  by_cases hj : j = i
  · subst j
    rw [Pi.add_apply, stride_self]
    exact hs
  rw [Pi.add_apply, stride_other h hj, add_zero]
  exact (ho _ hj).symm

theorem head_eq (e : A.E) : A.pt (A.head e) = A.pt (A.foot e) + stride h (A.axis e) :=
  A.coord _ (A.mem (A.foot e)) _

theorem distinct (e : A.E) : A.pt (A.foot e) ≠ A.pt (A.head e) := by
  rw [A.head_eq]
  exact fun he ↦ stride_ne_zero A.pos _ (add_left_cancel (he.symm.trans (add_zero _).symm))

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
