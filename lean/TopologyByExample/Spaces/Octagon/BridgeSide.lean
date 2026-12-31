/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeOpen

/-!
# Deforming the open sides of the double mapping cylinder

Cut each interval at a prescribed height. On the open side of the initial
end, this deforms the identity to the projection onto that end. Reversing
the cylinder gives the corresponding equivalence at the final end.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Bridge

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  (f : C(A, X)) (g : C(A, Y))

/-- Send every half-open interval to its initial end. -/
def foldU : U f g → X
  | ⟨left x, _⟩ => x
  | ⟨right _, h⟩ => False.elim (lt_irrefl (1 : I) h)
  | ⟨mid _ a, _⟩ => f a

theorem foldU_line (t : Iio (1 : I)) (a : A) :
    foldU f g (partialTube f g (t, a)) = f a := by
  by_cases ht : t.val = 0
  · rw [show partialTube f g (t, a) = start f g (f a) from
      Subtype.ext ((congrArg (line f g · a) ht).trans (line_zero _ _ _))]
    rfl
  let s : Ioo (0 : I) 1 := ⟨t, lt_of_le_of_ne unitInterval.nonneg' (Ne.symm ht), t.property⟩
  rw [show partialTube f g (t, a) = ⟨mid s a, (mid_mem _ _ _ _).1⟩ from
    Subtype.ext (line_mid f g s a)]
  rfl

/-- Projection onto the initial end. -/
def retractU : C(U f g, X) :=
  ⟨foldU f g, (onU_quotient f g).continuous_iff.mpr (continuous_sum_dom.mpr
    ⟨continuous_id, (f.continuous.comp continuous_snd).congr fun p ↦
      (foldU_line f g p.1 p.2).symm⟩)⟩

/-- Restrict the cylinder to a given height. -/
def cut (s : I) (p : U f g) : U f g :=
  if h : s < height p.val then
    match p with
    | ⟨left x, _⟩ => start f g x
    | ⟨right _, ht⟩ => False.elim (lt_irrefl (1 : I) ht)
    | ⟨mid t a, _⟩ => partialTube f g (⟨s, h.trans t.property.2⟩, a)
  else p

