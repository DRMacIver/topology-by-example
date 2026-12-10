/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib

/-!
# Finite and ordinal-indexed relational dimension predicates

Fedorchuk's dimension functions (`L-Ind`, `tr-L-Ind`, `trInd`, ...) are recorded in
`TopologyByExample.OpenProblems.QagtPartQ1` in a relational form: a relation `R` between levels
and subsets of `X`, with `R` at the top level holding for the whole space, `R` at level `0` only
for the empty set, and a *step* condition passing from a level to lower levels.

This file abstracts the step condition as a predicate `Step : Set X → (Set X → Prop) → Prop`
and introduces the finite form `FinRel Step n` (levels in `ℕ`, top level `n + 1`) and the
ordinal form `OrdRel Step α` (levels in `Ordinal`, top level `1 + α`, passing to some strictly
lower level). The main result `finRel_iff_ordRel` says that, for a step condition which is
monotone in its second argument and which holds for the empty set whenever the target relation
holds of the empty set, the finite form at `n` agrees with the ordinal form at `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

universe u

variable {X : Type u}

/-- The finite relational dimension predicate with step condition `Step`: a relation `R` with
`R (n + 1)` holding of the whole space, `R 0` only of the empty set, and `Step S (R k)` whenever
`R (k + 1) S`. -/
def FinRel (Step : Set X → (Set X → Prop) → Prop) (n : ℕ) : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S → Step S (R k)

/-- The ordinal relational dimension predicate with step condition `Step`: a relation `R` with
`R (1 + α)` holding of the whole space, `R 0` only of the empty set, and, for `0 < β` and
`R β S`, the step condition towards the sets in relation with some level `γ < β`. -/
def OrdRel (Step : Set X → (Set X → Prop) → Prop) (α : Ordinal.{0}) : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S → Step S (fun T => ∃ γ < β, R γ T)

/-- The top level of the ordinal form at a natural number. -/
theorem one_add_natCast (n : ℕ) : (1 : Ordinal.{0}) + n = ((n + 1 : ℕ) : Ordinal.{0}) := by
  rw [add_comm n 1, Nat.cast_add, Nat.cast_one]

/-- For a monotone step condition holding for the empty set, the finite relational predicate at
`n` agrees with the ordinal one at `n`. -/
theorem finRel_iff_ordRel (Step : Set X → (Set X → Prop) → Prop)
    (hmono : ∀ (S : Set X) (Q Q' : Set X → Prop), (∀ T, Q T → Q' T) → Step S Q → Step S Q')
    (hempty : ∀ Q : Set X → Prop, Q ∅ → Step ∅ Q) (n : ℕ) :
    FinRel Step n ↔ OrdRel Step (n : Ordinal.{0}) := by
  constructor
  · rintro ⟨R, hroot, hbase, hstep⟩
    refine ⟨fun β S => ∃ k : ℕ, β = k ∧ R k S, ⟨n + 1, one_add_natCast n, hroot⟩, ?_, ?_⟩
    · rintro S ⟨k, hk, hR⟩
      have : k = 0 := by exact_mod_cast hk.symm
      subst this
      exact hbase S hR
    · rintro β S hβ ⟨k, rfl, hR⟩
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 :=
        Nat.exists_eq_add_one_of_ne_zero (by rintro rfl; simp at hβ)
      refine hmono S _ _ ?_ (hstep j S hR)
      intro T hT
      exact ⟨j, by exact_mod_cast Nat.lt_succ_self j, j, rfl, hT⟩
  · rintro ⟨R, hroot, hbase, hstep⟩
    refine ⟨fun k S => S = ∅ ∨ ∃ γ ≤ (k : Ordinal.{0}), R γ S,
      Or.inr ⟨1 + n, (one_add_natCast n).le, hroot⟩, ?_, ?_⟩
    · rintro S (h | ⟨γ, hγ, hR⟩)
      · exact h
      · rw [Nat.cast_zero, nonpos_iff_eq_zero] at hγ
        subst hγ
        exact hbase S hR
    · rintro k S (h | ⟨γ, hγ, hR⟩)
      · subst h
        exact hempty _ (Or.inl rfl)
      · rcases eq_or_ne γ 0 with rfl | hγ0
        · rw [hbase S hR]
          exact hempty _ (Or.inl rfl)
        · refine hmono S _ _ ?_ (hstep γ S (pos_iff_ne_zero.2 hγ0) hR)
          rintro T ⟨δ, hδ, hRδ⟩
          refine Or.inr ⟨δ, ?_, hRδ⟩
          have : δ < (k : Ordinal.{0}) + 1 := by
            have := hδ.trans_le hγ
            rwa [Nat.cast_succ] at this
          exact Order.lt_add_one_iff.1 this

end TopologyByExample.OpenProblems.Solutions.FedorchukDim
