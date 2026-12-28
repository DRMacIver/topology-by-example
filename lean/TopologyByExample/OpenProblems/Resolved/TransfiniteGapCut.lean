/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapFaces
import Mathlib.Tactic

/-!
# Signed products of cuts on the pulse domain

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type}

/-- Multiply at the first vertex. -/
def mul (q : X → F) (a : Raw X) : Raw X
  | [] => 0
  | x :: w => q x * a (x :: w)

/-- Cup on the left with the coboundary of q. -/
def cut (q : X → F) (a : Raw X) : Raw X
  | x :: y :: w => (q y - q x) * a (y :: w)
  | _ => 0

private theorem scale (r : F) (a : Raw X) (w : List X) :
    diff (fun l ↦ r * a l) w = r * diff a w := by
  induction w generalizing a with
  | nil => simp [diff]
  | cons x w ih => rw [diff,diff,mul_sub,ih (fun l ↦ a (x :: l))]

/-- The signed product rule. -/
theorem diff_mul (q : X → F) {a : Raw X} (ha : a [] = 0) :
    diff (mul q a) = cut q a + mul q (diff a) := by
  funext w
  match w with
  | [] | [_] => simp [diff,mul,cut,ha]
  | x :: y :: w =>
    rw [diff,Pi.add_apply,mul,mul,cut]
    simp only [mul]
    rw [scale (q x) (fun w ↦ a (x :: w))]
    simp only [diff]
    ring

/-- Pullback of a cut. -/
theorem back_cut (f : Y → X) (q : X → F) (a : Raw X) :
    back f (cut q a) = cut (q ∘ f) (back f a) := by
  funext l
  match l with | [] | [_] | _ :: _ :: _ => rfl

/-- Pullback of multiplication. -/
theorem back_mul (f : Y → X) (q : X → F) (a : Raw X) :
    back f (mul q a) = mul (q ∘ f) (back f a) := by
  funext l
  match l with | [] | _ :: _ => rfl

/-- A cut respects vanishing on a patch. -/
theorem Vanish.cut {a : Raw X} {U : Set X} (h : Vanish a U) (q : X → F) :
    Vanish (GapProduct.cut q a) U := by
  intro l hl
  match l with
  | [] | [_] => rfl
  | x :: y :: w => rw [GapProduct.cut,h _ (inside_cons.mp hl).2,mul_zero]

/-- A single constant bit kills the product. -/
theorem cut_const {q : X → F} {r : F} {U : Set X} (hq : ∀ x ∈ U, q x = r) (a : Raw X) :
    Vanish (cut q a) U := by
  intro l hl
  match l with
  | [] | [_] => rfl
  | x :: y :: l =>
    rw [cut,hq x (hl x (by simp)),hq y (hl y (by simp)),sub_self,zero_mul]

/-- Multiplication preserves local vanishing. -/
theorem Vanish.mul {a : Raw X} {U : Set X} (h : Vanish a U) (q : X → F) :
    Vanish (GapProduct.mul q a) U := by
  intro l hl
  match l with
  | [] => rfl
  | x :: w => rw [GapProduct.mul,h _ hl,mul_zero]

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Multiplication preserves zero germs. -/
theorem mul_zero_germ {a : Raw X} (ha : germ a = 0) (q : X → F) : germ (mul q a) = 0 :=
  germ_zero.mpr fun p ↦ (germ_zero.mp ha p).mono fun _ h ↦ h.mul q

/-- Primitive for a cut of a closed cochain. -/
theorem cut_diff {a : Raw X} (ha : a [] = 0) (hd : D (germ a) = 0) (q : X → F) :
    D (germ (mul q a)) = germ (cut q a) := by
  rw [D_germ,diff_mul q ha,map_add,mul_zero_germ (a := diff a) hd,add_zero]

/-- A cut of a cocycle is closed. -/
theorem cut_closed {a : Raw X} (ha : a [] = 0) (hd : D (germ a) = 0) (q : X → F) :
    D (germ (cut q a)) = 0 := by rw [← cut_diff ha hd,DD]

