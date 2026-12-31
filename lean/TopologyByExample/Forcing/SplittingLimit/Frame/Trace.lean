/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Bounded

/-!
# Evaluating decisions in a generic trace

On indices below the height, the trace sees every forced bit, and it decides every
finite cylinder on these indices. It also decides whether a given row is pinned or
fresh and whether that row is a point of the level at the height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel PPointLimit PartitionTight FarRelationRows

/-- The part of a generic filter in a submodel. -/
structure Trace {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) (K g : ZFSet.{u}) :
    Prop where
  mem : g ∈ V
  sub : ∀ p ∈ g, p ∈ K ∧ p ∈ P.P
  up : ∀ p ∈ g, ∀ q ∈ K, P.Le p q → q ∈ g
  dir : ∀ p ∈ g, ∀ q ∈ g, ∃ r ∈ g, P.Le r p ∧ P.Le r q
  meets : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ p ∈ D, p ∈ g

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K g p r s i j k t U : ZFSet.{u}} (h : Frame H J P R θ K) (hg : Trace P K g)

include hg

theorem Trace.finite {α : Type*} {S : Set α} (hf : S.Finite) (hp : p ∈ g)
    {A : α → ZFSet.{u} → Prop} (hm : ∀ x ∈ S, ∀ q r, P.Le r q → A x q → A x r)
    (he : ∀ x ∈ S, ∃ q ∈ g, A x q) : ∃ r ∈ g, P.Le r p ∧ ∀ x ∈ S, A x r := by
  induction S, hf using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, .refl (hg.sub _ hp).2, fun _ h ↦ h.elim⟩
  | @insert x S _ _ ih =>
    obtain ⟨q, hq, hqp, hh⟩ := ih (fun y hy ↦ hm y (.inr hy)) (fun y hy ↦ he y (.inr hy))
    obtain ⟨s, hs, hx⟩ := he x (.inl rfl)
    obtain ⟨r, hr, hrq, hrs⟩ := hg.dir _ hq _ hs
    refine ⟨r, hr, hrq.trans hqp, ?_⟩
    rintro y (rfl | hy)
    · exact hm _ (.inl rfl) _ _ hrs hx
    exact hm _ (.inr hy) _ _ hrq (hh y hy)

theorem Trace.off (hp : p ∈ g) (hf : Off P R p i k) : ¬ Bit g R i k := by
  rintro ⟨s, hs, hsr⟩
  obtain ⟨r, hr, hrp, hrs⟩ := hg.dir _ hp _ hs
  exact hf r (hg.sub _ hr).2 hrp ⟨s, (hg.sub _ hs).2, hrs, hsr⟩

include h

theorem exists_trace : ∃ p, p ∈ g := by
  obtain ⟨p, _, hp⟩ := hg.meets _ h.conditions (fun _ hx ↦ hx) fun p hp ↦ ⟨p, hp, .refl hp⟩
  exact ⟨p, hp⟩

theorem mark_bit (hp : p ∈ g) (hi : i ∈ K) (hk : k ∈ K)
    (hm : Marked P R p i k) : Bit g R i k := by
  have hpK := (hg.sub _ hp).1
  have hne := h.nonempty
  obtain ⟨s, hs, _, hl, he⟩ := bounded_pick h.model h.conditions
    (A := fun s ↦ P.Le p s ∧ ZFSet.pair s (ZFSet.pair i k) ∈ R)
    (by unfold ForcingPoset.Le; bdef hne [h.order, h.matrix]) hm
  exact ⟨s, hg.up p hp s hs hl, he⟩

theorem trace_decides (hi : i ∈ K) (hk : k ∈ K) :
    ∃ p ∈ g, Marked P R p i k ∨ Off P R p i k := by
  have hp := BTerm.var h.nonempty 0
  have hd := sep_mem_model h.model h.conditions
    (R := fun p ↦ Marked P R p i k ∨ Off P R p i k)
    (.or (h.marked hp (.const hi) (.const hk)) (h.off hp (.const hi) (.const hk)))
  obtain ⟨p, hpd, hp⟩ := hg.meets _ hd ZFSet.sep_subset fun q hq ↦ by
    obtain ⟨r, hr, hl, hh⟩ := decide hq R i k
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, hh⟩, hl⟩
  exact ⟨p, hp, (ZFSet.mem_sep.mp hpd).2⟩

theorem on_bit (hp : p ∈ g) (hi : i ∈ K) (hk : k ∈ K) (hon : On P R p i k) : Bit g R i k := by
  obtain ⟨r, hr, hm | ho⟩ := h.trace_decides hg hi hk
  · exact h.mark_bit hg hr hi hk hm
  obtain ⟨s, hs, hsp, hsr⟩ := hg.dir _ hp _ hr
  exact (hon s (hg.sub _ hs).2 hsp (ho.mono hsr)).elim

