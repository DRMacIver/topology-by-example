/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.DualDiscrete
public import Mathlib.Topology.UniformSpace.CompactConvergence

/-!
# A determined compact group yields a small determining compact set in its quotients

Let `G` be a compact abelian group which is determined: for every dense subgroup `D'` of `G`,
restriction of characters from `G` to `D'` is a homeomorphism of character groups (with the
compact-open topologies). Let `f : G → K` be a continuous surjective homomorphism onto a
Hausdorff abelian group and `D` a dense subgroup of `K`. Then there are a compact set `X ⊆ D`
and a neighbourhood `U` of `1` in the circle such that the trivial character is the only
continuous character of `K` mapping `X` into `U`
(`exists_isCompact_forall_mapsTo_eq_one`).

The proof: the preimage `D' = f⁻¹(D)` is dense in `G` (`dense_comap_of_surjective`; the image
under `f` of the closure of `D'` is compact, hence closed, and contains `D`, so it is all of
`K`, and the closure of `D'` contains the kernel of `f`). The character group of the compact
group `G` is discrete, so, restriction to `D'` being an open bijection, the trivial character of
`D'` is isolated among the characters of `D'`. The compact-open topology on `C(D', Circle)` is
the topology of uniform convergence on compact sets, so there are a compact set `C ⊆ D'` and
`ε > 0` such that every character of `D'` that is `ε`-close to `1` on `C` is trivial. Then
`X = f(C)` and `U` the open ball of radius `ε` about `1` work: a character `χ` of `K` mapping
`X` into `U` gives a character `χ ∘ f` of `D'` that is trivial, hence trivial on the dense
set `D'` of `G`, hence trivial on `G`, and `χ` is trivial because `f` is surjective.

In the proof of Corollary 2.6 of D. Dikranjan and D. Shakhmatov, *Quasi-convex density and
determining subgroups of compact abelian groups*, J. Math. Anal. Appl. 363 (2010),
arXiv:0807.3846, this step is done with their Fact 1.8 (a continuous homomorphic image of a
determined compact abelian group is determined) and their Fact 1.6 (a subgroup determining a
compact abelian group contains a compact quasi-convexly dense set). The argument above does not
pass determinedness to the quotient; it works with the dense preimage `f⁻¹(D)` instead, and is
written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Topology Filter TopologyByExample.OpenProblems

