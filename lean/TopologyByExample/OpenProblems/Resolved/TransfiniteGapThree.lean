/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapProductSpace
import Mathlib.Tactic

/-!
# Three fixed letters in the Borst rank

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open Opit2Ch57To70
open scoped Ordinal

variable {L : Type} {M : Set (Set L)} {a b : L}

/-- The family left after fixing one letter. -/
def after (M : Set (Set L)) (a : L) := {s : Set L | a ∉ s ∧ insert a s ∈ M}

private theorem lift_extension {s : Set L} (h : Gap.Extends (after M a) s) :
    a ∉ s ∧ Gap.Extends M (insert a s) := by
  obtain ⟨t,ht,hn,hd,h₀,h₁⟩ := h
  refine ⟨fun e ↦ h₀ (.inl e),t,ht,hn,disjoint_left.mpr ?_,by rwa [insert_union]⟩
  rintro x (rfl|hx) hy
  · exact h₀ (.inr hy)
  · exact disjoint_left.mp hd hx hy

/-- Restriction to the first branch lowers the successor bound. -/
theorem branch {α : Ordinal.{0}} (h : BorstOrdLe M (α + 1)) (he : Gap.Extends M {a}) :
    BorstOrdLe (after M a) α := by
  obtain ⟨r,hr,hp,hd⟩ := h
  refine ⟨fun s ↦ r (insert a s),Order.lt_add_one_iff.mp
    ((hd ∅ a finite_empty (notMem_empty _) (by rw [insert_empty_eq]; exact he)).trans_le hr),?_,?_⟩
  · intro s hs e
    exact hp _ (hs.insert _) (lift_extension e).2
  · intro s x hs hx e
    obtain ⟨hn,he'⟩ := lift_extension e
    change r (insert a (insert x s)) < r (insert a s)
    rw [insert_comm] at he' ⊢
    exact hd _ x (hs.insert _) (fun h' ↦ h'.elim
      (fun eq ↦ hn (.inl eq.symm)) hx) he'

/-- Three fixed letters with arbitrarily long tails force rank above ω + 2. -/
theorem rank_three {c : L} (hbc : b ≠ c)
    (h : ∀ n : ℕ, ∃ t : Set L, t.Finite ∧ t.ncard = n ∧
      Disjoint {c,b} t ∧ {c,b} ∪ t ∈ after M a) :
    ¬ BorstOrdLe M (ω + 1 + 1) := by
  intro hr
  apply Gap.rank_high hbc h
  obtain ⟨t,ht,_,_,hn,hm⟩ := h 0
  exact branch hr ⟨{c,b} ∪ t,((finite_singleton _).insert _).union ht,
    ⟨c,.inl (.inl rfl)⟩,disjoint_singleton_left.mpr hn,by rwa [singleton_union]⟩

variable {Y : Type} [TopologicalSpace Y]

/-- Code the pairs injectively, with the given essential families as rank witnesses. -/
theorem Challenge.high (h : Challenge Y) (c : (Bool → Set Y) → L) (hc : Function.Injective c)
    (hm : ∀ (n : ℕ) (D : Fin 3 ⊕ Fin n → Bool → Set Y), (∀ i, Good (D i)) →
      Hard D → range (c ∘ D) ∈ M) : ¬ BorstOrdLe M (ω + 1 + 1) := by
  obtain ⟨A,hA⟩ := h
  have hi : Function.Injective (c ∘ A) := by
    obtain ⟨B,hg,hh⟩ := hA 0
    exact (hc.comp (hh.injective hg)).comp Sum.inl_injective
  apply rank_three (a := c (A 0)) (b := c (A 1)) (c := c (A 2))
    (hi.ne (show (1 : Fin 3) ≠ 2 by decide))
  intro n
  obtain ⟨B,hg,hh⟩ := hA n
  have hj := hc.comp (hh.injective hg)
  have hb : Function.Injective (c ∘ B) := hj.comp Sum.inr_injective
  have hne (i j) : c (A i) ≠ c (B j) := hj.ne (show Sum.inl i ≠ Sum.inr j by simp)
  refine ⟨range (c ∘ B),finite_range _,by rw [ncard_range_of_injective hb,Nat.card_fin],
    disjoint_left.mpr ?_,?_,?_⟩
  · rintro _ (rfl | rfl) ⟨i,hi'⟩
    · exact hne 2 i hi'.symm
    · exact hne 1 i hi'.symm
  · rintro ((e|e)|⟨i,e⟩)
    · exact (show (0 : Fin 3) ≠ 2 by decide) (hi e)
    · exact (show (0 : Fin 3) ≠ 1 by decide) (hi e)
    · exact hne 0 i e.symm
  have eq : insert (c (A 0)) ({c (A 2), c (A 1)} ∪ range (c ∘ B)) =
      range (c ∘ Sum.elim A B) := by
    ext x
    constructor
    · rintro (rfl|((rfl|rfl)|⟨i,rfl⟩))
      · exact ⟨.inl 0,rfl⟩
      · exact ⟨.inl 2,rfl⟩
      · exact ⟨.inl 1,rfl⟩
      · exact ⟨.inr i,rfl⟩
    · rintro ⟨i|i,rfl⟩
      · fin_cases i <;> simp
      · exact .inr (.inr ⟨i,rfl⟩)
  rw [eq]
  exact hm n _ hg hh

end TopologyByExample.OpenProblems.Resolved.GapProduct
