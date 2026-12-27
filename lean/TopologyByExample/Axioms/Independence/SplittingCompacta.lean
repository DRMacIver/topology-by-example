/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.SplittingCompacta.Bridge
public import TopologyByExample.Forcing.SplittingCompacta.Cohen

/-!
# Consistency of splitting reals with supports

Adding `ℵ₂` Cohen reals to a model of the continuum hypothesis gives a model with `𝔠` splitting
reals with countable supports. So the assumption of the construction is consistent with ZFC.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel TopologyByExample.SplittingCompacta

/-- Adding `ℵ₂` Cohen reals to a model of the continuum hypothesis. -/
theorem cohenPoset_aleph2_supportedSplittingIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    SupportedSplittingIn (M.extend _ hG).carrier := by
  refine cohenPoset_supportedSplittingIn M aleph2In_mem hG ?_
  have h := (cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG).2
  rwa [ccc_aleph2In_eq M _ (cohenPoset_hasCCC aleph2In_mem) hG] at h

/-- There is a model with splitting reals with supports in which `𝔠 = ℵ₂`. -/
theorem exists_ctm_supportedSplittingIn : ∃ M : CTM.{u},
    ContinuumEqAleph2In M.carrier ∧ SupportedSplittingIn M.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG,
    cohenPoset_aleph2_supportedSplittingIn M hCH hG⟩

/-- The existence of `𝔠` splitting reals with countable supports is consistent with ZFC. -/
def supportedSplittingConsistent : ConsistentWithZFC SupportedSplitting where
  sentence := SupportedSplittingIn.exists_sentence.choose
  isSentence := SupportedSplittingIn.exists_sentence.choose_spec.1
  faithful := (SupportedSplittingIn.exists_sentence.choose_spec.2 Set.univ).trans
    supportedSplittingIn_univ
  model := by
    obtain ⟨M, -, hM⟩ := exists_ctm_supportedSplittingIn.{0}
    exact ⟨M, (SupportedSplittingIn.exists_sentence.choose_spec.2 M.carrier).mpr hM⟩

end TopologyByExample.Forcing.SplittingCompacta
