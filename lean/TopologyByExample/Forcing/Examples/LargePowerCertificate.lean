/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerModel
public import TopologyByExample.Forcing.Examples.LargePowerSentence
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two simultaneous gaps

Start with CH and a large power set of the continuum. Add ℵ₇ Cohen reals.
The previous injection from ℵ_ω into the second power set of ω remains
an injection, and ccc preserves its domain. Thus the final model has
continuum ℵ₇ and at least ℵ_ω subsets of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

private theorem powers_mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ N) (he : x ⊆ y) :
    TransitiveModel.powersetIn M x ⊆ TransitiveModel.powersetIn N y := by
  intro a ha
  obtain ⟨hm, hs⟩ := (TransitiveModel.mem_powersetIn hx).mp ha
  exact (TransitiveModel.mem_powersetIn hy).mpr ⟨h hm, fun _ he' ↦ he (hs he')⟩

/-- Every ccc extension preserves this lower bound on the size of the
power set of the continuum. -/
theorem ccc_preserves_powerContinuumGeAlephOmega (M : CTM.{u})
    (P : ForcingPoset M.carrier) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hp : PowerContinuumGeAlephOmegaIn M.carrier) :
    PowerContinuumGeAlephOmegaIn (M.extend P hG).carrier := by
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw := TransitiveModel.omega_mem (M := M.carrier)
  have hw' := TransitiveModel.omega_mem (M := N)
  have hpw := TransitiveModel.powersetIn_mem hw
  have hpw' := TransitiveModel.powersetIn_mem hw'
  have hsub := powers_mono hMN hpw hpw' (powers_mono hMN hw hw' (fun _ ha ↦ ha))
  obtain ⟨f, hfM, hf⟩ := hp
  unfold PowerContinuumGeAlephOmegaIn
  rw [ccc_alephOmegaIn_eq M P hccc hG]
  exact hasInjectionIn_trans (hMN alephOmegaIn_mem) (hMN (TransitiveModel.powersetIn_mem hpw))
    (TransitiveModel.powersetIn_mem hpw') ⟨f, hMN hfM, hf⟩
    (hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem hpw)) hsub)

/-- Both statements hold in a single countable transitive model. -/
theorem exists_ctm_two_gaps :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence 7) ∧
      Satisfies N.carrier powerContinuumGeAlephOmegaSentence := by
  obtain ⟨M, hCH, _, hp, _⟩ := exists_ctm_model5a_ch_large_power.{u}
  let P := cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC (M := M.carrier) (alephNatIn_mem 7)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 7).mpr
    (cohenPoset_aleph7_continuumEqAleph7_of_ch M hCH hG),
    satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerContinuumGeAlephOmega M P hc hG hp)⟩

/-- Faithful certificate for two simultaneous gaps in the power function. -/
def twoGapsConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) where
  sentence := (continuumAtSentence 7).and powerContinuumGeAlephOmegaSentence
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    satisfies_powerContinuumGeAlephOmegaSentence_univ_iff
  model := exists_ctm_two_gaps.{0}

assert_standard_axioms ccc_preserves_powerContinuumGeAlephOmega
assert_standard_axioms twoGapsConsistentWithZFC

end TopologyByExample.Forcing
