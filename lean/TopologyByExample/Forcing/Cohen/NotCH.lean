/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Tree
public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Model.Countable

/-!
# Failure of the continuum hypothesis

Cohen's theorem: adding `ω₂` Cohen reals to a countable transitive model gives an extension in which
the continuum hypothesis fails. Hence it fails in some countable transitive model of ZFC.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- **Cohen's Theorem (`¬ CH` in a generic extension):** forcing with `Add(ω, ω₂^M)` over a
countable transitive model `M` produces a generic extension `M[G]` in which `CH` fails. -/
theorem cohenPoset_not_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    ¬ CHIn (M.extend (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) hG).carrier := by
  have hccc := cohenPoset_hasCCC (M := M.carrier) (aleph2In_mem (M := M.carrier))
  have hinj := cohenPoset_hasInjectionIn_powersetIn_omega M aleph2In_mem hG
  refine fun hCH ↦ not_hasInjectionIn_aleph2In_aleph1In (hasInjectionIn_trans aleph2In_mem
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem ?_ hCH)
  rwa [ccc_aleph2In_eq M _ hccc hG]

/-- Every countable transitive model of ZFC has a generic extension in which `CH` fails. -/
theorem exists_extension_not_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      ¬ CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, cohenPoset_not_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis fails. -/
theorem exists_ctm_not_CH : ∃ M : CTM.{u}, ¬ CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hnotCH⟩ := exists_extension_not_CH M₀
  exact ⟨M₀.extend poset hG, hnotCH⟩

end TopologyByExample.Forcing