theorem trace_sign (hi : i ∈ K) (hk : k ∈ K) :
    ∃ p ∈ g, (Bit g R i k → On P R p i k) ∧ (¬ Bit g R i k → Off P R p i k) := by
  obtain ⟨p, hp, hm | ho⟩ := h.trace_decides hg hi hk
  · exact ⟨p, hp, fun _ ↦ hm.on, fun hn ↦ (hn (h.mark_bit hg hp hi hk hm)).elim⟩
  exact ⟨p, hp, fun hh ↦ (hg.off hp ho hh).elim, fun _ ↦ ho⟩

theorem trace_classifies (hi : i ∈ K) :
    ∃ p ∈ g, Pinned P R p i ∨ Fresh P R p i := by
  have hp := BTerm.var h.nonempty 0
  have hd := sep_mem_model h.model h.conditions (R := fun p ↦ Pinned P R p i ∨ Fresh P R p i)
    (.or (h.pinned hp (.const hi)) (h.fresh hp (.const hi)))
  obtain ⟨p, hpd, hp⟩ := hg.meets _ hd ZFSet.sep_subset fun q hq ↦ by
    obtain ⟨r, hr, hl, hh⟩ := classify hq R i
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, hh⟩, hl⟩
  exact ⟨p, hp, (ZFSet.mem_sep.mp hpd).2⟩

theorem trace_hits (hi : i ∈ Model.height V K) (hu : U ∈ basic V (Model.height V K)) :
    Hits (readRow (Model.height V K) g R i) U ↔ ∃ p ∈ g, Fixes P R p i U := by
  have ha := trans aleph1In_mem h.model.height_mem
  have hs := basic_support ha hu
  have hiK := (ZFSet.mem_inter.mp hi).1
  have hu' := basic_of_level h.model.height_mem hu
  rw [hits_iff_bit hu]
  constructor
  · intro hh
    obtain ⟨p, hp⟩ := h.exists_trace hg
    obtain ⟨r, hr, _, hfix⟩ := hg.finite (finite_of_mem_finSubsetsIn ha (mem_basic hu).2.1) hp
      (A := fun k r ↦ (k ∈ snd U → On P R r i k) ∧ (k ∉ snd U → Off P R r i k))
      (fun _ _ _ _ hl h ↦ ⟨fun h' ↦ (h.1 h').mono hl, fun h' ↦ (h.2 h').mono hl⟩)
      fun k hk ↦ by
        have hk' := hs hk
        obtain ⟨q, hq, hy, hn⟩ := h.trace_sign hg hiK (ZFSet.mem_inter.mp hk').1
        exact ⟨q, hq, fun h ↦ hy (mem_readRow.mp ((hh _ hk).mpr h)).2,
          fun h' ↦ hn fun hb ↦ h' ((hh _ hk).mp (mem_readRow.mpr ⟨hk', hb⟩))⟩
    exact ⟨r, hr, (fixes_iff hu').mpr hfix⟩
  rintro ⟨p, hp, hfix⟩ k hk
  have hf := (fixes_iff hu').mp hfix k hk
  rw [mem_readRow, and_iff_right (hs hk)]
  exact ⟨fun hb ↦ Classical.byContradiction fun hn ↦ hg.off hp (hf.2 hn) hb,
    fun hh ↦ h.on_bit hg hp hiK (ZFSet.mem_inter.mp (hs hk)).1 (hf.1 hh)⟩

theorem trace_apart (hi : i ∈ Model.height V K) (hj : j ∈ Model.height V K)
    (he : readRow (Model.height V K) g R i ≠ readRow (Model.height V K) g R j) :
    ∃ p ∈ g, Apart P R p i j := by
  obtain ⟨k, hk, hd⟩ : ∃ k ∈ Model.height V K, ¬ (Bit g R i k ↔ Bit g R j k) := by
    by_contra! h'
    exact he (ZFSet.ext fun k ↦ mem_readRow.trans
      ((and_congr_right (h' k)).trans mem_readRow.symm))
  have hkK := (ZFSet.mem_inter.mp hk).1
  obtain ⟨p, hp, hy, hn⟩ := h.trace_sign hg (ZFSet.mem_inter.mp hi).1 hkK
  obtain ⟨q, hq, hy', hn'⟩ := h.trace_sign hg (ZFSet.mem_inter.mp hj).1 hkK
  obtain ⟨r, hr, hrp, hrq⟩ := hg.dir _ hp _ hq
  refine ⟨r, hr, k, (ZFSet.mem_inter.mp hk).2, ?_⟩
  by_cases h : Bit g R i k
  · have hj' : ¬ Bit g R j k := fun h' ↦ hd (iff_of_true h h')
    exact .inl ⟨(hy h).mono hrp, (hn' hj').mono hrq⟩
  have hj' : Bit g R j k := Classical.byContradiction fun h' ↦ hd (iff_of_false h h')
  exact .inr ⟨(hn h).mono hrp, (hy' hj').mono hrq⟩

end TopologyByExample.Forcing.SplittingLimit.Frame
