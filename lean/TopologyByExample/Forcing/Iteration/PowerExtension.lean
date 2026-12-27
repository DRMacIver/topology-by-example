/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Submodels.HTheta
import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.PowerSetNames
import TopologyByExample.Forcing.Proper.HThetaExtension

/-!
# Power sets of small sets in an extension

Let `θ` be a regular uncountable cardinal. A subset of a set `A` in a generic extension has a
name which is a subset of `A × P`, so the power set of `A` in the extension has hereditary size
less than `θ` as soon as the power set of `A × P` has it in the ground model.

* `powersetIn_mem_heredCardLtIn_extension`: the bound for the power set in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If the power sets of `P` and of `A × P` are in `H(θ)`, then the power set of `A` in an
extension by `P` is in `H(θ)` of the extension. -/
theorem powersetIn_mem_heredCardLtIn_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ A : ZFSet.{u}} (hθ : θ ∈ M.carrier) (hreg : IsRegularCardinalIn M.carrier θ)
    (hω : ZFSet.omega.{u} ∈ θ) (hA : A ∈ heredCardLtIn M.carrier θ)
    (hP : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hAP : powersetIn M.carrier (ZFSet.prod A P.P) ∈ heredCardLtIn M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    powersetIn (M.extend P hG).carrier A ∈ heredCardLtIn (M.extend P hG).carrier θ := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hPm := P.P_mem
  have hPH := heredCardLtIn_isTransitive hθ hreg.1 _ hP
    ((mem_powersetIn hPm).mpr ⟨hPm, fun _ h ↦ h⟩)
  have hreg' := isRegularCardinalIn_of_mem_heredCardLtIn M P hθ hreg hω hPH hG
  have hAm := ((mem_heredCardLtIn hθ hreg.1).mp hA).1
  have hswap : HasInjectionIn M.carrier (ZFSet.prod P.P A) (ZFSet.prod A P.P) := by
    refine hasInjectionIn_of_selector (prod_mem hPm hAm) (prod_mem hAm hPm)
      (P := fun x y ↦ ∃ p ∈ P.P, ∃ a ∈ A, x = ZFSet.pair p a ∧ y = ZFSet.pair a p) (by zfdef)
      (fun x hx ↦ ?_) ?_
    · obtain ⟨p, hp, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hp⟩, p, hp, a, ha, rfl, rfl⟩
    · rintro _ - _ - _ - ⟨p, -, a, -, rfl, rfl⟩ ⟨q, -, b, -, rfl, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  obtain ⟨hPAm, μ, hμ, hc⟩ := (mem_heredCardLtIn hθ hreg.1).mp
    (powersetIn_mem_heredCardLtIn_of_injection hθ hreg hω
      (prod_mem_heredCardLtIn hθ hreg hω hPH hA) (prod_mem hAm hPm) hswap hAP)
  have hm := powersetIn_mem (hs hAm)
  have up {x κ} (h : HasInjectionIn M.carrier x κ) := h.in_larger_model hs
  refine mem_heredCardLtIn_of_subset (hs hθ) hreg' hω hm (fun x hx ↦ ?_) ⟨μ, hμ, ?_⟩
  · obtain ⟨hx, hxA⟩ := (mem_powersetIn (hs hAm)).mp hx
    obtain ⟨-, ν, hν, hi⟩ := (mem_heredCardLtIn hθ hreg.1).mp hA
    exact subset_mem_heredCardLtIn_of_mem (hs hθ) hreg'.1 hx
      ((mem_heredCardLtIn (hs hθ) hreg'.1).mpr ⟨hs hAm, ν, hν, up hi⟩) hxA
  · exact hasInjectionIn_trans hm (hs hPAm) (hs (trans hθ hμ))
      (forcing_powersetIn_bound M P hG hAm)
      (hasInjectionIn_trans (hs hPAm) (hs (tc_mem hPAm)) (hs (trans hθ hμ))
        (up (hasInjectionIn_of_subset hPAm (subset_tc _))) (up hc))

end TopologyByExample.Forcing
