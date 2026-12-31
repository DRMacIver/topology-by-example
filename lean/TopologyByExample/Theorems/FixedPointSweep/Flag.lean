/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Mix

/-!
# Flags of nested grid faces

Beginning with the centre of a rectangle, cone successively to
the centres of larger rectangles. A point reached this way has a
description ending at the unique face containing it in its relative
interior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Tiling

variable {m : ℕ} {P : Tiling m} {A B C : Panel m} {x : V m}

/-- Points in the simplices of flags from the first face to the last. -/
inductive Flag (P : Tiling m) (A : Panel m) : Panel m → V m → Prop
  /-- A one-element flag. -/
  | point (ha : A ∈ P.faces) : Flag P A A A.ctr
  /-- Add a larger face to the end and cone to its centre. -/
  | step {B C : Panel m} {z : V m} {t : ℝ}
      (prev : Flag P A B z) (hc : C ∈ P.faces)
      (hs : B.region ⊆ C.region) (hne : B ≠ C) (ht : t ∈ Icc (0 : ℝ) 1) :
      Flag P A C (mix t z C.ctr)

namespace Flag

variable {z : V m}

theorem fst (h : P.Flag A B z) : A ∈ P.faces := by
  induction h with
  | point ha => exact ha
  | step _ _ _ _ _ ih => exact ih

theorem last (h : P.Flag A B z) : B ∈ P.faces := by
  cases h with
  | point ha => exact ha
  | step _ hc => exact hc

theorem sub (h : P.Flag A B z) : A.region ⊆ B.region := by
  induction h with
  | point => exact Subset.rfl
  | step _ _ hs _ _ ih => exact ih.trans hs

theorem mem (h : P.Flag A B z) : z ∈ B.region := by
  induction h with
  | point => exact A.ctr_mem
  | @step _ C _ _ _ _ hs _ ht ih => exact Panel.mix_mem ht (hs ih) C.ctr_mem

theorem shorten (h : P.Flag A B z) :
    ∃ C, P.Flag A C z ∧ C.region ⊆ B.region ∧ z ∈ C.core := by
  induction h with
  | point ha => exact ⟨_, point ha, Subset.rfl, A.ctr_core⟩
  | @step B C z t prev hc hs hn ht ih =>
    obtain ht' | ht' := ht.2.lt_or_eq
    · exact ⟨_, step prev hc hs hn ht, Subset.rfl,
        Panel.mix_core ⟨ht.1, ht'⟩ (hs prev.mem) C.ctr_core⟩
    · rw [ht', mix_one]
      obtain ⟨D, hd, sub, hz⟩ := ih
      exact ⟨D, hd, sub.trans hs, hz⟩

theorem diagonal (h : P.Flag A B z) (hd : B.dim ≤ A.dim) : z = A.ctr := by
  cases h with
  | point => rfl
  | step prev hc hs hn =>
    exact False.elim ((proper prev.last hc hs hn).1.not_ge
      (hd.trans (Panel.dim_mono prev.sub)))

theorem split (h : P.Flag A B z) (hc : z ∈ B.core) (hne : z ≠ B.ctr) :
    ∃ C y t, P.Flag A C y ∧ C.region ⊆ B.region ∧ C ≠ B ∧
      t ∈ Ioo (0 : ℝ) 1 ∧ z = mix t y B.ctr := by
  cases h with
  | point => exact (hne rfl).elim
  | @step C _ y t prev hb hs hn ht =>
    have ha := (proper prev.last hb hs hn).2 y prev.mem
    refine ⟨C, y, t, prev, hs, hn, ⟨?_, ?_⟩, rfl⟩
    · exact ht.1.lt_of_ne (fun e ↦ hne (by rw [← e, mix_zero]))
    · exact ht.2.lt_of_ne (fun e ↦ ha (by simpa only [e, mix_one] using hc))

end Flag

/-- Union of all dual simplices with first face A. -/
def dual (P : Tiling m) (A : Panel m) : Set (V m) := {z | ∃ B, P.Flag A B z}

theorem dual_core {z : V m} (hz : z ∈ P.dual A) : ∃ B, P.Flag A B z ∧ z ∈ B.core := by
  obtain ⟨_, h⟩ := hz
  obtain ⟨B, hb, _, hy⟩ := h.shorten
  exact ⟨B, hb, hy⟩

end Tiling

end TopologyByExample.FixedPointIndex.Sweep
