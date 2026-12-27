/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SquareImage
public import TopologyByExample.Theorems.CellLike.SquareBand

/-!
# Capping a difference of squares

Take a pair of squares with matching boundary, constant on
the left edge. Paste them in opposite directions. Their two
horizontal backtracks can be contracted using the original
values on the horizontal edges.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open HalfInterval SquareBand

variable {X : Type*} [TopologicalSpace X] {u v : I → I → X} {a : X} {S : Set X}

/-- Two squares in a subset, agreeing on their boundary
and taking the left edge to a. -/
structure RimPair (S : Set X) (a : X) (u v : I → I → X) : Prop where
  first : SquareCont u
  second : SquareCont v
  mem₁ : SquareIn S u
  mem₂ : SquareIn S v
  left₁ : ∀ t, u 0 t = a
  left₂ : ∀ t, v 0 t = a
  right : ∀ t, u 1 t = v 1 t
  bottom : ∀ s, u s 0 = v s 0
  top : ∀ s, u s 1 = v s 1

namespace RimPair

/-- Run the unit interval out and back. -/
def bounce (s : I) : I := pasteS (fun t _ ↦ t) (fun t _ ↦ σ t) s 0

@[fun_prop] theorem continuous_bounce : Continuous bounce := by
  have h := continuous_pasteS (u := fun s _ ↦ s) (v := fun s _ ↦ σ s)
    continuous_fst (by unfold SquareCont; fun_prop) (by simp)
  exact h.comp (continuous_id.prodMk continuous_const)

@[simp] theorem bounce_zero : bounce 0 = 0 := pasteS_left _

@[simp] theorem bounce_one : bounce 1 = 0 := by simp [bounce, pasteS_right]

/-- Paste the first square to the reverse of the second. -/
def joint (u v : I → I → X) : I → I → X := pasteS u (fun s t ↦ v (σ s) t)

/-- Shorten the lower backtrack. -/
def lower (u : I → I → X) (s t : I) : X := u (mix t 0 (bounce s)) 0

/-- Shorten the upper backtrack. -/
def upper (u : I → I → X) (s t : I) : X := u (mix t (bounce s) 0) 1

/-- The difference, with both extra backtracks capped. -/
def capped (u v : I → I → X) : I → I → X :=
  pasteT (lower u) (pasteT (joint u v) (upper u))

theorem joint_cont (h : RimPair S a u v) : SquareCont (joint u v) := by
  apply continuous_pasteS h.first (SquareCont.apply (s := fun z : I × I ↦ σ z.1)
    h.second (by fun_prop) continuous_snd)
  simp [h.right]

omit [TopologicalSpace X] in
theorem joint_side {t : I} (e : ∀ s, u s t = v s t) (s : I) :
    joint u v s t = u (bounce s) t := by
  unfold joint bounce pasteS
  split
  · rfl
  · exact (e _).symm

theorem cont (h : RimPair S a u v) : SquareCont (capped u v) := by
  have hl : SquareCont (lower u) := SquareCont.apply
    (s := fun z : I × I ↦ mix z.2 0 (bounce z.1)) (t := fun _ ↦ 0) h.first
    (by fun_prop) continuous_const
  have hr : SquareCont (upper u) := SquareCont.apply
    (s := fun z : I × I ↦ mix z.2 (bounce z.1) 0) (t := fun _ ↦ 1) h.first
    (by fun_prop) continuous_const
  apply continuous_pasteT hl
  · apply continuous_pasteT h.joint_cont hr
    intro s
    rw [joint_side h.top, upper, mix_zero]
  · intro s
    rw [pasteT_bottom, joint_side h.bottom, lower, mix_one]

theorem mem (h : RimPair S a u v) : SquareIn S (capped u v) :=
  SquareIn.second (fun _ _ ↦ h.mem₁ _ _)
    ((h.mem₁.first h.mem₂.reverse).second fun _ _ ↦ h.mem₁ _ _)

theorem based (h : RimPair S a u v) : BasedSquare a (capped u v) := by
  refine ⟨h.cont, ?_, ?_, ?_, ?_⟩
  · intro t
    simp [capped, pasteT, joint, pasteS_left, lower, upper, h.left₁]
  · intro t
    simp [capped, pasteT, joint, pasteS_right, lower, upper, h.left₁, h.left₂]
  · intro s
    simp [capped, pasteT_bottom, lower, h.left₁]
  · intro s
    simp [capped, pasteT_top, upper, h.left₁]

end RimPair

end TopologyByExample.CellLike
