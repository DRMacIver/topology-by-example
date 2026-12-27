/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
import TopologyByExample.Forcing.CountablyClosed.AddSubsets
import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
import TopologyByExample.Forcing.CountablyClosed.Basic
import TopologyByExample.Forcing.CountablyClosed.NewSubsets
import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Cardinals after proper forcing with the `ℵ₂`-chain condition

A proper poset with the `ℵ₂`-chain condition preserves every `ℵₙ` and `ℵ_ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A poset with the `ℵ₂`-chain condition preserves the successor of every cardinal from `ℵ₁` on. -/
theorem aleph2CC_preserves_cardSuccIn_ge_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := aleph2CC_preserves_cardinals_ge_aleph2 M poset hcc hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩
  · exact heq
  · exact (hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)).elim

/-- A proper poset with the `ℵ₂`-chain condition preserves every `ℵₙ`. -/
theorem proper_and_aleph2CC_preserves_alephNat (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact proper_preserves_aleph1 M poset hProp hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend poset hG).carrier
          (alephNatIn (M.extend poset hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact aleph2CC_preserves_cardSuccIn_ge_aleph1 M poset hcc hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- A proper poset with the `ℵ₂`-chain condition preserves `ℵ_ω`. -/
theorem proper_and_aleph2CC_preserves_alephOmega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [proper_and_aleph2CC_preserves_alephNat M poset hProp hcc hG n]

end TopologyByExample.Forcing
