/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order

/-!
# Replacing a prefix of a condition

An arbitrary extension of a prefix can be attached to the original
tail. On the tail the local comparisons needed are reflexive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

open CapturePatterns

/-- The guides of two agreeing conditions agree. -/
theorem guide_agree {A : ZFSet.{u}} (h : Agree p q) : Agree (guide p A) (guide q A) := by
  intro k a b ha hb
  obtain ⟨-, ξ, hξ⟩ := pair_mem_guide.mp ha
  obtain ⟨-, η, hη⟩ := pair_mem_guide.mp hb
  exact (ZFSet.pair_inj.mp (h k _ _ hξ hη)).1

/-- Agreeing conditions have a valid union. -/
theorem Valid.join (hp : C.Valid i p) (hq : C.Valid i q) (h : Agree p q) :
    C.Valid i (p ∪ q) := by
  refine ⟨union_mem hp.mem hq.mem, fun _ hz ↦ (ZFSet.mem_union.mp hz).elim
    (fun hz ↦ hp.sub hz) (fun hz ↦ hq.sub hz),
    ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hp.fn.1 z) (hq.fn.1 z), ?_⟩, ?_, ?_⟩
  · intro a b c hb hc
    rcases ZFSet.mem_union.mp hb with hb | hb <;> rcases ZFSet.mem_union.mp hc with hc | hc
    exacts [hp.fn.2 a b c hb hc, h a b c hb hc, h.symm a b c hb hc, hq.fn.2 a b c hb hc]
  · intro j hj
    obtain ⟨a, ha⟩ := mem_dom.mp hj
    exact (ZFSet.mem_union.mp ha).elim (fun ha ↦ hp.bound (mem_dom.mpr ⟨a, ha⟩))
      fun ha ↦ hq.bound (mem_dom.mpr ⟨a, ha⟩)
  · rw [guide_union]
    exact C.sys.union hp.pattern hq.pattern (guide_agree h)

/-- Replace the restriction to `j` by `q`, leaving entries outside `j` unchanged. -/
def splice (i j p q : ZFSet.{u}) := q ∪ restrict p (i \ j)

/-- The replaced prefix. -/
theorem splice_cut (hq : C.Valid j q) : restrict (splice i j p q) j = q := by
  ext z
  constructor
  · intro h
    obtain ⟨h, k, hk, a, rfl⟩ := mem_restrict.mp h
    exact (ZFSet.mem_union.mp h).resolve_right fun h ↦
      (ZFSet.mem_sdiff.mp (pair_mem_restrict.mp h).2).2 hk
  intro h
  obtain ⟨k, a, rfl⟩ := hq.fn.1 _ h
  exact pair_mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inl h), hq.bound (mem_dom.mpr ⟨_, h⟩)⟩

/-- The retained tail. -/
theorem splice_tail (hq : C.Valid j q) :
    restrict (splice i j p q) (i \ j) = restrict p (i \ j) := by
  ext z
  constructor
  · intro h
    obtain ⟨h, k, hk, a, rfl⟩ := mem_restrict.mp h
    exact (ZFSet.mem_union.mp h).resolve_left fun h ↦
      (ZFSet.mem_sdiff.mp hk).2 (hq.bound (mem_dom.mpr ⟨_, h⟩))
  intro h
  exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inr h), (mem_restrict.mp h).2⟩

/-- Replacing a prefix by any valid prefix yields a valid condition. -/
theorem Valid.splice (hp : C.Valid i p) (hq : C.Valid j q)
    (hi : i ∈ V) (hj : j ∈ V) (h : j ⊆ i) : C.Valid i (splice i j p q) := by
  refine (hq.mono h).join ((hp.cut (sdiff_mem hi hj)).mono
    fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1) ?_
  intro k a b ha hb
  exact ((ZFSet.mem_sdiff.mp (pair_mem_restrict.mp hb).2).2
    (hq.bound (mem_dom.mpr ⟨_, ha⟩))).elim

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)
include I J

/-- Comparing two conditions at the smaller cut also compares them at the larger cut. -/
theorem lift_le (h : j ⊆ i) (hpq : J.poset.Le p q) : I.poset.Le p q := by
  obtain ⟨hp, hq, he⟩ := J.le_iff.mp hpq
  exact I.le_iff.mpr ⟨hp.mono h, hq.mono h, he⟩

/-- Ordinal restriction preserves comparisons. -/
theorem cut_le (hpq : I.poset.Le p q) : J.poset.Le (restrict p j) (restrict q j) := by
  obtain ⟨hp, hq, he⟩ := I.le_iff.mp hpq
  exact J.le_iff.mpr ⟨hp.cut J.mem, hq.cut J.mem, he.cut hp.fn hq.fn J.ord⟩

/-- A condition extends its prefix. -/
theorem le_cut (h : j ⊆ i) (hp : C.Valid i p) : I.poset.Le p (restrict p j) :=
  I.le_of_subset hp ((hp.cut J.mem).mono h) fun _ hz ↦ (mem_restrict.mp hz).1

/-- Checking extension on a prefix suffices if the old tail is included. -/
theorem le_of_cut (hp : C.Valid i p) (hq : C.Valid i q)
    (hl : J.poset.Le (restrict p j) (restrict q j)) (ht : restrict q (i \ j) ⊆ p) :
    I.poset.Le p q := by
  have h' := (J.le_iff.mp hl).2.2
  have ht' (k : ZFSet.{u}) (hk : k ∈ dom q) (hj : k ∉ j) : ZFSet.pair k (apply q k) ∈ p :=
    ht (pair_mem_restrict.mpr ⟨pair_apply_mem hq.fn hk, ZFSet.mem_sdiff.mpr ⟨hq.bound hk, hj⟩⟩)
  have hdom : dom q ⊆ dom p := by
    intro k hk
    by_cases hj : k ∈ j
    · have hkj := h'.1 (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩ : k ∈
          dom (restrict q j))
      rw [dom_restrict] at hkj
      exact (ZFSet.mem_inter.mp hkj).1
    exact mem_dom.mpr ⟨_, ht' k hk hj⟩
  refine I.le_iff.mpr ⟨hp, hq, hdom, ?_⟩
  intro k hk
  by_cases hj : k ∈ j
  · have hc := h'.2 k (by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hk, hj⟩)
    rw [apply_restrict hp.fn (hdom hk) hj, apply_restrict hq.fn hk hj,
      restrict_twice (J.ord.isTransitive k hj)] at hc
    exact hc
  rw [apply_eq_of_mem hp.fn (ht' k hk hj)]
  exact (I.laws k (hq.bound hk)).refl (hp.cut (trans I.mem (hq.bound hk))) (hq.entry hk)

/-- Strengthening a prefix while keeping the same tail strengthens the condition. -/
theorem splice_le (h : j ⊆ i) (hp : C.Valid i p) (hl : J.poset.Le q (restrict p j)) :
    I.poset.Le (splice i j p q) p := by
  have hq := J.mem_iff.mp hl.mem_left
  exact I.le_of_cut J (hp.splice hq I.mem J.mem h) hp (by rw [splice_cut hq]; exact hl)
    fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)

/-- A stronger prefix is compatible with the original condition. -/
theorem restriction_compat (h : j ⊆ i) (hp : C.Valid i p)
    (hl : J.poset.Le q (restrict p j)) : I.poset.Compat q p := by
  have hq := J.mem_iff.mp hl.mem_left
  have hr := hp.splice hq I.mem J.mem h
  exact ⟨_, I.mem_iff.mpr hr, I.le_of_subset hr (hq.mono h)
    (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)), I.splice_le J h hp hl⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
