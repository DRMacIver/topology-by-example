/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreContinuity
public import Mathlib.GroupTheory.Perm.ViaEmbedding

/-!
# A shift on two disjoint convergent sequences

Move one sequence forwards and the other backwards. Its first term
fills the gap at the beginning of the first sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter Function

/-- A bilateral shift in two half-lines. -/
def turn : Equiv.Perm (ℕ ⊕ ℕ) where
  toFun
    | .inl n => .inl (n + 1)
    | .inr 0 => .inl 0
    | .inr (n + 1) => .inr n
  invFun
    | .inr n => .inr (n + 1)
    | .inl 0 => .inr 0
    | .inl (n + 1) => .inl n
  left_inv := by rintro (n | (_ | n)) <;> rfl
  right_inv := by rintro ((_ | n) | n) <;> rfl

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y] {p q : Y} {a b : ℕ → Y}

theorem shift_continuous (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q))
    (oa : ∀ n, IsOpen {a n}) (ob : ∀ n, IsOpen {b n}) {f : Y → Y}
    (fa : ∀ n, f (a n) = a (n + 1)) (fb : ∀ n, f (b (n + 1)) = b n)
    (fix : ∀ y, y ∉ range a → y ∉ range b → f y = y) : Continuous f := by
  refine continuous_on_sequences ha hb oa ob ?_ ?_ fix
  · simpa only [comp_def, fa] using ha.comp (tendsto_add_atTop_nat 1)
  apply (tendsto_add_atTop_iff_nat 1).mp
  simpa only [comp_def, fb] using hb

theorem shift (ha : Tendsto a atTop (𝓝 p)) (hb : Tendsto b atTop (𝓝 q))
    (ia : Injective a) (ib : Injective b) (oa : ∀ n, IsOpen {a n})
    (ob : ∀ n, IsOpen {b n}) (hd : ∀ i j, a i ≠ b j) :
    ∃ h : Y ≃ₜ Y, (∀ n, h (a n) = a (n + 1)) ∧ h (b 0) = a 0 ∧
      ∀ y, y ∉ range a → y ∉ range b → h y = y := by
  let j : (ℕ ⊕ ℕ) ↪ Y := ⟨Sum.elim a b, by
    rintro (r | r) (s | s) he
    · exact congrArg Sum.inl (ia he)
    · exact (hd r s he).elim
    · exact (hd s r he.symm).elim
    exact congrArg Sum.inr (ib he)⟩
  let f := turn.viaEmbedding j
  have fa (n) : f (a n) = a (n + 1) := turn.viaEmbedding_apply j (.inl n)
  have fb (n) : f (b (n + 1)) = b n := turn.viaEmbedding_apply j (.inr (n + 1))
  have fix (y) (hy : y ∉ range a) (hp : y ∉ range b) : f y = y := by
    apply turn.viaEmbedding_apply_of_notMem j y
    rintro ⟨n | n, h⟩
    · exact hy ⟨n, h⟩
    exact hp ⟨n, h⟩
  exact ⟨⟨f, shift_continuous ha hb oa ob fa fb fix, shift_continuous hb ha ob oa
    (fun n ↦ f.symm_apply_eq.mpr (fb n).symm) (fun n ↦ f.symm_apply_eq.mpr (fa n).symm)
    fun y hy hp ↦ f.symm_apply_eq.mpr (fix y hp hy).symm⟩,
    fa, turn.viaEmbedding_apply j (.inr 0), fix⟩

end TopologyByExample.IsolatedSequences
