/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Forcings which preserve all cardinals

Let `μ` be an infinite cardinal. If a forcing with the `μ⁺`-chain condition adds no new sequences of
length less than `μ`, then it preserves all cardinals. In particular a countably closed forcing with
the `ℵ₂`-chain condition preserves every `ℵₙ` and `ℵ_ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {μ : ZFSet.{u}} (hμ : μ ∈ M.carrier)
  (hμc : IsCardinalIn M.carrier μ) (hωμ : ZFSet.omega ⊆ μ)
  (hcc : HasKappaCC M.carrier P (cardSuccIn M.carrier μ)) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
  (hs : ShortSequences M.carrier (M.extend P hG).carrier μ)
include hμ hμc hωμ hcc hs

/-- If a forcing with the `μ⁺`-chain condition adds no new sequences of length less than the
infinite cardinal `μ`, then it preserves all cardinals. -/
theorem kappaCC_shortSequences_preserves_cardinals {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκ : IsCardinalIn M.carrier κ) : IsCardinalIn (M.extend P hG).carrier κ := by
  rcases hκ.1.mem_trichotomous hμc.1 with h | rfl | h
  · exact hs.cardinal hκM (hμc.1.isTransitive _ h) hκ
  · exact hs.cardinal hκM subset_rfl hκ
  · have hr := isRegularCardinalIn_cardSuccIn hμ hμc hωμ
    exact hasKappaCC_preserves_cardinals_ge M P (cardSuccIn_mem hμ) hr.1 hr.2 hcc hG hκM hκ
      (hκ.cardSuccIn_subset hκM h)

/-- Such a forcing preserves the cardinal successors. -/
theorem kappaCC_shortSequences_cardSuccIn_eq {α : ZFSet.{u}} (hα : α ∈ M.carrier)
    (ho : ZFSet.IsOrdinal α) : cardSuccIn (M.extend P hG).carrier α = cardSuccIn M.carrier α :=
  cardSuccIn_eq_of_subset (N := (M.extend P hG).carrier) hs.subset hα
    ((kappaCC_shortSequences_preserves_cardinals M P hμ hμc hωμ hcc hG hs (cardSuccIn_mem hα)
      (isCardinalIn_cardSuccIn hα)).2 α (mem_cardSuccIn_of_isOrdinal hα ho))

/-- Such a forcing preserves every `ℵₙ`. -/
theorem kappaCC_shortSequences_alephNatIn_eq (n : ℕ) :
    alephNatIn (M.extend P hG).carrier n = alephNatIn M.carrier n :=
  alephNatIn_eq_of_subset (N := (M.extend P hG).carrier) hs.subset
    (fun n ↦ kappaCC_shortSequences_preserves_cardinals M P hμ hμc hωμ hcc hG hs
      (alephNatIn_mem (n + 1)) (isCardinalIn_alephNatIn (n + 1))) n

omit hμ hμc hωμ hcc hs

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephNat (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n :=
  aleph2CC_preserves_alephNat M poset hcc hG (countablyClosed_aleph1In_eq M poset hClosed hG) n

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephOmegaIn M`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephOmega (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier :=
  aleph2CC_preserves_alephOmega M poset hcc hG (countablyClosed_aleph1In_eq M poset hClosed hG)

end TopologyByExample.Forcing
