/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCosets
public import TopologyByExample.Theorems.SparseTwin058

/-!
# Two successive isomorphic intervals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- Cutting at some letter splits the order into two mutually isomorphic intervals. -/
def Double (I : Type) [LinearOrder I] : Prop :=
  ∃ p : I, Nonempty ((Iio p) ≃o (Ici p))

namespace Double

variable {I : Type} [LinearOrder I] {p : I} (e : Iio p ≃o Ici p)

/-- The coordinate in the right block paired with the given coordinate. -/
def paired (t : WithTop I) : WithTop I :=
  match t with
  | ⊤ => ⊤
  | (i : I) => if hi : i < p then ↑(e ⟨i, hi⟩).val else ↑i

/-- Place the right-hand copy of a generator on one or both blocks. -/
def mask (both : Bool) (S : Set (WithTop I)) : Set (WithTop I) :=
  paired e ⁻¹' S ∩ {t | both = true ∨ (p : WithTop I) ≤ t}

/-- The mirrored starting position for an ordinary tail. -/
def mirrored (a : I) : I := (e.symm ⟨max p a, le_max_left _ _⟩).val

theorem mask_last (b : Bool) : mask e b {⊤} = {⊤} := by
  ext t
  cases t with
  | top => simp [mask, paired]
  | coe i =>
    simp only [mask, mem_inter_iff, mem_preimage, paired, mem_singleton_iff]
    split <;> simp

theorem mask_right (a : I) : mask e false (tail a) = tail (max p a) := by
  ext t
  cases t with
  | top => simp [mask, paired, top_mem_tail]
  | coe i =>
    by_cases hi : i < p
    · simp [mask, mem_tail, hi.not_ge]
    simp [mask, paired, hi, mem_tail, not_lt.mp hi]

theorem mask_both (a : I) :
    mask e true (tail a) = (tail (mirrored e a) ∆ tail p) ∆ tail (max p a) := by
  ext t
  cases t with
  | top => simp [mask, paired, top_mem_tail, mem_symmDiff]
  | coe i =>
    have hm : mirrored e a < p := (e.symm _).property
    by_cases hi : i < p
    · have he : mirrored e a ≤ i ↔ a ≤ (e ⟨i, hi⟩).val := by
        change e.symm _ ≤ (⟨i, hi⟩ : Iio p) ↔ _
        rw [e.symm_apply_le]
        exact max_le_iff.trans (and_iff_right (e ⟨i, hi⟩).property)
      simp [mask, paired, hi, mem_symmDiff, mem_tail, hi.not_ge, he]
    have hp := le_of_not_gt hi
    simp [mask, paired, hi, mem_symmDiff, mem_tail, hp, hm.le.trans hp]

end Double

end TopologyByExample.OrdinalTail
