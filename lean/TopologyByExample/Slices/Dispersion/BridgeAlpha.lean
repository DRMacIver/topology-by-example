/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Slices.Dispersion.Alpha

/-!
# Amalgamating converging sets across a bridge

A trace on a factor missing the limit is finite. On a factor containing the limit
we can amalgamate the infinite traces by the α₁ property. Joining the two answers
loses only finitely many points of each input.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open Pilot

private theorem alpha_finite (h : AlphaOne X) (x : X) (s : ℕ → Set X)
    (hc : ∀ n, (s n).Countable) (hs : ∀ n, ∀ U ∈ 𝓝 x, (s n \ U).Finite) :
    ∃ A, (∀ U ∈ 𝓝 x, (A \ U).Finite) ∧ ∀ n, (s n \ A).Finite := by
  classical
  by_cases hf : ∀ n, (s n).Finite
  · exact ⟨∅, by simp, by simpa using hf⟩
  obtain ⟨m, hm⟩ := not_forall.mp hf
  let k (n : ℕ) := if (s n).Finite then m else n
  have hi (n : ℕ) : (s (k n)).Infinite := by
    unfold k
    split
    · exact hm
    · exact ‹¬(s n).Finite›
  obtain ⟨A, -, -, -, ha, ht⟩ := h x (s ∘ k)
    fun n ↦ ⟨hc _, hi n, hs _⟩
  refine ⟨A, ha, fun n ↦ ?_⟩
  by_cases hn : (s n).Finite
  · exact hn.subset sdiff_subset
  simpa only [k, Function.comp_apply, ite_eq_right hn] using ht n

