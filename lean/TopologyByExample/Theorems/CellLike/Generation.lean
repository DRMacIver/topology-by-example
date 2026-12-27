/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Step

/-!
# Generation by elementary squares

Every operation is a finite sum of composites of elementary
squares. Record this as an induction principle. We also view
composition in either slot as a linear map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {p q r : ℕ}

theorem comp_smul (a : SqOp q r) (c : F) (b : SqOp p q) :
    a.comp (c • b) = c • a.comp b := by
  rcases F_cases c with e | e
  · rw [e, zero_smul, zero_smul, comp_zero]
  · rw [e, one_smul, one_smul]

theorem smul_comp (c : F) (a : SqOp q r) (b : SqOp p q) :
    (c • a).comp b = c • a.comp b := by
  rcases F_cases c with e | e
  · rw [e, zero_smul, zero_smul, zero_comp]
  · rw [e, one_smul, one_smul]

/-- Postcomposition. -/
def post (a : SqOp q r) : SqOp p q →ₗ[F] SqOp p r where
  toFun b := a.comp b
  map_add' b c := a.comp_add b c
  map_smul' c b := a.comp_smul c b

/-- Precomposition. -/
def pre (b : SqOp p q) : SqOp q r →ₗ[F] SqOp p r where
  toFun a := a.comp b
  map_add' a c := a.add_comp c b
  map_smul' c a := smul_comp c a b

theorem comp_sum {I : Type*} (a : SqOp q r) (s : Finset I) (b : I → SqOp p q) :
    a.comp (∑ i ∈ s, b i) = ∑ i ∈ s, a.comp (b i) := map_sum a.post b s

theorem sum_comp {I : Type*} (s : Finset I) (a : I → SqOp q r) (b : SqOp p q) :
    (∑ i ∈ s, a i).comp b = ∑ i ∈ s, (a i).comp b := map_sum b.pre a s

theorem single_step {u : List ℕ} {i : ℕ} (h : Iterated.Valid p (i :: u)) :
    ofWord (⟨i :: u, h, rfl⟩ : SqWord p (Iterated.degree p (i :: u))) =
      (step (Iterated.degree p u) (Iterated.degree p (i :: u))).comp
        (ofWord ⟨u, h.1, rfl⟩) := by
  let v : SqWord (Iterated.degree p u) (Iterated.degree p (i :: u)) :=
    ⟨[i], ⟨trivial, h.2⟩, rfl⟩
  have he : step (Iterated.degree p u) (Iterated.degree p (i :: u)) = ofWord v :=
    step_lower h.2
  rw [he, comp_word]
  rfl

/-- Induction using the elementary operations and addition. -/
@[elab_as_elim] theorem step_induction {motive : ∀ {n}, SqOp p n → Prop} (a : SqOp p q)
    (zero : ∀ n, motive (0 : SqOp p n))
    (unit : motive (id p))
    (add : ∀ {n} (a b : SqOp p n), motive a → motive b → motive (a + b))
    (action : ∀ {n} (a : SqOp p n) (j : ℕ), motive a → motive ((square n j).comp a)) :
    motive a := by
  induction a using induction_on with
  | zero => exact zero q
  | add a b ha hb => exact add a b ha hb
  | word w =>
    obtain ⟨w, hw, rfl⟩ := w
    induction w with
    | nil => exact unit
    | cons i w ih =>
      rw [single_step hw]
      let n := Iterated.degree p w
      have eq : ∀ m, n ≤ m → motive ((step n m).comp
          (ofWord (⟨w, hw.1, rfl⟩ : SqWord p n))) := by
        intro m hm
        obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hm
        rw [step_square]
        exact action _ j (ih hw.1)
      exact eq _ (by rw [Iterated.degree]; have : i ≤ n := hw.2; unfold n at *; omega)

end SqOp

end TopologyByExample.CellLike
