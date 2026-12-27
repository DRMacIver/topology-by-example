/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FiniteParts
public import TopologyByExample.Theorems.CellLike.FiniteReduction
public import TopologyByExample.Theorems.CellLike.FiniteClassifier

/-!
# Simple bases of locally finite families of cocycle spaces

In degree n it is enough to keep coordinates of degree at most n.
The extension by zero is inverse on simplices of that dimension, and
every generator occurring in degree n belongs to a retained coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace EM

variable {K : Type} {I : K → Type*} {g : K → ℕ}

/-- Inclusion of the indices of a subcollection of coordinates. -/
def includeParts (I : K → Type*) (p : K → Prop) :
    (Σ j : Subtype p, I j.val) ↪ (Σ j, I j) where
  toFun i := ⟨i.1.val, i.2⟩
  inj' := by
    rintro ⟨⟨k, hk⟩, i⟩ ⟨⟨l, hl⟩, j⟩ he
    obtain ⟨rfl, he⟩ := Sigma.mk.inj he
    cases he
    rfl

variable (U : ∀ k, Family (Space (g k)) (I k))
  (hg : FiniteDegrees g) (hU : ∀ k, (U k).simple.Basis)
  (hf : ∀ k, (U k).LocallyFinite) (hd : ∀ k i, g k ≤ (U k).deg i)

include hg hf hd in
theorem parts_finite : (parts g U).LocallyFinite := by
  intro n
  let _ := hg n
  let _ (k : {k // g k ≤ n}) : Finite ((U k.val).Index n) := hf _ _
  let t : (Σ k : {k // g k ≤ n}, (U k.val).Index n) → (parts g U).Index n :=
    fun z ↦ ⟨⟨z.1.val, z.2.val⟩, z.2.property⟩
  apply Finite.of_surjective t
  rintro ⟨⟨k, i⟩, hi⟩
  exact ⟨⟨⟨k, (hd k i).trans_eq hi⟩, i, hi⟩, rfl⟩

include hg hU hf hd in
theorem parts_basis : (parts g U).simple.Basis := by
  classical
  have step (n : ℕ) :
      (parts g U).simple.Spans n ∧ (parts g U).simple.Independent n := by
    let p : K → Prop := fun k ↦ g k ≤ n
    let _ : Finite (Subtype p) := hg n
    have h : (restricted U p).simple.Basis :=
      finite_basis (g := g ∘ (Subtype.val : Subtype p → K)) (I := fun j : Subtype p ↦ I j.val)
        (fun j ↦ U j.val) (fun j ↦ hU j.val) (fun j ↦ hf j.val)
    refine Family.reduce_simple _ _ (extend_restrict g p) (restrict_extend g p fun _ e ↦ e)
      (includeParts I p) (fun _ ↦ rfl) (restr_val U p) ?_ h
    rintro ⟨k, i⟩ hi
    exact ⟨⟨⟨k, (hd k i).trans hi⟩, i⟩, rfl⟩
  exact ⟨fun n ↦ (step n).1, fun n ↦ (step n).2⟩

end EM

end TopologyByExample.CellLike
