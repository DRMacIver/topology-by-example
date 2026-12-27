/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideBook
import TopologyByExample.Forcing.Definability.Choice

/-!
# Iterations whose iterands depend on listed names

Let `raw` be a sequence of names for relations on `W`, and let `Φ` be a first-order property of
pairs of relations on `W`. Suppose that each stage with ccc iterands has a relation which has the
property `Φ` together with the relation named by the entry of `raw` at that stage, and that iterands
with this property are ccc. Then some iteration has such an iterand at every stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel ZFFormula

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- Suppose that every stage with ccc iterands has a relation on `W` with the first-order property
`Φ`, which may depend on the relation named by the entry of `raw` at that stage, and that iterands
with this property are ccc. Then some iteration has iterands with this property throughout. -/
theorem exists_param_book {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΦ : PureFormula Φ)
    {c raw : ZFSet.{u}} (hc : c ∈ M.carrier) (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc I.L I.names raw)
    (hccc : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        Φ (M.extend _ hK).carrier (Avoid.env
          (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
          (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c)) →
      I.StageCCC hb hbf (pointPoset M.carrier) hα)
    (hex : ∀ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)
      (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
        ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod I.W I.W ∧
          Φ (M.extend _ hK).carrier (Avoid.env R
            (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), HasCCC M.carrier (I.before hb hbf hα) ∧
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
          Φ (M.extend _ hK).carrier (Avoid.env
            (I.eval (apply book α) (genericSet (I.before hb hbf hα) K))
            (I.eval (apply raw α) (genericSet (I.before hb hbf hα) K)) I.W c) := by
  have he (R S α : ZFSet.{u}) : (envCons R (envCons S (envCons α (envCons I.W fun _ ↦ c)))) ∘
      (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3 : ℕ → ℕ) = Avoid.env R S I.W c := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  have h := I.exists_book_of_names (σ := envCons I.W fun _ ↦ c)
    (hΦ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)) (fun | 0 => I.W_mem | _ + 1 => hc) hr hrf
  simp only [he] at h
  refine h (fun book hb hbf α ↦ ?_) hex
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  exact fun hα h ↦ I.ccc hb hbf α _ fun β hβ hβα ↦ hccc book hb hbf β hβ
    (ih β hβα hβ fun γ hγ hγβ ↦ h γ hγ ((I.L_ord.mem hα).isTransitive.mem_trans hγβ hβα))
      (h β hβ hβα)

end TopologyByExample.Forcing.FSFrame
