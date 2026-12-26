/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Material
public import TopologyByExample.Forcing.Capture.Signs.Small.Transport

/-!
# Arithmetic transport of series

An injection of variables varying with the parameter extends to an
injection of monomials. Its effect on coefficients can be verified
by checking a single preimage, or the absence of a preimage.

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

variable {ι κ : Type*} [Codec m ι] [Codec m κ]

/-- Parametric substitution of a term for the external argument. -/
theorem Arith.param {P : ZFSet.{u} → α → Prop} (hp : m.Arith (fun t _ ↦ P t))
    {g : ZFSet.{u} → ZFSet.{u}} (hg : Term m.space fun ρ ↦ g (ρ 0)) :
    m.Arith fun t _ ↦ P (g t) := by
  obtain ⟨R, hr, he⟩ := hp.eval m.blank
  exact Arith.start (R := fun t x ↦ R (g t) x) (Binary.app hr hg (.var 1)) fun t ht a ↦
    he _ (hg.mem m.alg.toDomain (fun _ ↦ t) (fun _ ↦ ht)) a

variable {p : ZFSet.{u} → ι ↪ κ}

/-- The pointwise image of a monomial is arithmetic. -/
theorem Fn.fmap (hp : m.Fn fun t _ i ↦ p t i) :
    m.Fn fun t _ (s : Finset ι) ↦ s.map (p t) := by
  have hh : m.Arith fun t _ (v : Finset ι × Finset κ) ↦
      ∀ j, j ∈ v.2 ↔ ∃ i ∈ v.1, p t i = j := by
    apply Arith.all
    apply Arith.iff (Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn)
    apply Arith.ex
    exact (Arith.mem Simple.id.snd.fn Simple.id.fst.fst.fst.fn).and
      (Arith.eq (hp.pull Simple.id.snd) Simple.id.fst.snd.fn)
  refine hh.of_iff fun t _ _ _ v ↦ ?_
  exact ⟨fun h ↦ Finset.ext fun i ↦ Finset.mem_map.trans (h i).symm, fun he i ↦ by
    rw [← he, Finset.mem_map]⟩

/-- Reading coefficients after moving to a common vocabulary. -/
theorem Expansion.carry [Numerical m] {F : ZFSet.{u} → α → Series ι}
    (hf : m.Expansion (fun t _ ↦ F t)) (hp : m.Fn fun t _ i ↦ p t i) :
    m.Expansion fun t _ i ↦ Walsh.carry (p t) (F t i) := by
  have hm := Fn.fmap hp
  have ha : m.Arith fun t _ (v : (α × Finset κ) × Fraction) ↦
      ∃ s, s.map (p t) = v.1.2 ∧ fraction v.2 < F t v.1.1 s := by
    apply Arith.ex
    apply Arith.and (Arith.eq (hm.pull Simple.id.snd) Simple.id.fst.fst.snd.fn)
    exact (Scalar.comp₂ hf Simple.id.fst.fst.fst.fn Simple.id.snd.fn).cut Simple.id.fst.snd.fn
  have hb : m.Arith fun t _ (v : (α × Finset κ) × Fraction) ↦
      ¬ ∃ s : Finset ι, s.map (p t) = v.1.2 := by
    apply Arith.not
    apply Arith.ex
    exact Arith.eq (hm.pull Simple.id.snd) Simple.id.fst.fst.snd.fn
  refine (ha.or (hb.and (Scalar.zero.cut Simple.id.snd.fn))).of_iff fun t _ _ _ v ↦ ?_
  beta_reduce
  constructor
  · rintro (⟨s, he, hs⟩ | ⟨he, h⟩)
    · rw [← he, carry_map]
      exact hs
    rw [carry_zero _ _ he]
    exact h
  intro h
  by_cases he : v.1.2 ∈ Set.range (Finset.map (p t))
  · obtain ⟨s, hs⟩ := he
    rw [← hs, carry_map] at h
    exact .inl ⟨s, hs, h⟩
  rw [carry_zero _ _ he] at h
  exact .inr ⟨he, h⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
