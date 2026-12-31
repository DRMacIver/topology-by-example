/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Address

/-!
# Overlap and adjacency of the labelled cube patches

Three pairwise overlapping blocks have a common cube. An edge joining
cubes with different labels splits into two edges through the preferred
cube at a common vertex.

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

theorem triple (h₁ : A.edge i j) (h₂ : A.edge j k) (h₃ : A.edge i k) :
    ∃ c, c ∈ O i ∧ c ∈ O j ∧ c ∈ O k := by
  let d : Site := fun l ↦ max (index h ((P i).lo l))
    (max (index h ((P j).lo l)) (index h ((P k).lo l)))
  have upper (u : ι) (e₁ : A.edge i u) (e₂ : A.edge j u) (e₃ : A.edge k u)
      (l : Axis) : d l < index h ((P u).hi l) :=
    max_lt (r.lower_lt e₁ l) (max_lt (r.lower_lt e₂ l) (r.lower_lt e₃ l))
  have hi : d ∈ (P i).slots h := Block.slot_iff.mpr fun l ↦
    ⟨le_max_left .., upper _ (A.refl i) (A.symm h₁) (A.symm h₃) l⟩
  have hj : d ∈ (P j).slots h := Block.slot_iff.mpr fun l ↦
    ⟨(le_max_left ..).trans (le_max_right ..), upper _ h₁ (A.refl j) (A.symm h₂) l⟩
  have hk : d ∈ (P k).slots h := Block.slot_iff.mpr fun l ↦
    ⟨(le_max_right ..).trans (le_max_right ..), upper _ h₃ h₂ (A.refl k) l⟩
  obtain ⟨c, hc, he⟩ := r.find hi
  exact ⟨_, hc, r.also hc h₁ (he.symm ▸ hj), r.also hc h₃ (he.symm ▸ hk)⟩

theorem bridge (he : r.nerve.edge c₁ c₂) (h₁ : c₁ ∈ O i) (h₂ : c₂ ∈ O j) :
    ∃ c ∈ O i ∩ O j, r.nerve.edge c₁ c ∧ r.nerve.edge c c₂ := by
  have ht := r.filling.thick c₁.property
  obtain ⟨v, hv, hw, -⟩ := ht.triple (y := c₂.val) he (r.grid.mesh.refl _)
    (r.grid.mesh.symm he)
  have hi := ((r.corner hv).mp h₁).1
  have hj := ((r.corner hw).mp h₂).1
  obtain ⟨z, hz, hp⟩ := (r.room (in_solid hi)).foot (polar (normals P) (π v.val))
  have hzi : owns V P i z := (r.corner hz).mpr ⟨hi, hp.symm ▸ r.pack.generic.preferred _ _⟩
  have hzj : owns V P j z := (r.corner hz).mpr ⟨hj, hp.symm ▸ r.pack.generic.preferred _ _⟩
  exact ⟨⟨z, i, hzi⟩, ⟨hzi, hzj⟩, hv.common hz, hz.common hw⟩

end Frame

end TopologyByExample.FixedPointIndex.Cubical
