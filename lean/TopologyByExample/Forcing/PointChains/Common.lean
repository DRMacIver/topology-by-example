/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.CommonNames
public import TopologyByExample.Forcing.PointChains.Lower

/-!
# Common names for the single-family order

Over a forcing adding no countable subsets of ground sets, one family
of names meets the dense sets for one chosen generic and has a lower
bound for every suitable generic. This applies to orders chosen by a
name, allowing a trivial stage when no family needs attention.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- **Common names with two auxiliary models.** -/
theorem common {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : ∀ G (hG : IsGeneric P G), Eligible (M.extend P hG) (Q G hG)) :
    CommonNamesWith P Q (· ∈ ·) := by
  refine common_of_cases (fun _ R ↦ Nonempty (Diagram R)) h1 hq ?_
  intro C θ β K N J g G₀ p hn hK hN hJ hKN _ hNJ h₀ hK₀ hP₀ ha hp hpQ
  obtain ⟨A⟩ := ha
  obtain ⟨σ, hσ, hs⟩ := sample_ground hn hK hN hKN h₀.generic h₀.first h₀.second
    (h1 G₀ h₀.generic) A hP₀
  obtain ⟨b, hb, hd⟩ := exists_diagonal hN.model.elem.1 (hN.model.omega_mem hKN)
    hJ.model.elem.1 hJ.model.elem.2.1 hNJ
  have hsub : M.carrier ⊆ (M.extend P h₀.generic).carrier :=
    subset_genericExtension P h₀.generic.one_mem
  have hN₀ := hsub hN.model.elem.1
  obtain ⟨E, hE, he⟩ := represents hN hKN h₀.generic
  obtain ⟨W, hW, hw, hpW, hqW, hmeet, r, hr, h⟩ := A.descend hK₀ hP₀ hE he hN₀
    (HasInjectionIn.in_larger_model hN.model.elem.2.1 hsub) hKN hs hd.infinite
    (candidates_mem hN₀ (hsub (hN.model.trans hσ)) (hsub hb)) ZFSet.sep_subset
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hp hpQ
  refine ⟨W, hW, hw, hpW, hqW, hmeet, fun G hG hj hW' hD B hP hL' ↦ ?_⟩
  obtain ⟨D⟩ := hD
  have hP' := B.mem_right hP
  have hs' := B.sample A D hP hs
  obtain ⟨t, htN, ht, hc⟩ := diagonal_limit hn hK hN hJ hKN hNJ hG.generic hG.first
    hG.second hj (h1 G hG.generic) D hP' hσ hs' hd
  obtain ⟨y, hy, hyt⟩ := D.avoids hs' hd.infinite ht hc
  have h' := B.descent A D hP hL' (fun n ↦ hw ((hr _).mpr ⟨n, rfl⟩)) h
  exact common_bound hn hK hN hKN hG.generic hG.first hG.second (h1 G hG.generic) D
    hP' htN (ZFSet.mem_sep.mpr ⟨htN, hc⟩) ht hy hyt hW' hw hr h'

end TopologyByExample.Forcing.PointProduct.Single
