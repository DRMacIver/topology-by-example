/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Rule

/-!
# Iterations which mix two first-order properties

Let `Ψ` and `Φ` be first-order properties of relations on `ω₁`, such that the empty relation does
not have property `Ψ` and each stage has a relation with property `Φ`. Under GCH there is a finite
support iteration of length `ω₂` whose relations have property `Ψ` or property `Φ`. It uses each
name which has property `Ψ` at all late stages, and it uses property `Φ` at arbitrarily late stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel ZFFormula

/-- The relation of the iteration at stage `α` has property `Φ` in all generic extensions. -/
@[expose] def Uses {M : CTM.{u}} (B : Book M) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (p : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) : Prop :=
  ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    Φ (M.extend _ hK).carrier (FSBook.env (B.rel hα K) (aleph1In M.carrier) p)

/-- **Iterations with a default property.** -/
theorem exists_mixed (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Ψ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ) (hΦ : PureFormula Φ)
    {p q : ZFSet.{u}} (hp : p ∈ M.carrier) (hq : q ∈ M.carrier)
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∃ R ∈ (M.extend _ hK).carrier,
        R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
        Φ (M.extend _ hK).carrier (FSBook.env R (aleph1In M.carrier) q)) :
    ∃ B : Book M,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), B.Uses Ψ p hα ∨ B.Uses Φ q hα) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M B.mem B.func Ψ p F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) ∧
      ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        B.Uses Φ q hα := by
  have h := followable_has hΦ hq hex
  obtain ⟨B, h1, h2, -, h3⟩ := exists_keeping_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) (isRule_has hΨ hp) h
    fun _ : Fin 1 ↦ h
  refine ⟨B, fun α hα ↦ ?_, h2, h3 0 _ FSBook.empty_nice⟩
  obtain ⟨F₀, hF₀, h | h | ⟨_, h⟩⟩ := h1 α hα
  exacts [.inl h, .inr h, .inr h]

end TopologyByExample.Forcing.Book
