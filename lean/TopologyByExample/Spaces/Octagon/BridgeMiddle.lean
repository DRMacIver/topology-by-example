/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeSide

/-!
# Middle slice and paths in a double mapping cylinder

The overlap of the sides retracts onto a middle slice. If the initial
side is path connected and the gluing map meets every component of the
final side, the cylinder is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Bridge

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  (f : C(A, X)) (g : C(A, Y))

/-- A chosen interior parameter. -/
def center : Ioo (0 : I) 1 := ⟨Classical.choose (exists_between (zero_lt_one : (0 : I) < 1)),
    Classical.choose_spec (exists_between zero_lt_one)⟩

/-- Move from the central parameter to any given interior one. -/
def adjust (s : I) (t : Ioo (0 : I) 1) : Ioo (0 : I) 1 :=
  ⟨max (min center.val (max t.val (σ s))) (min s t.val),
    lt_max_of_lt_left (lt_min center.property.1 (lt_max_of_lt_left t.property.1)),
    max_lt (lt_of_le_of_lt (min_le_left _ _) center.property.2)
      (lt_of_le_of_lt (min_le_right _ _) t.property.2)⟩

theorem adjust_zero (t : Ioo (0 : I) 1) : adjust 0 t = center := by
  apply Subtype.ext
  simp only [adjust, unitInterval.symm_zero, max_eq_right t.property.2.le,
    min_eq_left center.property.2.le, min_eq_left t.property.1.le,
    max_eq_left center.property.1.le]

theorem adjust_one (t : Ioo (0 : I) 1) : adjust 1 t = t := by
  apply Subtype.ext
  simp only [adjust, unitInterval.symm_one, max_eq_left t.property.1.le,
    min_eq_right t.property.2.le, max_eq_right (min_le_right _ _)]

/-- Projection onto the second coordinate of a product with an open interval. -/
def drop : (Ioo (0 : I) 1 × A) ≃ₕ A where
  toFun := .snd
  invFun := ⟨fun x ↦ (center, x), continuous_const.prodMk continuous_id⟩
  left_inv := by
    refine ⟨⟨⟨fun p ↦ (adjust p.1 p.2.1, p.2.2), ?_⟩, ?_, ?_⟩⟩
    · refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_snd.snd
      exact (continuous_const.min (continuous_snd.fst.subtypeVal.max
        (unitInterval.symmHomeomorph.continuous.comp continuous_fst))).max
        (continuous_fst.min continuous_snd.fst.subtypeVal)
    · exact fun p ↦ Prod.ext (adjust_zero p.1) rfl
    · exact fun p ↦ Prod.ext (adjust_one p.1) rfl
  right_inv := .refl _

/-- The overlap has the homotopy type of the gluing space. -/
def middle : ↥(U f g ∩ V f g) ≃ₕ A :=
  (overlap f g).symm.toHomotopyEquiv.trans drop

theorem middle_mid (t : Ioo (0 : I) 1) (a : A) :
    middle f g ⟨mid t a, mid_mem _ _ _ _⟩ = a := by
  change ((overlap f g).symm (overlap f g (t, a))).2 = a
  rw [Homeomorph.symm_apply_apply]

theorem middle_inv (a : A) : ((middle f g).invFun a).val = mid center a := rfl

theorem pathConnected [PathConnectedSpace X] (hg : ∀ y, ∃ a, Joined (g a) y) :
    PathConnectedSpace (Bridge f g) := by
  let x : X := Classical.arbitrary _
  suffices ∀ z : Bridge f g, Joined (left x) z from
    ⟨⟨left x⟩, fun z w ↦ (this z).symm.trans (this w)⟩
  have aux (a : A) (t : I) : Joined (left x) (line f g t a) := by
    have p : Joined (0 : I) t := ⟨⟨⟨fun s ↦ min s t, continuous_id.min continuous_const⟩,
      min_eq_left unitInterval.nonneg', min_eq_right unitInterval.le_one'⟩⟩
    have h := p.map
      ((tube f g).continuous.comp (continuous_id.prodMk (continuous_const (y := a))))
    change Joined (line f g 0 a) (line f g t a) at h
    rw [line_zero] at h
    exact ((PathConnectedSpace.joined x (f a)).map (first f g).continuous).trans h
  intro z
  cases z with
  | left y => exact (PathConnectedSpace.joined x y).map (first f g).continuous
  | right y =>
    obtain ⟨a, ha⟩ := hg y
    have h := aux a 1
    rw [line_one] at h
    exact h.trans (ha.map (last f g).continuous)
  | mid t a => rw [← line_mid]; exact aux _ _

instance [PathConnectedSpace X] [PathConnectedSpace Y] [Nonempty A] :
    PathConnectedSpace (Bridge f g) :=
  pathConnected f g fun y ↦ ⟨Classical.arbitrary _, PathConnectedSpace.joined _ y⟩

end TopologyByExample.CWOctagon.Bridge
