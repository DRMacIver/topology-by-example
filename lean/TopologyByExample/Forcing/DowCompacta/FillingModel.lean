/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Result
public import TopologyByExample.Forcing.NSVTower.Sentence
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.FillingValues
import TopologyByExample.Forcing.DowCompacta.FillingIteration
import TopologyByExample.Forcing.MixedIteration.Recurring
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.Extension
import TopologyByExample.Forcing.UniformisingRows.CohenFilling

/-!
# A nonsequential compactum with a large tower number and no Souslin trees

The neighbourhood system refutes sequentiality of countably tight
compacta. The axiom for filling posets holds and the full Martin
axiom at the first uncountable cardinal fails in this extension.
The ground tower retains its σ-centred separation orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- Obtain the neighbourhood system and the filling axiom together. -/
theorem filling_extension (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    {f : ZFSet.{u}} (hf : f ∈ M.carrier) (hi : IsFunction f)
    (h : Filling.Fills M.carrier (aleph1In M.carrier) f) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧ ∀ G, ∀ hg : IsGeneric P G,
      Signed.FillingResult (M.extend _ hg) ∧ PrincipleIn (M.extend _ hg).carrier := by
  obtain ⟨p⟩ := exists_plan hp
  obtain ⟨f, hf, hff, hfill, hrec⟩ := h.exists_recurring hf hi
  have hfi := isFunction_of_isFunc hff
  obtain ⟨b, hb, hs, hh⟩ := p.exists_filling hf hfi hfill
  refine ⟨_, b.hasCCC b.index_top, fun G hg ↦ ?_⟩
  exact ⟨Signed.FillingResult.of_output (B := b) hf hff hg
    (Filling.output_of_book hp hf hfi hrec b hs hh hg), hb.principle hg⟩

/-- The witness to failure of sequentiality with a large tower number under Souslin's hypothesis. -/
theorem exists_filling :
    ∃ N : CTM.{u}, (UniverseProfile.largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FillingMartinAxiomIn N.carrier ∧
      ExistsSigmaCentredNSVTowerIn N.carrier ∧ PrincipleIn N.carrier := by
  obtain ⟨M, hp, hA, -⟩ := exists_ctm_sigmaCentredNSVTower.{u}
  let R := CohenReal.realPoset M.carrier
  have hR : HasCCC M.carrier R := CohenReal.realPoset_hasCCC
  obtain ⟨H, hH, -⟩ := exists_generic M R R.one_mem_P
  let U := M.extend R hH
  have h1 : aleph1In U.carrier = aleph1In M.carrier := ccc_aleph1In_eq M R hR hH
  obtain ⟨f, hf, hi, hfill, -⟩ := Filling.exists_fills_extend M hH
  have hp' := (ccc_aleph2_poset_pow1To2_of_pow1To2 M R hR
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)) hp hH).2
  obtain ⟨P, hP, h⟩ := filling_extension U hp' hf hi (h1.symm ▸ hfill)
  obtain ⟨G, hg, -⟩ := exists_generic U P P.one_mem_P
  obtain ⟨hs, he⟩ := h _ hg
  exact ⟨_, hs.profile, hs.continuum, hs.filling, (hA.extend M R hR hH).extend U P hP hg, he⟩

end TopologyByExample.Forcing.DowCompacta