private theorem alpha_trace {i : X → Y} {r : Y → X} (hi : IsClosedEmbedding i)
    (hr : Continuous r) (he : Function.LeftInverse r i) (h : AlphaOne X)
    (y : Y) (s : ℕ → Set Y) (hc : ∀ n, (s n).Countable)
    (hs : ∀ n, ∀ U ∈ 𝓝 y, (s n \ U).Finite) :
    ∃ A, (∀ U ∈ 𝓝 y, (A \ U).Finite) ∧ ∀ n, ((s n ∩ range i) \ A).Finite := by
  by_cases hy : y ∈ range i
  · obtain ⟨x, rfl⟩ := hy
    have ht (n : ℕ) (U : Set X) (hu : U ∈ 𝓝 x) : (i ⁻¹' s n \ U).Finite := by
      have hv := hr.continuousAt (x := i x) |>.preimage_mem_nhds
        (show U ∈ 𝓝 (r (i x)) by rwa [he x])
      refine ((hs n _ hv).preimage hi.injective.injOn).subset fun z hz ↦ ?_
      exact ⟨hz.1, fun h ↦ hz.2 (he z ▸ show r (i z) ∈ U from h)⟩
    obtain ⟨A, ha, hn⟩ := alpha_finite h x (fun n ↦ i ⁻¹' s n)
      (fun n ↦ (hc n).preimage hi.injective) ht
    refine ⟨i '' A, fun U hu ↦ ?_, fun n ↦ ?_⟩
    · refine ((ha _ (hi.continuous.continuousAt.preimage_mem_nhds hu)).image i).subset ?_
      rintro _ ⟨⟨z, hz, rfl⟩, hne⟩
      exact ⟨z, ⟨hz, hne⟩, rfl⟩
    · refine ((hn n).image i).subset ?_
      rintro _ ⟨⟨hz, ⟨z, rfl⟩⟩, hne⟩
      exact ⟨z, ⟨hz, fun h ↦ hne (mem_image_of_mem _ h)⟩, rfl⟩
  refine ⟨∅, by simp, fun n ↦ ?_⟩
  exact (hs n _ (hi.isClosed_range.isOpen_compl.mem_nhds hy)).subset
    fun z hz ↦ ⟨hz.1.1, fun h ↦ h hz.1.2⟩

private theorem alpha_subspace {i : X → Y} {r : Y → X} (hi : Continuous i)
    (hr : Continuous r) (he : Function.LeftInverse r i) (h : AlphaOne Y) : AlphaOne X := by
  intro x s hs
  obtain ⟨A, ha, hc, hin, ht, hn⟩ := h (i x) (fun n ↦ i '' s n) (by
    refine fun n ↦ ⟨(hs n).1.image _, (hs n).2.1.image he.injective.injOn, fun U hu ↦ ?_⟩
    refine (((hs n).2.2 _ (hi.continuousAt.preimage_mem_nhds hu)).image i).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hne⟩
    exact ⟨z, ⟨hz, hne⟩, rfl⟩)
  refine ⟨i ⁻¹' A, ?_, hc.preimage he.injective, ?_, fun U hu ↦ ?_, fun n ↦ ?_⟩
  · intro z hz
    obtain ⟨n, w, hw, heq⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨n, he.injective heq ▸ hw⟩
  · refine fun hf ↦ hin ((hf.image i).subset ?_)
    intro z hz
    obtain ⟨n, w, _, rfl⟩ := mem_iUnion.mp (ha hz)
    exact ⟨w, hz, rfl⟩
  · have hv := hr.continuousAt (x := i x) |>.preimage_mem_nhds
      (show U ∈ 𝓝 (r (i x)) by rwa [he x])
    refine ((ht _ hv).preimage he.injective.injOn).subset fun z hz ↦ ?_
    exact ⟨hz.1, fun h ↦ hz.2 (he z ▸ show r (i z) ∈ U from h)⟩
  · exact ((hn n).preimage he.injective.injOn).subset fun z hz ↦
      ⟨mem_image_of_mem _ hz.1, hz.2⟩

/-- The closed-point wedge has α₁ iff both summands have α₁. -/
theorem wedge_alpha_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    AlphaOne (WedgeAt X Y a b) ↔ AlphaOne X ∧ AlphaOne Y := by
  constructor
  · exact fun h ↦ ⟨alpha_subspace WedgeAt.continuous_inl continuous_retractLeft retractLeft_inl h,
      alpha_subspace WedgeAt.continuous_inr continuous_retractRight retractRight_inr h⟩
  rintro ⟨hl, hr⟩ z s hs
  obtain ⟨A, hA, hA'⟩ := alpha_trace (isClosedEmbedding_inl hb) continuous_retractLeft
    retractLeft_inl hl z s (fun n ↦ (hs n).1) (fun n ↦ (hs n).2.2)
  obtain ⟨B, hB, hB'⟩ := alpha_trace (isClosedEmbedding_inr ha) continuous_retractRight
    retractRight_inr hr z s (fun n ↦ (hs n).1) (fun n ↦ (hs n).2.2)
  let D := (⋃ n, s n) ∩ (A ∪ B)
  have hfin (n : ℕ) : (s n \ D).Finite := by
    refine ((hA' n).union (hB' n)).subset ?_
    rintro w ⟨hw, hw'⟩
    have hn : w ∉ A ∪ B := fun h ↦ hw' ⟨mem_iUnion.mpr ⟨n, hw⟩, h⟩
    have hm : w ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ w)
    rcases hm with h | h
    · exact Or.inl ⟨⟨hw, h⟩, fun e ↦ hn (Or.inl e)⟩
    · exact Or.inr ⟨⟨hw, h⟩, fun e ↦ hn (Or.inr e)⟩
  refine ⟨D, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ((hs 0).2.1.sdiff (hfin 0)).mono ?_, fun U hu ↦ ?_, hfin⟩
  · exact fun _ hz ↦ by_contra fun h ↦ hz.2 ⟨hz.1, h⟩
  · refine ((hA U hu).union (hB U hu)).subset ?_
    rintro w ⟨⟨_, h | h⟩, hn⟩
    · exact Or.inl ⟨h, hn⟩
    · exact Or.inr ⟨h, hn⟩

/-- A bridge has α₁ iff its two factors do. -/
theorem alpha_iff (ha : IsClosed ({a} : Set X)) (hb : IsClosed ({b} : Set Y)) :
    AlphaOne (Space a b) ↔ AlphaOne X ∧ AlphaOne Y :=
  distribute (alphaOne_of_firstCountable (X := I)) (wedge_alpha_iff ha isClosed_singleton)
    (wedge_alpha_iff hb isClosed_singleton) (wedge_alpha_iff (closed_tip ha) (closed_tip hb))

end TopologyByExample.PilotBridge
