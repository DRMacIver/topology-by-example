/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Prepared
public import TopologyByExample.Forcing.Capture.Signs.Small.Score
public import TopologyByExample.Forcing.Capture.Signs.Small.Compact
public import TopologyByExample.Forcing.Capture.Signs.Small.Prescribe

/-!
# The inner limit of a sequence of block tests

At one order, extract a convergent subsequence of the residual penalties.
The normalized main term stabilizes and the energy coefficients vanish.
A row meeting this challenge, with strictly positive limiting score, leaves
a recurrent set after imposing any further columns missing the exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh Filter Topology

variable {β γ κ : Type*} [Fintype β] [Fintype γ] [DecidableEq κ]
  {L P Y b : ZFSet.{u}} {R : ZFSet.{u} → Prop} {q D d t : ℕ}
  {x : ZFSet.{u} → β → κ} {g : β → κ} {e : β → Bool} {A : Finset β}
  {F : ZFSet.{u} → γ → Series κ} {C ε δ : ℝ}
  {j : ℕ → ℕ} {u : ∀ k, Ticket q (j k)} {H E B : ℕ → Series κ}

theorem Prepared.sequence (h : ∀ k, Prepared L R x A g e F D k d t C ε δ (u k) (H k) (E k) (B k))
    (hj : Tendsto j atTop atTop) :
    ∃ G : Series κ, ∃ c : Challenge κ,
      Weight G (d + d) (charge δ (Fintype.card γ) C C) ∧
      (∀ a, |G a| ≤ charge δ (Fintype.card γ) C ε) ∧
      c.target = net (quota (Fintype.card β) t) (trigger A g e) G ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n z, value (c.tests n) z =
        score (quota (Fintype.card β) t) (length q D) (H (φ n)) (E (φ n)) (B (φ n)) z := by
  let η := quota (Fintype.card β) t
  let r := length q D
  obtain ⟨G, φ, hφ, hg, ht⟩ := Weight.subseq fun k ↦ (h k).residual
  let c : Challenge κ := {
    tests := fun n ↦ testSeries η r (H (φ n)) (E (φ n)) (B (φ n))
    target := net η (trigger A g e) G
    limit := fun a ↦ test_limit η r a
      ((hφ.tendsto_atTop.eventually (eventually_covered x a)).mono
        (fun n he ↦ (h _).agrees a he))
      (vanish ((decay_zero (Fintype.card β) q D).comp (hj.comp hφ.tendsto_atTop))
        (fun n ↦ (h _).small a))
      (ht a)
    bounded := ⟨_, _, fun n ↦ weight_test η r (h _).main (h _).energy (h _).residual⟩
  }
  refine ⟨G, c, hg, fun a ↦ le_of_tendsto (ht a).abs (.of_forall fun n ↦ (h _).bounded _),
    rfl, φ, hφ, fun n z ↦ ?_⟩
  exact eval_test _ _ (h _).main (h _).energy (h _).residual z

theorem Prepared.collect (h : ∀ k, Prepared L R x A g e F D k d t C ε δ (u k) (H k) (E k) (B k))
    (hj : Tendsto j atTop atTop) :
    ∃ G : Series κ, ∃ c : Challenge κ,
      Weight G (d + d) (charge δ (Fintype.card γ) C C) ∧
      (∀ a, |G a| ≤ charge δ (Fintype.card γ) C ε) ∧
      c.target = net (quota (Fintype.card β) t) (trigger A g e) G ∧
      ∀ z, c.Met z → 0 < value c.target z →
        ∃ᶠ k in atTop, 0 < score (quota (Fintype.card β) t) (length q D) (H k) (E k) (B k) z := by
  obtain ⟨G, c, hg, hb, hc, φ, hφ, he⟩ := Prepared.sequence h hj
  refine ⟨G, c, hg, hb, hc, fun z hm hv ↦ ?_⟩
  apply frequently_atTop.mpr
  intro k
  obtain ⟨n, hn, hn'⟩ := ((hm 0 hv).and_eventually
    (hφ.tendsto_atTop.eventually (eventually_ge_atTop k))).exists
  refine ⟨φ n, hn', ?_⟩
  rw [← he]
  exact hn

theorem Prepared.apply (h : ∀ k, Prepared L R x A g e F D k d t C ε δ (u k) (H k) (E k) (B k))
    (hv : ∀ k, (u k).Valid D) (hj : Tendsto j atTop atTop) (hD : Data V L P Y)
    (hb : Small (aleph1In V) b) (ht : {a | a ∈ b}.ncard ≤ t)
    (he : ∀ᶠ k in atTop, ∀ α ∈ b, column P α (j k) ∉ (u k).exc)
    {z : κ → Bool}
    (hz : ∃ᶠ k in atTop, 0 < score (quota (Fintype.card β) t)
      (length q D) (H k) (E k) (B k) z) :
    Recurs L q (fun l ↦ Pass R x e F δ z l ∧ Mask L P Y b l) := by
  refine ⟨D + 1, frequently_atTop.mpr fun n ↦ ?_⟩
  have hw := (w_tendsto (D+1)).eventually (eventually_ge_atTop (2 ^ (Fintype.card β + t + 3)))
  obtain ⟨k, hs, hx, hd, hn, h₁, h₂⟩ := (hz.and_eventually (he.and
    (hj.eventually ((hD.distinct hb).and ((eventually_ge_atTop n).and
      ((eventually_ge_atTop (D + 1)).and hw)))))).exists
  obtain ⟨S, hS, hdis, N, hN, hmask⟩ := hD.prescribe hb hd hx
  obtain ⟨K, hK, hc, hr⟩ := (h k).many z hs S (hS.trans ht) hdis N hN
  exact ⟨j k, hn, (hv k).has_of_many h₁ h₂
    ⟨K, hK, hc, fun i hi ↦ ⟨(hr i hi).2, hmask i (hr i hi).1⟩⟩⟩

end TopologyByExample.Forcing.CaptureSmall