/-- A locally constant bit near a point. -/
def Quiet (q : X → F) (x : X) := ∃ r, ∀ᶠ y in 𝓝 x, q y = r

/-- Local constancy pulls back. -/
theorem Quiet.pre {f : Y → X} (hf : Continuous f) {q : X → F} {y : Y}
    (h : Quiet q (f y)) : Quiet (q ∘ f) y :=
  h.imp fun _ he ↦ hf.continuousAt.eventually he

/-- The fundamental three-dimensional product. -/
def cube (q : Fin 3 → X → F) := cut (q 2) (cut (q 1) (cut (q 0) (vtx (fun _ ↦ 1))))

/-- The three-dimensional product is closed. -/
theorem cube_closed (q : Fin 3 → X → F) : D (germ (cube q)) = 0 := by
  apply cut_closed rfl
  apply cut_closed rfl
  apply cut_closed rfl
  change D (q₀ _) = _
  rw [D₀]
  apply germ_zero.mpr
  intro p
  filter_upwards with U w _
  match w with
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ => simp [edge,d₀]

/-- The product vanishes near a point where a bit is locally constant. -/
theorem cube_zero {q : Fin 3 → X → F} {x : X} {i : Fin 3} (h : Quiet (q i) x) :
    ∀ᶠ U in (𝓝 x).smallSets, Vanish (cube q) U := by
  obtain ⟨r,hr⟩ := h
  filter_upwards [hr.smallSets] with U hu
  fin_cases i
  · exact ((cut_const hu _).cut _).cut _
  · exact (cut_const hu _).cut _
  · exact cut_const hu _

/-- The indicator of a domain. -/
def mask (K : Set X) (x : X) : F := by classical exact if x ∈ K then 1 else 0

/-- Multiply by the indicator of the closed pulse domain. -/
def pulse (g : X → Z × I) (q : Fin 3 → X → F) := mul (mask (g ⁻¹' disk)) (cube q)

/-- Each bit takes the prescribed value near its corresponding face. -/
def Fits (g : X → Z × I) (q : Fin 3 → X → F) :=
  ∀ k b x, g x ∈ face k b → ∀ᶠ y in 𝓝 x, q k y = value b

/-- The supported product is a cocycle since each boundary point has a quiet bit. -/
theorem pulse_closed {g : X → Z × I} (hg : Continuous g) {q : Fin 3 → X → F}
    (h : Fits g q) : D (germ (pulse g q)) = 0 := by
  rw [pulse,cut_diff (show cube q [] = 0 by rfl) (cube_closed q)]
  apply germ_zero.mpr
  intro x
  by_cases hi : g x ∈ interior disk
  · filter_upwards [eventually_smallSets_subset.mpr
      (hg.continuousAt (mem_interior_iff_mem_nhds.mp hi))] with U hu
    exact cut_const (r := 1) (fun _ hy ↦ by simp [mask,hu hy]) _
  by_cases hx : g x ∈ disk
  · obtain ⟨k,b,hb⟩ := boundary hx hi
    exact (cube_zero (q := q) (i := k) ⟨_,h k b x hb⟩).mono fun _ hu ↦ hu.cut _
  filter_upwards [eventually_smallSets_subset.mpr
    (hg.continuousAt (disk_closed.isOpen_compl.mem_nhds hx))] with U hu
  exact cut_const (r := 0) (fun y hy ↦ by simp [mask,show g y ∉ disk from hu hy]) _

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Pull back a supported product. -/
theorem back_pulse (f : Y → X) (g : X → Z × I) (q : Fin 3 → X → F) :
    back f (pulse g q) = pulse (g ∘ f) (fun i ↦ q i ∘ f) := by
  rw [pulse,back_mul,cube,back_cut,back_cut,back_cut]
  have e : back f (vtx (fun _ ↦ 1)) = vtx (fun _ ↦ 1) := by
    funext w
    match w with | [] | [_] | _ :: _ :: _ => rfl
  rw [e]
  rfl

end TopologyByExample.OpenProblems.Resolved.GapProduct
