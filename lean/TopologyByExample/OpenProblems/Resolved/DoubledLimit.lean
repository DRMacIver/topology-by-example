/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.ExtremallyDisconnected

/-!
# An extremally disconnected space with a doubled limit

Take a convergent sequence with two limits, and add countably many isolated points in such a way
that a nonempty open set of the sequence space is completed by the members of a fixed free
ultrafilter on the isolated points. The result is extremally disconnected, since an open set is
either closed or dense in the sequence space. It is totally disconnected and has a sequence
with two limits.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubledLimit

open FrontierMined

/-- The points: isolated points, the terms of a sequence, and its two limits. -/
inductive Pt
  /-- Isolated points. -/
  | iso (n : ℕ)
  /-- The terms of the sequence. -/
  | term (n : ℕ)
  /-- The two limits. -/
  | limit (b : Bool)

open Pt

instance : TopologicalSpace Pt where
  IsOpen W := (∀ p ∈ W, (∃ n, p = iso n) ∨ {n | iso n ∈ W} ∈ hyperfilter ℕ) ∧
    ∀ b, limit b ∈ W → ∀ᶠ n in atTop, term n ∈ W
  isOpen_univ := ⟨fun _ _ ↦ .inr univ_mem, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun p hp ↦ ?_, fun b hb ↦ (hU.2 b hb.1).and (hV.2 b hb.2)⟩
    rcases hU.1 p hp.1 with h | h
    · exact .inl h
    · rcases hV.1 p hp.2 with h' | h'
      · exact .inl h'
      · exact .inr (inter_mem h h')
  isOpen_sUnion S hS := by
    refine ⟨fun p ⟨U, hU, hp⟩ ↦ ?_, fun b ⟨U, hU, hb⟩ ↦
      ((hS U hU).2 b hb).mono fun n hn ↦ ⟨U, hU, hn⟩⟩
    exact ((hS U hU).1 p hp).imp_right fun h ↦ mem_of_superset h fun n hn ↦ ⟨U, hU, hn⟩

theorem isOpen_iff {W : Set Pt} : IsOpen W ↔
    (∀ p ∈ W, (∃ n, p = iso n) ∨ {n | iso n ∈ W} ∈ hyperfilter ℕ) ∧
      ∀ b, limit b ∈ W → ∀ᶠ n in atTop, term n ∈ W := Iff.rfl

theorem isOpen_of_mem {W : Set Pt} (h : {n | iso n ∈ W} ∈ hyperfilter ℕ)
    (h' : ∀ b, limit b ∈ W → ∀ᶠ n in atTop, term n ∈ W) : IsOpen W :=
  ⟨fun _ _ ↦ .inr h, h'⟩

instance : ExtremallyDisconnected Pt where
  open_closure W hW := by
    by_cases h : {n | iso n ∈ W} ∈ hyperfilter ℕ
    · have h1 (p : Pt) (hp : ∀ n, p ≠ iso n) : p ∈ closure W := by
        refine mem_closure_iff.mpr fun V hV hpV ↦ ?_
        have h2 := (hV.1 p hpV).resolve_left fun ⟨n, hn⟩ ↦ hp n hn
        obtain ⟨n, hn, hn'⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem h2 h)
        exact ⟨_, hn, hn'⟩
      exact isOpen_of_mem (mem_of_superset h fun n hn ↦ subset_closure hn)
        fun b _ ↦ Eventually.of_forall fun n ↦ h1 _ fun m ↦ by simp
    · have h1 (p : Pt) (hp : p ∈ W) : ∃ n, p = iso n := (hW.1 p hp).resolve_right h
      have h2 : IsClosed W := by
        refine isOpen_compl_iff.mp (isOpen_of_mem (Ultrafilter.compl_mem_iff_notMem.mpr h)
          fun b _ ↦ Eventually.of_forall fun n hn ↦ ?_)
        obtain ⟨m, hm⟩ := h1 _ hn
        exact absurd hm (by simp)
      rwa [h2.closure_eq]

private theorem isOpen_ne (p : Pt) : IsOpen {q | q ≠ p} := by
  refine isOpen_of_mem ?_ fun b _ ↦ ?_
  · refine mem_hyperfilter_of_finite_compl ?_
    refine Set.Subsingleton.finite fun a ha b hb ↦ ?_
    have ha' : iso a = p := not_not.mp ha
    have hb' : iso b = p := not_not.mp hb
    exact Pt.iso.inj (ha'.trans hb'.symm)
  · cases p with
    | term k =>
      filter_upwards [eventually_gt_atTop k] with n hn h
      exact hn.ne' (Pt.term.inj h)
    | _ => exact Eventually.of_forall fun n ↦ by simp

instance : TotallyDisconnectedSpace Pt where
  isTotallyDisconnected_univ S _ hS := by
    -- an isolated point is a component
    have h1 (n : ℕ) (hn : iso n ∈ S) : S ⊆ {iso n} := by
      refine hS.subset_isClopen ⟨isOpen_compl_iff.mp (isOpen_ne _), ?_⟩ ⟨_, hn, rfl⟩
      exact ⟨fun p hp ↦ .inl ⟨n, hp⟩, fun b hb ↦ absurd hb (by simp)⟩
    -- separate a point from the others when there are no isolated points
    have h2 (h : ∀ n, iso n ∉ S) (n : ℕ) (hn : term n ∈ S) : S ⊆ {term n} := by
      intro q hq
      by_contra hne
      obtain ⟨r, hr, hr', hr''⟩ := hS {q | q ≠ term n} {q | q = term n ∨ ∃ m, q = iso m}
        (isOpen_ne _) (isOpen_of_mem
          (mem_of_superset univ_mem fun m _ ↦ .inr ⟨m, rfl⟩) fun b hb ↦ absurd hb (by simp))
        (fun r _ ↦ (em (r = term n)).elim (fun h ↦ .inr (.inl h)) .inl) ⟨q, hq, hne⟩
        ⟨_, hn, .inl rfl⟩
      obtain rfl | ⟨m, rfl⟩ := hr''
      · exact hr' rfl
      · exact h m hr
    intro p hp q hq
    by_cases h : ∃ n, iso n ∈ S
    · obtain ⟨n, hn⟩ := h
      exact (h1 n hn hp).trans (h1 n hn hq).symm
    push Not at h
    by_cases h' : ∃ n, term n ∈ S
    · obtain ⟨n, hn⟩ := h'
      exact (h2 h n hn hp).trans (h2 h n hn hq).symm
    push Not at h'
    by_contra hne
    obtain ⟨r, hr, hr', hr''⟩ := hS {r | r ≠ p} {r | r ≠ q} (isOpen_ne _) (isOpen_ne _)
      (fun r _ ↦ (em (r = p)).elim (fun h ↦ .inr fun h' ↦ hne (h.symm.trans h')) .inl)
      ⟨q, hq, Ne.symm hne⟩ ⟨p, hp, hne⟩
    cases p with
    | iso n => exact h n hp
    | term n => exact h' n hp
    | limit a =>
      cases q with
      | iso n => exact h n hq
      | term n => exact h' n hq
      | limit b =>
        cases r with
        | iso n => exact h n hr
        | term n => exact h' n hr
        | limit c =>
          have h3 : c ≠ a := fun h ↦ hr' (congrArg limit h)
          have h4 : c ≠ b := fun h ↦ hr'' (congrArg limit h)
          have h5 : a ≠ b := fun h ↦ hne (congrArg limit h)
          clear hr hr' hr'' hp hq hne
          revert a b c
          decide

/-- There is an extremally disconnected, totally disconnected space with a sequence that has two
limits. -/
public theorem op10167 : Curated100Frontier10167 := by
  refine ⟨Pt, inferInstance, inferInstance, inferInstance, fun h ↦ ?_⟩
  have h1 (b : Bool) : Tendsto term atTop (𝓝 (limit b)) := by
    refine tendsto_nhds.mpr fun U hU hb ↦ hU.2 b hb
  have h2 := h.eq_of_tendsto (h1 true) (h1 false)
  simp at h2

end TopologyByExample.OpenProblems.Resolved.DoubledLimit
