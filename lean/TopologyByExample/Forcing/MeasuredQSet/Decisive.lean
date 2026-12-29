/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SilverModels.Protect
public import TopologyByExample.Forcing.MeasuredQSet.Options

/-!
# Finitely decisive forcing preserves the value tests

Apply the uniform bounds on options to the test codes of a single
table. This applies in particular to Silver forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open RandomGuess PartitionTight RandomKept Encodable Filter

variable {W : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {δ O J z : ZFSet.{u}} {y : ℕ → Bool} {S : ℕ → Set ℕ}

/-- One-step preservation for finitely decisive iterands. -/
theorem oneStepR_finitelyDecisive {Q : ForcingPoset W.carrier}
    (hQ : PartitionForcing.FinitelyDecisive W.carrier Q)
    (he : aleph1In V = aleph1In W.carrier)
    (hi : (valueTests V y S δ).IsIn W.carrier)
    (hJ : MergesR (valueTests V y S δ) rates O J)
    (hz : ∀ θ N, PPointLimit.Model W.carrier θ N → z ∈ N → primSet ∈ N ∧ O ∈ N ∧ J ∈ N) :
    OneStepR W (valueTests V y S δ) rates Q z := by
  refine oneStepR_of_protectRows hi rfl hJ.eventually hz ?_
  intro θ N h hn _ _ hg hpow
  have he' : valueTests V y S δ = valueTests W.carrier y S δ := by unfold valueTests; rw [he]
  rw [he'] at hg
  have ha := h.arithClosed
  refine protectRows_of_fewOptions hQ h hn hi.A hpow (fun i ↦ 2 * i) ?_
  rintro X hx ⟨ρ, hρ, ht⟩ f hf hsmall
  obtain ⟨e, rfl⟩ := mem_rates.mp hρ
  let B i m := {t : Test | encode t ∈ options Q X (f i) m}
  have hb : Ar (reals N) fun p : ℕ × ℕ × Test ↦ p.2.2 ∈ B p.1 p.2.1 :=
    (ar_options h hn hx hf).comp ha
      (f := fun p : ℕ × ℕ × Test ↦ (p.1,p.2.1,encode p.2.2)) (by arith ha)
  have hs (i m) : ∀ t ∈ B i m, Small e m t := by
    rintro t ⟨_, -, -, h⟩
    exact mem_rate.mp (ht.small h)
  have hw (i m) : (B i m).encard ≤ (↑(m + 1) : ℕ∞) :=
    (Set.encard_le_encard_of_injOn (f := (encode : Test → ℕ)) (fun _ h ↦ h)
      encode_injective.injOn).trans (hsmall i m)
  filter_upwards [(free_of_goodR h hg).avoid_options ha (B := B) hb hs hw]
    with i hgood m hm w hw a hX
  obtain ⟨t, rfl⟩ := mem_valueTests_A.mp (ht.mem hX).2.2
  exact fun hb ↦ hgood m hm t ⟨w, hw.mem_left, hw, hX⟩ (mem_valueTests_bad.mp hb)

end TopologyByExample.Forcing.MeasuredQSet
