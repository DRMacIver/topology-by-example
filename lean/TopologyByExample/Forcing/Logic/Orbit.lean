/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Iteration of a definable operation with no fixed codomain

For every internal n, a finite record suffices to certify the n-th
value of an iteration. Each entry must be the initial value or follow
from an earlier one. The existence and uniqueness of individual values
use no Replacement. Forming their range is a separate step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Orbit

variable {w a x y i j k L : M.Domain} {f : M.Domain → M.Domain}

/-- Local evidence justifying a single value in the record. -/
abbrev Reason (w a : M.Domain) (f : M.Domain → M.Domain) (L i x : M.Domain) : Prop :=
  (M.IsZero i ∧ x = a) ∨ ∃ k ∈ w, M.Next k i ∧ ∃ y, M.Edge L k y ∧ x = f y

/-- Each listed value is justified by the initial value or a preceding step. -/
abbrev Record (w a : M.Domain) (f : M.Domain → M.Domain) (L : M.Domain) : Prop :=
  ∀ i ∈ w, ∀ x, M.Edge L i x → Reason w a f L i x

/-- A value justified by some internal record. -/
abbrev Reaches (w a : M.Domain) (f : M.Domain → M.Domain) (i x : M.Domain) : Prop :=
  ∃ L, Record w a f L ∧ M.Edge L i x

variable [M.Has .extensionality] [M.Has .pairing]

theorem start (hi : M.IsZero i) (w a : M.Domain) (f : M.Domain → M.Domain) :
    Reaches w a f i a := by
  refine ⟨M.single (M.pair i a), ?_, edge_iff.mpr ((M.mem_single _ _).mpr rfl)⟩
  intro j _ x h
  obtain ⟨rfl, rfl⟩ := pair_injective ((M.mem_single _ _).mp (edge_iff.mp h))
  exact .inl ⟨hi, rfl⟩

theorem step [M.Has .union] (h : Reaches w a f i x) (hi : i ∈ w) (s : M.Next i j) :
    Reaches w a f j (f x) := by
  obtain ⟨L, hl, he⟩ := h
  let D := M.insert (M.pair j (f x)) L
  have sub : L ⊆ D := fun _ ht => mem_insert.mpr (.inr ht)
  refine ⟨D, ?_, edge_iff.mpr (mem_insert.mpr (.inl rfl))⟩
  intro k hk y hy
  rcases mem_insert.mp (edge_iff.mp hy) with eq | he'
  · obtain ⟨rfl, rfl⟩ := pair_injective eq
    exact .inr ⟨i, hi, s, x, he.mono sub, rfl⟩
  · rcases hl k hk y (edge_iff.mpr he') with e | ⟨i, hi, s, z, hz, rfl⟩
    · exact .inl e
    exact .inr ⟨i, hi, s, z, hz.mono sub, rfl⟩

omit [M.Has .extensionality] [M.Has .pairing] in
theorem at_zero (h : Reaches w a f i x) (hi : M.IsZero i)
    (hiw : i ∈ w) : x = a := by
  obtain ⟨_, h, he⟩ := h
  rcases h i hiw x he with e | ⟨k, _, s, _⟩
  · exact e.2
  · exact (hi k s.mem).elim

variable [M.Has .separation]

omit [M.Has .pairing] in
theorem previous (h : Reaches w a f j y) (hw : M.Naturals w) (hi : i ∈ w)
    (s : M.Next i j) : ∃ x, Reaches w a f i x ∧ y = f x := by
  obtain ⟨L, h, he⟩ := h
  rcases h j (hw.toInductive.mem_next hi s) y he with e | ⟨k, _, t, x, hx, rfl⟩
  · exact (e.1 _ s.mem).elim
  obtain rfl := hw.predecessor hi s t
  exact ⟨x, ⟨L, h, hx⟩, rfl⟩

variable [M.Has .union]

theorem value (hw : M.Naturals w) (hf : M.MapDef f) (a : M.Domain) :
    ∀ i ∈ w, ∃ x, Reaches w a f i x ∧ ∀ y, Reaches w a f i y → y = x := by
  apply hw.induction (P := fun i => ∃ x, Reaches w a f i x ∧
    ∀ y, Reaches w a f i y → y = x) (by set_definable)
  · exact fun _ hi => ⟨a, start hi _ _ _, fun _ h => at_zero h hi (hw.toInductive.mem_zero hi)⟩
  · rintro i hi ⟨x, hx, ex⟩ j s
    refine ⟨f x, step hx hi s, ?_⟩
    intro y hy
    obtain ⟨z, hz, rfl⟩ := previous hy hw hi s
    exact congrArg f (ex _ hz)

theorem range [M.Has .replacement] (hw : M.Naturals w) (hf : M.MapDef f) (a : M.Domain) :
    ∃ D : M.Domain, ∀ x, x ∈ D ↔ ∃ i ∈ w, Reaches w a f i x :=
  replace w (R := Reaches w a f) (by set_definable) (value hw hf a)

end Orbit

end TopologyByExample.Forcing.MembershipModel
