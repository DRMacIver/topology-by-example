/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Lifting convergent sets through inducing maps

A single projected value can occur in many rows. Number the projected values and
keep value j only in the first j + 1 rows, except for values belonging to every
neighbourhood of the limit. This lifts both infinite and cofinite capture without
any bound on the fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {s : ℕ → Set X} {f : X → Y}

/-- If a set uses at most one point of each fibre, convergence of its image suffices. -/
theorem Converges.of_image_injOn {S : Set X} (h : Converges (f x) (f '' S))
    (hf : IsInducing f) (hi : InjOn f S) : Converges x S := by
  intro U hu
  rw [hf.nhds_eq_comap] at hu
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
  refine (finite_image_iff (hi.mono (sdiff_subset (t := U)))).mp ?_
  exact (h V hv).subset (image_subset_iff.mpr fun z hz ↦
    ⟨mem_image_of_mem _ hz.1, fun hm ↦ hz.2 (hsub hm)⟩)

/-- A convergent target set gives a single convergent set upstairs. In each row both
cofinite capture and infinite intersection lift, even for infinite fibres. -/
theorem Rows.lift_inducing (hs : Rows x s) (hf : IsInducing f)
    {A : Set Y} (ha : Converges (f x) A) :
    ∃ B, Converges x B ∧ ∀ i,
      ((f '' s i \ A).Finite → (s i \ B).Finite) ∧
      ((f '' s i ∩ A).Infinite → (s i ∩ B).Infinite) := by
  let K := {y | ∀ V ∈ 𝓝 (f x), y ∈ V}
  let D := f '' ⋃ i, s i
  have hc : D.Countable := (countable_iUnion fun i ↦ (hs i).1).image _
  obtain ⟨p, hp⟩ := countable_iff_exists_injOn.mp hc
  let F (i : ℕ) := {y ∈ D | p y < i}
  have hF (i) : (F i).Finite :=
    (finite_image_iff (hp.mono (show F i ⊆ D from fun _ h ↦ h.1))).mp
      ((finite_Iio i).subset (image_subset_iff.mpr fun _ h ↦ h.2))
  let B := f ⁻¹' K ∪ ⋃ i, {z ∈ s i | f z ∈ A ∧ i ≤ p (f z)}
  refine ⟨B, ?_, fun i ↦ ⟨?_, ?_⟩⟩
  · intro U hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp ((hf.nhds_eq_comap x) ▸ hu)
    have he (y : Y) : (⋃ j ∈ Iic (p y), s j \ U).Finite :=
      (finite_Iic _).biUnion fun j _ ↦ (hs j).2.2 U hu
    refine ((ha V hv).biUnion fun y _ ↦ he y).subset ?_
    rintro z ⟨hz | hz, hn⟩
    · exact (hn (hsub (hz V hv))).elim
    obtain ⟨j, hj, hm, hle⟩ := mem_iUnion.mp hz
    exact mem_iUnion₂.mpr ⟨f z, ⟨hm, fun h ↦ hn (hsub h)⟩,
      mem_iUnion₂.mpr ⟨j, hle, hj, hn⟩⟩
  · intro h
    have he (y : Y) (hy : y ∉ K) : {z ∈ s i | f z = y}.Finite := by
      change ¬∀ V ∈ 𝓝 (f x), y ∈ V at hy
      push Not at hy
      obtain ⟨V, hv, hn⟩ := hy
      exact ((hs i).2.2 _ (hf.continuous.continuousAt.preimage_mem_nhds hv)).subset
        fun z hz ↦ ⟨hz.1, fun h ↦ hn (hz.2 ▸ (show f z ∈ V from h))⟩
    refine (((h.union (hF i)).sdiff (t := K)).biUnion fun y hy ↦ he y hy.2).subset ?_
    intro z hz
    refine mem_iUnion₂.mpr ⟨f z, ⟨?_, fun h ↦ hz.2 (.inl h)⟩, hz.1, rfl⟩
    by_cases hm : f z ∈ A
    · exact .inr ⟨mem_image_of_mem _ (mem_iUnion.mpr ⟨i, hz.1⟩), lt_of_not_ge fun h ↦
        hz.2 (.inr (mem_iUnion.mpr ⟨i, hz.1, hm, h⟩))⟩
    exact .inl ⟨mem_image_of_mem _ hz.1, hm⟩
  intro h
  refine .of_image f ((h.sdiff (hF i)).mono ?_)
  rintro _ ⟨⟨⟨z, hz, rfl⟩, hm⟩, hn⟩
  have hle : i ≤ p (f z) := le_of_not_gt fun hlt ↦
    hn ⟨mem_image_of_mem _ (mem_iUnion.mpr ⟨i, hz⟩), hlt⟩
  exact ⟨z, ⟨hz, .inr (mem_iUnion.mpr ⟨i, hz, hm, hle⟩)⟩, rfl⟩

/-- Infinitely many finite row images already give the stronger conclusion. -/
theorem Rows.capture_of_finite_images (hs : Rows x s) (hf : IsInducing f)
    (hi : {i | (f '' s i).Finite}.Infinite) :
    ∃ B, Converges x B ∧ Captures s B .half := by
  obtain ⟨B, hb, he⟩ := hs.lift_inducing hf
    (show Converges (f x) ∅ from fun _ _ ↦ finite_empty.sdiff)
  exact ⟨B, hb, hi.mono fun i h ↦ (he i).1 (Set.Finite.sdiff h)⟩

end TopologyByExample.Alpha