theorem cut_start (s : I) (x : X) : cut f g s (start f g x) = start f g x := by
  unfold cut
  exact dite_eq_right (not_lt_of_ge unitInterval.nonneg')

theorem cut_line (s : I) (t : Iio (1 : I)) (a : A) :
    cut f g s (partialTube f g (t, a)) =
      partialTube f g (⟨min s t.val, lt_of_le_of_lt (min_le_right _ _) t.property⟩, a) := by
  by_cases h : s < t.val
  · let v : Ioo (0 : I) 1 := ⟨t, unitInterval.nonneg'.trans_lt h, t.property⟩
    rw [show partialTube f g (t, a) = ⟨mid v a, (mid_mem _ _ _ _).1⟩ from
      Subtype.ext (line_mid f g v a)]
    unfold cut
    split
    · apply Subtype.ext
      exact congrArg (line f g · a) (min_eq_left h.le).symm
    · exact absurd h (by assumption)
  · have h' : ¬s < height (partialTube f g (t, a)).val := by
      change ¬s < height (line f g t a)
      rwa [height_line]
    simp only [cut, h', ↓reduceDIte]
    exact Subtype.ext (congrArg (line f g · a) (min_eq_right (le_of_not_gt h)).symm)

theorem continuous_cut : Continuous (fun p : I × U f g ↦ cut f g p.1 p.2) := by
  apply (onU_quotient f g).continuous_lift_prod_right
  apply (Homeomorph.prodSumDistrib.symm.isQuotientMap).continuous_iff.mpr
  apply continuous_sum_dom.mpr
  refine ⟨((start f g).continuous.comp continuous_snd).congr fun p ↦ (cut_start f g p.1 p.2).symm,
    ?_⟩
  let b (p : I × Iio (1 : I) × A) : Iio (1 : I) :=
    ⟨min p.1 p.2.1.val, lt_of_le_of_lt (min_le_right _ _) p.2.1.property⟩
  have hc : Continuous b :=
    (continuous_fst.min continuous_snd.fst.subtypeVal).subtype_mk _
  exact ((partialTube f g).continuous.comp (hc.prodMk continuous_snd.snd)).congr fun p ↦
    (cut_line f g p.1 p.2.1 p.2.2).symm


theorem cut_zero (z : U f g) : cut f g 0 z = start f g (retractU f g z) := by
  obtain ⟨x | ⟨t, a⟩, rfl⟩ := (onU_quotient f g).surjective z
  · exact cut_start f g 0 x
  change cut f g 0 (partialTube f g (t, a)) = start f g (foldU f g (partialTube f g (t, a)))
  rw [cut_line, foldU_line]
  exact Subtype.ext ((congrArg (line f g · a) (min_eq_left unitInterval.nonneg')).trans
    (line_zero _ _ _))

theorem cut_one (z : U f g) : cut f g 1 z = z := by
  unfold cut
  exact dite_eq_right (not_lt_of_ge unitInterval.le_one')

/-- The initial end is a deformation retract of its open side. -/
def equivU : U f g ≃ₕ X where
  toFun := retractU f g
  invFun := start f g
  left_inv := ⟨⟨⟨fun p ↦ cut f g p.1 p.2, continuous_cut f g⟩, cut_zero f g, cut_one f g⟩⟩
  right_inv := .refl _

theorem equivU_start (x : X) : equivU f g (start f g x) = x := rfl

theorem equivU_mid (t : Ioo (0 : I) 1) (a : A) :
    equivU f g ⟨mid t a, (mid_mem _ _ _ _).1⟩ = f a := rfl

/-- Reverse the vertical parameter, exchanging the ends. -/
def reverse : C(Bridge f g, Bridge g f) :=
  desc f g (last g f) (first g f)
    ⟨fun p ↦ line g f (σ p.1) p.2, (tube g f).continuous.comp
      ((unitInterval.symmHomeomorph.continuous.comp continuous_fst).prodMk continuous_snd)⟩
    (fun a ↦ by change line g f (σ 0) a = right (f a); simp)
    (fun a ↦ by change line g f (σ 1) a = left (g a); simp)

@[simp] theorem reverse_left (x : X) : reverse f g (left x) = right x := rfl
@[simp] theorem reverse_right (y : Y) : reverse f g (right y) = left y := rfl
@[simp] theorem reverse_line (t : I) (a : A) :
    reverse f g (line f g t a) = line g f (σ t) a := by rw [reverse, desc_line]; rfl

@[simp]
theorem reverse_reverse (p : Bridge f g) : reverse g f (reverse f g p) = p := by
  cases p with
  | left => rfl
  | right => rfl
  | mid t a => rw [← line_mid, reverse_line, reverse_line, unitInterval.symm_symm]

@[simp]
theorem height_reverse (p : Bridge f g) : height (reverse f g p) = σ (height p) := by
  cases p with
  | left => simp
  | right => simp
  | mid t a => rw [← line_mid, reverse_line, height_line, height_line]

theorem reverse_memU (z : V f g) : reverse f g z ∈ U g f := by
  change height (reverse f g z) < 1
  rw [height_reverse, unitInterval.symm_lt_comm, unitInterval.symm_one]
  exact z.property

theorem reverse_memV (z : U g f) : reverse g f z ∈ V f g := by
  change 0 < height (reverse g f z)
  rw [height_reverse, unitInterval.lt_symm_comm, unitInterval.symm_zero]
  exact z.property

/-- Restriction of the reversal to the final side. -/
def intoU : C(V f g, U g f) :=
  ⟨fun z ↦ ⟨reverse f g z, reverse_memU f g z⟩,
    ((reverse f g).continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- Restriction of the reversal to the initial side. -/
def intoV : C(U g f, V f g) :=
  ⟨fun z ↦ ⟨reverse g f z, reverse_memV f g z⟩,
    ((reverse g f).continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- Cylinder reversal exchanges the two open sides. -/
def flipSide : V f g ≃ₜ U g f where
  toFun := intoU f g
  invFun := intoV f g
  left_inv _ := Subtype.ext (reverse_reverse _ _ _)
  right_inv _ := Subtype.ext (reverse_reverse _ _ _)
  continuous_toFun := (intoU f g).continuous
  continuous_invFun := (intoV f g).continuous

/-- Projection onto the final end. -/
def equivV : V f g ≃ₕ Y := (flipSide f g).toHomotopyEquiv.trans (equivU g f)

theorem equivV_end (y : Y) : equivV f g ⟨right y, right_mem f g y⟩ = y := rfl

theorem equivV_mid (t : Ioo (0 : I) 1) (a : A) :
    equivV f g ⟨mid t a, (mid_mem _ _ _ _).2⟩ = g a := by
  let t' : Ioo (0 : I) 1 := ⟨σ t.val, by
    rw [unitInterval.lt_symm_comm, unitInterval.symm_zero]
    exact t.property.2, by
    rw [unitInterval.symm_lt_comm, unitInterval.symm_one]
    exact t.property.1⟩
  let z : V f g := ⟨mid t a, (mid_mem _ _ _ _).2⟩
  have hz : flipSide f g z = ⟨mid t' a, (mid_mem _ _ _ _).1⟩ := by
    apply Subtype.ext
    change reverse f g (mid t a) = mid t' a
    rw [← line_mid, reverse_line]
    exact line_mid g f t' a
  change equivU g f (flipSide f g z) = _
  rw [hz, equivU_mid]

end TopologyByExample.CWOctagon.Bridge
