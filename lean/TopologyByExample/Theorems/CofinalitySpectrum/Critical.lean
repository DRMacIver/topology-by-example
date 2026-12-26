/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.BoundedChains

/-!
# Existence of the least unbounded regular length

Interpolation for all subsets of even one distinguished order is impossible. Split the
order at the final segment of elements finitely far below the ceiling. Discreteness leaves
neither side an endpoint facing the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

open Order

variable [∀ i, LinearOrder (X i)] [∀ i, BoundedOrder (X i)]

private theorem too_large (h : M.ESTT) (a : A) : ¬Below (X a) (succ #(X a)) := by
  intro hi
  let d := M.d a
  let L := {b | (Icc b d).Infinite}
  let U := {b | b ≤ d ∧ (Icc b d).Finite}
  have sep : ∀ l ∈ L, ∀ b ∈ U, l ≤ b := by
    intro l hl b hb
    by_contra! hn
    exact hl (hb.2.subset (Icc_subset_Icc hn.le le_rfl))
  obtain ⟨x, hx, hx'⟩ := hi L U ((mk_set_le _).trans_lt (lt_succ _))
    ((mk_set_le _).trans_lt (lt_succ _)) sep
  have hd : x ≤ d := hx' d ⟨le_rfl, by simp⟩
  have hL : x ∈ L := by
    intro hf
    have h0 : ⊥ < x := by
      by_contra! he
      apply h.infinite a
      simpa only [bot_unique he, Icc_bot] using hf
    obtain ⟨y, hy, hmax⟩ := h.finite.pred x h0
    refine hy.not_ge (hx' y ⟨hy.le.trans hd, (hf.insert y).subset ?_⟩)
    intro z hz
    rcases lt_or_ge z x with hlt | hge
    · exact mem_insert_iff.2 (.inl ((hmax z hlt).antisymm hz.1))
    exact mem_insert_of_mem _ ⟨hge, hz.2⟩
  have hlt : x < d := hd.lt_of_ne fun he ↦ hL (by simp [he])
  obtain ⟨y, hy, hmin⟩ := h.finite.succ hlt
  apply hy.not_ge (hx y ?_)
  intro hf
  apply hL
  refine (hf.insert x).subset fun z hz ↦ ?_
  rcases hz.1.eq_or_lt with rfl | he
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨hmin z he, hz.2⟩

/-- A nonempty family has an unbounded chain in one of its distinguished trees. -/
theorem ESTT.unbounded_nonempty [Nonempty A] (h : M.ESTT) : M.unbounded.Nonempty := by
  obtain ⟨a⟩ := ‹Nonempty A›
  by_contra hn
  apply too_large h a
  apply interpolate_all X _ a
  exact h.hasTrees (fun κ hk ↦ (hn ⟨κ, hk⟩).elim)

/-- The treetop cardinal is attained and is an infinite regular cardinal. -/
theorem ESTT.treetop_least [Nonempty A] (h : M.ESTT) :
    IsLeast M.unbounded M.treetop := by
  exact ⟨csInf_mem h.unbounded_nonempty, fun _ hx ↦ csInf_le (OrderBot.bddBelow _) hx⟩

end Language

end TopologyByExample.CofinalitySpectrum
