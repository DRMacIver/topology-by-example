/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Diffuse
public import TopologyByExample.Forcing.Capture.Signs.Small.Evaluation

/-!
# Arithmetic description of the residual field

A test for every monomial compares it with competitors in the same
fibre. When a single dominant atom survives, the transported coefficient
is read at that atom. Otherwise the atomic coefficient is zero.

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

variable [Numerical m] {G F : ZFSet.{u} → Oracle.{u} → α → Series ℕ}
  {σ : ZFSet.{u} → Oracle.{u} → α → Finset ℕ → Finset ℕ}

theorem Expansion.active (hg : m.Expansion G)
    (hs : m.Fn fun t f (p : α × Finset ℕ) ↦ σ t f p.1 p.2) :
    m.Arith fun t f (p : α × Finset ℕ) ↦ p.2 ∈ Active (σ t f p.1) (G t f p.1) := by
  apply Arith.and (Arith.not (Scalar.eq hg Scalar.zero))
  apply Arith.and (Arith.eq hs.card Simple.id.snd.fn.card)
  apply Arith.all
  let k := Simple.id.fst.fst.pair Simple.id.snd (m := m)
    (α := (α × Finset ℕ) × Finset ℕ)
  apply Arith.imp ((Scalar.comp hg Simple.id.fst.fn).abs.le (Scalar.comp hg k.fn).abs)
  exact (Arith.eq (hs.pull Simple.id.fst) (hs.pull k)).imp
    (Arith.eq Simple.id.fst.snd.fn Simple.id.snd.fn)

theorem Expansion.atomic (hg : m.Expansion G)
    (hs : m.Fn fun t f (p : α × Finset ℕ) ↦ σ t f p.1 p.2) :
    m.Expansion fun t f i ↦ Walsh.atomic (σ t f i) (G t f i) := by
  have hh : m.Arith fun t f (p : (α × Finset ℕ) × Finset ℕ) ↦
      p.2 ∈ Active (σ t f p.1.1) (G t f p.1.1) ∧ σ t f p.1.1 p.2 = p.1.2 := by
    let k := Simple.id.fst.fst.pair Simple.id.snd (m := m)
      (α := (α × Finset ℕ) × Finset ℕ)
    exact ((hg.active (σ := σ) hs).pull k).and (Arith.eq (hs.pull k) Simple.id.fst.snd.fn)
  have h₁ : m.Arith fun t f (p : (α × Finset ℕ) × Fraction) ↦
      ∃ s, (s ∈ Active (σ t f p.1.1) (G t f p.1.1) ∧ σ t f p.1.1 s = p.1.2) ∧
        fraction p.2 < G t f p.1.1 s := by
    apply Arith.ex
    apply Arith.and (hh.pull (Simple.id.fst.fst.pair Simple.id.snd))
    exact (Scalar.comp₂ hg Simple.id.fst.fst.fst.fn Simple.id.snd.fn).cut Simple.id.fst.snd.fn
  have h₂ : m.Arith fun t f (p : (α × Finset ℕ) × Fraction) ↦
      ¬ ∃ s, s ∈ Active (σ t f p.1.1) (G t f p.1.1) ∧ σ t f p.1.1 s = p.1.2 := by
    apply Arith.not
    apply Arith.ex
    exact hh.pull (Simple.id.fst.fst.pair Simple.id.snd)
  refine (h₁.or (h₂.and (Scalar.zero.cut Simple.id.snd.fn))).of_iff fun t _ f _ p ↦ ?_
  beta_reduce
  constructor
  · rintro (⟨s, ⟨ha, hs⟩, he⟩ | ⟨ha, he⟩)
    · rw [← hs, atomic_apply ha]
      exact he
    rw [atomic_zero (fun ⟨s, hs⟩ ↦ ha ⟨_, s.property, hs⟩)]
    exact he
  intro h
  by_cases he : p.1.2 ∈ Set.range (placement (σ t f p.1.1) (G t f p.1.1))
  · obtain ⟨s, hs⟩ := he
    rw [← hs, atomic_place] at h
    exact .inl ⟨_, ⟨s.property, hs⟩, h⟩
  rw [atomic_zero he] at h
  exact .inr ⟨fun ⟨s, ha, hs⟩ ↦ he ⟨⟨s, ha⟩, hs⟩, h⟩

theorem Expansion.residue (hf : m.Expansion F) (hg : m.Expansion G)
    (hs : m.Fn fun t f (p : α × Finset ℕ) ↦ σ t f p.1 p.2) :
    m.Expansion fun t f i ↦ Walsh.residue (σ t f i) (F t f i) (G t f i) :=
  Scalar.sub hf (hg.atomic (σ := σ) hs)

end Language

end TopologyByExample.Forcing.CaptureSmall
