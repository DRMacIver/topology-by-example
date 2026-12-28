/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.SignSample
public import TopologyByExample.Forcing.Capture.Frame.Base.CountableSamples
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Band
import Mathlib.Tactic.Linarith

/-!
# Positive fibres for sign requests

Enumerate the finite samples and keep those whose approximation test
has a positive fibre. Avoiding a finite set of variables and bounding
the coefficients can be done before passing to the samples. The result
is a request on the ordinary alphabet. A successful answer there gives
a positive fibre on which the original request holds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.SignSample

open Capture.Trace Walsh

variable {S B D : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {n p d : ℕ} {ε C : ℝ} {e : ZFSet.{u} → SignSample n p}
  {R : ZFSet.{u} → Prop} {x : ZFSet.{u} → Fin n → ℕ} {F : ZFSet.{u} → Fin p → Series ℕ}

/-- The prior requests, finitely many forbidden positions and a coefficient bound. -/
def avoid (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → Fin n → ℕ)
    (F : ZFSet.{u} → Fin p → Series ℕ) (s : Finset ℕ) (k : ℕ) (z : ZFSet.{u}) :=
  R z ∧ (∀ i, x z i ∉ s) ∧ ∀ j m, |F z j m| ≤ threshold k

/-- The letters represented by a single sample. -/
def cell (e : ZFSet.{u} → SignSample n p) (ε : ℝ)
    (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → Fin n → ℕ)
    (F : ZFSet.{u} → Fin p → Series ℕ) (l z : ZFSet.{u}) :=
  l ∈ ZFSet.omega ∧ R z ∧ (e l).Fits (x z) (F z) (ε / 2)

/-- The prior request on natural numbers keeps the positive fibres of the cover. -/
def prior (P : (ZFSet.{u} → Prop) → Prop) (e : ZFSet.{u} → SignSample n p) (ε : ℝ)
    (R : ZFSet.{u} → Prop) (x : ZFSet.{u} → Fin n → ℕ)
    (F : ZFSet.{u} → Fin p → Series ℕ) (l : ZFSet.{u}) :=
  P (cell e ε R x F l)

variable (hP : Positive S B P D)
include hP

/-- A positive fibre inherits the degree and weight bounds of its members. -/
theorem regular (h : ∀ z ∈ D, R z → Function.Injective (x z) ∧ ∀ j, Weight (F z j) d C)
    {l} (hl : prior P e ε R x F l) :
    Function.Injective (e l).positions ∧ ∀ j, Weight ((e l).fields j) d C := by
  obtain ⟨z, hz, _, hr, hx, hf⟩ := hP.witness hl
  obtain ⟨hi, hw⟩ := h _ hz hr
  exact ⟨hx.symm ▸ hi, fun j ↦ (hf j).weight (hw j)⟩

/-- The screen condition on the countable alphabet follows from positive intersections
with all finite exclusions and all coefficient bounds. -/
theorem screen (h : CountableCover S B D P) (he : ∀ a, ∃ i ∈ ZFSet.omega, e i = a)
    (hε : 0 < ε) (hc : Binary S B (cell e ε R x F))
    (ha : ∀ s k, Unary S B (avoid R x F s k))
    (hw : ∀ z ∈ D, R z → ∀ j, Weight (F z j) d C)
    (hp : ∀ s k, P (avoid R x F s k)) (k : ℕ) :
    ∃ l ∈ ZFSet.omega, Screen (prior P e ε R x F) (positions ∘ e) (fields ∘ e) k l := by
  let s := past (positions ∘ e) k
  obtain ⟨l, hl, hpiece⟩ := h _ (ha s k) (hp s k) _ hc fun z hz hr ↦ by
    obtain ⟨a, hh⟩ := exists_fit (x z) (hw z hz hr.1) (half_pos hε)
    obtain ⟨i, hi, hi'⟩ := he a
    exact ⟨i, hi, hi, hr.1, hi'.symm ▸ hh⟩
  obtain ⟨z, _, ⟨_, hs, hf⟩, _, _, hx, hg⟩ := hP.witness hpiece
  refine ⟨l, hl, hP.mono hpiece fun _ _ ha ↦ ha.2, ?_, ?_⟩
  · intro i
    change (e l).positions i ∉ s
    rw [hx]
    exact hs i
  exact fun j m ↦ ((hg j).le m).trans (hf j m)

/-- Every letter in the chosen positive fibre satisfies the requested signs and bounds. -/
theorem lift_pass (hw : ∀ z ∈ D, R z → ∀ j, Weight (F z j) d C)
    {b : Fin n → Bool} {y : ℕ → Bool} {l}
    (h : Pass (prior P e ε R x F) (positions ∘ e) b (fields ∘ e) (ε / 2) y l) :
    P (Pass R x b F ε y) := by
  refine hP.mono h.1 fun z hz hh ↦ ?_
  obtain ⟨_, hr, hx, hg⟩ := hh
  refine ⟨hr, fun i ↦ ?_, fun j ↦ ?_⟩
  · rw [← hx]
    exact h.2.1 i
  have h₁ := (hg j).eval (hw z hz hr j) y
  have h₂ : |value ((e l).fields j) y| < ε / 2 := h.2.2 j
  linarith [abs_sub_abs_le_abs_sub (value (F z j) y) (value ((e l).fields j) y)]

end TopologyByExample.Forcing.CaptureSmall.SignSample
