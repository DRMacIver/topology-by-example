/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Codes
public import TopologyByExample.Theorems.NodecOrbit.Shift
public import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.SparseTwin007

/-!
# Adjoining generators with two simultaneous requirements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch)

/-- A stage in the increasing chain. -/
abbrev Stage := {S : Set Branch // S.Countable}

/-- Requirements on an enlargement of a countable set. -/
structure Extension (A : Stage) (M : Set Branch) (B : Stage) : Prop where
  /-- Old elements are kept. -/
  grows : A.val ⊆ B.val
  /-- If the old set was a group, so is the new one. -/
  stable : Subgroup A.val → Subgroup B.val
  /-- Only old elements may belong to the prescribed meagre set. -/
  avoids : B.val ∩ M ⊆ A.val

/-- Add two generators while controlling the new elements of all
three nontrivial cosets. -/
theorem extend (A : Stage) {M : Set Branch} (hm : IsMeagre M)
    (P : Branch → Branch → Prop)
    (hp : ∀ D : Set Branch, IsMeagre D →
      ∃ x y, P x y ∧ x ∉ D ∧ y ∉ D ∧ x ⊕ₙ y ∉ D) :
    ∃ B, Extension A M B ∧ (Subgroup A.val → ∃ x ∈ B.val, ∃ y ∈ B.val, P x y) := by
  let D := ⋃ z ∈ A.val, shift z ⁻¹' M
  have hd : IsMeagre D := isMeagre_biUnion A.property fun z _ ↦
    hm.preimage_of_isOpenMap (shift z).continuous (shift z).isOpenMap
  obtain ⟨x, y, he, hx, hy, hs⟩ := hp D hd
  have avoid {a z} (ha : a ∉ D) (hz : z ∈ A.val) : a ⊕ₙ z ∉ M := by
    rw [comm]
    exact fun h ↦ ha (mem_iUnion₂.mpr ⟨z, hz, h⟩)
  refine ⟨⟨adjoin (adjoin A.val x) y, adjoin_countable (adjoin_countable A.property x) y⟩,
    ⟨fun _ hz ↦ .inl (.inl hz), fun h ↦ (h.adjoin x).adjoin y, ?_⟩, ?_⟩
  · rintro t ⟨(ht | ⟨z, hz, rfl⟩) | ⟨t, ht | ⟨z, hz, rfl⟩, rfl⟩, hm⟩
    · exact ht
    · exact (avoid hx hz hm).elim
    · exact (avoid hy ht hm).elim
    rw [← assoc, comm y x] at hm
    exact (avoid hs hz hm).elim
  intro h
  exact ⟨x, .inl (.inr ⟨0, h.zero, zero_right x⟩), y,
    .inr ⟨0, .inl h.zero, zero_right y⟩, he⟩

/-- Code the prescribed branch and add a fresh pair on the shift
graph at each stage. -/
structure Step (A : Stage) (f : Branch) (M : Set Branch) (B : Stage) : Prop
    extends Extension A M B where
  /-- The target is attained when starting with a group. -/
  hits : Subgroup A.val → ∃ x ∈ B.val, ∃ y ∈ B.val, read x y = f
  /-- One new point and its shift are both included. -/
  graph : Subgroup A.val → ∃ x ∈ B.val, x ∉ A.val ∧ drop x ∈ B.val

theorem step (A : Stage) (f : Branch) {M : Set Branch} (hm : IsMeagre M) :
    ∃ B, Step A f M B := by
  obtain ⟨C, hc, hp⟩ := extend A hm (fun x y ↦ read x y = f) (fun _ ↦ pair f)
  have hs (D : Set Branch) (hd : IsMeagre D) :
      ∃ x y, (x ∉ A.val ∧ drop x = y) ∧ x ∉ D ∧ y ∉ D ∧ x ⊕ₙ y ∉ D := by
    have : PerfectSpace Branch := perfectSpace_pi_of_infinite
    obtain ⟨x, hx, hy, hz⟩ := shift_pair (hd.union (LuzinCH.isMeagre_of_countable A.property))
    exact ⟨x, drop x, ⟨fun h ↦ hx (.inr h), rfl⟩, fun h ↦ hx (.inl h),
      fun h ↦ hy (.inl h), fun h ↦ hz (.inl h)⟩
  obtain ⟨B, hb, hh⟩ := extend C hm _ hs
  refine ⟨B, ⟨hc.grows.trans hb.grows, fun h ↦ hb.stable (hc.stable h),
    fun _ h ↦ hc.avoids ⟨hb.avoids h, h.2⟩⟩, ?_, ?_⟩
  · intro h
    obtain ⟨x, hx, y, hy, he⟩ := hp h
    exact ⟨_, hb.grows hx, _, hb.grows hy, he⟩
  intro h
  obtain ⟨x, hx, _, hy, ha, rfl⟩ := hh (hc.stable h)
  exact ⟨x, hx, ha, hy⟩

/-- At a limit take the union, including the countable dense seed. -/
def before {a : OmegaOne} (P : Iio a → Stage) : Stage := by
  have := (OmegaOne.countable_Iio a).to_subtype
  exact ⟨seed ∪ ⋃ b, (P b).val, seed_countable.union (countable_iUnion fun _ ↦ (P _).property)⟩

/-- The complete list of forbidden sets up to and including a stage. -/
def forbidden (F : OmegaOne → ClosedNowhereDense Branch) (a : OmegaOne) : Set Branch :=
  ⋃ b ∈ Iic a, (F b).val

theorem meagre (F : OmegaOne → ClosedNowhereDense Branch) (a : OmegaOne) :
    IsMeagre (forbidden F a) :=
  isMeagre_biUnion (OmegaOne.countable_Iic a) fun _ _ ↦ (F _).property.2.isMeagre

/-- Run the recursion along the first uncountable ordinal. -/
theorem chain (F : OmegaOne → ClosedNowhereDense Branch) (g : OmegaOne → Branch) :
    ∃ R : OmegaOne → Stage, ∀ a,
      Step (before fun b : Iio a ↦ R b) (g a) (forbidden F a) (R a) := by
  let R : OmegaOne → Stage := wellFounded_lt.fix fun a P ↦
    (step (before fun b : Iio a ↦ P b b.property) (g a) (meagre F a)).choose
  refine ⟨R, fun a ↦ ?_⟩
  have he : R a = (step (before fun b : Iio a ↦ R b) (g a) (meagre F a)).choose :=
    WellFounded.fix_eq _ _ _
  rw [he]
  exact (step _ _ (meagre F a)).choose_spec

end TopologyByExample.NodecOrbit
