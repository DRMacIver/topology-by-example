/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Model

/-!
# Existence of countable elementary submodels and long-limit predicate

Defines `IsLongLimit V a` (limit ordinal with no countable cofinal sequence in `V`)
and proves `exists_countableElemModel`: every countable `X ⊆ H(θ)^V` in `V` extends
to a `CountableElemModel V θ K`.

(The `ℵ₁`-sized `exists_pane_long_limit` theorem is deferred pending `FormulaMeta`
support for nested `ZFSet.pair` equalities, `bex_pair`, and `IsConsFinSeq`.)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- `a` is a limit ordinal with no countable cofinal sequence in `V`. -/
def IsLongLimit (V : Set ZFSet.{u}) [TransitiveModel V] (a : ZFSet.{u}) : Prop :=
  IsLimitOrdinal a ∧
    ¬ ∃ α ∈ aleph1In V, ∃ g ∈ V, ZFSet.IsFunc α a g ∧ ∀ β ∈ a, ∃ ξ ∈ α, β ∈ apply g ξ

/-- Every countable `X ⊆ H(θ)^V` in `V` extends to a `CountableElemModel V θ K`. -/
theorem exists_countableElemModel {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ X : ZFSet.{u}} (hSize : HThetaSize V θ)
    (hXM : X ∈ V) (hXH : X ⊆ heredCardLtIn V θ) (hXC : IsCountableIn V X) :
    ∃ K : ZFSet.{u}, X ⊆ K ∧ CountableElemModel V θ K := by
  let X' := insert ∅ X
  have hX'M : X' ∈ V := insert_mem (empty_mem V) hXM
  have hX'H : X' ⊆ heredCardLtIn V θ := fun z hz ↦
    (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ h ▸ hSize.empty) (fun h ↦ hXH h)
  have hX'C : IsCountableIn V X' := by
    have h0 : IsCountableIn V ({∅} : ZFSet.{u}) := isCountableIn_singleton (empty_mem V)
    have heq : X' = {∅} ∪ X := by ext z; simp [X', ZFSet.mem_insert_iff, ZFSet.mem_union]
    rw [heq]; exact isCountableIn_union (singleton_mem (empty_mem V)) hXM h0 hXC
  obtain ⟨K, -, hX'K, hEl⟩ := exists_countable_elemSubmodel hSize.space_mem hX'M hX'H hX'C
  exact ⟨K, fun z hz ↦ hX'K (ZFSet.mem_insert_of_mem _ hz),
    CountableElemModel.ofIsCountableElemSubmodel hSize hEl ⟨∅, hX'K (ZFSet.mem_insert _ _)⟩⟩

end TopologyByExample.Forcing.Elementary
