/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Successively exposing nondiscrete subspaces

Each open set in the sequence adds a nondiscrete subspace outside
the earlier open sets. In a Hausdorff space the exact criterion for
such a sequence is that infinitely many points be nonisolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Control

/-- Each successive open set adds a nondiscrete subspace. -/
def OpenLayers (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ ∀ i, ¬IsDiscrete (W i \ ⋃ j < i, W j)

variable {X : Type*} [TopologicalSpace X]

/-- A nondiscrete subspace contains a point in the closure of the rest. -/
theorem not_discrete_iff {S : Set X} :
    ¬IsDiscrete S ↔ ∃ x ∈ S, x ∈ closure (S \ {x}) := by
  rw [isDiscrete_iff_nhdsNE]
  push Not
  simp only [mem_closure_iff_clusterPt, ← accPt_principal_iff_clusterPt, AccPt, neBot_iff]

/-- Accumulation points of the whole space are the nonisolated points. -/
theorem derived_univ :
    derivedSet (univ : Set X) = {x | ¬IsOpen ({x} : Set X)} := by
  ext x
  rw [mem_derivedSet, accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt,
    ← compl_eq_univ_sdiff, closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
  refine not_congr ⟨fun h ↦ isOpen_iff_mem_nhds.mpr ?_, fun h ↦ h.mem_nhds rfl⟩
  rintro _ rfl
  exact h

/-- Distinct layers yield distinct nonisolated points. -/
theorem OpenLayers.infinite (h : OpenLayers X) :
    {x : X | ¬IsOpen ({x} : Set X)}.Infinite := by
  obtain ⟨W, -, hn⟩ := h
  choose x hx hc using fun i ↦ not_discrete_iff.mp (hn i)
  have ne {i j : ℕ} (hij : i < j) : x i ≠ x j :=
    fun he ↦ (hx j).2 (mem_iUnion₂.mpr ⟨i, hij, he ▸ (hx i).1⟩)
  have hi : Injective x := fun _ _ he ↦ le_antisymm
    (le_of_not_gt fun h ↦ ne h he.symm) (le_of_not_gt fun h ↦ ne h he)
  rw [← derived_univ]
  refine (infinite_range_of_injective hi).mono ?_
  rintro _ ⟨i, rfl⟩
  rw [mem_derivedSet, accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt]
  exact closure_mono (sdiff_subset_sdiff (subset_univ _) Subset.rfl) (hc i)

private theorem not_discrete_inter {F U : Set X} {x : X} (hf : IsClosed F)
    (hx : x ∈ derivedSet F) (hu : U ∈ 𝓝 x) : ¬ IsDiscrete (U ∩ F) := by
  have hm := (derivedSet_subset_closure _).trans hf.closure_subset hx
  refine not_discrete_iff.mpr ⟨x, ⟨mem_of_mem_nhds hu, hm⟩, mem_closure_iff_nhds.mpr ?_⟩
  intro V hv
  rw [mem_derivedSet, accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt] at hx
  obtain ⟨z, ⟨hz, hz'⟩, h, hne⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hv hu)
  exact ⟨z, hz, ⟨hz', h⟩, hne⟩

private theorem step [T2Space X] {F : Set X} (hf : IsClosed F)
    (hi : (derivedSet F).Infinite) :
    ∃ U, IsOpen U ∧ ¬IsDiscrete (U ∩ F) ∧ (derivedSet (F \ U)).Infinite := by
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨y, hy, hn⟩ := (hi.sdiff (finite_singleton x)).nonempty
  obtain ⟨V, U, hv, hu, hyv, hxu, hd⟩ := t2_separation (show y ≠ x from hn)
  by_cases h : (derivedSet (F \ U)).Infinite
  · exact ⟨U, hu, not_discrete_inter hf hx (hu.mem_nhds hxu), h⟩
  refine ⟨V, hv, not_discrete_inter hf hy (hv.mem_nhds hyv), fun h' ↦ ?_⟩
  have he : F = (F \ U) ∪ (F \ V) := by
    refine Subset.antisymm (fun z hz ↦ ?_) (union_subset sdiff_subset sdiff_subset)
    by_cases hm : z ∈ V
    · exact .inl ⟨hz, disjoint_left.mp hd hm⟩
    exact .inr ⟨hz, hm⟩
  exact hi ((congrArg derivedSet he).trans (derivedSet_union _ _) ▸
    (not_infinite.mp h).union h')

/-- In a Hausdorff space with infinitely many nonisolated points, at each
stage we can select an open set and retain infinitely many accumulation
points in its closed complement. -/
theorem openLayers_of_infinite [T2Space X] (h : {x : X | ¬IsOpen ({x} : Set X)}.Infinite) :
    OpenLayers X := by
  rw [← derived_univ] at h
  let R := {F : Set X // IsClosed F ∧ (derivedSet F).Infinite}
  choose U ho hd hr using fun F : R ↦ step F.property.1 F.property.2
  let next (F : R) : R := ⟨F.val \ U F, F.property.1.inter (ho F).isClosed_compl, hr F⟩
  let F : ℕ → R := Nat.rec ⟨univ, isClosed_univ, h⟩ (fun _ ↦ next)
  let W (n : ℕ) := U (F n)
  have he (n : ℕ) : (F n).val = (⋃ i < n, W i)ᶜ := by
    induction n with
    | zero => exact (by simp : (univ : Set X) = (⋃ i < 0, W i)ᶜ)
    | succ n ih =>
      change (F n).val \ W n = _
      rw [ih, biUnion_lt_succ, compl_union]
      rfl
  refine ⟨W, fun n ↦ ho _, fun n ↦ ?_⟩
  rw [Set.sdiff_eq, ← he]
  exact hd (F n)

end TopologyByExample.Alpha.Control
