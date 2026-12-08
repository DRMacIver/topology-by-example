/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.ClosingOff

/-!
# Moore's oscillation theorem

For a coherent sequence of finite-to-one functions `e` and a lower trace `L` satisfying
`LowerTraceAxioms`, the colouring `osc e L` satisfies `OscHypothesis`: for unbounded families
`A` of `k`-tuples and `B` of countable ordinals and every `n`, there are `a ∈ A` and
`b 0, …, b n ∈ B` above `a` with `osc (a i) (b m) = osc (a i) (b 0) + m`.

## Main results

* `exists_stepEq`, `exists_stepGt`: Moore's Lemma 4.2, for the relations `=` and `>`, at every
  limit `δ` closed under a suitable countable-valued operation.
* `exists_pickBelow`: the final elementarity step of Moore's Lemma 4.1.
* `exists_chain`: the chain `(a m, b m)` above `δ` along which oscillation increases by one.
* `oscHypothesis_of`: the oscillation theorem.

## Proof

We follow Moore's proof of Lemmas 4.1 and 4.2, with the countable elementary submodels replaced
by the closing-off and reflection lemmas of `ClosingOff`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

variable (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) {k : ℕ} (A : Set (Fin k → Ω)) (B : Set Ω)

/-- Agreement of `e β'` with `e β` up to and including the top of `L δ b`. -/
def AgreeUpTo (δ b β β' : Ω) : Prop := ∀ ξ, (∃ x ∈ L δ b, ξ ≤ x) → e β' ξ = e β ξ

/-- Moore's Lemma 4.2, relation `=`, at `δ` (case `l = 1`, without `μ`). -/
def StepEq (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ b ∈ B, δ ≤ b →
    ∃ a' ∈ A, (∀ i, δ ≤ a' i) ∧ ∃ b' ∈ B, δ ≤ b' ∧
      (∀ i, AgreeUpTo e L δ b (a i) (a' i)) ∧ AgreeUpTo e L δ b b b' ∧
      ∃ Lp : Finset Ω, Lp.Nonempty ∧ (∀ x ∈ L δ b, ∀ y ∈ Lp, x < y) ∧
        L δ b' = L δ b ∪ Lp ∧ ∀ ξ ∈ Lp, ∀ i, e (a' i) ξ = e b' ξ

/-- Moore's Lemma 4.2, relation `>`, at `δ`. -/
def StepGt (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ b ∈ B, δ ≤ b →
    ∃ a' ∈ A, (∀ i, δ ≤ a' i) ∧ ∃ b' ∈ B, δ ≤ b' ∧
      (∀ i, AgreeUpTo e L δ b (a i) (a' i)) ∧ AgreeUpTo e L δ b b b' ∧
      ∃ Lp : Finset Ω, Lp.Nonempty ∧ (∀ x ∈ L δ b, ∀ y ∈ Lp, x < y) ∧
        L δ b' = L δ b ∪ Lp ∧ ∀ ξ ∈ Lp, ∀ i, e b' ξ < e (a' i) ξ

/-- The final elementarity step of Lemma 4.1: a member of `A` below `δ`, above `γ`, agreeing
with a given member above `δ` below `θ`. -/
def PickBelow (δ : Ω) : Prop :=
  ∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ γ < δ, ∀ θ < δ,
    ∃ a' ∈ A, (∀ i, γ < a' i ∧ a' i < δ) ∧ ∀ i, ∀ ξ < θ, e (a' i) ξ = e (a i) ξ

/-- The `=` step at a closed limit `δ`. -/
theorem exists_stepEq (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ → StepEq e L A B δ :=
  sorry

/-- The `>` step: needs `δ` to be a limit of closed limits (the set `E` of Moore's proof). -/
theorem exists_stepGt (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
        (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
        StepGt e L A B δ :=
  sorry

/-- The pick-below step at a closed `δ`. -/
theorem exists_pickBelow (he : CoherentFTO e) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧ ∀ δ, ClosedUnder F δ → PickBelow e A δ :=
  sorry

/-- The chain `(a m, b m)` above `δ` (proof of Lemma 4.1, items 1–5). -/
theorem exists_chain {δ : Ω} (hEq : StepEq e L A B δ) (hGt : StepGt e L A B δ)
    (a₀ : Fin k → Ω) (ha₀ : a₀ ∈ A) (ha₀δ : ∀ i, δ ≤ a₀ i) (b₀ : Ω) (hb₀ : b₀ ∈ B)
    (hb₀δ : δ ≤ b₀) (n : ℕ) :
    ∃ (a : Fin (n + 1) → Fin k → Ω) (b : Fin (n + 1) → Ω),
      (∀ m, a m ∈ A ∧ (∀ i, δ ≤ a m i) ∧ b m ∈ B ∧ δ ≤ b m) ∧
      (∀ m m', m ≤ m' → L δ (b m) ⊆ L δ (b m') ∧
        (∀ x ∈ L δ (b m), ∀ y ∈ L δ (b m') \ L δ (b m), x < y)) ∧
      (∀ m m', m ≤ m' → (∀ i, AgreeUpTo e L δ (b m) (a m i) (a m' i)) ∧
        AgreeUpTo e L δ (b m) (b m) (b m')) ∧
      (∀ m i, ∃ x ∈ L δ (b m), (∀ y ∈ L δ (b m), y ≤ x) ∧ e (b m) x < e (a m i) x) ∧
      (∀ m i, oscList (e (a m i)) (e (b m)) ((L δ (b m)).sort (· ≤ ·)) =
        oscList (e (a 0 i)) (e (b 0)) ((L δ (b 0)).sort (· ≤ ·)) + (m : ℕ)) :=
  sorry

/-- **Moore's oscillation theorem**, in the form used to build the space. -/
theorem oscHypothesis_of (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    OscHypothesis (osc e L) :=
  sorry

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
