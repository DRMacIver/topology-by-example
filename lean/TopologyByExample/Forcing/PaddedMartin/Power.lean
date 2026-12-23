/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideNames
import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# Counting names over a model with a large continuum

The equality `2^ℵ₂ = ℵ₃` suffices for the cardinal estimates in the second iteration.
We use the power-set coding of `TopologyByExample.Forcing.SplittingCompacta.LargeCohen`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Sequences of length at most ℵ₂ in ℵ₃ can be coded by ordinals below ℵ₃. -/
theorem sequences {A : ZFSet.{u}} (hp : HasInjectionIn N (powersetIn N (aleph2In N)) (aleph3In N))
    (hA : A ∈ N) (ha : HasInjectionIn N A (aleph2In N)) :
    HasInjectionIn N (funsIn N A (aleph3In N)) (aleph3In N) := by
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  have hP := powersetIn_mem h₂
  have hB := prod_mem hA h₂
  have hle := hasInjectionIn_trans hB (prod_mem h₂ h₂) h₂
    (hasInjectionIn_prod_map hA h₂ h₂ h₂ ha (hasInjectionIn_refl h₂))
    (hasInjectionIn_card_prod_self h₂ isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  exact hasInjectionIn_trans (funsIn_mem hA h₃) (funsIn_mem hA hP) h₃
    (hasInjectionIn_funsIn_of_codomain hA h₃ hP (hasInjectionIn_cardSuccIn_powersetIn h₂))
    (hasInjectionIn_trans (funsIn_mem hA hP) (powersetIn_mem hB) h₃
      (hasInjectionIn_funsIn_powersetIn hA h₂)
      (hasInjectionIn_trans (powersetIn_mem hB) hP h₃
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB h₂ hle) hp))

/-- An upper bound for the number of conditions in a stage. -/
theorem conds_le {I : Frame N} (hw : HasInjectionIn N I.W (aleph3In N))
    (hi : HasInjectionIn N I.L (aleph3In N)) {α} (hα : α ∈ insert I.L I.L) :
    HasInjectionIn N (I.conds α) (aleph3In N) := by
  have h₃ := aleph3In_mem (M := N)
  have hαM := I.stage_mem hα
  exact hasInjectionIn_finPartialFunsIn hαM I.W_mem h₃ isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (hasInjectionIn_trans hαM I.L_mem h₃
      (hasInjectionIn_of_subset hαM (I.stage_subset hα)) hi) hw

/-- A ccc extension of size at most ℵ₃ preserves the upper bound on the power of ℵ₂. -/
theorem power_le {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier))
    (hc : HasCCC M.carrier P) (hi : HasInjectionIn M.carrier P.P (aleph3In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    HasInjectionIn (M.extend P hG).carrier
      (powersetIn (M.extend P hG).carrier (aleph2In (M.extend P hG).carrier))
      (aleph3In M.carrier) := by
  have h₂ := aleph2In_mem (M := M.carrier)
  have h₃ := aleph3In_mem (M := M.carrier)
  have hA := hasInjectionIn_antichains_of_countable_power h₃ isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (sequences hp omega_mem
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))) P hc hi
  have hF := funsIn_mem h₂ (antichainsIn_mem P)
  have hfi := hasInjectionIn_trans hF (funsIn_mem h₂ h₃) h₃
    (hasInjectionIn_funsIn_of_codomain h₂ (antichainsIn_mem P) h₃ hA)
    (sequences hp h₂ (hasInjectionIn_refl h₂))
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  rw [ccc_aleph2In_eq M P hc hG]
  exact hasInjectionIn_trans (powersetIn_mem (hs h₂)) (hs hF) (hs h₃)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h₂) (hfi.in_larger_model hs)

/-- The old ℵ₃ is large enough to index the Hechler posets in every ccc intermediate model. -/
theorem stage_power {M : CTM.{u}} {I : Frame M.carrier}
    (hw : HasInjectionIn M.carrier I.W (aleph3In M.carrier))
    (hi : HasInjectionIn M.carrier I.L (aleph3In M.carrier))
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier))
    {book : ZFSet.{u}} {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    {α} (hα : α ∈ insert I.L I.L) (hc : HasCCC M.carrier (I.poset book hb hbf α hα))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    HasInjectionIn (M.extend _ hG).carrier (powersetIn (M.extend _ hG).carrier ZFSet.omega)
      (aleph3In M.carrier) := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact hasInjectionIn_trans (powersetIn_mem omega_mem) (powersetIn_mem aleph2In_mem)
    (hs aleph3In_mem) (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem aleph2In_mem
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)))
    (power_le hp hc (conds_le hw hi hα) hG)

end TopologyByExample.Forcing.PaddedMartin
