/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.PatchNerve
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Exactness on the mesh of a packed solid

The overlap of two labelled packs of cubes is an integer box. Glue
the local potentials there and pass from the edges within blocks to
all adjacent pairs of occupied cubes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}
  {h : ℝ} {v w u : Vertices π T h} {s : Steps (Vertices π T h)} {d e : Site}

namespace Frame

variable (r : Frame π U A V P T h)
  {c₁ c₂ : Cube π V P T h}

local notation "O" => owned π V P T h

include r

theorem overlap_path (i j : ι) (x : Cube π V P T h) (hx : x ∈ O i ∩ O j)
    (y : Cube π V P T h) (hy : y ∈ O i ∩ O j) :
    Relation.ReflTransGen
      (fun u v ↦ u ∈ O i ∩ O j ∧ v ∈ O i ∩ O j ∧ r.common.edge u v) x y := by
  let D := Icc (indices h (P i).lo ⊔ indices h (P j).lo)
    ((indices h (P i).hi - 1) ⊓ (indices h (P j).hi - 1))
  have he : D = (P i).slots h ∩ (P j).slots h := by
    ext d
    simp only [D, Block.slots, mem_Icc, mem_inter_iff, sup_le_iff, le_inf_iff]
    tauto
  have hd (d : Site) (ha : d ∈ D) : d ∈ (P i).slots h := by rw [he] at ha; exact ha.1
  have hm (d : Site) (ha : d ∈ D) : r.cell i d ∈ O i ∩ O j := by
    rw [he] at ha
    exact ⟨r.cell_mem .., r.also (r.cell_mem ..) (r.shared hx.1 hx.2)
      (by rw [r.address_cell ha.1]; exact ha.2)⟩
  have ax : address x ∈ D := by rw [he]; exact ⟨hx.1.2, hx.2.2⟩
  have ay : address y ∈ D := by rw [he]; exact ⟨hy.1.2, hy.2.2⟩
  have hs := box_path
    (r := fun u v ↦ u ∈ O i ∩ O j ∧ v ∈ O i ∩ O j ∧ r.common.edge u v)
    (f := r.cell i)
    (fun d ha e hb hne ↦ ⟨hm d ha, hm e hb, r.cell_adjacent (hd d ha) (hd e hb) hne⟩)
    (fun _ _ hu ↦ ⟨hu.2.1, hu.1, r.common.symm hu.2.2⟩) ax ay
  rwa [r.cell_address hx.1, r.cell_address hy.1] at hs

theorem split (hs : A.Splits) : r.nerve.Splits := by
  apply r.split_of_common
  intro c hc
  choose p hp using fun i ↦ box_potential (f := r.cell i) hc
    (fun _ hd _ he hne ↦ r.cell_adjacent hd he hne)
  refine r.patches.exact_of_paths hs (fun i x ↦ p i (address x)) ?_ r.overlap_path
  intro i x y hx hy he
  have hz := hp i (address x) hx.2 (address y) hy.2 (r.grid.mesh.close he.1)
  rwa [r.cell_address hx, r.cell_address hy] at hz

theorem simple [Finite ι] (hs : A.Splits) (hf : r.grid.mesh.Fits s) :
    s.Simple (Layout.marks (Grid.figures π T h (frontier (solid π V P)))) := by
  have := r.grid.finite
  have hu := Mesh.simple_front hf r.filling.thick r.filling.rooted (r.split hs)
  rw [r.filling.front hf] at hu
  have he : Grid.figures π T h (frontier (solid π V P)) =
      fun v ↦ (occupy π V P v.val).wall :=
    funext fun v ↦ (r.pack.boundary v.val).test r.pack.sheet
  rwa [he]

assert_standard_axioms simple

end Frame

end TopologyByExample.FixedPointIndex.Cubical
