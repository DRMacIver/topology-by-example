/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Normal.Reindex

/-!
# Adding unrestricted columns

For any collection of columns built from FIN using only sequence sums,
add one unrestricted column on the natural numbers for each natural
number. The resulting sum belongs to the same class even if the
original collection was finite or empty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {ι : Type} [Countable ι] {X : ι → Type} {I : ∀ i, Set (Set (X i))}

/-- Realise the direct sum on a larger ground set by adding countably
many power-set columns. Membership only tests the original columns. -/
theorem exists_padded_sum (h : ∀ i, FromFinOmega (I i)) :
    ∃ (Y : Type) (J : Set (Set Y)) (g : (Σ i, X i) → Y),
      FromFinOmega J ∧ Injective g ∧ (range g)ᶜ.Infinite ∧
        ∀ A, A ∈ J ↔ g ⁻¹' A ∈ directSum I := by
  let Z : ι ⊕ ℕ → Type := Sum.elim X fun _ ↦ ℕ
  let L (j : ι ⊕ ℕ) : Set (Set (Z j)) := by
    cases j with
    | inl i => exact I i
    | inr _ => exact univ
  let g : (Σ i, X i) → Σ j, Z j := fun d ↦ ⟨.inl d.1, d.2⟩
  refine ⟨_, directSum L, g, FromFinOmega.sum_of_infinite ?_, ?_, ?_, ?_⟩
  · rintro (i | n)
    · exact h i
    exact FromFinOmega.power_set
  · rintro ⟨i, x⟩ ⟨j, y⟩ he
    have hij : (Sum.inl i : ι ⊕ ℕ) = .inl j := congrArg Sigma.fst he
    obtain rfl := Sum.inl.inj hij
    have hxy : x = y := eq_of_heq (Sigma.mk.inj he).2
    rw [hxy]
  · let v : ℕ → Σ j, Z j := fun n ↦ ⟨.inr 0, n⟩
    have hv : Injective v := fun _ _ he ↦ eq_of_heq (Sigma.mk.inj he).2
    refine (infinite_range_of_injective hv).mono ?_
    rintro _ ⟨n, rfl⟩ ⟨d, he⟩
    exact Sum.inl_ne_inr (show (Sum.inl d.1 : ι ⊕ ℕ) = .inr 0 from congrArg Sigma.fst he)
  intro A
  refine ⟨fun ha i ↦ ha (.inl i), ?_⟩
  rintro ha (i | n)
  · exact ha i
  exact mem_univ _

end TopologyByExample.Alpha.Transversal.Separation
