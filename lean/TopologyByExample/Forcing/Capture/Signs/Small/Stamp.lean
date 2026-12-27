/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Tokens
public import TopologyByExample.Forcing.Capture.Signs.Small.RuleHonours

/-!
# Certificates for a signed guide

Each guide remembers its own comparison tables and numberings.
It also keeps the club on which its sign commitments hold. None of
the quantified values in this certificate depend on the ambient model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {N : Device.{u}} {U b T R : ZFSet.{u}}

/-- Unboundedness and closure below an ordinal. -/
def Club (U b : ZFSet.{u}) :=
  b ⊆ U ∧ (∀ α ∈ U, ∃ β ∈ b, α ∈ β) ∧
    ∀ α ∈ U, ¬ α = ∅ → (∀ β ∈ α, ∃ γ ∈ b, β ∈ γ ∧ γ ∈ α) → α ∈ b

/-- Conditions on the data carried by a guide. -/
def Validated (N : Device.{u}) (S B U Ω π w q J D A r s E Q c b : ZFSet.{u}) :=
  A = indices S B Ω ∧ IsInjection B U r ∧ IsInjection A U s ∧
    ZFSet.IsFunc (ZFSet.prod A A) B E ∧ ZFSet.IsFunc A B Q ∧
    Levels.Correct S A Ω π D E Q ∧ ZFSet.IsFunc A B c ∧ Standard S B r A E c ∧
    Club U b ∧ ∀ δ ∈ b, Required N S B A r s w q J D E Q c δ

/-- One tuple containing a witness. -/
def stamp (A r s E Q c b : ZFSet.{u}) :=
  ZFSet.pair (CaptureFormula.pack A r s b) (CaptureFormula.pack E Q c ∅)

/-- The tuple is a valid witness. -/
def Stamped (N : Device.{u}) (S B U Ω π w q J D T : ZFSet.{u}) :=
  ∃ A r s E Q c b, T = stamp A r s E Q c b ∧
    Validated N S B U Ω π w q J D A r s E Q c b

theorem stamp_mem (ha : A ∈ V) (hr : r ∈ V) (hs : s ∈ V) (he : E ∈ V) (hq : Q ∈ V)
    (hc : c ∈ V) (hb : b ∈ V) : stamp A r s E Q c b ∈ V :=
  pair_mem (CaptureFormula.pack_mem ha hr hs hb) (CaptureFormula.pack_mem he hq hc (empty_mem V))

theorem stamp_fields (h : stamp A r s E Q c b ∈ V) :
    A ∈ V ∧ r ∈ V ∧ s ∈ V ∧ E ∈ V ∧ Q ∈ V ∧ c ∈ V ∧ b ∈ V := by
  have unpacked {x y : ZFSet.{u}} (hp : ZFSet.pair x y ∈ V) : x ∈ V ∧ y ∈ V := by
    simpa only [unpack_pair] using CaptureFrame.unpack_mem hp
  obtain ⟨hl, hr⟩ := unpacked h
  obtain ⟨h₁, h₂⟩ := unpacked hl
  obtain ⟨h₃, h₄⟩ := unpacked hr
  exact ⟨(unpacked h₁).1, (unpacked h₁).2, (unpacked h₂).1, (unpacked h₃).1,
    (unpacked h₃).2, (unpacked h₄).1, (unpacked h₂).2⟩

theorem stamped_iff (ht : T ∈ V) (hB : B ∈ V) (hn : N.Correct q) :
    Stamped N S B (aleph1In V) Ω π w q J D T ↔
    ∃ r s E Q c b, T = stamp (indices S B Ω) r s E Q c b ∧
      Ranked V B r ∧ Ranked V (indices S B Ω) s ∧ Codes V S B Ω π D E Q ∧
      c ∈ V ∧ ZFSet.IsFunc (indices S B Ω) B c ∧ Standard S B r (indices S B Ω) E c ∧
      b ∈ V ∧ IsClubIn V b ∧ ∀ δ ∈ b, AtRow N S B (indices S B Ω) r s w q J D E Q c δ := by
  constructor
  · rintro ⟨A, r, s, E, Q, c, b, rfl, rfl, hr, hs, hE, hQ, hh, hc, hst, hb, h⟩
    obtain ⟨ha, hr', hs', he, hq, hc', hb'⟩ := stamp_fields ht
    exact ⟨r, s, E, Q, c, b, rfl, ⟨hB, hr', hr⟩, ⟨ha, hs', hs⟩,
      ⟨he, hq, hE, hQ, hh⟩, hc', hc, hst, hb', hb, fun _ hd ↦ (required_iff hn).mp (h _ hd)⟩
  rintro ⟨r, s, E, Q, c, b, rfl, hr, hs, h, _, hc, hst, _, hb, hh⟩
  exact ⟨_, r, s, E, Q, c, b, rfl, rfl, hr.inj, hs.inj, h.comparisons, h.constants,
    h.fact, hc, hst, hb, fun _ hd ↦ (required_iff hn).mpr (hh _ hd)⟩

end Rule

end TopologyByExample.Forcing.CaptureSmall
