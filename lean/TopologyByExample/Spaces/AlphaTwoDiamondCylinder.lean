/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondBasic

/-!
# Finite cylinders in the Boolean cube

Every open neighbourhood of a compact set contains a clopen cylinder
around the whole set. We encode cylinders by finite restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Restriction to an indicated set of coordinates. -/
def cut (d : Finset J) (x : X) : d → F := fun i ↦ x i

theorem continuous_cut (d : Finset J) : Continuous (cut d) :=
  continuous_pi fun i ↦ continuous_apply i.val

theorem cut_eq {d : Finset J} {x y : X} : cut d x = cut d y ↔ EqOn x y ↑d := by
  constructor
  · exact fun he i hi ↦ congrFun he ⟨i,hi⟩
  · exact fun he ↦ funext fun i ↦ he i.property

theorem exists_coords {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ d : Finset J, ∀ y : X, EqOn y x ↑d → y ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨d, W, hw, hs⟩ := isOpen_pi_iff.mp ho x hx
  refine ⟨d, fun y h ↦ hv (hs ?_)⟩
  intro j hj
  rw [h hj]
  exact (hw j hj).2

/-- A finite union of basic cylinders on a common finite support. -/
abbrev Cyl := Σ d : Finset J, Set (d → F)

/-- Membership in a cylinder. -/
def holds (o : Cyl) (x : X) : Prop := cut o.1 x ∈ o.2

theorem holds_congr {o : Cyl} {x y : X} (h : EqOn x y ↑o.1) : holds o x ↔ holds o y := by
  unfold holds
  rw [cut_eq.mpr h]

theorem holds_open (o : Cyl) : IsOpen {x | holds o x} :=
  (isOpen_discrete o.2).preimage (continuous_cut _)

/-- The largest cylinder on the given support contained in a given set. -/
def inside (d : Finset J) (U : Set X) : Cyl :=
  ⟨d,{p | ∀ y, cut d y = p → y ∈ U}⟩

theorem holds_inside {d : Finset J} {U : Set X} {x : X} :
    holds (inside d U) x ↔ ∀ y, EqOn y x ↑d → y ∈ U := by
  change (∀ y, cut d y = cut d x → y ∈ U) ↔ _
  simp only [cut_eq]

theorem compact_cyl {K U : Set X} (hk : IsCompact K) (hu : IsOpen U) (h : K ⊆ U) :
    ∃ o : Cyl, (∀ x ∈ K, holds o x) ∧ ∀ x, holds o x → x ∈ U := by
  classical
  have hd : Monotone fun d : Finset J ↦ {x | holds (inside d U) x} := by
    intro d e he x hx
    exact holds_inside.mpr fun y hy ↦ holds_inside.mp hx y (hy.mono he)
  obtain ⟨d,hc⟩ := hk.elim_directed_cover _ (fun _ ↦ holds_open _) (fun x hx ↦
    let ⟨d,hd⟩ := exists_coords (hu.mem_nhds (h hx))
    mem_iUnion.mpr ⟨d,holds_inside.mpr hd⟩) hd.directed_le
  exact ⟨inside d U, fun _ hx ↦ hc hx, fun x hx ↦ holds_inside.mp hx x (fun _ _ ↦ rfl)⟩

/-- A single coordinate is zero. -/
def vanishing (j : J) : Cyl :=
  ⟨{j}, {p | p ⟨j,Finset.mem_singleton_self _⟩ = 0}⟩

@[simp] theorem holds_vanishing (j : J) (x : X) : holds (vanishing j) x ↔ x j = 0 := .rfl

end TopologyByExample.Alpha.DiamondGroup
