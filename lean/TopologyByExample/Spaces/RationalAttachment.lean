/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Spaces.TinyBundle006
public import TopologyByExample.Spaces.TinyBundle012
public import TopologyByExample.Spaces.TinyBundle004

/-!
# Rational lines attached to Arens space

Attach a copy of the rational line by its origin to each point. A set is open exactly when
its traces on all the lines and on the original space are open. Hence sequential closedness
can be checked on these pieces, and there are no isolated points. To shrink an open set to a
clopen neighbourhood on the spine, first shrink its trace on the spine, then independently
choose a clopen neighbourhood of zero in each of the retained lines. Off the spine a single
clopen set avoiding zero suffices. The embedded spine precludes the Fréchet–Urysohn property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Arens space with a copy of the rational line attached at every point. -/
structure RationalAttachment where
  /-- The point of attachment. -/
  base : ArensSpace
  /-- Position on the line. -/
  coord : ℚ

namespace RationalAttachment

instance : Inhabited RationalAttachment := ⟨⟨default, 0⟩⟩

instance : Countable RationalAttachment :=
  Function.Injective.countable (f := fun p : RationalAttachment ↦ (p.base, p.coord))
    (by rintro ⟨a, b⟩ ⟨c, d⟩ h; simpa using h)

/-- The zero section. -/
def spine (x : ArensSpace) : RationalAttachment := ⟨x, 0⟩

/-- A rational line. -/
def fiber (x : ArensSpace) (q : ℚ) : RationalAttachment := ⟨x, q⟩

instance : TopologicalSpace RationalAttachment where
  IsOpen s := IsOpen (spine ⁻¹' s) ∧ ∀ x, IsOpen (fiber x ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun x ↦ (h.2 x).inter (k.2 x)⟩
  isOpen_sUnion s h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (h u hu).1
    · intro x
      rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (h u hu).2 x

private theorem op {s : Set RationalAttachment} :
    IsOpen s ↔ IsOpen (spine ⁻¹' s) ∧ ∀ x, IsOpen (fiber x ⁻¹' s) := Iff.rfl

private theorem closed {s : Set RationalAttachment} :
    IsClosed s ↔ IsClosed (spine ⁻¹' s) ∧ ∀ x, IsClosed (fiber x ⁻¹' s) := by
  simp only [← isOpen_compl_iff, op, preimage_compl]

private theorem cont : Continuous spine := continuous_def.2 fun _ h ↦ (op.mp h).1

instance : SequentialSpace RationalAttachment := by
  refine ⟨fun s hs ↦ closed.mpr ⟨(hs.preimage cont.seqContinuous).isClosed, fun x ↦ ?_⟩⟩
  have h : Continuous (fiber x) := continuous_def.2 fun _ hu ↦ (op.mp hu).2 x
  exact (hs.preimage h.seqContinuous).isClosed

/-- The original Arens space embeds by its zero section. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace RationalAttachment := by
  intro _
  have h : Continuous base := continuous_def.2 fun _ hu ↦
    op.mpr ⟨hu, fun x ↦ hu.preimage (continuous_const (y := x))⟩
  exact ArensSpace.not_frechetUrysohnSpace
    (IsInducing.of_comp cont h IsInducing.id).frechetUrysohnSpace

/-- Every point belongs to an embedded rational line. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint RationalAttachment := by
  rintro ⟨⟨⟨x, q⟩, h⟩⟩
  apply Rationals.not_hasIsolatedPoint
  refine ⟨q, ?_⟩
  simpa [fiber, preimage] using (op.mp h).2 x

instance : T1Space RationalAttachment := by
  have : ScatteredSpace ArensSpace := ArensSpace.scatteredSpace
  have : T1Space ArensSpace := inferInstance
  constructor
  rintro ⟨x, q⟩
  refine closed.mpr ⟨?_, fun y ↦ ?_⟩
  · by_cases h : q = 0
    · simp [spine, preimage, h]
    · simp [spine, preimage, Ne.symm h]
  · by_cases h : y = x
    · simp [fiber, preimage, h]
    · simp [fiber, preimage, h]

private theorem clopen {s : Set RationalAttachment} (h : IsClopen (spine ⁻¹' s))
    (k : ∀ x, IsClopen (fiber x ⁻¹' s)) : IsClopen s :=
  ⟨closed.mpr ⟨h.1, fun x ↦ (k x).1⟩, op.mpr ⟨h.2, fun x ↦ (k x).2⟩⟩

instance : ZeroDimensionalSpace RationalAttachment := by
  classical
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro ⟨x, q⟩ u hx hu
  obtain ⟨hs, hf⟩ := op.mp hu
  by_cases h : q = 0
  · subst q
    obtain ⟨v, hv, hxv, hsub⟩ := exists_isClopen_mem_of_isOpen hs (x := x) hx
    choose t ht h0 htu using fun y : v ↦
      exists_isClopen_mem_of_isOpen (hf y) (x := 0) (hsub y.property)
    let s : Set RationalAttachment := {p | ∃ hy : p.base ∈ v, p.coord ∈ t ⟨p.base, hy⟩}
    refine ⟨s, clopen ?_ ?_, ⟨hxv, h0 ⟨x, hxv⟩⟩, ?_⟩
    · have e : spine ⁻¹' s = v := Set.ext fun y ↦
        ⟨fun ⟨hy, _⟩ ↦ hy, fun hy ↦ ⟨hy, h0 ⟨y, hy⟩⟩⟩
      exact e.symm ▸ hv
    · intro y
      by_cases hy : y ∈ v
      · have e : fiber y ⁻¹' s = t ⟨y, hy⟩ := by
          ext q
          simp [s, fiber, hy]
        rw [e]
        exact ht ⟨y, hy⟩
      · simp [s, fiber, preimage, hy, isClopen_empty]
    · rintro ⟨y, r⟩ ⟨hy, hr⟩
      exact htu ⟨y, hy⟩ hr
  · obtain ⟨t, ht, hq, htu⟩ := exists_isClopen_mem_of_isOpen
      ((hf x).sdiff (isClosed_singleton (x := 0))) (x := q) ⟨hx, h⟩
    have hz : (0 : ℚ) ∉ t := fun h0 ↦ (htu h0).2 rfl
    let s : Set RationalAttachment := {p | p.base = x ∧ p.coord ∈ t}
    refine ⟨s, clopen ?_ ?_, ⟨rfl, hq⟩, ?_⟩
    · simp [s, spine, preimage, hz, isClopen_empty]
    · intro y
      by_cases hy : y = x
      · simpa [s, fiber, preimage, hy] using ht
      · simp [s, fiber, preimage, hy, isClopen_empty]
    · rintro ⟨y, r⟩ ⟨hy, hr⟩
      change y = x at hy
      subst y
      exact (htu hr).1

end RationalAttachment

end TopologyByExample
