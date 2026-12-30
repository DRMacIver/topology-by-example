/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersComplete
public import TopologyByExample.Theorems.Subspaces.CorsonKernel
import Mathlib.Topology.Ultrafilter

/-!
# A Corson compactification from a clopen base

Use the characteristic functions of all basic sets as coordinates. Ultrafilters
on the space represent the points of the closure. The support of such a point
consists exactly of the basic sets belonging to its ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.LabelledCylinders

universe u

/-- A clopen base meeting each ultrafilter in at most countably many members gives a
dense embedding into a Corson compactum. -/
theorem compactification_of_basis {X : Type u} [TopologicalSpace X] [T0Space X]
    {B : Set (Set X)} (hb : IsTopologicalBasis B) (hc : ∀ U ∈ B, IsClopen U)
    (h : ∀ F : Ultrafilter X, {U ∈ B | U ∈ F}.Countable) :
    ∃ (K : Type u) (_ : TopologicalSpace K), CorsonCompactSpace K ∧
      ∃ f : X → K, IsEmbedding f ∧ DenseRange f := by
  classical
  let e : X → B → ℝ := fun x U ↦ U.val.indicator (fun _ ↦ 1) x
  have he : Continuous e := continuous_pi fun U ↦
    (hc _ U.property).continuous_indicator continuous_const
  have htest (U : B) (x : X) : e x U ≠ 0 ↔ x ∈ U.val := by
    by_cases hx : x ∈ U.val <;> simp [e, hx]
  have hemb : IsEmbedding e := by
    refine IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun x ↦
      le_antisymm (tendsto_iff_comap.mp (he.tendsto x)) fun V hv ↦ ?_)
    obtain ⟨U, hu, hx, huv⟩ := hb.mem_nhds_iff.mp hv
    let i : B := ⟨U, hu⟩
    refine mem_comap.mpr ⟨{p | p i ≠ 0}, (isOpen_ne_fun
      (continuous_apply i) (continuous_const (y := (0 : ℝ)))).mem_nhds
        ((htest i x).mpr hx), fun y hy ↦ huv ((htest i y).mp hy)⟩
  let K := closure (range e)
  have hk : IsCompact K := by
    have hu := isCompact_univ_pi (s := fun _ : B ↦ Icc (0 : ℝ) 1)
      (fun _ ↦ isCompact_Icc)
    refine hu.of_isClosed_subset isClosed_closure (closure_minimal ?_ hu.isClosed)
    rintro _ ⟨x, rfl⟩ U _
    by_cases hx : x ∈ U.val <;> simp [e, hx]
  have hsupport (p : K) : {U : B | p.val U ≠ 0}.Countable := by
    have hm : MapClusterPt p.val ⊤ e := by
      rw [MapClusterPt, Filter.map_top, ← mem_closure_iff_clusterPt]
      exact p.property
    obtain ⟨F, -, hf⟩ := mapClusterPt_iff_ultrafilter.mp hm
    apply ((h F).preimage (Subtype.val_injective (p := (· ∈ B)))).mono
    intro U hu
    refine ⟨U.property, ?_⟩
    have ho : IsOpen {q : B → ℝ | q U ≠ 0} :=
      isOpen_ne_fun (continuous_apply U) (continuous_const (y := (0 : ℝ)))
    exact mem_of_superset (hf (ho.mem_nhds hu)) fun x hx ↦ (htest U x).mp hx
  let f := Set.codRestrict e K (fun x ↦ subset_closure (mem_range_self x))
  refine ⟨K, inferInstance, ⟨isCompact_iff_compactSpace.mp hk, inferInstance, B,
    Subtype.val, IsEmbedding.subtypeVal, hsupport⟩, f, hemb.codRestrict _ _, fun p ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.isInducing.closure_eq_preimage_closure_image, ← range_comp]
  exact p.property

variable {ι : Type} [Infinite ι]

/-- The labelled cylinder space admits a Corson compactification. -/
theorem corson_compactification (ι : Type) [Infinite ι] :
    ∃ (K : Type) (_ : TopologicalSpace K), CorsonCompactSpace K ∧
      ∃ f : Space ι → K, IsEmbedding f ∧ DenseRange f := by
  refine compactification_of_basis isTopologicalBasis ?_ fun F ↦ ?_
  · rintro _ ⟨x, n, rfl⟩
    exact isClopen_basic x n
  by_cases h : ∃ x, (F : Filter (Space ι)) ≤ 𝓝 x
  · obtain ⟨x, hx⟩ := h
    apply (basis_countable x).mono
    rintro _ ⟨⟨y, n, rfl⟩, hm⟩
    refine ⟨⟨y, n, rfl⟩, ?_⟩
    by_contra h'
    obtain ⟨_, ht⟩ := Filter.nonempty_of_mem (Filter.inter_mem hm
      (hx ((isClopen_basic y n).isClosed.isOpen_compl.mem_nhds h')))
    exact ht.2 ht.1
  exact (basis_finite F (not_exists.mp h)).countable

/-- Every subspace of a Corson compactum is a D-space. -/
theorem vanDouwenDSpace : VanDouwenDSpace (Space ι) := by
  obtain ⟨_, _, _, _, he, -⟩ := corson_compactification ι
  exact Subspaces.dSpace_of_corsonCompact he

end TopologyByExample.LabelledCylinders
