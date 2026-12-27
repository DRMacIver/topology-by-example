/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.AvoidArrays
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Request

/-!
# Uniform sign tests over the configuration space

For each finite family of requests choose the arrays of probes as trace
tests before drawing any signs. In the robust version a single ordinal
bounds the additional columns that may cause an obstruction, independently
of the value of the parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X : ZFSet.{u}}

open Language Walsh CaptureFrame CaptureTraces Filter

/-- Numerical data for a countable collection of probes. -/
abbrev Exam (κ : Type*) := ℕ × ℕ × Finset κ → ℝ

/-- The sign pattern meets every probe coded by one of the rows. -/
def MeetsExam {κ : Type*} (A : Exam κ) (z : κ → Bool) :=
  ∀ i (p : Probe κ), p.tests = matrix A i → p.Met z

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L P Y : ZFSet.{u}}
  {β γ κ : Type*} [Fintype β] [Finite γ] [DecidableEq κ]
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {x : ZFSet.{u} → ZFSet.{u} → β → κ}
  {F : ZFSet.{u} → ZFSet.{u} → γ → Series κ}

variable (h : Base V X S) (D : Frame V S X (tests V X S))
  [Codec (language D) β] [Codec (language D) γ] [Codec (language D) κ]
  (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)

include h hs hcc

theorem ordinary_arrays (hr : Binary S (tests V X S) R)
    (hx : (language D).Labels x) (hf : (language D).Fields F) (r : ℕ) (e : β → Bool) :
    ∃ A : ZFSet.{u} → Exam κ, (language D).Scalar (fun t _ ↦ A t) ∧
      ∀ t ∈ S, (∀ n, ∃ l ∈ ZFSet.omega, Screen (R t) (x t) (F t) n l) →
      (∀ l, R t l → Function.Injective (x t l)) →
      ∀ (d : ℕ) (C : ℝ), (∀ l, R t l → ∀ i, Weight (F t l i) d C) →
      ∀ z, MeetsExam (A t) z → ∃ l ∈ ZFSet.omega,
        Pass (R t) (x t) e (F t) (threshold r) z l := by
  let := numerical D hs
  have hm := Language.complete h D hs hcc
  obtain ⟨A, ha, hw⟩ := choose_line hm (readable hr hx hf e r) (Fintype.card β)
  refine ⟨A, ha, fun t ht he hi d C hF z hz ↦ ?_⟩
  obtain ⟨_, _, hc⟩ := exists_ordinary he hi hF (threshold_pos r) e
  obtain ⟨N, hN⟩ := hw t ht (line_of_certificate hc)
  obtain ⟨p, s, hp, hp'⟩ := hN.certificate
  exact hp.witness hF (threshold_pos r) (hz 0 p hp')

theorem robust_arrays (hD : Data V L P Y) (hmv : M ⊆ V)
    (hl : Localizes M V S (tests V X S))
    (hr : Binary S (tests V X S) R)
    (hx : (language D).Labels x) (hf : (language D).Fields F)
    (r : ℕ) (e : β → Bool) (k : ℕ) :
    ∃ ξ ∈ aleph1In V, ∃ A : ZFSet.{u} → Exam κ, (language D).Scalar (fun t _ ↦ A t) ∧
      ∀ t ∈ S, (∀ n, Big L (Screen (R t) (x t) (F t) n)) →
      (∀ l, R t l → Function.Injective (x t l)) →
      ∀ (d : ℕ) (C : ℝ), (∀ l, R t l → ∀ i, Weight (F t l i) d C) →
      ∀ z, MeetsExam (A t) z → ∀ b, Small (aleph1In V) b → {α | α ∈ b}.ncard ≤ k →
        (∀ α ∈ b, ξ ⊆ α) → Big L (fun l ↦
          Pass (R t) (x t) e (F t) (threshold r) z l ∧ Mask L P Y b l) := by
  let := numerical D hs
  have hm := Language.complete h D hs hcc
  have hL := checkable D hs hD.letters k
  obtain ⟨A, E, ha, he, hw⟩ := choose_grid hm hL (readable hr hx hf e r) (Fintype.card β)
  obtain ⟨ξ, hξ, hmiss⟩ := hD.avoid_arrays hmv D hs hl he
  refine ⟨_, hξ, A, ha, fun t ht hg hi d C hF z hz b hb hk hl ↦ ?_⟩
  obtain ⟨v, hv⟩ := exists_bundle hD.letters hg hi hF (threshold_pos r) e k
  obtain ⟨N, hN⟩ := hw t ht (grid_of_certificate hv)
  obtain ⟨v', hv', hm', hi', he'⟩ := hN.certificate
  refine hv'.big hF (threshold_pos r) (hz _ _ hm') (fun n ↦ hz _ _ (hi' n))
    hD hb hk fun n ↦ ?_
  filter_upwards [hmiss b hb hl t ht hN.2.1 n] with j hj α hα hp
  exact hj α hα ((he' n j) ▸ Finset.mem_image_of_mem Fin.val hp)

end TopologyByExample.Forcing.CaptureSmall
