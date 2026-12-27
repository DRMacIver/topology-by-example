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
# Grounds with diamond and a large power of `ω₁`

Adding `ℵ₃` subsets of `ω₁` by countable conditions over a model of CH keeps CH, gives diamond
and makes `2^ℵ₁` larger than `ℵ₂`. Many iterations start from such a model.

This file was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A ground model satisfying CH, `⋄` and `2^ℵ₁ > ℵ₂`. -/
structure PowerBase (M : CTM.{u}) : Prop where
  /-- The continuum hypothesis holds. -/
  ch : CHIn M.carrier
  /-- Jensen's diamond holds. -/
  diamond : DiamondIn M.carrier
  /-- `2^ℵ₁` is strictly larger than `ℵ₂`. -/
  large : ¬ HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)

variable {M : CTM.{u}}

/-- The power set of `ω₁` has at least `ℵ₃` elements. -/
theorem PowerBase.aleph3_inj (h : PowerBase M) :
    HasInjectionIn M.carrier (alephNatIn M.carrier 3)
      (powersetIn M.carrier (aleph1In M.carrier)) :=
  hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem aleph1In_mem)
    aleph2In_mem h.large

/-- Adding `ℵ₃` subsets of `ω₁` over a model of CH gives such a ground, for every generic. -/
theorem powerBase_of_ch (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (addOmega1Poset M.carrier (aleph3In M.carrier) aleph3In_mem) G) :
    PowerBase (M.extend _ hG) := by
  have hκ := aleph3In_mem (M := M.carrier)
  let P := addOmega1Poset M.carrier (aleph3In M.carrier) hκ
  have hcl := addOmega1Poset_isCountablyClosed hκ
  have hcc := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph3In M.carrier := omega_subset_alephNatIn 3 ZFSet.omega_zero
  refine ⟨countablyClosed_preserves_chIn M P hcl hG hCH,
    addOmega1Poset_forces_diamondIn M hκ h0 hG, fun hle ↦ ?_⟩
  let V := (M.extend P hG).carrier
  have he : aleph3In V = aleph3In M.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M P hcl hcc hG 3
  have hge : HasInjectionIn V (aleph3In V) (powersetIn V (aleph1In V)) := by
    rw [he]
    exact addOmega1Poset_adds_kappa_subsets M hκ hG
  exact not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := V))
    (hasInjectionIn_trans aleph3In_mem (powersetIn_mem aleph1In_mem) aleph2In_mem hge hle)

/-- There is a countable transitive model with CH, diamond and `2^ℵ₁ > ℵ₂`. -/
theorem exists_powerBase : ∃ M : CTM.{u}, PowerBase M := by
  obtain ⟨N, hc⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨H, hH, -⟩ := exists_generic N
    (addOmega1Poset N.carrier (aleph3In N.carrier) aleph3In_mem) (ForcingPoset.one_mem_P _)
  exact ⟨_, powerBase_of_ch hc hH⟩

end TopologyByExample.Forcing
