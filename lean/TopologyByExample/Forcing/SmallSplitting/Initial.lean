/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideChain
public import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.CompactnessFails.WideLevels
import TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.SplittingCompacta.LargeCohen

/-!
# Names at proper stages of an iteration of length ω₃

For iterands on ω₁ the finite conditions before any proper stage form a set
of size at most ℵ₂. Under GCH this bounds both the reals in the intermediate
extensions and the nice names for subsets of ω₁ in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel

variable {M : CTM.{u}} {I : Frame M.carrier}

/-- A proper initial segment has at most ℵ₂ conditions. -/
theorem conds_le_aleph2 (hW : I.W = aleph1In M.carrier) (hL : I.L = aleph3In M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ I.L) :
    HasInjectionIn M.carrier (I.conds α) (aleph2In M.carrier) := by
  have hw : HasInjectionIn M.carrier I.W (aleph2In M.carrier) := by
    rw [hW]
    exact hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  exact hasInjectionIn_finPartialFunsIn (trans I.L_mem hα) I.W_mem aleph2In_mem
    isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    (hasInjectionIn_of_mem_cardSuccIn aleph2In_mem (show α ∈ aleph3In M.carrier from hL ▸ hα)) hw

/-- There are at most ℵ₂ small sets of pairs of a condition and a countable ordinal. -/
theorem smallNames_le_aleph2 (hW : I.W = aleph1In M.carrier) (hL : I.L = aleph3In M.carrier)
    (hg : GCHIn M.carrier) {α : ZFSet.{u}} (hα : α ∈ I.L) :
    HasInjectionIn M.carrier (smallSubsetsIn M.carrier
      (ZFSet.prod (I.conds α) (aleph1In M.carrier))) (aleph2In M.carrier) := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hD := I.conds_mem (trans I.L_mem hα)
  have hi := hasInjectionIn_of_subset h1 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
  have hp := SplittingCompacta.hasInjectionIn_funsIn_cardSuccIn hg h1 isCardinalIn_aleph1In
    omega_subset_aleph1In h1 (hasInjectionIn_refl h1)
  exact hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hp
    (prod_mem hD h1) (hasInjectionIn_trans (prod_mem hD h1) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hD h1 h2 h2 (conds_le_aleph2 hW hL hα) hi)
      (hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

/-- Each intermediate ccc extension has at most ℵ₂ reals. -/
theorem reals_le_aleph2 (hW : I.W = aleph1In M.carrier) (hL : I.L = aleph3In M.carrier)
    (hg : GCHIn M.carrier) {α : ZFSet.{u}} (hα : α ∈ I.L)
    {book : ZFSet.{u}} {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
    (hc : HasCCC M.carrier (I.before hb hbf hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.before hb hbf hα) G) : HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) (aleph2In M.carrier) := by
  have h := (ccc_aleph2_poset_cardinal_bounds M _ hc (conds_le_aleph2 hW hL hα) hg hG).1
  rw [ccc_aleph2In_eq M _ hc hG] at h
  exact h

assert_standard_axioms smallNames_le_aleph2
assert_standard_axioms reals_le_aleph2

end TopologyByExample.Forcing.Frame
