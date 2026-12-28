/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Generic

/-!
# Changing the labels of a Boolean-valued order

A single type of stage labels suffices for the entire iteration. Many labels
may denote the same condition at any given stage. A surjection preserving the
weakest label transports all the local properties we need.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

/-- A surjective interpretation of stage labels preserving the weakest label. -/
structure Decoder (M L : Type*) [Zero M] [Zero L] where
  /-- Actual local label. -/
  read : M → L
  /-- Ground zero remains the weakest label. -/
  zero : read 0 = 0
  /-- Every local label is available. -/
  onto : Function.Surjective read

namespace Decoder

variable {B C L M : Type*} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
variable [Zero L] [Zero M] (d : Decoder M L) {S : Step L B}

/-- The order on the uniform labels obtained by interpreting them locally. -/
def step (S : Step L B) : Step M B where
  rel a b := S.rel (d.read a) (d.read b)
  refl a := S.refl _
  trans _ _ _ := S.trans _ _ _
  weakest _ := by rw [d.zero, S.weakest]

/-- Choose a representative for each local label. -/
def code (a : L) : M := (d.onto a).choose

@[simp]
theorem read_code (a : L) : d.read (d.code a) = a := (d.onto a).choose_spec

theorem generic {e : CompleteLatticeHom B C} {f : M → C} (hf : (d.step S).Generic e f) :
    S.Generic e (fun a => f (d.code a)) := by
  have hmono (a b : M) : f a ⊓ e (S.rel (d.read a) (d.read b)) ≤ f b :=
    hf.mono a b
  have hcode (a : M) : f a ≤ f (d.code (d.read a)) := by
    simpa only [read_code, Step.refl, map_top, inf_top_eq] using hmono a (d.code (d.read a))
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact top_unique (by simpa only [hf.zero, d.zero] using hcode 0)
  · intro a b
    simpa only [read_code] using hmono (d.code a) (d.code b)
  · intro a b
    refine (hf.directed (d.code a) (d.code b)).trans (iSup_le fun c => ?_)
    refine le_iSup_of_le (d.read c) (inf_le_inf (hcode c) ?_)
    simp only [step, read_code, le_refl]
  · intro D a w h
    refine le_trans (hf.refine (fun c => D (d.read c)) (d.code a) w ?_) ?_
    · intro b
      simp only [step, read_code]
      refine (h (d.read b)).trans (iSup_le fun c => le_iSup_of_le (d.code c) ?_)
      rw [read_code]
    · exact iSup_le fun c => le_iSup_of_le (d.read c) (inf_le_inf_right _ (hcode c))

theorem linked (h : S.Linked) : (d.step S).Linked := by
  obtain ⟨color, hcov, hlink⟩ := h
  refine ⟨fun a => color (d.read a), fun a => top_unique ?_, fun a b n => ?_⟩
  · refine (hcov (d.read a)).ge.trans (iSup_le fun b => le_iSup_of_le (d.code b) ?_)
    simp only [step, read_code, le_refl]
  · refine (hlink _ _ n).trans (iSup_le fun c => le_iSup_of_le (d.code c) ?_)
    simp only [step, read_code, le_refl]

theorem average (h : S.Average) : (d.step S).Average := by
  obtain ⟨weight, hcov, havg⟩ := h
  refine ⟨fun a => weight (d.read a), fun a => hcov _, fun r a n => ?_⟩
  refine (havg r (fun i => d.read (a i)) n).trans
    (iSup_mono fun t => iSup_mono fun _ => iSup_mono fun _ => ?_)
  refine iSup_le fun c => le_iSup_of_le (d.code c) ?_
  simp only [step, read_code, le_refl]

theorem centered (h : S.Centered) : (d.step S).Centered := by
  obtain ⟨color, h⟩ := h
  refine ⟨fun a => color (d.read a), fun r a he => top_unique ?_⟩
  refine (h r (fun i => d.read (a i)) he).ge.trans (iSup_le fun c => le_iSup_of_le (d.code c) ?_)
  simp only [step, read_code, le_refl]

theorem limits (h : S.Limits) : (d.step S).Limits := by
  obtain ⟨color, h⟩ := h
  refine ⟨fun a => color (d.read a), fun T hT a he => ?_⟩
  obtain ⟨l, hl⟩ := h T hT (fun n => d.read (a n)) he
  refine ⟨d.code l, fun b => ?_⟩
  simp only [step, read_code]
  refine (hl _).trans (OrderHomClass.mono T ?_)
  intro n
  exact iSup_le fun c => le_iSup_of_le (d.code c) (by rw [read_code])

end Decoder

end TopologyByExample.Forcing.Preparation
