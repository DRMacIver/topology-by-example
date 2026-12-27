/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Decision
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches

/-!
# Projecting a product antichain after choosing a covering pattern

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d A X y v z : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G : Set ZFSet.{u}}

/-- Compatible prefix conditions and suffix patterns contained in a function
give compatible conditions in the augmented product. -/
theorem Iter.aug_compat (I : C.Iter f i) (hs : IsFunction s) (h : I.poset.Compat p q)
    (hw : w ∈ (C.sys.tail I.mem).P) (hz : z ∈ (C.sys.tail I.mem).P) (hws : w ⊆ s) (hzs : z ⊆ s) :
    I.augmented.Compat (ZFSet.pair p w) (ZFSet.pair q z) := by
  obtain ⟨u, hu, h₁, h₂⟩ := h
  obtain ⟨v, hv, h₃, h₄⟩ := (System.compat_iff hw hz).mpr
    (fun k m n h₁ h₂ ↦ hs.2 k m n (hws h₁) (hzs h₂))
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩, prodPoset_le_iff.mpr ⟨h₁, h₃⟩,
    prodPoset_le_iff.mpr ⟨h₂, h₄⟩⟩

namespace Iter

variable {I : C.Iter f i}

/-- A supported event cannot be refuted over a compatible prefix and the same pattern. -/
theorem Supported.not_refuted (h : I.Supported s E p t) (hs : IsFunction s)
    (hc : I.poset.Compat p q) (hw : w ∈ (C.sys.tail I.mem).P) (hws : w ⊆ s) :
    ¬ Refutes I.augmented E (ZFSet.pair q w) t := by
  obtain ⟨b, hb, hbs, hf⟩ := h
  obtain ⟨v, hv, h₁, h₂⟩ := I.aug_compat hs hc hb hw hbs hws
  obtain ⟨u, hu, hl, ha⟩ := hf _ hv h₁
  exact fun hr ↦ hr u hu (hl.trans h₂) ha

namespace Decision

variable (D : I.Decision E t A)
include D

/-- Two members on the same assigned pattern with compatible first coordinates coincide. -/
theorem unique (hs : IsFunction s) (hp : ZFSet.pair p w ∈ A) (hq : ZFSet.pair q z ∈ A)
    (hws : w ⊆ s) (hzs : z ⊆ s) (hc : I.poset.Compat p q) : ZFSet.pair p w = ZFSet.pair q z := by
  by_contra hn
  exact D.max.1.2 _ hp _ hq hn (I.aug_compat hs hc (ZFSet.pair_mem_prod.mp (D.max.1.1 hp)).2
    (ZFSet.pair_mem_prod.mp (D.max.1.1 hq)).2 hws hzs)

/-- A covering pattern extends the second coordinate of any antichain member compatible
with that pattern. -/
theorem covers (hy : y ∈ (C.sys.tail I.mem).P) (hd : Spans (ran A) y)
    (hp : ZFSet.pair p w ∈ A) (hc : (C.sys.tail I.mem).Compat y w) :
    (C.sys.tail I.mem).Le y w :=
  let hw := (ZFSet.pair_mem_prod.mp (D.max.1.1 hp)).2
  System.le_iff.mpr ⟨hy, hw, hd w (mem_ran.mpr ⟨p, hp⟩) ((System.compat_iff hy hw).mp hc)⟩

/-- Predensity on the first factor, using a single covering pattern. -/
theorem predense (hy : y ∈ (C.sys.tail I.mem).P) (hd : Spans (ran A) y)
    (hp : p ∈ I.poset.P) :
    ∃ q ∈ I.poset.P, I.poset.Le q p ∧ ∃ u ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
      ZFSet.pair u w ∈ A ∧ w ⊆ y ∧ I.poset.Le q u := by
  obtain ⟨a, ha, b, hb, h₁, h₂⟩ := D.max.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp, hy⟩)
  obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 ha)
  obtain ⟨q, hq, v, hv, rfl⟩ := ZFSet.mem_prod.mp hb
  obtain ⟨h₁, h₁'⟩ := prodPoset_le_iff.mp h₁
  obtain ⟨h₂, h₂'⟩ := prodPoset_le_iff.mp h₂
  exact ⟨q, hq, h₁, u, hu, w, hw, ha,
    (System.le_iff.mp (D.covers hy hd ha ⟨_, hv, h₁', h₂'⟩)).2.2, h₂⟩

/-- Any generic filter on the first factor meets the projected antichain. -/
theorem hit_span (hy : y ∈ (C.sys.tail I.mem).P) (hd : Spans (ran A) y)
    (hG : IsGeneric I.poset G) : ∃ u ∈ G, ∃ w, ZFSet.pair u w ∈ A ∧ w ⊆ y := by
  have hp := I.poset.P_mem
  have ht := (C.sys.tail I.mem).P_mem
  have ha := D.mem
  have hym := trans ht hy
  have h : Definable1 V (fun q ↦ ∃ u ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
      ZFSet.pair u w ∈ A ∧ w ⊆ y ∧ I.poset.Le q u) := by zfdef [definable_le I.poset]
  obtain ⟨q, hq, ⟨u, hu, w, -, haw, hw, hl⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem h
    (fun _ hp _ ↦ D.predense hy hd hp)
  exact ⟨u, hG.upward hq hu hl, w, haw, hw⟩

/-- The stronger covering hypothesis implies spanning. -/
theorem spans (hd : support (ran A) ⊆ dom y) : Spans (ran A) y :=
  spans_of_cover (fun _ hw ↦ C.sys.function (System.mem_poset.mp
    (ZFSet.pair_mem_prod.mp (D.max.1.1 (mem_ran.mp hw).choose_spec)).2).1)
    (fun _ hw _ h ↦ hd (mem_support.mpr ⟨_, hw, h⟩))

/-- Meeting the projected antichain from a pattern covering every member. -/
theorem hit (hy : y ∈ (C.sys.tail I.mem).P) (hd : support (ran A) ⊆ dom y)
    (hG : IsGeneric I.poset G) : ∃ u ∈ G, ∃ w, ZFSet.pair u w ∈ A ∧ w ⊆ y :=
  D.hit_span hy (D.spans hd) hG

/-- A deciding member compatible with a supported event must be positive. -/
theorem positive (hs : IsFunction s) (hp : I.Supported s E p t) (hc : I.poset.Compat p q)
    (ha : ZFSet.pair q w ∈ A) (hw : w ⊆ s) : At E (ZFSet.pair q w) t :=
  (D.verdict _ ha).resolve_right (hp.not_refuted hs hc (ZFSet.pair_mem_prod.mp (D.max.1.1 ha)).2 hw)

end Decision

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
