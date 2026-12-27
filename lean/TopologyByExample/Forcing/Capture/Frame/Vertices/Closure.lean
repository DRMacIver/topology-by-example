/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Plan
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Closing a diamond guess under witnesses

Two uses of the regularity of the first uncountable ordinal suffice. For each
stage one may bound countably many witnesses by a single ordinal. The ordinals
closed under the resulting choices contain a club, on which we take a correct
diamond guess.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {I A m : ZFSet.{u}}

/-- A finite power of a countable set is countable. -/
theorem countable_power (hm : m ∈ ZFSet.omega) (ha : A ∈ V) (hc : IsCountableIn V A) :
    IsCountableIn V (ZFSet.funs m A) :=
  isCountableIn_of_subset (funs_mem hm ha) (finSeqs_mem_of_mem ha)
    (fun _ h ↦ mem_finSeqs.mpr ⟨_, hm, ZFSet.mem_funs.mp h⟩) (countable_seqs ha hc)

/-- A common ordinal bound for countably many first-order requests. -/
theorem bound_requests (hi : I ∈ V) (hc : IsCountableIn V I) (hr : Definable2 V R)
    (h : ∀ i ∈ I, ∃ ξ ∈ aleph1In V, R i ξ) :
    ∃ β ∈ aleph1In V, ∀ i ∈ I, ∃ ξ ∈ β, R i ξ := by
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hi aleph1In_mem hr h
  have hs : ran f ⊆ aleph1In V := by
    intro ξ hξ
    obtain ⟨i, hi⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hf) hs
    (isCountableIn_ran hi hc hf hff)
  exact ⟨_, hβ, fun _ he ↦ ⟨_, hb _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff he⟩), h _ he⟩⟩

/-- Any total first-order relation on countable ordinals has a club of nonzero
ordinals closed under taking some witness. -/
theorem closed_requests (hr : Definable2 V R)
    (h : ∀ ξ ∈ aleph1In V, ∃ η ∈ aleph1In V, R ξ η) :
    ∃ C ∈ V, IsClubIn V C ∧ ∀ δ ∈ C, δ ≠ ∅ ∧ ∀ ξ ∈ δ, ∃ η ∈ δ, R ξ η := by
  have h1 := aleph1In_mem (M := V)
  have hd : Definable2 V fun z η ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In V,
      z = ZFSet.pair n ξ ∧ R ξ η := by zfdef [hr]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (prod_mem omega_mem h1) h1 hd
    fun z hz ↦ by
      obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨η, hη, h⟩ := h ξ hξ
      exact ⟨_, hη, _, hn, _, hξ, rfl, h⟩
  obtain ⟨hc, hc'⟩ := isClubIn_closedUnder_omega_prod hf hff
  obtain ⟨hl, hl'⟩ := isClubIn_limitPoints h1 (fun _ h ↦ h) not_isCountableIn_aleph1In
  refine ⟨_, inter_mem hc hl, isClubIn_inter hc hl hc' hl', fun δ hδ ↦ ?_⟩
  obtain ⟨hc, hl⟩ := ZFSet.mem_inter.mp hδ
  obtain ⟨hδ, h⟩ := ZFSet.mem_sep.mp hc
  refine ⟨(ZFSet.mem_sep.mp hl).2.1.2.1, fun ξ hξ ↦ ⟨_, h _ ZFSet.omega_zero _ hξ, ?_⟩⟩
  obtain ⟨n, -, η, -, he, h'⟩ := he _ (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.omega_zero, isOrdinal_aleph1In.isTransitive.mem_trans hξ hδ⟩)
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
  exact h'

namespace Plan

variable (b : Plan V)

/-- A correct guess of the given set of tuples, closed under witness selection. -/
theorem closedGuess (ha : A ∈ V) (hs : A ⊆ finSeqs (sacksP V)) (hr : Definable2 V R)
    (h : ∀ ξ ∈ aleph1In V, ∃ η ∈ aleph1In V, R ξ η) :
    ∃ δ ∈ aleph1In V, δ ≠ ∅ ∧ (∀ ξ ∈ δ, ∃ η ∈ δ, R ξ η) ∧
      ∀ d ∈ finSeqs (sacksP V), apply b.code d ∈ apply b.guess δ ↔
        d ∈ A ∧ apply b.code d ∈ δ := by
  have h1 := aleph1In_mem (M := V)
  have hv := b.code_mem
  have hd : Definable1 V fun x ↦ ∃ d ∈ A, apply b.code d = x := by zfdef
  have ha' := sep_mem_of_definable hd h1
  have ht := b.correct _ ((mem_powersetIn h1).mpr ⟨ha', ZFSet.sep_subset⟩)
  obtain ⟨C, hc, hc', h⟩ := closed_requests hr h
  obtain ⟨δ, he, hδ⟩ := ht.2 _ hc hc'
  obtain ⟨hδ', he⟩ := ZFSet.mem_sep.mp he
  refine ⟨_, hδ', (h _ hδ).1, (h _ hδ).2, fun d hD ↦ ?_⟩
  rw [he, ZFSet.mem_inter, ZFSet.mem_sep]
  refine ⟨fun ⟨⟨_, e, he, hh⟩, h⟩ ↦ ⟨?_, h⟩,
    fun ⟨h, h'⟩ ↦ ⟨⟨apply_mem_codomain b.inj.1 hD, d, h, rfl⟩, h'⟩⟩
  exact b.inj.apply_inj (hs he) hD hh ▸ he

end Plan

end TopologyByExample.Forcing.CaptureVertices
