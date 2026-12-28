/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FormulaBook
import TopologyByExample.Forcing.Definability.Choice

/-!
# Iterations of definable forcing with large iterands

Let `Φ` be a first-order property of binary relations on `W`, which may depend on a parameter and on
the stage. Suppose that each stage with ccc iterands has a relation with property `Φ`, and that
iterands with property `Φ` are ccc. Then there is an iteration in which the iterand at every stage
has property `Φ` (`FSFrame.exists_book`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FSFrame

/-- The assignment `R, W, p, α, α, …`. -/
def env (R O p a : ZFSet.{u}) : ℕ → ZFSet.{u} := envCons R (envCons O (envCons p fun _ ↦ a))

theorem empty_nice {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) :
    ZFSet.prod (ZFSet.prod I.W I.W) {∅} ∈ I.names :=
  I.emptyName_mem

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- If every stage with ccc iterands has a relation on `W` with the first-order property `Φ`, and
iterands with the property `Φ` are ccc, then some iteration has iterands with property `Φ`
throughout. -/
theorem exists_book {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    {p : ZFSet.{u}} (hp : p ∈ M.carrier)
    (hccc : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L),
      (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        Φ (M.extend _ hK).carrier (env (I.eval (apply book α)
          (genericSet (I.before hb hbf hα) K)) I.W p α)) →
      I.StageCCC hb hbf (pointPoset M.carrier) hα)
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
          Φ (M.extend _ hK).carrier (env R I.W p α)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
          Φ (M.extend _ hK).carrier (env (I.eval (apply book α)
            (genericSet (I.before hb hbf hα) K)) I.W p α) := by
  have he (R α : ZFSet.{u}) : (envCons R (envCons α (envCons I.W fun _ ↦ p))) ∘
      (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1 : ℕ → ℕ) = env R I.W p α := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  have h := I.exists_always_book (σ := envCons I.W fun _ ↦ p)
    (hΦ.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1)) fun | 0 => I.W_mem | _ + 1 => hp
  simp only [he] at h
  exact h (fun book hb hbf α hα h ↦ I.ccc hb hbf α _ fun β hβ hβα ↦
    hccc book hb hbf β hβ (h β hβ hβα)) hex

end FSFrame

end TopologyByExample.Forcing
