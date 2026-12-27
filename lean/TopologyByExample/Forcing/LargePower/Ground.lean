/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.ChainCondition
public import TopologyByExample.Forcing.Cohen.ClubGuessing
public import TopologyByExample.Forcing.Cohen.NSVTower
public import TopologyByExample.Forcing.CountablyClosed.Diamond
public import TopologyByExample.Forcing.CountablyClosed.DiamondNames
public import TopologyByExample.Forcing.CountablyClosed.Models
public import TopologyByExample.Forcing.Preservation.PowerOfAleph2

/-!
# A model of CH with many subsets of ω₁

There is a model of CH with a binary Souslin tree in which `2^ℵ₁ > ℵ₂`. If a generic extension
of such a model has the same alephs and satisfies `𝔠 ≤ ℵ₂`, then it satisfies `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A generic extension with the same alephs does not lower `2^ℵ₁` to `ℵ₂`. -/
theorem power_le_of_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ha : ∀ n, alephNatIn (M.extend P hG).carrier n = alephNatIn M.carrier n)
    (h : HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
      (aleph2In (M.extend P hG).carrier)) :
    HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier) := by
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1e : aleph1In N = aleph1In M.carrier := ha 1
  have h3e : aleph3In N = aleph3In M.carrier := ha 3
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := powersetIn_mem h1
  by_contra hno
  obtain ⟨e, he, hei⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph2In_mem hno
  have h3 : HasInjectionIn N (aleph3In N) (powersetIn N (aleph1In N)) := by
    rw [h3e, h1e]
    exact hasInjectionIn_trans (hs aleph3In_mem) (hs hP) (powersetIn_mem (hs h1))
      ⟨e, hs he, hei⟩ (hasInjectionIn_of_subset (hs hP) fun X hX ↦
        have hX := (mem_powersetIn h1).mp hX
        (mem_powersetIn (hs h1)).mpr ⟨hs hX.1, hX.2⟩)
  exact not_hasInjectionIn_cardSuccIn aleph2In_mem
    (hasInjectionIn_trans aleph3In_mem (powersetIn_mem aleph1In_mem) aleph2In_mem h3 h)

/-- If `2^ℵ₁ > ℵ₂` holds in the ground, an extension with the same alephs in which `𝔠 ≤ ℵ₂`
satisfies `2^ℵ₁ > 𝔠`. -/
theorem not_powerAleph1EqContinuumIn_of_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ha : ∀ n, alephNatIn (M.extend P hG).carrier n = alephNatIn M.carrier n)
    (hc : HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier ZFSet.omega)
      (aleph2In (M.extend P hG).carrier))
    (hp : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) : ¬ PowerAleph1EqContinuumIn (M.extend P hG).carrier := fun h ↦
  hp (power_le_of_extension M P hG ha (hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    (powersetIn_mem omega_mem) aleph2In_mem h hc))

/-- A model of CH with `2^ℵ₁ > ℵ₂` and a binary Souslin tree. -/
theorem exists_ctm_ch_large_power :
    ∃ M : CTM.{u}, CHIn M.carrier ∧ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
        (aleph2In M.carrier) := by
  obtain ⟨M, hCH, -, -, -, hge, -, -, -, -, -, hS, -⟩ := exists_ctm_ch_largePower_profile.{u}
  have hP := powersetIn_mem (M := M.carrier) omega_mem
  have h1 := aleph1In_mem (M := M.carrier)
  refine ⟨M, hCH, hS, fun h ↦ not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := M.carrier)) ?_⟩
  exact hasInjectionIn_trans aleph3In_mem alephOmegaIn_mem aleph2In_mem
    (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
    (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem hP) aleph2In_mem hge
      (hasInjectionIn_trans (powersetIn_mem hP) (powersetIn_mem h1) aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP h1 hCH) h))

/-- Under CH there are at most `ℵ₂` reals. -/
theorem continuum_le_of_ch {M : Set ZFSet.{u}} [TransitiveModel M] (h : CHIn M) :
    HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M) :=
  hasInjectionIn_trans (powersetIn_mem omega_mem) aleph1In_mem aleph2In_mem h
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))

end TopologyByExample.Forcing
