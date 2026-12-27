/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives
public import TopologyByExample.Forcing.Capture.Iteration.Pure.ProjectedDecision

/-!
# Reading a product event after one remaining pattern

A pattern covering the deciding antichain suffices. In particular, any
generic filter on the prefix sees the positive slice or the negative
slice, without any genericity over the remaining assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Iter

variable {G : Set ZFSet.{u}} {I : C.Iter f i}

/-- Read a product event under a fixed remaining pattern. -/
def slice (I : C.Iter f i) (y T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ At E (ZFSet.pair p y) t) I.poset.P T

/-- The slice has exactly the expected witnesses. -/
theorem at_slice (I : C.Iter f i) :
    At (I.slice y T E) p t ↔ p ∈ I.poset.P ∧ t ∈ T ∧ At E (ZFSet.pair p y) t :=
  pair_mem_pairSep

/-- Slicing preserves openness. -/
theorem slice_code (I : C.Iter f i) (hy : y ∈ (C.sys.tail I.mem).P) (hT : T ∈ V)
    (hE : Code I.augmented T E) : Code I.poset T (I.slice y T E) := by
  have hym := trans (C.sys.tail I.mem).P_mem hy
  have he := hE.mem
  exact Code.of_pred hT (by zfdef [def_at]) fun _ _ _ _ hl _ _ h ↦
    hE.down (prodPoset_le_iff.mpr ⟨hl, .refl hy⟩) h

/-- A covering slice or its complementary slice is met by any prefix generic. -/
theorem Decision.slices (D : I.Decision E t A) (hG : IsGeneric I.poset G)
    (hy : y ∈ (C.sys.tail I.mem).P) (hd : Spans (ran A) y)
    (hT : T ∈ V) (ht : t ∈ T) (hE : Code I.augmented T E) :
    Happens (I.slice y T E) G t ∨ Happens (I.slice y T (opposite I.augmented T E)) G t := by
  obtain ⟨p, hp, w, ha, hw⟩ := D.hit_span hy hd hG
  have hpw := D.max.1.1 ha
  have hp' := hG.subset hp
  have hl : I.augmented.Le (ZFSet.pair p y) (ZFSet.pair p w) :=
    prodPoset_le_iff.mpr ⟨.refl hp', System.le_iff.mpr ⟨hy, (ZFSet.pair_mem_prod.mp hpw).2, hw⟩⟩
  rcases D.verdict _ ha with h | h
  · exact .inl ⟨p, hp, I.at_slice.mpr ⟨hp', ht, hE.down hl h⟩⟩
  exact .inr ⟨p, hp, I.at_slice.mpr ⟨hp', ht,
    (opposite_code _ hT hE.mem).down hl (at_opposite.mpr ⟨hpw, ht, h⟩)⟩⟩

/-- Forcing a slice forces the event with the remaining pattern. -/
theorem forces_of_slice (I : C.Iter f i) (hE : Code I.augmented T E)
    (h : CaptureEvents.Forces I.poset (I.slice y T E) p t) :
    CaptureEvents.Forces I.augmented E (ZFSet.pair p y) t := by
  intro q hq hl
  obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨hl, hw'⟩ := prodPoset_le_iff.mp hl
  obtain ⟨v, hv, hvu, ha⟩ := h _ hu hl
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hv, hw⟩, prodPoset_le_iff.mpr ⟨hvu, .refl hw⟩,
    hE.down (prodPoset_le_iff.mpr ⟨.refl hv, hw'⟩) (I.at_slice.mp ha).2.2⟩

/-- A slice covering a deciding antichain gives exactly the supported conditions. -/
theorem Decision.supported_slice (D : I.Decision E t A) (hs : IsFunction s)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s) (hd : Spans (ran A) y)
    (hE : Code I.augmented T E) (ht : t ∈ T) :
    I.Supported s E p t ↔ CaptureEvents.Forces I.poset (I.slice y T E) p t := by
  refine ⟨fun h q hq hl ↦ ?_, fun h ↦ ⟨y, hy, hys, I.forces_of_slice hE h⟩⟩
  obtain ⟨r, hr, hrq, u, -, w, hw, ha, hw', hru⟩ := D.predense hy hd hq
  have hpos := D.positive hs h ⟨r, hr, hrq.trans hl, hru⟩ ha (fun _ h ↦ hys (hw' h))
  exact ⟨r, hr, hrq, I.at_slice.mpr ⟨hr, ht,
    hE.down (prodPoset_le_iff.mpr ⟨hru, System.le_iff.mpr ⟨hy, hw, hw'⟩⟩) hpos⟩⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
