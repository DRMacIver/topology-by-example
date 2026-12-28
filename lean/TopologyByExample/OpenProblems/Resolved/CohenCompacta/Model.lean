/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Sentences.Cardinals
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Density
import TopologyByExample.Forcing.Proper.CountableCover

/-!
# Simultaneous splitting after adding Cohen reals

Adding ℵ₂ Cohen reals over a model of GCH gives both the required
arithmetic and the splitting principle in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallSplitting

open TransitiveModel

variable (N : CTM.{u}) {κ : ZFSet.{u}} (hk : κ ∈ N.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset N.carrier κ hk) G)

/-- A countable ground cover of a relation lets us choose a single countable
exceptional support simultaneously for all traces. -/
theorem uniform_extension : Uniform (N.extend _ hG).carrier ZFSet.omega ∅ κ
    (cntSubsetsIn N.carrier κ) (maps N.carrier κ hk)
    (genericSet (cohenPoset N.carrier κ hk) G) := by
  let C := cohenPoset N.carrier κ hk
  intro R hr hs hc
  have hsub : R ⊆ ZFSet.prod κ ZFSet.omega := fun z hz ↦ ZFSet.mem_prod.mpr (hs z hz)
  obtain ⟨D, hd, hcnt, hrD⟩ :=
    proper_countable_cover N C (isProperIn_of_hasCCC C (cohenPoset_hasCCC hk)) hG
      (prod_mem hk omega_mem) hr hsub hc
  obtain ⟨τ, ht, hn, rfl⟩ := hr
  obtain ⟨J, hj, hsup, hv⟩ := CohenSymmetry.countable_nice_name N hk hd hcnt ht hn
  obtain ⟨hsm, _, hsc⟩ := (mem_cntSubsetsIn hk).mp hsup
  have hup := subset_genericExtension C hG.one_mem
  have hfun := ((mem_funsIn hd (antichainsIn_mem C)).mp hj).2
  have hR (z : ZFSet.{u}) : z ∈ val G τ ↔ z ∈ D ∧ Hit J (genericSet C G) z := by
    have he (hz : z ∈ D) := (hv z hz G hG).trans (hit_iff hG hfun hz).symm
    exact ⟨fun h ↦ ⟨hrD h, (he (hrD h)).mp h⟩, fun ⟨hz, h⟩ ↦ (he hz).mpr h⟩
  refine ⟨_, hup hsm, countable_up hup hsc, ?_⟩
  intro L hl F hf i hi _ hs' hclean
  obtain ⟨hlm, hls, _⟩ := (mem_cntSubsetsIn hk).mp hl
  exact split_image hk hG hi hlm hls hf hd hj hR hclean hs'

/-- Transfer the ground parameters and the two parts of the principle
to the extension. -/
theorem principle_extension
    (hc : HasInjectionIn (N.extend _ hG).carrier κ
      (powersetIn (N.extend _ hG).carrier ZFSet.omega))
    (hc' : HasInjectionIn (N.extend _ hG).carrier
      (powersetIn (N.extend _ hG).carrier ZFSet.omega) κ) :
    Principle (N.extend _ hG).carrier := by
  let C := cohenPoset N.carrier κ hk
  let T := (N.extend _ hG).carrier
  have hup : N.carrier ⊆ T := subset_genericExtension C hG.one_mem
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  exact ⟨_, hw, rfl, _, empty_mem T, rfl, _, powersetIn_mem hw,
    fun b hb ↦ by rw [mem_powersetIn hw, and_iff_right hb],
    _, hup hk, _, hup (prod_mem (powersetIn_mem hk) omega_mem),
    _, hup (cntSubsetsIn_mem hk), _, hup (funsIn_mem hk (antichainsIn_mem C)),
    _, genericSet_mem_genericExtension C hG.toIsFilter,
    hc, hc', covers_inputs hk, select_extension N hk hG, uniform_extension N hk hG⟩

/-- The joint model. -/
theorem exists_model : ∃ T : CTM.{u}, PowerAleph1EqContinuumIn T.carrier ∧ Principle T.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have hk' := aleph2In_mem (M := M.carrier)
  let C := cohenPoset M.carrier (aleph2In M.carrier) hk'
  obtain ⟨G, hG, _⟩ := exists_generic M C C.one_mem_P
  obtain ⟨hc, hp, _, _⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  unfold ContinuumEqAleph2In at hc
  rw [ccc_aleph2In_eq M C (cohenPoset_hasCCC hk') hG] at hc
  exact ⟨_, hp, principle_extension M hk' hG hc.1 hc.2⟩

/-- The combined hypothesis in the ambient universe. -/
def CohenHypothesis : Prop :=
  PowerAleph1EqContinuumIn (Set.univ : Set ZFSet.{0}) ∧ Principle (Set.univ : Set ZFSet.{0})

/-- Consistency certificate for the joint hypothesis. -/
def consistent : ConsistentWithZFC CohenHypothesis := Classical.choice <| by
  obtain ⟨T, hp, h⟩ := exists_model.{0}
  obtain ⟨φ, hφ, he⟩ := exists_sentence
  exact ⟨⟨powerAleph1EqContinuumSentence.and φ,
    by change max _ _ = 0; rw [isSentence_powerAleph1EqContinuumSentence, hφ]; rfl,
    and_congr satisfies_powerAleph1EqContinuumSentence_iff (he _),
    T, satisfies_powerAleph1EqContinuumSentence_iff.mpr hp, (he _).mpr h⟩⟩

end TopologyByExample.Forcing.SmallSplitting
