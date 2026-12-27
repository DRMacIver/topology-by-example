/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Forces.Semantic
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.KappaCC

/-!
# The `ℵ₂`-chain condition

A forcing poset has the `ℵ₂`-chain condition in a model if all its antichains there have size at
most `ℵ₁`. Forcing with such a poset preserves the cardinals from `ω₂` on and the successors of the
cardinals from `ω₁` on. If it also preserves `ω₁`, then it preserves the cardinals `ℵ_n` and `ℵ_ω`.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A forcing poset `poset` in `M` has the `ℵ₂`-chain condition (`ℵ₂`-cc) if every antichain `A ∈
M` of `poset` has size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
def HasAleph2CC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M)

/-- The `ℵ₂`-chain condition is the `κ`-chain condition for `κ = ω₂`. -/
theorem HasAleph2CC.hasKappaCC {M : Set ZFSet.{u}} [TransitiveModel M] {poset : ForcingPoset M}
    (h : HasAleph2CC M poset) : HasKappaCC M poset (aleph2In M) :=
  (hasKappaCC_aleph2In_iff poset).mpr h

/-- A poset with the `ℵ₂`-chain condition preserves the cardinals from `ℵ₂` on. -/
theorem aleph2CC_preserves_cardinals_ge_aleph2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h2Sub : aleph2In M.carrier ⊆ κ) :
    IsCardinalIn (M.extend poset hG).carrier κ :=
  have h := isRegularCardinalIn_alephNatIn (M := M.carrier) 1
  hasKappaCC_preserves_cardinals_ge M poset aleph2In_mem h.1 h.2 hcc.hasKappaCC hG hκM hκCard h2Sub

/-- A poset with the `ℵ₂`-chain condition preserves the successor of every cardinal from `ℵ₁` on. -/
theorem aleph2CC_preserves_cardSuccIn_ge_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  have h := isRegularCardinalIn_alephNatIn (M := M.carrier) 1
  refine hasKappaCC_cardSuccIn_eq M poset aleph2In_mem h.1 h.2 hcc.hasKappaCC hG hκM hκCard.1
    fun α hα ↦ ?_
  have hαM := trans aleph2In_mem hα
  exact (mem_cardSuccIn_iff hκM hαM (isOrdinal_aleph2In.mem hα)).mpr
    (hasInjectionIn_trans hαM aleph1In_mem hκM (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hα)
      (hasInjectionIn_of_subset aleph1In_mem h1Sub))

/-- If a poset with the `ℵ₂`-chain condition preserves `ω₁`, then it preserves every `ℵ_n`. -/
theorem aleph2CC_preserves_alephNat (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (h1 : aleph1In (M.extend poset hG).carrier = aleph1In M.carrier) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  refine alephNatIn_eq_of_subset (N := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem) (fun n ↦ ?_) n
  cases n with
  | zero => exact (congrArg _ h1).mp isCardinalIn_aleph1In
  | succ n =>
    have h2 : aleph2In M.carrier ⊆ alephNatIn M.carrier (n + 2) := by
      induction n with
      | zero => exact subset_rfl
      | succ n ih => exact ih.trans ((isOrdinal_alephNatIn (n + 3)).isTransitive _
          (alephNatIn_mem_succ (n + 2)))
    exact aleph2CC_preserves_cardinals_ge_aleph2 M poset hcc hG (alephNatIn_mem (n + 2))
      (isCardinalIn_alephNatIn (n + 2)) h2

/-- If a poset with the `ℵ₂`-chain condition preserves `ω₁`, then it preserves `ℵ_ω`. -/
theorem aleph2CC_preserves_alephOmega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (h1 : aleph1In (M.extend poset hG).carrier = aleph1In M.carrier) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier :=
  alephOmegaIn_eq_of_alephNatIn (aleph2CC_preserves_alephNat M poset hcc hG h1)

/-- Let each member of `X` be related to some condition, and let members of `X` related to
compatible conditions be equal. If the poset has the `ℵ₂`-chain condition, then `X` has size at most
`ℵ₁`. -/
theorem Singular.bound_by_cc {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (cc : HasAleph2CC M poset)
    {X : ZFSet.{u}} (hx : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (hex : ∀ x ∈ X, ∃ p ∈ poset.P, R x p)
    (uniq : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ poset.P, ∀ q ∈ poset.P,
      R x p → R y q → poset.Compat p q → x = y) :
    HasInjectionIn M X (aleph1In M) :=
  have ⟨_, hA, ha, h⟩ := exists_antichain_hasInjectionIn poset hx hr hex uniq
  hasInjectionIn_trans hx hA aleph1In_mem h (cc _ hA ha)

end TopologyByExample.Forcing