/-- The preimage of a dense subgroup under a continuous surjective homomorphism from a compact
group to a Hausdorff group is dense. -/
theorem dense_comap_of_surjective {G K : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [Group K] [TopologicalSpace K] [T2Space K]
    (f : ContinuousMonoidHom G K) (hf : Function.Surjective f) (D : Subgroup K)
    (hD : Dense (D : Set K)) : Dense ((D.comap (f : G →* K) : Subgroup G) : Set G) := by
  set D' : Subgroup G := D.comap (f : G →* K)
  let H := D'.topologicalClosure
  have himg : IsClosed (f '' (H : Set G)) :=
    (D'.isClosed_topologicalClosure.isCompact.image f.continuous).isClosed
  have hDsub : (D : Set K) ⊆ f '' (H : Set G) := by
    intro d hd
    obtain ⟨g, rfl⟩ := hf d
    exact ⟨g, D'.le_topologicalClosure (Subgroup.mem_comap.2 hd), rfl⟩
  have huniv : f '' (H : Set G) = univ :=
    eq_univ_of_univ_subset (hD.closure_eq ▸ closure_minimal hDsub himg)
  intro g
  rw [← D'.topologicalClosure_coe]
  obtain ⟨h, hh, hfh⟩ : f g ∈ f '' (H : Set G) := huniv ▸ mem_univ _
  have hk : h⁻¹ * g ∈ D' := by
    refine Subgroup.mem_comap.2 ?_
    simp only [MonoidHom.coe_ofClass, map_mul, map_inv, hfh, inv_mul_cancel]
    exact D.one_mem
  have := H.mul_mem hh (D'.le_topologicalClosure hk)
  rwa [mul_inv_cancel_left] at this

/-- If `G` is a determined compact abelian group, `f : G → K` a continuous surjective
homomorphism onto a Hausdorff abelian group and `D` a dense subgroup of `K`, then some compact
`X ⊆ D` and some open neighbourhood `U` of `1` in the circle are such that the only continuous
character of `K` mapping `X` into `U` is the trivial one. -/
theorem exists_isCompact_forall_mapsTo_eq_one {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : Opit2Ch38To55.IsDeterminedAbelianGroup G) {K : Type} [CommGroup K]
    [TopologicalSpace K] [T2Space K] (f : ContinuousMonoidHom G K)
    (hf : Function.Surjective f) (D : Subgroup K) (hD : Dense (D : Set K)) :
    ∃ X : Set K, X ⊆ D ∧ IsCompact X ∧ ∃ U : Set Circle, IsOpen U ∧ (1 : Circle) ∈ U ∧
      ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X U → χ = 1 := by
  obtain ⟨hTG, -, hdet⟩ := hG
  set D' : Subgroup G := D.comap (f : G →* K)
  have hD' : Dense (D' : Set G) := dense_comap_of_surjective f hf D hD
  obtain ⟨-, -, hopen⟩ := hdet D' hD'
  have := discreteTopology_charDual_of_compactSpace G
  let tG : Opit2Ch38To55.CharDual G := ⟨1, fun x y => by simp⟩
  have ho := hopen {tG} (isOpen_discrete _)
  rw [image_singleton] at ho
  obtain ⟨W, hW, hWeq⟩ := isOpen_induced_iff.1 ho
  set e : C(D', Circle) := ⟨fun d => tG.val d.val, tG.val.continuous.comp continuous_subtypeVal⟩
  have he : e ∈ W := by
    have : (⟨e, fun x y => tG.property x.val y.val⟩ : Opit2Ch38To55.CharDual D') ∈
        Subtype.val ⁻¹' W := by
      rw [hWeq]
      rfl
    exact this
  have hb := (ContinuousMap.hasBasis_compactConvergenceUniformity
    (α := D') (β := Circle)).comap (Prod.mk e)
  rw [← nhds_eq_comap_uniformity] at hb
  obtain ⟨⟨C, V⟩, ⟨hC, hV⟩, hsub⟩ := hb.mem_iff.1 (hW.mem_nhds he)
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_uniformity_dist.1 hV
  refine ⟨f '' (Subtype.val '' C), ?_, (hC.image continuous_subtypeVal).image f.continuous,
    Metric.ball 1 ε, Metric.isOpen_ball, Metric.mem_ball_self hε, ?_⟩
  · rintro _ ⟨_, ⟨⟨g, hg⟩, -, rfl⟩, rfl⟩
    exact Subgroup.mem_comap.1 hg
  intro χ hχ
  let ψ : Opit2Ch38To55.CharDual D' :=
    ⟨⟨fun d => χ (f d.val), (χ.continuous.comp f.continuous).comp continuous_subtypeVal⟩,
      fun x y => by simp⟩
  have hψW : ψ ∈ Subtype.val ⁻¹' W := by
    refine hsub ?_
    intro x hx
    refine hεV ?_
    have hx' := hχ ⟨x.val, ⟨x, hx, rfl⟩, rfl⟩
    rw [Metric.mem_ball, dist_comm] at hx'
    exact hx'
  rw [hWeq, mem_singleton_iff] at hψW
  have hD'one : ∀ d : D', χ (f d.val) = 1 := fun d =>
    congrArg (fun φ : Opit2Ch38To55.CharDual D' => φ.val d) hψW
  have hclosed : IsClosed {g : G | χ (f g) = 1} :=
    isClosed_eq (χ.continuous.comp f.continuous) continuous_const
  have hall : ∀ g : G, χ (f g) = 1 := fun g =>
    closure_minimal (fun d hd => hD'one ⟨d, hd⟩) hclosed (hD' g)
  refine ContinuousMonoidHom.ext fun k => ?_
  obtain ⟨g, rfl⟩ := hf k
  exact hall g

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
