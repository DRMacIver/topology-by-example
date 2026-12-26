/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Decisions
public import TopologyByExample.Forcing.Capture.Signs.Small.VariableCode
public import TopologyByExample.Forcing.Capture.Signs.Small.ResidualCode

/-!
# Coding a projected field

For all parameters and all series at once, project along the
specified representatives and form the field of residuals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Germ Walsh Filter CaptureGuides

variable [Numerical m] {U t : ZFSet.{u}} {F : ZFSet.{u} → ℕ → ℕ → Series ℕ}
  {v : ZFSet.{u} → ℕ → ℕ → ℕ} {d : ℕ} {C : ℝ}

/-- The family of projections. -/
def projected (hu : Ultra V U) (F : ZFSet.{u} → ℕ → ℕ → Series ℕ)
    (v : ZFSet.{u} → ℕ → ℕ → ℕ) (t : ZFSet.{u}) (n : ℕ) :=
  Walsh.project (roll hu) (imageVar (v t)) fun i ↦ F t i n

/-- The residuals of all input series. -/
def residual (hu : Ultra V U) (F : ZFSet.{u} → ℕ → ℕ → Series ℕ)
    (v : ZFSet.{u} → ℕ → ℕ → ℕ) (t : ZFSet.{u}) (i n : ℕ) :=
  Walsh.residue (imageVar (v t) i) (F t i n) (projected hu F v t n)

variable (hf : m.Expansion fun t _ (p : ℕ × ℕ) ↦ F t p.1 p.2)
  (hv : m.Fn fun t _ (p : ℕ × ℕ) ↦ v t p.1 p.2)
  (hu : Ultra V U) (hm : Measurable m.space m.tests U)

include hf hv

omit [Numerical m] in
/-- All rational comparisons on the input monomials. -/
theorem comparisons :
    m.Arith fun t _ (p : ℕ × (ℕ × Finset ℕ) × Fraction) ↦
      fraction p.2.2 < F t p.1 p.2.1.1 (imageVar (v t) p.1 p.2.1.2) := by
  have h := Fn.imageVar (v := fun t _ ↦ v t) hv
  apply Scalar.cut _ Simple.id.snd.snd.fn
  exact ((hf.comp (Simple.id.fst.pair Simple.id.snd.fst.fst).fn).coeff
    (h.pull (Simple.id.fst.pair Simple.id.snd.fst.snd)))

omit [Numerical m] in
include hu in
theorem projection (hs : Stored V m.space m.tests) (ht : t ∈ m.space) (n : ℕ)
    (hb : ∀ᶠ i in roll hu, Weight (F t i n) d C) :
    Projects (roll hu) (imageVar (v t)) (fun i ↦ F t i n) (projected hu F v t n) := by
  refine project_spec hb fun s q ↦ ?_
  exact Arith.decided (P := fun t i (p : (ℕ × Finset ℕ) × Fraction) ↦
    fraction p.2 < F t i p.1.1 (imageVar (v t) i p.1.2))
    (comparisons (F := F) (v := v) hf hv) hs hu ht ((n,s),q)

include hu hm

/-- Lower cuts of projected coefficients are arithmetic. -/
theorem projected_code : m.Expansion fun t _ ↦ projected hu F v t := by
  apply Scalar.amount (P := fun t _ (p : ℕ × Finset ℕ) q ↦
    ∀ᶠ i in roll hu, fraction q < F t i p.1 (imageVar (v t) i p.2))
  exact Arith.eventual (P := fun t i (p : (ℕ × Finset ℕ) × Fraction) ↦
    fraction p.2 < F t i p.1.1 (imageVar (v t) i p.1.2))
    (comparisons (F := F) (v := v) hf hv) hu hm

/-- Each series in the field has a trace code for its residues. -/
theorem residual_code (n : ℕ) :
    ∃ e ∈ m.tests, ∀ t ∈ m.space, ∀ i,
      Program.series e (ZFSet.pair t (zfNat i)) = residual hu F v t i n := by
  have hg := projected_code (F := F) (v := v) hf hv hu hm
  have hr : m.Expansion fun t _ i ↦ residual hu F v t i n :=
    Expansion.residue (σ := fun t _ ↦ imageVar (v t))
      (hf.comp (Fn.id.pair (Fn.const n))) (hg.comp (Fn.const n))
      (Fn.imageVar (v := fun t _ ↦ v t) hv)
  exact Program.store_series hr

end Language

end TopologyByExample.Forcing.CaptureSmall
