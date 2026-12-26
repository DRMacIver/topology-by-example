/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Alephs
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Forcing with the countable chain condition preserves the alephs

The cardinals `ℵ_n` and `ℵ_ω` are the same in the ground model and in an extension by a forcing
poset with the countable chain condition.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- CCC forcing preserves every finite aleph `ℵ_n`. -/
theorem ccc_alephNatIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  induction n with
  | zero => rfl
  | succ n ih =>
    have hCard := ccc_preserves_cardinals M poset hccc hG (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (M := M.carrier) (n + 1))
    rcases ZFSet.IsOrdinal.mem_trichotomous
        (isOrdinal_alephNatIn (M := (M.extend poset hG).carrier) (n + 1))
        (isOrdinal_alephNatIn (M := M.carrier) (n + 1)) with hlt | heq | hgt
    · exfalso
      obtain ⟨f, hfM, hfinj⟩ :=
        hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) (alephNatIn_mem n) hlt
      have hno := not_hasInjectionIn_cardSuccIn (M := (M.extend poset hG).carrier)
        (alephNatIn_mem n)
      exact hno ⟨f, subset_genericExtension poset hG.one_mem hfM, by
        simpa only [alephNatIn, ih] using hfinj⟩
    · exact heq
    · exfalso
      have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
        (alephNatIn_mem n) hgt
      rw [ih] at hinj
      exact hCard.2 (alephNatIn M.carrier n) (alephNatIn_mem_succ n) hinj

/-- CCC forcing preserves `ℵ_ω`. -/
theorem ccc_alephOmegaIn_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x
  rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by rw [ccc_alephNatIn_eq M poset hccc hG n]

end TopologyByExample.Forcing
