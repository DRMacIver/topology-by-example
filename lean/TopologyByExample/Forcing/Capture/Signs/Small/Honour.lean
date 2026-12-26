/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ReplyAgreement

/-!
# Acceptance implies the required sign laws

The filter containing all the responses to a row has every
prescribed sign and every requested numerical estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

variable {p b M : ZFSet.{u}}

/-- All requests at the indicated stage hold in the family of ultrafilters. -/
def Honours (N : Device.{u}) (S B A r s w q δ k Y Z D E Q c : ZFSet.{u}) :=
  ∀ i ∈ A, apply s i ∈ δ → ∀ W ∈ B, Permitted r δ Y W →
    (∀ t ∈ S, Large (apply D (height i)) (Literal S A E Q s w c k Z W i t)) ∧
    (Spread S W (array i) → ∀ e ∈ B, apply r e ∈ δ → ∀ d ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      ∀ t ∈ S, Large (apply D (height i))
        (Numeric N q (apply D (height i)) Z (array i) e d n t))

theorem name_unique (h : NameTask S B A r s w δ k Y Z E Q c (ZFSet.pair i W) p) :
    ∃ g ∈ B, p = ZFSet.pair (height i) g ∧ Describes S g (Literal S A E Q s w c k Z W i) := by
  obtain ⟨i', -, -, W', -, -, he, hh⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hh

theorem field_unique (h : FieldTask N S B A r s q δ Y Z D (entry i W e d n) p) :
    ∃ g ∈ B, p = ZFSet.pair (height i) g ∧
      Describes S g (Numeric N q (apply D (height i)) Z (array i) e d n) := by
  obtain ⟨i', -, -, W', -, -, -, e', -, -, d', -, n', -, he, hh⟩ := h
  simp only [entry, ZFSet.pair_inj] at he
  obtain ⟨⟨rfl, rfl⟩, rfl, rfl, rfl⟩ := he
  exact hh

theorem honour (K : Context V S X B Ω π P I)
    (H : Family V S B Ω π P D) (hn : N.Correct q)
    (J : Catalogue V S X B (indices S B Ω) E Q s w c) (hk : k ∈ S) (hz : Z ∈ B)
    (ht : Responses V N S B (indices S B Ω) r s w q δ k Y Z D E Q c M)
    (hm : Contains S D M) :
    Honours N S B (indices S B Ω) r s w q δ k Y Z D E Q c := by
  intro i hi hi' W hw hp
  have hα := (components hi).1
  have hf := (components hi).2
  have hu := H.ultra _ hα
  have hα' := trans K.levels.indices hα
  have hI := pair_mem (trans J.arrays hi) (trans K.stored.tests hw)
  constructor
  · obtain ⟨g, hg, he⟩ := literal_code K.frame K.stored J hk hz hw hi hf
    obtain ⟨p, hM, hh⟩ := ht.1 _ hI _ (pair_mem hα' (trans K.stored.tests hg))
      ⟨_, hi, hi', _, hw, hp, rfl, _, hg, rfl, he⟩
    obtain ⟨b, -, rfl, hb⟩ := name_unique hh
    exact fun t ht ↦ hu.mono (hm _ _ hM _ ht) fun _ hl ↦ (hb _ ht _ hl).mp
  intro hv e he he' d hd n hn'
  obtain ⟨g, hg, hg'⟩ := numeric_code K.frame K.stored hn hu (H.limits _ hα) hz hf he hd hn'
  have hx := pair_mem hI (pair_mem (trans K.stored.tests he)
    (pair_mem (trans omega_mem hd) (trans omega_mem hn')))
  obtain ⟨p, hM, hh⟩ := ht.2 _ hx _ (pair_mem hα' (trans K.stored.tests hg))
    ⟨_, hi, hi', _, hw, hp, hv, _, he, he', _, hd, _, hn', rfl, _, hg, rfl, hg'⟩
  obtain ⟨b, -, rfl, hb⟩ := field_unique hh
  exact fun t ht ↦ hu.mono (hm _ _ hM _ ht) fun _ hl ↦ (hb _ ht _ hl).mp

end Levels

end TopologyByExample.Forcing.CaptureSmall
