/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Parts
public import Mathlib.SetTheory.Cardinal.NatCard

/-!
# Square-free product bases for finite cocycle arrays

Start with the empty array, whose classifier is a point. Split off
one coordinate, apply the product theorem, and continue with strictly
fewer coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {K : Type} {I : K → Type*} {g : K → ℕ}

theorem Family.simple_of_empty {J : Type*} [IsEmpty J] {X : SSet.{0}} (U : Family X J)
    (hs : ScalarZero X) (hc : PositiveAcyclic X) : U.simple.Basis := by
  have he (s : Finset J) : s = ∅ :=
    eq_empty_iff_forall_notMem.mpr fun i ↦ isEmptyElim i
  have h₀ : U.simple.Spans 0 ∧ U.simple.Independent 0 :=
    Family.basis_zero hs ∅ (fun s ↦ iff_of_true (by rw [he s, U.simple_deg_empty]) (he s))
      U.simple_val_empty
  constructor
  · rintro (_ | n)
    · exact h₀.1
    · intro x hx
      have h := positiveAcyclic_iff.mp hc hx x.d_val
      rw [H.cl_val_eq] at h
      exact ⟨∅, by simp [Family.At], U.simple.total_empty.trans h.symm⟩
  · rintro (_ | n)
    · exact h₀.2
    · intro s h _
      refine eq_empty_iff_forall_notMem.mpr fun i hi ↦ ?_
      have e := h i hi
      rw [he i, U.simple_deg_empty] at e
      exact Nat.succ_ne_zero _ e.symm

namespace EM

theorem empty_acyclic (g : K → ℕ) [IsEmpty K] : PositiveAcyclic (EM g) := by
  obtain ⟨e, _⟩ := Classifier.zero_map g True (Simplex 0)
  refine positive_acyclic_of_homotopy (snd (Simplex 1) _) e ?_ (along_snd _)
  exact Classifier.ext_em fun k ↦ isEmptyElim k

theorem finite_basis {K : Type} {I : K → Type*} {g : K → ℕ} [Finite K]
    (U : ∀ k, Family (Space (g k)) (I k))
    (hU : ∀ k, (U k).simple.Basis) (hF : ∀ k, (U k).LocallyFinite) :
    (parts g U).simple.Basis := by
  cases isEmpty_or_nonempty K with
  | inl h =>
    exact (parts g U).simple_of_empty (Classifier.scalar (fun k ↦ isEmptyElim k) True)
      (empty_acyclic g)
  | inr h =>
    obtain ⟨k⟩ := h
    refine split_basis U k ?_ (hU k) (hF k)
    exact finite_basis (g := g ∘ (Subtype.val : {j // j ≠ k} → K))
      (I := fun j : {j // j ≠ k} ↦ I j.val) (fun j ↦ U j.val)
      (fun j ↦ hU j.val) (fun j ↦ hF j.val)
termination_by Nat.card K
decreasing_by exact Finite.card_subtype_lt (x := k) (fun e ↦ e rfl)

end EM

end TopologyByExample.CellLike
