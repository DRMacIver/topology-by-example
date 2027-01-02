/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Preservation.CCC
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Power bounds after ccc forcing

A lower bound `ℵⱼ ≤ 2^ℵᵢ` survives any ccc forcing. An upper bound `2^ℵᵢ ≤ ℵⱼ` survives if the
forcing has size at most `ℵᵢ`, since each subset of `ℵᵢ` in the extension has a name coded by a
subset of `ℵᵢ` in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {i j : ℕ}

include hP

/-- A ccc forcing preserves the lower bound `ℵⱼ ≤ 2^ℵᵢ`. -/
theorem ccc_preserves_alephNat_le_power
    (h : HasInjectionIn M.carrier (alephNatIn M.carrier j)
      (powersetIn M.carrier (alephNatIn M.carrier i))) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (alephNatIn N j) (powersetIn N (alephNatIn N i)) := by
  intro N
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have he (n : ℕ) : alephNatIn N n = alephNatIn M.carrier n := ccc_alephNatIn_eq M P hP hG n
  rw [he, he]
  have hi := alephNatIn_mem (M := M.carrier) i
  exact hasInjectionIn_trans (hs (alephNatIn_mem j)) (hs (powersetIn_mem hi))
    (powersetIn_mem (hs hi)) (h.mono hs) (hasInjectionIn_of_subset (hs (powersetIn_mem hi))
      fun _ hx ↦ (mem_powersetIn (hs hi)).mpr (((mem_powersetIn hi).mp hx).imp_left (hs ·)))

/-- A ccc forcing of size at most `ℵᵢ` preserves the upper bound `2^ℵᵢ ≤ ℵⱼ`. -/
theorem ccc_small_preserves_power_le_alephNat
    (hsize : HasInjectionIn M.carrier P.P (alephNatIn M.carrier i))
    (h : HasInjectionIn M.carrier (powersetIn M.carrier (alephNatIn M.carrier i))
      (alephNatIn M.carrier j)) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (powersetIn N (alephNatIn N i)) (alephNatIn N j) := by
  intro N
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have he (n : ℕ) : alephNatIn N n = alephNatIn M.carrier n := ccc_alephNatIn_eq M P hP hG n
  rw [he, he]
  have hi := alephNatIn_mem (M := M.carrier) i
  exact hasInjectionIn_trans (powersetIn_mem (hs hi)) (hs (powersetIn_mem hi))
    (hs (alephNatIn_mem j)) (forcing_powersetIn_bound_of_small M P hG hi
      (isCardinalIn_alephNatIn i) (omega_subset_alephNatIn i) hsize) (h.mono hs)

end TopologyByExample.Forcing
