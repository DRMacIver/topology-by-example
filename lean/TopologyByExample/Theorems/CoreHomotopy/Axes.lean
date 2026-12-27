/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreHomotopy.Whisker
public import TopologyByExample.Slices.FiniteT0.BundlePart12
import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Open wedges with an extra point between the summands

Attach a point to each space and take the coordinate axes through
the two new points. The axes are open, they intersect at a single
point, and each projects by a homotopy equivalence onto the relevant
original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open Wedge FinitePoset.PerfectWedge

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The two coordinate axes through open singletons form an open wedge. -/
theorem open_axes {x : X} {y : Y} (hx : IsOpen ({x} : Set X)) (hy : IsOpen ({y} : Set Y)) :
    ∃ (A B : Set (axes x y)) (p : axes x y),
      IsOpenWedge A B p ∧ Nonempty (A ≃ₜ X) ∧ Nonempty (B ≃ₜ Y) := by
  let A : Set (axes x y) := {z | z.val.2 = y}
  let B : Set (axes x y) := {z | z.val.1 = x}
  let p : axes x y := ⟨(x, y), Or.inl rfl⟩
  refine ⟨A, B, p, ⟨hy.preimage continuous_subtypeVal.snd, hx.preimage continuous_subtypeVal.fst,
    eq_univ_of_forall fun z ↦ z.property, ?_⟩, ⟨?_⟩, ⟨?_⟩⟩
  · ext z
    exact ⟨fun h ↦ Subtype.ext (Prod.ext h.2 h.1),
      fun h ↦ (show z = p from h).symm ▸ (show p ∈ A ∩ B from ⟨rfl, rfl⟩)⟩
  · exact {
      toFun := fun z ↦ z.val.val.1
      invFun := fun u ↦ ⟨⟨(u, y), Or.inl rfl⟩, rfl⟩
      left_inv := fun z ↦ Subtype.ext (Subtype.ext (Prod.ext rfl (Eq.symm z.property)))
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).fst
      continuous_invFun := ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _ }
  · exact {
      toFun := fun z ↦ z.val.val.2
      invFun := fun v ↦ ⟨⟨(x, v), Or.inr rfl⟩, rfl⟩
      left_inv := fun z ↦ Subtype.ext (Subtype.ext (Prod.ext (Eq.symm z.property) rfl))
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).snd
      continuous_invFun := ((continuous_const.prodMk continuous_id).subtype_mk _).subtype_mk _ }

/-- An open wedge of path-connected spaces is path connected. -/
theorem pathConnected_wedge {W : Type} [TopologicalSpace W] {A B : Set W} {p : W}
    (h : IsOpenWedge A B p) [PathConnectedSpace A] [PathConnectedSpace B] :
    PathConnectedSpace W := by
  have ha : IsPathConnected A := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hb : IsPathConnected B := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  exact pathConnectedSpace_iff_univ.mpr (h.union_eq ▸ ha.union hb ⟨p, h.mem_inter⟩)

/-- An open wedge model for two countable path-connected Alexandrov T₀ spaces.
Each of its two open summands carries the homotopy type of an original space. -/
theorem exists_open_wedge (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [Countable X] [Countable Y] [T0Space X] [T0Space Y]
    [AlexandrovDiscrete X] [AlexandrovDiscrete Y] [PathConnectedSpace X] [PathConnectedSpace Y] :
    ∃ (W : Type) (_ : TopologicalSpace W) (A B : Set W) (p : W),
      Countable W ∧ T0Space W ∧ AlexandrovDiscrete W ∧ PathConnectedSpace W ∧
      IsOpenWedge A B p ∧ Nonempty (ContinuousMap.HomotopyEquiv A X) ∧
      Nonempty (ContinuousMap.HomotopyEquiv B Y) := by
  obtain ⟨x⟩ := ‹PathConnectedSpace X›.nonempty
  obtain ⟨y⟩ := ‹PathConnectedSpace Y›.nonempty
  obtain ⟨A, B, p, h, ⟨a⟩, ⟨b⟩⟩ := open_axes (Whisker.isOpen_tip x) (Whisker.isOpen_tip y)
  let e := a.toHomotopyEquiv.trans (Whisker.projection x)
  let f := b.toHomotopyEquiv.trans (Whisker.projection y)
  have := pathConnectedSpace_of_homotopyEquiv e
  have := pathConnectedSpace_of_homotopyEquiv f
  exact ⟨_, _, A, B, p, inferInstance, inferInstance, inferInstance, pathConnected_wedge h,
    h, ⟨e⟩, ⟨f⟩⟩

end TopologyByExample.CoreHomotopy
