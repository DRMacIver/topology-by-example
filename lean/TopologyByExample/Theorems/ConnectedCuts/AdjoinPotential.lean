/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LiftAlgebra
import Mathlib.Tactic.Ring

/-!
# Adjoining one potential

Every polynomial in a new binary function over an old algebra reduces
to an affine expression because the function is idempotent. We give a
criterion guaranteeing that all such expressions preserve both cut
invariants.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

/-- The Boolean algebra obtained by adjoining one potential. -/
def adjoin (B : Set Potential) (f : Potential) : Set Potential :=
  {g | ∃ a ∈ B, ∃ b ∈ B, g = a + f * b}

variable {B : Set Potential} {f : Potential}

theorem countable_adjoin (h : B.Countable) (f : Potential) : (adjoin B f).Countable := by
  refine ((h.prod h).image (fun p : Potential × Potential ↦ p.1 + f * p.2)).mono ?_
  rintro _ ⟨a, ha, b, hb, rfl⟩
  exact ⟨(a, b), ⟨ha, hb⟩, rfl⟩

theorem subset_adjoin (h : BinaryAlgebra B) (f : Potential) : B ⊆ adjoin B f :=
  fun a ha ↦ ⟨a, ha, 0, h.const_mem 0, by rw [mul_zero, add_zero]⟩

theorem mem_adjoin (h : BinaryAlgebra B) (f : Potential) : f ∈ adjoin B f :=
  ⟨0, h.const_mem 0, 1, h.const_mem 1, by rw [zero_add, mul_one]⟩

theorem binary_adjoin (h : BinaryAlgebra B) (f : Potential) :
    BinaryAlgebra (adjoin B f) where
  const_mem c := subset_adjoin h f (h.const_mem c)
  add_mem := by
    rintro _ _ ⟨a, ha, b, hb, rfl⟩ ⟨c, hc, d, hd, rfl⟩
    exact ⟨_, h.add_mem ha hc, _, h.add_mem hb hd, by ring⟩
  mul_mem := by
    rintro _ _ ⟨a, ha, b, hb, rfl⟩ ⟨c, hc, d, hd, rfl⟩
    refine ⟨_, h.mul_mem ha hc, _, h.add_mem (h.mul_mem ha hd)
      (h.add_mem (h.mul_mem hb hc) (h.mul_mem hb hd)), ?_⟩
    funext x
    simp only [Pi.add_apply, Pi.mul_apply]
    rcases bit_cases (f x) with he | he <;> rw [he] <;> ring

/-- All genuinely variable expressions have cuts outside the coset ring. -/
def FreeOver (B : Set Potential) (f : Potential) : Prop :=
  ∀ a ∈ B, ∀ b ∈ B, cut b ≠ 0 → cut (a + f * b) ∉ ring

theorem adjoin_cases (hB : Good B) (hf : FreeOver B f) {g : Potential}
    (hg : g ∈ adjoin B f) (hr : cut g ∈ ring) : g ∈ B ∨ ∃ a ∈ B, g = a + f := by
  obtain ⟨a, ha, b, hb, rfl⟩ := hg
  have he : cut b = 0 := Classical.byContradiction fun hn ↦ hf a ha b hb hn hr
  obtain ⟨c, rfl⟩ := hB.kernel hb he
  rcases bit_cases c with rfl | rfl
  · change a + f * 0 ∈ B ∨ _
    exact .inl (by rwa [mul_zero, add_zero])
  · exact .inr ⟨a, ha, by change a + f * 1 = _; rw [mul_one]⟩

theorem good_adjoin (hB : Good B) (hf : FreeOver B f) (hs : cut f ∈ subgroup)
    (hn : cut f ∉ cut '' B) : Good (adjoin B f) where
  toBinaryAlgebra := binary_adjoin hB.toBinaryAlgebra f
  kernel := by
    intro g hg he
    rcases adjoin_cases hB hf hg (he ▸ ring.zero_mem) with h | ⟨a, ha, rfl⟩
    · exact hB.kernel h he
    rw [cut_add] at he
    exact (hn ⟨a, ha, add_right_cancel (he.trans (ZModModule.add_self _).symm)⟩).elim
  pure := by
    intro g hg hr
    rcases adjoin_cases hB hf hg hr with h | ⟨a, ha, rfl⟩
    · exact hB.pure h hr
    rw [cut_add] at hr ⊢
    have h := ring.add_mem hr (subgroup_le_ring hs)
    rw [add_assoc, ZModModule.add_self, add_zero] at h
    exact subgroup.add_mem (hB.pure ha h) hs

end Lift

end TopologyByExample.ConnectedCuts.Boolean
