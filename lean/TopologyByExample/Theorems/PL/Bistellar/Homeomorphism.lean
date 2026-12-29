/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Bistellar.Basic
public import TopologyByExample.Theorems.PL.Bistellar.Transfer
public import TopologyByExample.Theorems.PL.Realization.Basic

/-!
# Realizing bistellar equivalences

Transfer of barycentric mass takes one region to the other and fixes all
common faces. It is continuous in ambient coordinates, so no choice of a
containing simplex enters the homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

namespace Bistellar

variable {V : Type*} [Fintype V] {K L M N R : PreAbstractSimplicialComplex V} {P Q : Finset V}

private theorem missing (x : Realization K) (h : ¬P ⊆ x.support) : ∃ i ∈ P, x.val i = 0 := by
  obtain ⟨i, hi, hx⟩ := Finset.not_subset.mp h
  exact ⟨i, hi, (x.notMem_support_iff _).mp hx⟩

variable [DecidableEq V]

private theorem zero_on_second (hq : Q.Nonempty) (hn : Q ∉ N)
    (x : Realization (region P Q ⊔ N)) : ∃ i ∈ Q, x.val i = 0 := by
  apply missing
  rcases mem_sup.mp x.support_mem with h | h
  · exact h.2.2
  · exact fun g ↦ hn (face_of_subset h g hq)

/-- No mass moves on the common subcomplex. -/
theorem transfer_on_common (hp : P.Nonempty) (hn : P ∉ N)
    (x : Realization (region P Q ⊔ N)) (hx : x.support ∈ N) :
    transfer hp Q x.val = x.val :=
  transfer_fixed hp Q x.nonneg (missing x fun h ↦ hn (face_of_subset hx h hp))

/-- The map induced on points by one move. -/
def movePoint (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q) (hn : P ∉ N)
    (x : Realization (region P Q ⊔ N)) : Realization (region Q P ⊔ N) := by
  refine ⟨transfer hp Q x.val, transfer_nonneg hp Q x.nonneg,
    (sum_transfer hp hq x.val).trans x.sum_eq_one, ?_⟩
  rcases mem_sup.mp x.support_mem with h | h
  · obtain ⟨i, hi, hi'⟩ := transfer_zero hp hd x.val
    obtain ⟨j, hj⟩ := hq
    have hji : j ≠ i := fun e ↦ disjoint_left.mp hd hi (e ▸ hj)
    have htarget : (P ∪ Q).erase i ∈ region Q P :=
      ⟨⟨j, mem_erase.mpr ⟨hji, mem_union_right _ hj⟩⟩,
        by rw [union_comm Q P]; exact erase_subset _ _,
        fun g ↦ notMem_erase _ _ (g hi)⟩
    refine ⟨_, Or.inl htarget, fun k hk ↦ mem_erase.mpr ⟨?_, ?_⟩⟩
    · rintro rfl
      exact hk.ne' hi'
    · by_contra hk'
      rw [transfer_outside hp _ hk'] at hk
      exact hk' (h.2.1 ((x.mem_support _).mpr hk))
  · rw [transfer_on_common hp hn x h]
    exact ⟨x.support, Or.inr h, fun _ hi ↦ (x.mem_support _).mpr hi⟩

/-- The ambient formula for a move. -/
theorem movePoint_val (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q) (hn : P ∉ N)
    (x : Realization (region P Q ⊔ N)) :
    (movePoint hp hq hd hn x).val = transfer hp Q x.val := rfl


/-- Reversing the move sends every point back to its initial coordinates. -/
theorem movePoint_movePoint (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
    (hpn : P ∉ N) (hqn : Q ∉ N) (x : Realization (region P Q ⊔ N)) :
    movePoint hq hp hd.symm hqn (movePoint hp hq hd hpn x) = x :=
  Subtype.ext (transfer_transfer hp hq hd x.nonneg (zero_on_second hq hqn x))

/-- One bistellar move gives a homeomorphism of realizations. -/
def moveHomeomorph (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
    (hpn : P ∉ N) (hqn : Q ∉ N) :
    Realization (region P Q ⊔ N) ≃ₜ Realization (region Q P ⊔ N) where
  toFun := movePoint hp hq hd hpn
  invFun := movePoint hq hp hd.symm hqn
  left_inv := movePoint_movePoint hp hq hd hpn hqn
  right_inv := movePoint_movePoint hq hp hd.symm hqn hpn
  continuous_toFun := Continuous.subtype_mk ((continuous_transfer hp Q).comp
    continuous_subtypeVal) _
  continuous_invFun := Continuous.subtype_mk ((continuous_transfer hq P).comp
    continuous_subtypeVal) _

/-- The induced homeomorphism fixes the common subcomplex pointwise. -/
theorem moveHomeomorph_fixed (hp : P.Nonempty) (hq : Q.Nonempty) (hd : Disjoint P Q)
    (hpn : P ∉ N) (hqn : Q ∉ N) (x : Realization (region P Q ⊔ N)) (hx : x.support ∈ N) :
    (moveHomeomorph hp hq hd hpn hqn x).val = x.val :=
  transfer_on_common hp hpn x hx

/-- A sequence of moves relative to R induces a homeomorphism fixing the realization of R. -/
theorem Equivalent.realization (h : Equivalent R K L) :
    ∃ f : Realization K ≃ₜ Realization L, ∀ x, x.support ∈ R → (f x).val = x.val := by
  induction h with
  | refl K => exact ⟨Homeomorph.refl _, fun _ _ ↦ rfl⟩
  | move P Q N hp hq hd hpn hqn hr =>
    exact ⟨moveHomeomorph hp hq hd hpn hqn, fun x hx ↦
      moveHomeomorph_fixed hp hq hd hpn hqn x (hr hx)⟩
  | trans _ _ ih ih' =>
    obtain ⟨f, hf⟩ := ih
    obtain ⟨g, hg⟩ := ih'
    refine ⟨f.trans g, fun x hx ↦ ?_⟩
    have hs : (f x).support = x.support := by
      ext i
      rw [Realization.mem_support, Realization.mem_support, hf x hx]
    exact (hg (f x) (hs.symm ▸ hx)).trans (hf x hx)

end Bistellar

end TopologyByExample.PL
