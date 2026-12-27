/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BasicHomogeneity
public import Mathlib.Analysis.LocallyConvex.Bounded

/-!
# Basic homogeneity of groups and locally bounded vector spaces

It suffices to shrink one open neighbourhood of one point into any other
neighbourhood by homeomorphisms fixing the point, provided the space is
homogeneous. For a locally bounded vector space the shrinking maps are
scalar multiplications, and translations give homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Banach.BasicallyHomogeneous

/-- A shrinking criterion at a single point of a homogeneous space. -/
theorem of_shrinking {X : Type*} [TopologicalSpace X] (x₀ : X)
    (hh : ∀ x : X, ∃ e : X ≃ₜ X, e x₀ = x) {U : Set X}
    (ho : IsOpen U) (hu : x₀ ∈ U)
    (hs : ∀ W ∈ 𝓝 x₀, ∃ e : X ≃ₜ X, e x₀ = x₀ ∧ MapsTo e U W) :
    BasicallyHomogeneous X := by
  refine of_open ho fun x W hW hx ↦ ?_
  obtain ⟨g, hg⟩ := hh x
  obtain ⟨f, hf, hsub⟩ := hs (g ⁻¹' W) ((hW.preimage g.continuous).mem_nhds
    (show g x₀ ∈ W from hg.symm ▸ hx))
  let e := f.trans g
  have he : e x₀ = x := by rw [Homeomorph.trans_apply, hf, hg]
  refine ⟨e.symm, (e.symm_apply_eq.mpr he.symm).symm ▸ hu, ?_⟩
  rw [e.preimage_symm]
  exact image_subset_iff.mpr hsub

/-- A group is basically homogeneous if one identity neighbourhood can be
shrunk into every other one by maps fixing the identity. -/
@[to_additive /-- An additive group is basically homogeneous if one zero neighbourhood can
be shrunk into every other one by maps fixing zero. -/]
theorem of_group {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {U : Set G} (hu : U ∈ 𝓝 (1 : G))
    (hs : ∀ W ∈ 𝓝 (1 : G), ∃ e : G ≃ₜ G, e 1 = 1 ∧ MapsTo e U W) :
    BasicallyHomogeneous G := by
  refine of_shrinking 1 (fun x ↦ ⟨Homeomorph.mulLeft x, mul_one x⟩)
    isOpen_interior (mem_interior_iff_mem_nhds.mpr hu) (fun W hW ↦ ?_)
  obtain ⟨e, he, ht⟩ := hs W hW
  exact ⟨e, he, ht.mono_left interior_subset⟩

/-- Any vector space with a von Neumann bounded neighbourhood of zero is
basically homogeneous over a nontrivially normed field. -/
theorem of_bounded_nhds {𝕜 E : Type*} [NontriviallyNormedField 𝕜]
    [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E] [IsTopologicalAddGroup E]
    [ContinuousConstSMul 𝕜 E] {U : Set E} (hu : U ∈ 𝓝 (0 : E))
    (hb : Bornology.IsVonNBounded 𝕜 U) : BasicallyHomogeneous E := by
  refine of_addGroup hu fun W hW ↦ ?_
  obtain ⟨c, hc, hn⟩ := ((hb hW).eventually_nhdsNE_zero.and eventually_mem_nhdsWithin).exists
  exact ⟨Homeomorph.smulOfNeZero c hn, show c • (0 : E) = 0 from smul_zero c, hc⟩

/-- Every seminormed space over a nontrivially normed field is basically homogeneous. -/
theorem of_seminormed (𝕜 E : Type*) [NontriviallyNormedField 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E] : BasicallyHomogeneous E :=
  of_bounded_nhds (Metric.ball_mem_nhds 0 zero_lt_one) (NormedSpace.isVonNBounded_ball 𝕜 E 1)

end TopologyByExample.Banach.BasicallyHomogeneous
