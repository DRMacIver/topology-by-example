/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Frame

/-!
# Cubes of a labelled block

The cubes contributed by any one chart have rectangular integer
coordinates, with the usual adjacency. On overlaps their coordinates
agree.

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

/-- Occupied small cubes, named by their lower corner. -/
abbrev Cube (π : X → Pt) (V : ι → Set X) (P : ι → Block) (T : Set X) (h : ℝ) :=
  {v : Vertices π T h // taken V P v}

/-- Integer address of the lower corner. -/
def address (v : Cube π V P T h) : Site := indices h (π v.val.val)

/-- Occupied cubes in one chart block. -/
def owned (π : X → Pt) (V : ι → Set X) (P : ι → Block) (T : Set X) (h : ℝ)
    (i : ι) : Set (Cube π V P T h) :=
  {v | owns V P i v.val}

namespace Frame

variable (r : Frame π U A V P T h)
  {c₁ c₂ : Cube π V P T h}

local notation "O" => owned π V P T h

/-- The nerve of the occupied cubes. -/
def nerve := r.grid.mesh.cubes (taken V P)

include r

theorem lower_lt (he : A.edge i j) (l : Axis) :
    index h ((P i).lo l) < index h ((P j).hi l) :=
  (index_strict ((r.aligned i).1 l) ((r.aligned j).2 l) r.grid.pos).mpr
    (r.pack.linked he l)

theorem base (i : ι) : indices h (P i).lo ∈ (P i).slots h :=
  Block.slot_iff.mpr fun l ↦ ⟨le_rfl, r.lower_lt (A.refl _) l⟩

theorem find (hd : d ∈ (P i).slots h) : ∃ c ∈ O i, address c = d := by
  have ha := (r.aligned i).region r.grid.pos hd
  let x := r.pack.lift i (locate h d)
  have hx : x ∈ brick π V P i := r.pack.lift_mem ha
  have he : π x = locate h d := r.pack.project_lift ha
  let v : Vertices π T h := ⟨x, r.inside (in_solid hx), he.symm ▸ locate_mem h d⟩
  have hv : indices h (π v.val) = d := by
    change indices h (π x) = d
    rw [he, indices_locate r.grid.pos]
  have ho : owns V P i v := ⟨hx.1, hv.symm ▸ hd⟩
  exact ⟨⟨v, i, ho⟩, ho, hv⟩

theorem select (i : ι) (d : Site) : ∃ c ∈ O i, d ∈ (P i).slots h → address c = d := by
  by_cases hd : d ∈ (P i).slots h
  · obtain ⟨c, hc, he⟩ := r.find hd
    exact ⟨_, hc, fun _ ↦ he⟩
  obtain ⟨c, hc, -⟩ := r.find (r.base i)
  exact ⟨_, hc, fun hh ↦ (hd hh).elim⟩

theorem same (h₁ : c₁ ∈ O i) (h₂ : c₂ ∈ O i) (he : address c₁ = address c₂) : c₁ = c₂ := by
  have hv := congrArg (locate h) he
  unfold address at hv
  rw [locate_indices c₁.val.property.2 r.grid.pos, locate_indices c₂.val.property.2 r.grid.pos]
    at hv
  exact Subtype.ext (Subtype.ext (r.pack.toAtlas.inj i h₁.1 h₂.1 hv))

theorem adjacent (h₁ : c₁ ∈ O i) (h₂ : c₂ ∈ O i)
    (he : Near (address c₁) (address c₂)) : r.nerve.edge c₁ c₂ := by
  change dist c₁.val.val c₂.val.val ≤ h
  rw [← r.pack.metric h₁.1 h₂.1]
  exact c₁.val.property.2.dist c₂.val.property.2 r.grid.pos he

theorem shared (h₁ : c₁ ∈ O i) (h₂ : c₁ ∈ O j) : A.edge i j :=
  r.pack.toAtlas.edge h₁.1 h₂.1

theorem also (h₁ : c₁ ∈ O i) (he : A.edge i j) (hd : address c₁ ∈ (P j).slots h) :
    c₁ ∈ O j := by
  have ha := (r.aligned j).region r.grid.pos hd
  unfold address at ha
  rw [locate_indices c₁.val.property.2 r.grid.pos] at ha
  exact ⟨(r.pack.overlap h₁.1).mpr ⟨he, r.pack.inside _ ha⟩, hd⟩

end Frame

end TopologyByExample.FixedPointIndex.Cubical
