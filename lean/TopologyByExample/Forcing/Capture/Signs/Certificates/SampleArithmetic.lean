/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.SignSample
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Evaluation

/-!
# Arithmetic of rational samples

The coefficients of a finite sample are read by finite sums. Comparing
them with another field needs only tests over finite sets of monomials,
so the approximation relation is a predicate of the numerical language.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Language

open Walsh

variable {m : Language.{u}} {α κ : Type*} [Codec m α] [Codec m κ] {n p : ℕ}

/-- The position in a finite sample is computed by looking up one key. -/
theorem Fn.positions {a : ZFSet.{u} → Oracle.{u} → α → SignSample n p}
    {i : ZFSet.{u} → Oracle.{u} → α → Fin n} (ha : m.Fn a) (hi : m.Fn i) :
    m.Fn fun t f u ↦ (a t f u).positions (i t f u) :=
  ha.fst.lookup hi 0

variable [Numerical m]

/-- Read a finite rational series. -/
theorem Fn.coefficients [DecidableEq κ] {P : ZFSet.{u} → Oracle.{u} → α → RationalCode κ}
    (h : m.Fn P) : m.Expansion fun t f u ↦ Walsh.coefficients (P t f u) := by
  unfold Expansion Walsh.coefficients
  apply Scalar.sum (h.pull Simple.id.fst)
  exact Scalar.ite (Arith.eq Simple.id.snd.fst.fn Simple.id.fst.snd.fn)
    (Scalar.of_fraction Simple.id.snd.snd.fn) Scalar.zero

/-- Read a series at one position in a finite sample. -/
theorem Fn.fields {a : ZFSet.{u} → Oracle.{u} → α → SignSample n p}
    {i : ZFSet.{u} → Oracle.{u} → α → Fin p} (ha : m.Fn a) (hi : m.Fn i) :
    m.Expansion fun t f u ↦ (a t f u).fields (i t f u) :=
  (ha.snd.lookup hi ∅).coefficients

/-- Compare each coefficient and test the total change on all finite supports. -/
theorem Expansion.trims {F G : ZFSet.{u} → Oracle.{u} → α → Series κ}
    {ε : ZFSet.{u} → Oracle.{u} → α → ℝ} (hf : m.Expansion F) (hg : m.Expansion G)
    (he : m.Scalar ε) : m.Arith fun t f u ↦ Trims (F t f u) (G t f u) (ε t f u) := by
  have h₁ : m.Arith fun t f u ↦ ∀ s, |G t f u s| ≤ |F t f u s| :=
    Arith.all (Scalar.le (Scalar.abs hg) (Scalar.abs hf))
  have h₂ : m.Arith fun t f u ↦ ∀ s : Finset (Finset κ),
      ∑ a ∈ s, |F t f u a - G t f u a| ≤ ε t f u := by
    apply Arith.all
    apply Scalar.le _ (he.comp Simple.id.fst.fn)
    apply Scalar.sum Simple.id.snd.fn
    exact ((Scalar.comp₂ hf Simple.id.fst.fst.fn Simple.id.snd.fn).sub
      (Scalar.comp₂ hg Simple.id.fst.fst.fn Simple.id.snd.fn)).abs
  exact (h₁.and h₂).of_iff fun _ _ _ _ _ ↦
    ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.le, h.error⟩⟩

/-- All entries of an array match the sample, within the specified error. -/
theorem Fn.fits {a : ZFSet.{u} → Oracle.{u} → α → SignSample n p}
    {x : ZFSet.{u} → Oracle.{u} → Fin n → ℕ} {F : ZFSet.{u} → Oracle.{u} → Fin p → Series ℕ}
    {ε : ZFSet.{u} → Oracle.{u} → α → ℝ}
    (ha : m.Fn a) (hx : m.Fn x) (hf : m.Expansion F) (he : m.Scalar ε) :
    m.Arith fun t f u ↦ (a t f u).Fits (x t f) (F t f) (ε t f u) := by
  have h₁ : m.Arith fun t f u ↦ ∀ i, (a t f u).positions i = x t f i :=
    Arith.all (Arith.eq ((ha.pull Simple.id.fst).positions Simple.id.snd.fn)
      (hx.pull Simple.id.snd))
  have h₂ : m.Arith fun t f u ↦ ∀ j, Trims (F t f j) ((a t f u).fields j) (ε t f u) :=
    Arith.all ((hf.comp Simple.id.snd.fn).trims
      ((ha.pull Simple.id.fst).fields Simple.id.snd.fn) (he.comp Simple.id.fst.fn))
  exact (h₁.and h₂).of_iff fun _ _ _ _ _ ↦ and_congr funext_iff.symm Iff.rfl

end TopologyByExample.Forcing.CaptureSmall.Language
