/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondCylinder
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Characters of the Boolean cube

A point outside a compact subgroup can be separated from it by a
continuous character. The character factors through a finite projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- A continuous Boolean character of the ambient group. -/
abbrev Mask := X →ₜ+ F

/-- A character can be read on the indicated coordinates. -/
def Supports (m : Mask) (C : Set J) : Prop :=
  ∀ x y : X, EqOn x y C → m x = m y

theorem Supports.mono {m : Mask} {C D : Set J} (h : Supports m C) (hc : C ⊆ D) :
    Supports m D := fun x y he ↦ h x y (he.mono hc)

theorem Supports.add {m n : Mask} {C : Set J} (hm : Supports m C) (hn : Supports n C) :
    Supports (m + n) C := by
  intro x y he
  change m x + n x = m y + n y
  rw [hm x y he, hn x y he]

theorem mask_coords (m : Mask) :
    ∃ d : Finset J, ∀ x : X, EqOn x 0 ↑d → m x = 0 :=
  exists_coords (x := 0) ((isOpen_discrete {0}).preimage m.continuous |>.mem_nhds
    (show (0 : X) ∈ m ⁻¹' {(0 : F)} from map_zero m))

/-- A coordinate character. -/
def coordinate (j : J) : Mask where
  toFun x := x j
  map_zero' := rfl
  map_add' _ _ := rfl
  continuous_toFun := continuous_apply j

theorem supports_coordinate {C : Set J} {j : J} (hj : j ∈ C) :
    Supports (coordinate j) C := fun _ _ he ↦ he hj

theorem exists_mask (K : AddSubgroup X) (hk : IsCompact (K : Set X))
    (x : X) (hx : x ∉ K) :
    ∃ m : Mask, (∀ y ∈ K, m y = 0) ∧ m x ≠ 0 := by
  obtain ⟨d, hd⟩ := exists_coords (hk.isClosed.isOpen_compl.mem_nhds hx)
  let a : X →+ (d → F) := { toFun := cut d, map_zero' := rfl, map_add' := fun _ _ ↦ rfl }
  let V := AddSubgroup.toZModSubmodule 2 (K.map a)
  have hout : a x ∉ V := by
    rintro ⟨y, hy, he⟩
    exact hd y (cut_eq.mp he) hy
  obtain ⟨f, hfx, hf⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hout inferInstance
  let m : Mask :=
    { toFun := fun y ↦ f (cut d y)
      map_zero' := map_zero f
      map_add' := fun y z ↦ map_add f (cut d y) (cut d z)
      continuous_toFun := (continuous_of_discreteTopology (f := f)).comp (continuous_cut d) }
  refine ⟨m, fun y hy ↦ ?_, hfx⟩
  have h : f (a y) ∈ V.map f := ⟨a y,⟨y,hy,rfl⟩,rfl⟩
  rw [hf] at h
  exact h

end TopologyByExample.Alpha.DiamondGroup
