/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Positive
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable rectangular representations

A Borel set agrees with a countable union of rectangles on all sufficiently
late distinct tuples. Use the same threshold for the deciding rectangles
and for the joint meeting theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {m A I Y : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable family of requests for countable subsets can be met by subsets
of a single countable set. -/
theorem witness_union (hi : I ∈ V) (hc : IsCountableIn V I) (hy : Y ∈ V)
    (hr : Definable2 V R)
    (h : ∀ i ∈ I, ∃ D ∈ V, D ⊆ Y ∧ IsCountableIn V D ∧ R i D) :
    ∃ C ∈ V, C ⊆ Y ∧ IsCountableIn V C ∧ ∀ i ∈ I, ∃ D ∈ V, D ⊆ C ∧ R i D := by
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hi (cntSubsetsIn_mem hy) hr
    fun i hii ↦ by
      obtain ⟨D, hd, hs, hc, h⟩ := h i hii
      exact ⟨D, (mem_cntSubsetsIn hy).mpr ⟨hd, hs, hc⟩, h⟩
  have hv {D} (hd : D ∈ ran f) : D ∈ V ∧ D ⊆ Y ∧ IsCountableIn V D := by
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hff).mp hd
    exact (mem_cntSubsetsIn hy).mp (apply_mem_codomain hff hi)
  refine ⟨_, sUnion_mem (ran_mem hf), fun y he ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (isCountableIn_ran hi hc hf hff)
      (fun _ hd ↦ (hv hd).2.2), fun i hi ↦ ?_⟩
  · obtain ⟨D, hd, h⟩ := ZFSet.mem_sUnion.mp he
    exact (hv hd).2.1 h
  have hd := mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hi⟩
  exact ⟨_, (hv hd).1, fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hd, h⟩, h i hi⟩

/-- A family of rectangles representing a test on late tuples. -/
def Represents (c : Construction V) (m A E β : ZFSet.{u}) : Prop :=
  ∀ t, Late c m β t → (t ∈ A ↔ ∃ p ∈ E, On m t p)

/-- Every Borel subset of a power of the vertex set admits an eventual countable
rectangular representation. -/
theorem represent (c : Construction V) (hm : m ∈ ZFSet.omega) (ha : A ∈ borel V c.X m) :
    ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc m c.J d) ∧
      ∃ β ∈ aleph1In V, Represents c m A E β := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hv
  have hav := trans (borel_mem _ c.mem_X _ hv) ha
  let N := neg (tuples V c.X (zfNat l)) A
  have hn : N ∈ V := neg_mem _ ht _ hav
  have hd : Definable1 V fun q ↦ Ensures c (zfNat l) q A ∨ Ensures c (zfNat l) q N := by
    zfdef [def_ensures c hv]
  obtain ⟨D, hd, hc, hd', α, hα, h⟩ := cover_dense c hm
    (c.forest.mem_power.mp (c.forest.power l).one_mem_P) hd
    fun _ hp _ ↦ resolved c hm ha _ hp
  have hr : Definable2 V fun q ξ ↦ Inside c (zfNat l) q A ξ ∨ Inside c (zfNat l) q N ξ := by
    zfdef [def_inside c hv]
  obtain ⟨β, hβ, h'⟩ := exists_countable_bound hd hc hr fun _ hd ↦ by
    rcases (hd' _ hd).2 with ⟨ξ, hξ, h⟩ | ⟨ξ, hξ, h⟩
    · exact ⟨_, hξ, .inl h⟩
    exact ⟨_, hξ, .inr h⟩
  obtain ⟨δ, hδ, h₁, h₂⟩ := exists_mem_aleph1In_above hα hβ
  have hE : Definable1 V fun q ↦ Inside c (zfNat l) q A δ := by
    have hdv := trans aleph1In_mem hδ
    zfdef [def_inside c hv]
  have he := sep_mem_of_definable hE hd
  refine ⟨_, he, isCountableIn_of_subset he hd ZFSet.sep_subset hc,
    fun _ h ↦ (hd' _ (ZFSet.mem_sep.mp h).1).1, _, hδ, fun t ht ↦ ⟨fun ha ↦ ?_, ?_⟩⟩
  · obtain ⟨d, hd, ho⟩ := h t (ht.earlier (sub_stage hδ h₁)) (on_full c l t)
    obtain ⟨ξ, hξ, hh⟩ := h' d hd
    have hle := sub_stage hδ (sub_stage hδ h₂ hξ)
    rcases hh with hh | hh
    · exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hh.later hle⟩, ho⟩
    exact ((mem_neg.mp (hh.later hle _ ht ho)).2 ha).elim
  rintro ⟨q, hq, ho⟩
  exact (ZFSet.mem_sep.mp hq).2 _ ht ho

end TopologyByExample.Forcing.CaptureTraces
