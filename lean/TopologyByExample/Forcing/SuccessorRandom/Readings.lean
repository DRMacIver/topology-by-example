/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
public import TopologyByExample.Forcing.PowerCollapse.Sequences
public import TopologyByExample.Forcing.SuccessorRandom.ChangeGround
import TopologyByExample.Forcing.Collapse.Poset

/-!
# Random readings over an arbitrary model with continuum ℵ₂

First collapse the power set of ω₂ to ℵ₃, then choose a random generic giving readings.
The same filter over the original model yields a submodel with the same ω₁-sequences
of old objects. Thus arguments about the random extension that require special
hypotheses on the original model can still be used after the preparation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- When ω₁ is short, agreement on short sequences gives agreement on ω₁-sequences. -/
theorem ShortSequences.noNewAleph1Sequences {V W : Set ZFSet.{u}} [TransitiveModel V]
    {κ : ZFSet.{u}} (h : ShortSequences V W κ) (hw : aleph1In V ∈ κ) :
    NoNewAleph1Sequences V W :=
  ⟨h.subset, fun _ hZ _ ↦ h.mem hw hZ⟩

variable (M : CTM.{u})

/-- Prepare the power of ℵ₂ without changing the sequences of length at most ω₂. -/
theorem SuccessorBase.prepare (hc : ContinuumEqAleph2In M.carrier) :
    ∃ N : CTM.{u}, ShortSequences M.carrier N.carrier (aleph3In M.carrier) ∧
      aleph3In N.carrier = aleph3In M.carrier ∧ SuccessorBase N.carrier := by
  have h₂ := aleph2In_mem (M := M.carrier)
  have h₃ := aleph3In_mem (M := M.carrier)
  have hr := (isRegularCardinalIn_cardSuccIn h₂ isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)).1
  have ha := powersetIn_mem h₂
  let Q := Collapse.poset h₃ hr ha
  obtain ⟨G, hG, -⟩ := Forcing.exists_generic M Q Q.one_mem_P
  obtain ⟨hs, -, hi⟩ := Collapse.result h₃ hr ha hG
  have h := hs.noNewAleph1Sequences (alephNatIn_mem_of_lt (m := 1) (n := 3) (by decide))
  have h₂₃ : aleph2In M.carrier ∈ aleph3In M.carrier := alephNatIn_mem_succ 2
  have e : aleph3In (M.extend Q hG).carrier = aleph3In M.carrier := by
    change cardSuccIn _ (aleph2In _) = _
    rw [h.aleph2In_eq]
    exact hs.successor h₂₃
  refine ⟨_, hs, e, h.continuumEqAleph2In hc, ?_⟩
  rw [e, h.aleph2In_eq, hs.powersetIn_eq h₂₃ h₂ (hasInjectionIn_refl h₂)]
  exact hi

/-- Any ground with continuum ℵ₂ admits a random extension with a further model
having random readings and the same ω₁-sequences. The larger model is itself a
random extension, by the very same filter. -/
theorem exists_randomAleph3_readings (hc : ContinuumEqAleph2In M.carrier) :
    ∃ (N : CTM.{u}) (G : Set ZFSet.{u}) (hM : IsGeneric (randomAleph3 M) G)
      (hN : IsGeneric (randomAleph3 N) G),
      NoNewAleph1Sequences (M.extend _ hM).carrier (N.extend _ hN).carrier ∧
        SuccessorProfile (N.extend _ hN).carrier := by
  obtain ⟨N, h, e, hB⟩ := SuccessorBase.prepare M hc
  have h₃ := aleph3In_mem (M := M.carrier)
  have hω := omega_subset_alephNatIn (M := M.carrier) 3
  have hp : randomAleph3 N = randomPoset N.carrier (aleph3In M.carrier) (h.subset h₃) hω := by
    unfold randomAleph3
    congr 1
  have hgen := hB.exists_generic
  rw [hp] at hgen
  obtain ⟨G, hG, hR⟩ := hgen
  obtain ⟨hM, hs⟩ := h.random isOrdinal_aleph3In
    (alephNatIn_mem_of_lt (m := 0) (n := 3) (by decide)) h₃ hω hG
  refine ⟨N, G, hM, ?_⟩
  rw [hp]
  refine ⟨hG, hs.noNewAleph1Sequences ?_, hR⟩
  rw [ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hM]
  exact alephNatIn_mem_of_lt (m := 1) (n := 3) (by decide)

end TopologyByExample.Forcing
