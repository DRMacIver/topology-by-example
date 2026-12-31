/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.DenseEmbedding

/-!
# Extending maps from dense subspaces of extremally disconnected spaces

Every continuous map to a compact Hausdorff space extends.
In particular a self-homeomorphism of a dense subspace of an
extremally disconnected compactum extends to a self-homeomorphism
of the whole compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

variable {X Y : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]
  [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {S : Set X}

/-- A continuous map from a dense subspace of an extremally disconnected
space to a compact Hausdorff space has a continuous extension. -/
theorem continuous_extension (hd : Dense S) {f : S → Y} (hf : Continuous f) :
    Continuous (hd.extend f) := by
  refine hd.continuous_extend fun x ↦ ?_
  let F := comap (Subtype.val : S → X) (𝓝 x)
  have : F.NeBot := hd.comap_val_nhds_neBot x
  obtain ⟨z,hz⟩ := exists_clusterPt_of_compactSpace (map f F)
  have aux (y : Y) (hy : ClusterPt y (map f F)) {U : Set Y}
      (hu : IsOpen U) (he : y ∈ U) :
      ∃ V : Set X, IsOpen V ∧ Subtype.val ⁻¹' V = f ⁻¹' U ∧ x ∈ closure V := by
    obtain ⟨V,hv,h⟩ := isOpen_induced_iff.mp (hu.preimage hf)
    refine ⟨V,hv,h,mem_closure_iff_nhds.mpr fun W hw ↦ ?_⟩
    have hm := mapClusterPt_iff_frequently.mp (show MapClusterPt y F f from hy)
      U (hu.mem_nhds he)
    obtain ⟨t,ht,ht'⟩ := (hm.and_eventually (show ∀ᶠ t : S in F, t.val ∈ W from
      preimage_mem_comap hw)).exists
    exact ⟨t.val,ht',show t ∈ Subtype.val ⁻¹' V by rw [h]; exact ht⟩
  refine ⟨z,le_nhds_of_unique_clusterPt fun y hy ↦ by_contra fun hn ↦ ?_⟩
  obtain ⟨U,V,hu,hv,hU,hV,h⟩ := t2_separation hn
  obtain ⟨A,ha,he,hx⟩ := aux y hy hu hU
  obtain ⟨B,hb,hg,hx'⟩ := aux z hz hv hV
  have hg' : Disjoint A B := by
    refine disjoint_left.mpr fun w hw hw' ↦ ?_
    obtain ⟨t,ht,ht₁,ht₂⟩ := hd.exists_mem_open (ha.inter hb) ⟨w,hw,hw'⟩
    have h₁ : (⟨t,ht⟩ : S) ∈ Subtype.val ⁻¹' A := ht₁
    have h₂ : (⟨t,ht⟩ : S) ∈ Subtype.val ⁻¹' B := ht₂
    rw [he] at h₁
    rw [hg] at h₂
    exact disjoint_left.mp h h₁ h₂
  exact disjoint_left.mp
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hg' ha hb) hx hx'

/-- Every continuous map from a dense subspace of an extremally disconnected space to a
compact Hausdorff space is the restriction of a continuous map on the whole space. -/
theorem exists_continuous_extension (hd : Dense S) {f : S → Y} (hf : Continuous f) :
    ∃ g : X → Y, Continuous g ∧ ∀ x : S, g x = f x :=
  ⟨hd.extend f,continuous_extension hd hf,hd.extend_eq hf⟩

/-- Extend a self-homeomorphism of a dense subspace by extending both directions. -/
theorem extend_homeo [CompactSpace X] [T2Space X] (hd : Dense S) (e : S ≃ₜ S) :
    ∃ g : X ≃ₜ X, ∀ x : S, g x = (e x).val := by
  have hc := continuous_subtypeVal.comp e.continuous
  have hc' := continuous_subtypeVal.comp e.symm.continuous
  let f := hd.extend (Subtype.val ∘ e)
  let g := hd.extend (Subtype.val ∘ e.symm)
  have hf : Continuous f := continuous_extension hd hc
  have hg : Continuous g := continuous_extension hd hc'
  have he (x : S) : f x = (e x).val := hd.extend_eq hc x
  have he' (x : S) : g x = (e.symm x).val := hd.extend_eq hc' x
  have h₁ : g ∘ f = id := hd.denseRange_subtypeVal.equalizer (hg.comp hf)
    continuous_id (funext fun x ↦ by simp [he,he'])
  have h₂ : f ∘ g = id := hd.denseRange_subtypeVal.equalizer (hf.comp hg)
    continuous_id (funext fun x ↦ by simp [he,he'])
  exact ⟨⟨⟨f,g,congrFun h₁,congrFun h₂⟩,hf,hg⟩,he⟩

end TopologyByExample.SpreadClosure
