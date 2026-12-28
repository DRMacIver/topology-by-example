/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.AlphabetLimits
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.RatioLimit
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.ResidualCode
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.VariableCode

/-!
# Projecting a joint field of series

Letters are arbitrary configurations. One test stores
the projected coefficients for all parameters and series. Another
stores the residual coefficients on pairs of parameters and letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Language

open Filter Walsh Capture.Trace

variable {α : Type*}

/-- An arithmetic family can be used on the first component of a pair. -/
theorem Expansion.first {m : Language.{u}} [Codec m α] {F : ZFSet.{u} → α → Series ℕ}
    (h : m.Expansion fun t _ ↦ F t) : m.Expansion fun w _ ↦ F (unpack w).1 :=
  Arith.first (m := m) (Q := fun t (p : (α × Finset ℕ) × Fraction) ↦
    fraction p.2 < F t p.1.1 p.1.2) h

/-- A readable family of series with an arithmetic substitution on the variables. -/
structure JointField (m : Language.{u}) [Codec m α]
    (F : ZFSet.{u} → ZFSet.{u} → α → Series ℕ)
    (v : ZFSet.{u} → ZFSet.{u} → ℕ → ℕ) : Prop where
  /-- Input series, indexed by a finite object. -/
  fields : m.Expansion fun w _ ↦ F (unpack w).1 (unpack w).2
  /-- Common substitution for all series. -/
  positions : m.Fn fun w _ ↦ v (unpack w).1 (unpack w).2

/-- Coefficient limits along the indicated substitutions. -/
def fieldLimit (D : Filter ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → α → Series ℕ)
    (v : ZFSet.{u} → ZFSet.{u} → ℕ → ℕ) (t : ZFSet.{u}) (i : α) :=
  project D (imageVar (v t)) fun z ↦ F t z i

/-- What is left after subtracting the transport of the limit series. -/
def fieldResidue (D : Filter ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → α → Series ℕ)
    (v : ZFSet.{u} → ZFSet.{u} → ℕ → ℕ) (t z : ZFSet.{u}) (i : α) :=
  residue (imageVar (v t) z) (F t z i) (fieldLimit D F v t i)

namespace JointField

variable {m : Language.{u}} [Codec m α] {D : Filter ZFSet.{u}}
  {F : ZFSet.{u} → ZFSet.{u} → α → Series ℕ} {v : ZFSet.{u} → ZFSet.{u} → ℕ → ℕ}
  (h : m.JointField F v) (hd : m.Decides D)

include h

/-- The induced map of monomials is arithmetic. -/
theorem images :
    m.Fn fun w _ (p : α × Finset ℕ) ↦ imageVar (v (unpack w).1) (unpack w).2 p.2 :=
  Fn.imageVar (v := fun w _ (_ : α) ↦ v (unpack w).1 (unpack w).2)
    (h.positions.pull Simple.id.snd)

/-- Arithmetic tests for all rational lower cuts. -/
theorem cuts :
    m.Arith fun w _ (p : (α × Finset ℕ) × Fraction) ↦
      fraction p.2 < F (unpack w).1 (unpack w).2 p.1.1
        (imageVar (v (unpack w).1) (unpack w).2 p.1.2) :=
  ((h.fields.comp Simple.id.fst.fst.fn).coeff (h.images.pull Simple.id.fst)).cut
    Simple.id.snd.fn

include hd

/-- When the weights are eventually bounded the projections are genuine limits. -/
theorem projects [D.NeBot] {t} (ht : t ∈ m.space) {i : α} {d : ℕ} {C : ℝ}
    (hb : ∀ᶠ z in D, Weight (F t z i) d C) :
    Projects D (imageVar (v t)) (fun z ↦ F t z i) (fieldLimit D F v t i) := by
  refine project_spec hb fun s q ↦ ?_
  exact hd.at_arg (P := fun t z (p : (α × Finset ℕ) × Fraction) ↦
    fraction p.2 < F t z p.1.1 (imageVar (v t) z p.1.2)) h.cuts ht ((i,s),q)

variable [Numerical m]

/-- The projected series are arithmetic in their parameters. -/
theorem limit :
    m.Expansion fun t _ ↦ fieldLimit D F v t := by
  apply Scalar.amount (P := fun t _ (p : α × Finset ℕ) q ↦
    ∀ᶠ z in D, fraction q < F t z p.1 (imageVar (v t) z p.2))
  exact hd.eventual (P := fun t z (p : (α × Finset ℕ) × Fraction) ↦
    fraction p.2 < F t z p.1.1 (imageVar (v t) z p.1.2)) h.cuts

/-- The residuals are arithmetic on the joint space. -/
theorem residuals :
    m.Expansion fun w _ ↦ fieldResidue D F v (unpack w).1 (unpack w).2 := by
  exact Expansion.residue (σ := fun w _ (_ : α) ↦ imageVar (v (unpack w).1) (unpack w).2)
    h.fields (h.limit hd).first h.images

/-- A single test stores the residual series for every parameter, letter and index. -/
theorem store :
    ∃ e ∈ m.tests, ∀ t ∈ m.space, ∀ z ∈ m.space, ∀ i,
      Program.series e (ZFSet.pair (ZFSet.pair t z) (m.write i)) = fieldResidue D F v t z i := by
  obtain ⟨e, he, hs⟩ := Program.store_series (h.residuals hd)
  refine ⟨e, he, fun t ht z hz i ↦ ?_⟩
  simpa only [unpack_pair] using hs _ (m.alg.pair ht hz) i

end JointField

end TopologyByExample.Forcing.CaptureSmall.Language
