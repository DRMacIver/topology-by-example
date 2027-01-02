/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.OpenCovers

/-!
# Multiple choice as an internal sentence

A witness to multiple choice assigns a nonempty finite subset to
each member of a family of nonempty sets. The graph is a set of
the model. Finiteness is tested with its own natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable (M : MembershipModel.{u})

/-- B is a finite nonempty subset of E. -/
def Sample (w E B : M.Domain) : Prop := FinitePart M w E B ∧ ∃ x, x ∈ B

derive_membership Sample

/-- The graph property required for each family. -/
def Samples (w A f : M.Domain) : Prop :=
  (∃ Y, M.Maps A Y f) ∧ ∀ E ∈ A, ∀ B, M.Edge f E B → Sample M w E B

derive_membership Samples

/-- Select a nonempty finite part of each member of any family of nonempty sets. -/
def MultipleAt (w : M.Domain) : Prop :=
  ∀ A, (∀ E ∈ A, ∃ x, x ∈ E) → ∃ f, Samples M w A f

derive_membership MultipleAt

/-- Multiple choice, with finiteness interpreted using the internal ω. -/
def MultipleChoice : Prop := ∃ w, M.Naturals w ∧ MultipleAt M w

derive_membership MultipleChoice

variable {M} {w A T f E B D : M.Domain}

theorem Samples.get (h : Samples M w A f) (he : E ∈ A) :
    ∃ B, M.Edge f E B ∧ Sample M w E B := by
  obtain ⟨_, hf⟩ := h.1
  obtain ⟨B, _, e⟩ := hf.total he
  exact ⟨B, e, h.2 _ he _ e⟩

theorem Samples.unique [M.Has .extensionality] [M.Has .pairing]
    (h : Samples M w A f) (hb : M.Edge f E B) (hd : M.Edge f E D) : B = D := by
  obtain ⟨_, hf⟩ := h.1
  exact hf.unique hb hd

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem samples_of_definable (w A : M.Domain) (R : M.Domain → M.Domain → Prop)
    (ht : ∀ E ∈ A, ∃ B, Sample M w E B ∧ R E B)
    (hu : ∀ E ∈ A, ∀ B D, R E B → R E D → B = D)
    (hd : M.RelDef R := by set_definable) : ∃ f, Samples M w A f := by
  have bound : ∀ E ∈ A, ∃ B ∈ M.power (M.sUnion A), R E B := by
    intro E he
    obtain ⟨B, ⟨⟨hb, _⟩, _⟩, h⟩ := ht E he
    exact ⟨B, mem_power.mpr fun _ hx => mem_sUnion.mpr ⟨E, he, hb _ hx⟩, h⟩
  obtain ⟨f, hf, e⟩ := hd.maps A _ bound fun _ he _ _ _ _ => hu _ he _ _
  refine ⟨f, ⟨_, hf⟩, fun E he B hB => ?_⟩
  obtain ⟨D, hk, k⟩ := ht E he
  exact hu E he D B k ((e E B).mp hB).2.2 ▸ hk

theorem MultipleAt.of_choice (hw : M.Naturals w) (h : M.profile .choice) :
    MultipleAt M w := by
  intro A ha
  obtain ⟨F, hF, e⟩ := selects_of_choice h _ ha
  obtain ⟨g, hg, k⟩ := hF.graph (b := M.sUnion A) fun E he x hx =>
    mem_sUnion.mpr ⟨E, he, e E he x hx⟩
  have hmap := maps_iff.mpr hg
  apply samples_of_definable w A (fun E B => ∃ x, M.Edge g E x ∧ B = M.single x)
  · intro E he
    obtain ⟨x, _, hx⟩ := hmap.total he
    have hxe := e _ he x ((k E he x).mp (edge_iff.mp hx))
    exact ⟨_, ⟨FinitePart.single hw hxe, x, (M.mem_single _ _).mpr rfl⟩, x, hx, rfl⟩
  · rintro E _ _ _ ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    exact congrArg M.single (hmap.unique hx hy)

end Topology

end TopologyByExample.Forcing.MembershipModel
