/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniversalCoanalytic.Decoding

/-!
# Injective Wadge reductions of coanalytic sets

Compare two infinite discarded continuations at each finite prefix. Their replies
differ at some coordinate. Continue by the corresponding discarded pairs long
enough to preserve that difference before sending the next data bit. This yields
the one-to-one Wadge reduction used in Harrington's lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.UniversalCoanalytic

open DescriptiveSetTheory MeasureTheory

private theorem separates {s : Second} {A W : Set Cantor}
    (hs : ∀ z, reply s z ∈ A ↔ z ∈ padded W) (u : Prefix) :
    ∃ i, reply s (mute u false) i ≠ reply s (mute u true) i := by
  by_contra! he
  have h : reply s (mute u true) ∈ A :=
    (hs _).mpr ((padded_of_silent (mute_silent _ _) _).mpr rfl)
  rw [← funext he] at h
  exact Bool.false_ne_true ((padded_of_silent (mute_silent _ _) _).mp ((hs _).mp h))

private theorem separated_injective (s : Second) (P : Plan)
    (hP : ∀ u, ∃ i < P.next u, reply s (mute u false) i ≠ reply s (mute u true) i) :
    Injective (reply s ∘ encode P) := by
  intro x y he
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hp := stage_prefix P ih
    obtain ⟨i, hi, hn⟩ := hP (stage P x n)
    have hx : reply s (encode P x) i = reply s (mute (stage P x n) (x n)) i :=
      reply_eq fun j hj ↦ encode_before P x n j (hj.trans_lt hi)
    have hy : reply s (encode P y) i = reply s (mute (stage P x n) (y n)) i := by
      rw [hp] at hi ⊢
      exact reply_eq fun j hj ↦ encode_before P y n j (hj.trans_lt hi)
    have hc := hx.symm.trans ((congrFun he i).trans hy)
    cases h₁ : x n <;> cases h₂ : y n <;> try rfl
    · rw [h₁, h₂] at hc
      exact (hn hc).elim
    · rw [h₁, h₂] at hc
      exact (hn hc.symm).elim

/-- Harrington's lemma for coanalytic sets under determinacy of differences
of analytic sets. A non-Borel coanalytic target admits an injective continuous
reduction of every coanalytic set. -/
theorem harrington (hd : DifferenceDeterminacy) {A W : Set Cantor}
    (hA : AnalyticSet Aᶜ) (hn : ¬MeasurableSet A) (hW : AnalyticSet Wᶜ) :
    ∃ f : Cantor → Cantor, Continuous f ∧ Injective f ∧ ∀ x, f x ∈ A ↔ x ∈ W := by
  obtain ⟨s, hs⟩ := wadge hd (coanalytic_padded hW) hA hn
  choose i hi using separates hs
  let P : Plan := ⟨fun u ↦ max u.len (i u + 1), fun _ ↦ le_max_left ..⟩
  have hP (u : Prefix) : i u < P.next u :=
    (Nat.lt_succ_self _).trans_le (le_max_right u.len _)
  exact ⟨reply s ∘ encode P, (continuous_reply s).comp (continuous_encode P),
    separated_injective s P (fun u ↦ ⟨i u, hP u, hi u⟩),
    fun x ↦ (hs _).trans (encode_padded P x W)⟩

end TopologyByExample.UniversalCoanalytic
