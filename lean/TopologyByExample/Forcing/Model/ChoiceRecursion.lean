/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Model.OrdinalSequence
public import TopologyByExample.Forcing.Definability.DependentChoice

/-!
# Recursion with choice inside a model

Let `M` be a transitive model.

* `exists_ord_seq_of_step`: a definable step which is always possible can be repeated along an
  ordinal of `M`, with a sequence of choices in `M`.
* `exists_omega_chain_of_step` and `exists_sequence_of_definable` only use DC.
* `exists_maximal_pairwise`: maximal sets whose members are pairwise related, for a definable
  symmetric relation. This gives maximal antichains in posets and in trees.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Generic definable transfinite recursion with choice inside `M`: given an ordinal `κ ∈ M`,
a nonempty target set `A ∈ M` (`a₀ ∈ A`), and a `Definable3 M` step predicate `Step α r y`,
if every valid partial sequence `r : α → A` admits some `y ∈ A` with `Step α r y`, then there
exists `f ∈ funsIn M κ A` such that `Step α (restrict f α) (apply f α)` for all `α ∈ κ`. -/
theorem exists_ord_seq_of_step {κ A a₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) :=
  (wellOrderableIn hAM).ord_seq hκM hκOrd hAM ha₀ hStepDef hStepEx

section

omit [TransitiveModel M]
variable [hdc : ModelOf DependentChoiceIn M]

/-- Dependent choice in `M`: let `a₀ ∈ A ∈ M`, and let `Step n x y` be a definable relation such
that for all `n ∈ ω` and `x ∈ A` there is `y ∈ A` with `Step n x y`. Then there is a sequence
`f ∈ M` in `A` with `f 0 = a₀` and `Step n (f n) (f (n + 1))` for all `n`. -/
theorem exists_omega_chain_of_step {A a₀ : ZFSet.{u}} (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ n ∈ ZFSet.omega, ∀ prev ∈ A, ∃ y ∈ A, Step n prev y) :
    ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
      apply f ∅ = a₀ ∧ ∀ n : ℕ, Step (zfNat.{u} n) (apply f (zfNat.{u} n))
        (apply f (zfNat.{u} (n + 1))) := by
  obtain ⟨f, hf, hfn, he, h⟩ := hdc.holds.sequence hAM ha₀ hStepDef hStepEx
  exact ⟨f, (mem_funsIn omega_mem hAM).mpr ⟨hf, hfn⟩, he, forall_mem_omega.mp h⟩

/-- Dependent choice in `M`, with the successor of `k ∈ ω` written as `insert k k`. -/
theorem exists_sequence_of_definable {A a : ZFSet.{u}}
    (hA : A ∈ M) (ha : a ∈ A) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 M R) (htotal : ∀ k ∈ ZFSet.omega, ∀ x ∈ A, ∃ y ∈ A, R k x y) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega A f ∧ apply f ∅ = a ∧
      ∀ k ∈ ZFSet.omega, R k (apply f k) (apply f (insert k k)) :=
  hdc.holds.sequence hA ha hR htotal

end

/-- Let `R` be a definable symmetric relation. Every subset `A₀` of `S`, of which any two different
members are related, is contained in a maximal subset with this property. -/
theorem exists_maximal_pairwise {S A₀ : ZFSet.{u}} (hS : S ∈ M) (hA₀ : A₀ ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) (hs : ∀ p q, R p q → R q p)
    (hAS : A₀ ⊆ S) (h₀ : ∀ p ∈ A₀, ∀ q ∈ A₀, p ≠ q → R p q) :
    ∃ A ∈ M, A₀ ⊆ A ∧ A ⊆ S ∧ (∀ p ∈ A, ∀ q ∈ A, p ≠ q → R p q) ∧
      ∀ p ∈ S, p ∈ A ∨ ∃ q ∈ A, ¬ R p q :=
  (wellOrderableIn hS).maximal_pairwise hS hA₀ hR hs hAS h₀

end TopologyByExample.Forcing
