/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Bridge

/-!
# Edges contained in a common block

First retain only the adjacencies within one block. A cocycle potential
for these edges is already a potential on every edge, by the preferred
cube construction.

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

/-- The nerve with just the edges in a single labelled block. -/
def common : Nerve (Cube π V P T h) where
  edge x y := r.nerve.edge x y ∧ ∃ i, x ∈ O i ∧ y ∈ O i
  refl x := by
    obtain ⟨i, hi⟩ := x.property
    exact ⟨r.nerve.refl _, i, hi, hi⟩
  symm := by
    rintro x y ⟨he, i, hi, hj⟩
    exact ⟨r.nerve.symm he, i, hj, hi⟩

theorem patches : r.common.Patches A O :=
  ⟨fun _ _ he ↦ he.2, fun _ _ _ ↦ r.shared, fun _ _ _ ↦ r.triple⟩

theorem split_of_common (hs : r.common.Splits) : r.nerve.Splits := by
  intro c hc
  have hl : r.common ≤ r.nerve := fun _ _ he ↦ he.1
  obtain ⟨p, hp⟩ := hs c (hc.mono hl)
  refine ⟨p, fun x y he ↦ ?_⟩
  obtain ⟨i, hi⟩ := x.property
  obtain ⟨j, hj⟩ := y.property
  obtain ⟨z, hz, h₁, h₂⟩ := r.bridge he hi hj
  rw [← hc h₁ h₂ he, hp (show r.common.edge x z from ⟨h₁, i, hi, hz.1⟩),
    hp (show r.common.edge z y from ⟨h₂, j, hz.2, hj⟩),
    add_assoc, ← add_assoc (p z), bit_double, zero_add]

/-- A choice of cubes at integer sites in each block. -/
def cell (i : ι) (d : Site) : Cube π V P T h := (r.select i d).choose

theorem cell_mem (i : ι) (d : Site) : r.cell i d ∈ O i :=
  (r.select i d).choose_spec.1

theorem address_cell (hd : d ∈ (P i).slots h) : address (r.cell i d) = d :=
  (r.select i d).choose_spec.2 hd

theorem cell_address (hx : c₁ ∈ O i) : r.cell i (address c₁) = c₁ :=
  r.same (r.cell_mem ..) hx (r.address_cell hx.2)

theorem cell_adjacent (hd : d ∈ (P i).slots h) (he : e ∈ (P i).slots h)
    (hne : Near d e) : r.common.edge (r.cell i d) (r.cell i e) := by
  have hd' := r.cell_mem i d
  have he' := r.cell_mem i e
  exact ⟨r.adjacent hd' he' (by rw [r.address_cell hd, r.address_cell he]; exact hne),
    _, hd', he'⟩

end Frame

end TopologyByExample.FixedPointIndex.Cubical
