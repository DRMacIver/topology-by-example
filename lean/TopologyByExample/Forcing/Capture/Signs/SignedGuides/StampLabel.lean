/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Stamp

/-!
# Reading a germ label from a certificate

The same test decodes a label at an ordinary level, a node of a
fan, or a guide on a positive cone. The caller supplies the index
of the array in the relevant table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Rule

open TransitiveModel

open PartitionForcing Capture.Trace

open Germ TreePoset

variable {V : Set ZFSet.{u}}
  {S σ w k f x y A r s E Q c b : ZFSet.{u}}

/-- Evaluate the labelling tables in the given certificate. -/
def StampLabel (V : Set ZFSet.{u}) (S σ w k f x y : ZFSet.{u}) :=
  ∃ a ∈ V, ∃ r ∈ V, ∃ s ∈ V, ∃ E ∈ V, ∃ Q ∈ V, ∃ c ∈ V, ∃ b ∈ V,
    σ = stamp a r s E Q c b ∧ Tagged S a E Q s w c k f x y

theorem stampLabel (S σ w k f x y : ℕ) :
    Uniform.{u} fun V _ ρ ↦ StampLabel V (ρ S) (ρ σ) (ρ w) (ρ k) (ρ f) (ρ x) (ρ y) := by
  unfold StampLabel stamp CaptureFormula.pack Tagged Germ.Fresh Germ.Represents Earlier
    same fixed row variableAt
  uform [CaptureFormula.Term.value]

theorem StampLabel.read (h : StampLabel V S σ w k f x y)
    (e : σ = stamp A r s E Q c b) : Tagged S A E Q s w c k f x y := by
  obtain ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, he, hl⟩ := h
  have hh := e.symm.trans he
  simp only [stamp, CaptureFormula.pack, ZFSet.pair_inj, and_true] at hh
  obtain ⟨⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩, ⟨⟨rfl, rfl⟩, rfl⟩⟩ := hh
  exact hl

theorem stampLabel_iff [TransitiveModel V] (hσ : σ ∈ V) (e : σ = stamp A r s E Q c b) :
    StampLabel V S σ w k f x y ↔ Tagged S A E Q s w c k f x y := by
  obtain ⟨ha, h₁, h₂, h₃, h₄, h₅, h₆⟩ := stamp_fields (e ▸ hσ)
  exact ⟨fun h ↦ h.read e, fun h ↦ ⟨_, ha, _, h₁, _, h₂, _, h₃, _, h₄, _, h₅, _, h₆, e, h⟩⟩

end TopologyByExample.Forcing.CaptureSmall.Rule
