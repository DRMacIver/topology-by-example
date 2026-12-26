/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Ranks
public import TopologyByExample.Forcing.Capture.Signs.Small.VariableMaps
public import TopologyByExample.Forcing.Capture.Signs.Small.Material

/-!
# Arithmetic selection of variables

Heavy variables are determined by individual coefficient comparisons.
Using their natural enumeration gives a single measurable list for the
whole field of series.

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

open Walsh

theorem Fn.comp₂ {g : ZFSet.{u} → Oracle.{u} → α → β → γ}
    {a : ZFSet.{u} → Oracle.{u} → δ → α} {b : ZFSet.{u} → Oracle.{u} → δ → β}
    (hg : m.Fn fun t f (p : α × β) ↦ g t f p.1 p.2) (ha : m.Fn a) (hb : m.Fn b) :
    m.Fn fun t f i ↦ g t f (a t f i) (b t f i) :=
  hg.comp (ha.pair hb)

theorem Fn.imageVar {v : ZFSet.{u} → Oracle.{u} → α → ℕ → ℕ}
    (hv : m.Fn fun t f (p : α × ℕ) ↦ v t f p.1 p.2) :
    m.Fn fun t f (p : α × Finset ℕ) ↦ Walsh.imageVar (v t f) p.1 p.2 := by
  have h : m.Arith fun t f (p : (α × Finset ℕ) × Finset ℕ) ↦
      ∀ j, j ∈ p.2 ↔ ∃ i ∈ p.1.2, v t f p.1.1 i = j := by
    apply Arith.all
    apply Arith.iff
    · aform
    apply Arith.ex
    apply Arith.and
    · aform
    exact Arith.eq (hv.comp₂ Simple.id.fst.fst.fst.fst.fn Simple.id.snd.fn)
      Simple.id.fst.snd.fn
  exact h.of_iff fun _ _ _ _ _ ↦
    ⟨fun h ↦ Finset.ext fun i ↦ Finset.mem_image.trans (h i).symm, fun he i ↦ by
      rw [← he]; exact Finset.mem_image⟩

variable [Numerical m] {F : ZFSet.{u} → Oracle.{u} → α → ℕ → Series ℕ}
  {u : ZFSet.{u} → Oracle.{u} → α → ℕ → ℕ}

theorem Expansion.heavy (h : m.Expansion fun t f (p : α × ℕ) ↦ F t f p.1 p.2) :
    m.Arith fun t f (p : ((α × ℕ) × ℕ) × ℕ) ↦ Heavy (F t f p.1.1.1 p.1.1.2) p.1.2 p.2 := by
  unfold Heavy
  apply Arith.ex
  apply Arith.and
  · aform
  exact Scalar.le (Program.scalar_threshold.comp Simple.id.fst.fst.snd.fn)
    ((h.comp Simple.id.fst.fst.fst.fn).coeff Simple.id.snd.fn).abs

theorem Expansion.nthHeavy (h : m.Expansion fun t f (p : α × ℕ) ↦ F t f p.1 p.2) :
    m.Fn fun t f (p : ((α × ℕ) × ℕ) × ℕ) ↦
      Nat.nth (Heavy (F t f p.1.1.1 p.1.1.2) p.1.2) p.2 :=
  Fn.nth (P := fun t f (p : (α × ℕ) × ℕ) ↦ Heavy (F t f p.1.1 p.1.2) p.2)
    (Expansion.heavy (F := F) h)

theorem Expansion.selectVar (h : m.Expansion fun t f (p : α × ℕ) ↦ F t f p.1 p.2)
    (hu : m.Fn fun t f (p : α × ℕ) ↦ u t f p.1 p.2) :
    m.Fn fun t f (p : α × ℕ) ↦ Walsh.selectVar (u t f p.1) (F t f p.1) p.2 := by
  have hh := Expansion.nthHeavy (F := F) h
  have h₁ : m.Fn fun _ _ (p : α × ℕ) ↦ Nat.unpair p.2 := Fn.unpair.pull Simple.id.snd
  have h₂ := Fn.unpair.comp h₁.snd
  have h₃ := Simple.id.fst.fn (m := m) (α := α × ℕ)
  have h₄ := hu.comp (h₃.pair h₁.snd)
  have h₅ := hh.comp (((h₃.pair (h₁.fst.sub (Fn.const 1))).pair h₂.fst).pair h₂.snd)
  exact Fn.ite (Arith.eq h₁.fst (Fn.const 0)) h₄ h₅

end Language

end TopologyByExample.Forcing.CaptureSmall
