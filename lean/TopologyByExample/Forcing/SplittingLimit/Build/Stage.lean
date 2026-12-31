/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Agreement

/-!
# One stage with all its scheduled requirements

At level a add the fixed table, both readings of the tree code, the sequence of
ranks and the designated perfect subset when applicable. The resulting state is
recorded through level a+1. The tests still refer to level a and are unchanged
by the addition of a register entry at rank a.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- All the tests scheduled at level a using table D and code c. -/
structure Tests (V : Set ZFSet.{u}) [TransitiveModel V] (a H J D c N : ZFSet.{u}) : Prop where
  fixed : Logged V H J a D N
  select : fst c ∈ a → Selected V H J a (fst c) (snd c) N
  trace : fst c ∈ a → Traced V H a (fst c) (snd c) N
  recur : Returning V H J a c N

/-- The table of levels of a state. -/
abbrev treeOf (S : ZFSet.{u}) := low S

/-- The designated perfect sets of the state. -/
abbrev registry (S : ZFSet.{u}) := high S

/-- All requests recorded so far. -/
abbrev requestsOf (S : ZFSet.{u}) := pin S

/-- All witness records activated so far. -/
abbrev rowsOf (S : ZFSet.{u}) := book S

/-- A state through height a. -/
structure State (V : Set ZFSet.{u}) [TransitiveModel V] (a S : ZFSet.{u}) : Prop where
  code : S = pack (treeOf S) (registry S) (requestsOf S) (rowsOf S)
  work : Working V a (treeOf S) (requestsOf S) (rowsOf S)
  reg : Register V a (treeOf S) (requestsOf S) (registry S)

/-- Extension from a state of height a. -/
structure Continues (a S S' : ZFSet.{u}) : Prop where
  agree : Agreement a (treeOf S) (registry S) (treeOf S') (registry S')
  requests : requestsOf S ⊆ requestsOf S'
  rows : rowsOf S ⊆ rowsOf S'

/-- The tasks met in passing from a to a+1. -/
structure Done (V : Set ZFSet.{u}) [TransitiveModel V] (a D c S : ZFSet.{u}) : Prop where
  split : SplitTask (treeOf S) a c
  listed : Listed V (treeOf S) (registry S) a c
  tests : Tests V a (treeOf S) (registry S) D c (requestsOf S)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b H H' R Q J J' D c N M S S' S'' : ZFSet.{u}}

theorem Tests.mono (h : Tests V a H J D c N) (hs : N ⊆ M) : Tests V a H J D c M :=
  ⟨h.fixed.mono hs, fun hb ↦ (h.select hb).mono hs, fun hb ↦ (h.trace hb).mono hs,
    h.recur.mono hs⟩

theorem Tests.copy (h : Tests V a H J D c N) (ha : a.IsOrdinal)
    (he : Agreement a H J H' J') (hj : J ∈ V) (hj' : J' ∈ V) :
    Tests V a H' J' D c N :=
  ⟨h.fixed.copy he (last a) (fun _ h ↦ h),
    fun hb ↦ (h.select hb).copy he (before_last hb) (ha.subset_of_mem hb),
    fun hb ↦ (h.trace hb).copy he (before_last hb), h.recur.copy he hj hj'⟩

theorem log_tests (h : Working V a H Q R) (hr : Register V a H Q J) (hd : D ∈ V) (hc : c ∈ V) :
    ∃ N, Addition V a H R N ∧ Tests V a H J D c N := by
  obtain ⟨P, hp, hl⟩ := log_fixed h hr hd
  obtain ⟨L, hL, ht⟩ := log_return h hr c
  have hu := hp.union hL
  by_cases hb : fst c ∈ a
  · obtain ⟨X, hx, hs⟩ := log_tree h hr (before_last hb) (snd_mem hc)
    obtain ⟨Y, hy, he⟩ := log_trace h (before_last hb) (snd_mem hc)
    refine ⟨_, hu.union (hx.union hy), hl.mono ?_, fun _ ↦ hs.mono ?_,
      fun _ ↦ he.mono ?_, ht.mono ?_⟩
    · exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))
    · exact fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))
    · exact fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))
  exact ⟨_, hu, hl.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)), fun h ↦ (hb h).elim,
    fun h ↦ (hb h).elim, ht.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

theorem state_pack (h : Working V a H Q R) (hr : Register V a H Q J) :
    State V a (pack H J Q R) := by
  constructor <;> simp only [treeOf, registry, requestsOf, rowsOf,
    low_pack, high_pack, pin_pack, book_pack]
  · exact h
  exact hr

theorem State.mem (h : State V a S) : S ∈ V := by
  rw [h.code]
  exact pack_mem h.work.frame.mem h.reg.mem h.work.qm h.work.act.mem

theorem Continues.refl (a S : ZFSet.{u}) : Continues a S S :=
  ⟨.refl _ _ _, fun _ h ↦ h, fun _ h ↦ h⟩

theorem Continues.trans (h : Continues a S S') (h' : Continues b S' S'')
    (hl : a ⊆ b) (hl' : insert a a ⊆ insert b b) : Continues a S S'' :=
  ⟨h.agree.trans h'.agree hl hl', fun _ hm ↦ h'.requests (h.requests hm),
    fun _ hm ↦ h'.rows (h.rows hm)⟩

theorem State.step (h : State V a S) (hd : D ∈ V) (hc : c ∈ V) :
    ∃ S', State V (insert a a) S' ∧ Continues a S S' ∧ Done V a D c S' := by
  obtain ⟨s, hs, hsplit⟩ := pick_split h.work.frame c
  obtain ⟨N, J', hn, hr, ho, hp, hlist⟩ := log_plate h.work h.reg hc
  obtain ⟨M, hm, ht⟩ := log_tests h.work h.reg hd hc
  have hu := hn.union hm
  obtain ⟨H', R', hw, he, hsub, hf⟩ := h.work.next hs hu.mem hu.count hu.fresh
  have hreg := hr.copy (Q' := requestsOf S ∪ (N ∪ M)) (by
    intro q hq
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hq).imp_right
      (fun hn ↦ ZFSet.mem_union.mpr (.inl hn)))) he
  have hg : Agreement a (treeOf S) (registry S) H' J' := ⟨he, ho, hp⟩
  have hlist' := hlist.copy (Agreement.mk he (fun _ h ↦ h) (fun _ h _ ↦ h))
  refine ⟨_, state_pack hw hreg, ?_, ?_⟩
  · constructor <;> simp only [treeOf, registry, requestsOf, rowsOf,
      low_pack, high_pack, pin_pack, book_pack]
    · exact hg
    · exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    exact hsub
  constructor <;> simp only [treeOf, registry, requestsOf,
    low_pack, high_pack, pin_pack]
  · exact hsplit H' he hf
  · exact hlist'
  exact (ht.copy h.work.frame.ord hg h.reg.mem hr.mem).mono
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h))))

end TopologyByExample.Forcing.SplittingLimit.Build
