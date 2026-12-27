/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CappedClass

/-!
# Moving the basepoint of a square

Attach a path to a square by using the difference construction
on two copies of the path strip, one continued by the square
and one by the constant square. This changes no class after
collapsing the path.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

variable {X : Type*} {S : Set X} {a b : X} {u : I → I → X} {γ : I → X}

/-- Precede a square by a strip tracing a path. -/
def strip (γ : I → X) (u : I → I → X) : I → I → X :=
  pasteS (fun s _ ↦ γ s) u

/-- Move the basepoint along a path in reverse. -/
def whisker (γ : I → X) (b : X) (u : I → I → X) : I → I → X :=
  RimPair.capped (strip γ u) (strip γ (fun _ _ ↦ b))

theorem strip_matching [TopologicalSpace X]
    (hc : Continuous γ) (hm : ∀ s, γ s ∈ S) (h₀ : γ 0 = a) (h₁ : γ 1 = b)
    (hu : BasedSquare b u) (hi : SquareIn S u) :
    RimPair S a (strip γ u) (strip γ (fun _ _ ↦ b)) := by
  have ht : SquareCont (fun s _ ↦ γ s) := hc.comp continuous_fst
  have he : SquareIn S (fun s _ ↦ γ s) := fun _ _ ↦ hm _
  have hb : b ∈ S := h₁ ▸ hm 1
  refine ⟨continuous_pasteS ht hu.cont (fun t ↦ h₁.trans (hu.left t).symm),
    continuous_pasteS ht continuous_const (fun _ ↦ h₁), he.first hi, he.first fun _ _ ↦ hb,
    fun _ ↦ (pasteS_left _).trans h₀, fun _ ↦ (pasteS_left _).trans h₀, ?_, ?_, ?_⟩
  · intro t
    simp [strip, pasteS_right, hu.right]
  · intro s
    simp [strip, pasteS, hu.bottom]
  · intro s
    simp [strip, pasteS, hu.top]

variable {Z : Type*} [TopologicalSpace Z] {Q : X → Z} {p : Z}

omit [TopologicalSpace Z] in
theorem strip_post (h : ∀ s, Q (γ s) = p) (u : I → I → X) :
    postSquare Q (strip γ u) = pasteS (fun _ _ ↦ p) (postSquare Q u) := by
  rw [strip, postSquare_first, show postSquare Q (fun s _ ↦ γ s) = fun _ _ ↦ p from
    funext fun _ ↦ funext fun _ ↦ h _]

theorem class_whisker (h : ∀ s, Q (γ s) = p) (hb : Q b = p)
    (hu : BasedSquare p (postSquare Q u)) :
    squareClass p (postSquare Q (whisker γ b u)) = squareClass p (postSquare Q u) := by
  have hc := BasedSquare.const p
  have he : postSquare Q (fun _ _ ↦ b) = fun _ _ ↦ p := funext fun _ ↦ funext fun _ ↦ hb
  have h₁ : BasedSquare p (postSquare Q (strip γ u)) := by
    rw [strip_post h]
    exact hc.paste_first hu
  have h₂ : BasedSquare p (postSquare Q (strip γ (fun _ _ ↦ b))) := by
    rw [strip_post h, he]
    exact hc.paste_first hc
  rw [whisker, RimPair.class_capped h₁ h₂, strip_post h, strip_post h, he,
    hc.add_first hu, hc.add_first hc, BasedSquare.class_const, zero_add, zero_add, sub_zero]

end TopologyByExample.CellLike
