/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightOrderOmegaOneTail
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Fixed points on a right-order ω₁ tail

Starting at any tail point, choose successive tail points above both the image and the inverse
image in the specialization order. The supremum of this countable set is a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.RightOrderOmegaOneTail

variable {X : Type*} [TopologicalSpace X]

private noncomputable def height (z : RightOrderOmegaOneTail X) : OmegaOne :=
  match z with
  | Sum.inl _ => ⊥
  | Sum.inr α => α

private lemma specializes_of_height_le {z : RightOrderOmegaOneTail X} {a : OmegaOne}
    (h : height z ≤ a) : z ⤳ inr a := by
  rcases z with x | b
  · exact specializes_inl_inr x a
  · exact specializes_inr_inr h

private lemma tail_of_specializes {a : OmegaOne} {z : RightOrderOmegaOneTail X}
    (h : inr a ⤳ z) : ∃ b : OmegaOne, z = inr b := by
  rcases z with x | b
  · obtain ⟨y, hy⟩ := h.mem_open isOpenEmbedding_inl.isOpen_range (mem_range_self x)
    exact (inl_ne_inr y a hy).elim
  · exact ⟨b, rfl⟩

private lemma le_of_specializes {a b : OmegaOne}
    (h : (inr a : RightOrderOmegaOneTail X) ⤳ inr b) : a ≤ b :=
  h.mem_open (isOpen_upTo b) (le_refl b)

/-- Every self-homeomorphism has fixed points arbitrarily far up the tail. -/
theorem exists_fixed_ge (e : RightOrderOmegaOneTail X ≃ₜ RightOrderOmegaOneTail X)
    (a : OmegaOne) : ∃ b ≥ a, e (inr b) = inr b := by
  let step : OmegaOne → OmegaOne := fun t ↦ max (height (e (inr t))) (height (e.symm (inr t)))
  let s : ℕ → OmegaOne := fun n ↦ step^[n] a
  let b := sSup (range s)
  have lub : IsLUB (range s) b :=
    isLUB_csSup (range_nonempty s) (OmegaOne.bddAbove_of_countable (countable_range s))
  refine ⟨b, lub.1 (mem_range_self 0), ?_⟩
  have bounds (n : ℕ) : e (inr (s n)) ⤳ inr b ∧ e.symm (inr (s n)) ⤳ inr b := by
    have h : s (n + 1) ≤ b := lub.1 (mem_range_self _)
    have hs : s (n + 1) = step (s n) := Function.iterate_succ_apply' _ _ _
    rw [hs] at h
    exact ⟨specializes_of_height_le (max_le_iff.mp h).1,
      specializes_of_height_le (max_le_iff.mp h).2⟩
  have least (z : RightOrderOmegaOneTail X) (hz : ∀ n, inr (s n) ⤳ z) : inr b ⤳ z := by
    obtain ⟨t, rfl⟩ := tail_of_specializes (hz 0)
    apply specializes_inr_inr
    apply lub.2
    rintro _ ⟨n, rfl⟩
    exact le_of_specializes (hz n)
  have fwd : inr b ⤳ e (inr b) :=
    least _ fun n ↦ by simpa using (bounds n).2.map e.continuous
  have inv : inr b ⤳ e.symm (inr b) :=
    least _ fun n ↦ by simpa using (bounds n).1.map e.symm.continuous
  have rev : e (inr b) ⤳ inr b := by simpa using inv.map e.continuous
  obtain ⟨t, ht⟩ := tail_of_specializes fwd
  rw [ht] at fwd rev ⊢
  exact congrArg inr (le_antisymm (le_of_specializes rev) (le_of_specializes fwd))

/-- Every right-order ω₁ tail extension has the homeomorphism fixed point property. -/
theorem homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (RightOrderOmegaOneTail X) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨b, _, hb⟩ := exists_fixed_ge e ⊥
  exact ⟨inr b, hb⟩

end TopologyByExample.RightOrderOmegaOneTail
