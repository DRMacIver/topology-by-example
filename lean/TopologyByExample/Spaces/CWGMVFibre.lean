/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVCharts

/-!
# Projection in degree five for a three-sphere bundle over the five-sphere

The acyclicity in degrees four and five of the two pieces makes
the Mayer–Vietoris boundary an isomorphism. Projection to the base is
an isomorphism on the overlap in degree four, hence on the total
space in degree five by naturality. The northern chart detects every
degree-three class of the overlap, giving vanishing in degree four.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open Set CWGBundle

variable {X : Type} [TopologicalSpace X]

private theorem sphere_three_connected (k : X ≃ₜ EuclSphere 3) : PathConnectedSpace X :=
  have := euclSphere_pathConnected 2
  pathConnectedSpace_of_homotopyEquiv k.toHomotopyEquiv

private theorem sphere_three_vanish (k : X ≃ₜ EuclSphere 3) {n : ℕ} (hn : n ≠ 0)
    (hn' : n ≠ 3) : Subsingleton (H X n) :=
  have := singularHomology_euclSphere_subsingleton ℤ 3 (by decide) n hn hn'
  (push_bijective k.toHomotopyEquiv n).1.subsingleton

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)
  [ContinuousSMul G (S E)] [IsTopologicalGroup G]

private theorem boundary_injective (n : ℕ) [Subsingleton (H d.H (n + 1))] :
    Function.Injective (mayerVietorisBoundary ℤ (openA d) (openB d) (coverAB d) n) := by
  have : Subsingleton (H (A d) (n + 1)) := (push_bijective (northern d) (n + 1)).1.subsingleton
  have : Subsingleton (H (B d) (n + 1)) := (push_bijective (southern d) (n + 1)).1.subsingleton
  intro x y h
  obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℤ (openA d) (openB d) (coverAB d) n
    (x - y)).mp (by rw [map_sub, h, sub_self])
  rw [Subsingleton.elim p 0, map_zero] at hp
  exact sub_eq_zero.mp hp.symm

private theorem boundary_bijective [Subsingleton (H d.H 5)] [Subsingleton (H d.H 4)] :
    Function.Bijective (mayerVietorisBoundary ℤ (openA d) (openB d) (coverAB d) 4) := by
  have : Subsingleton (H (A d) 4) := (push_bijective (northern d) 4).1.subsingleton
  have : Subsingleton (H (B d) 4) := (push_bijective (southern d) 4).1.subsingleton
  refine ⟨boundary_injective d 4, fun y ↦ ?_⟩
  exact (mayerVietoris_exact_left ℤ (openA d) (openB d) (coverAB d) 4 y).mp
    (Subsingleton.elim _ _)

private theorem overlap_bijective (s : d.Equator ≃ₜ EuclSphere 4)
    [Subsingleton (H d.H 4)] [PathConnectedSpace d.H] :
    Function.Bijective (push (restrict (project d) (d.U ∩ d.V)) 4) := by
  apply ((push_bijective (strip d) 4).of_comp_iff _).mp
  have he : push (restrict (project d) (d.U ∩ d.V)) 4 ∘ push (strip d).toFun 4 =
      push (equatorEquiv d).toFun 4 ∘ push (ContinuousMap.fst : C(d.Equator × d.H, _)) 4 := by
    funext x
    erw [Function.comp_apply, Function.comp_apply, push_comp, push_comp, strip_project]
  erw [he]
  exact (push_bijective (equatorEquiv d) 4).comp (fst_bijective s (by decide) 1)

variable [FiniteDimensional ℝ E]

theorem connected_five (he : Module.finrank ℝ E = 6) (k : d.H ≃ₜ EuclSphere 3) :
    PathConnectedSpace G := by
  have := sphere_three_connected k
  have := euclSphere_pathConnected 3
  let s : d.Equator ≃ₜ EuclSphere 4 := sphereHomeo (d.perp_finrank he)
  exact pathConnected d (s.symm (Classical.arbitrary _))

theorem fourth_zero (he : Module.finrank ℝ E = 6) (k : d.H ≃ₜ EuclSphere 3) :
    Subsingleton (H G 4) := by
  have := sphere_three_connected k
  have : Subsingleton (H d.H 4) := sphere_three_vanish k (by decide) (by decide)
  let s : d.Equator ≃ₜ EuclSphere 4 := sphereHomeo (d.perp_finrank he)
  let δ := mayerVietorisBoundary ℤ (openA d) (openB d) (coverAB d) 3
  have hδ (x : H G 4) : δ x = 0 := by
    obtain ⟨z, hz⟩ := (push_bijective (strip d) 3).2 (δ x)
    have h := (mayerVietoris_exact_left ℤ (openA d) (openB d) (coverAB d) 3 (δ x)).mpr
      ⟨x, rfl⟩
    have hi : push (mvInclUVToU (A d) (B d)) 3 (δ x) = 0 := congrArg Prod.fst h
    have hz0 : z = 0 := by
      apply snd_injective s
      rw [map_zero, ← north_map d, hz, hi, map_zero]
    rw [← hz, hz0, map_zero]
  exact ⟨fun x y ↦ boundary_injective d 3 ((hδ x).trans (hδ y).symm)⟩

theorem project_bijective (he : Module.finrank ℝ E = 6) (k : d.H ≃ₜ EuclSphere 3) :
    Function.Bijective (push (project d) 5) := by
  have := sphere_three_connected k
  have : Subsingleton (H d.H 4) := sphere_three_vanish k (by decide) (by decide)
  have : Subsingleton (H d.H 5) := sphere_three_vanish k (by decide) (by decide)
  have : ContractibleSpace d.U := punctured (-d.pole)
  have : ContractibleSpace d.V := punctured d.pole
  let s : d.Equator ≃ₜ EuclSphere 4 := sphereHomeo (d.perp_finrank he)
  let δ := mayerVietorisIsoOfContractibleCover ℤ isOpen_compl_singleton
    isOpen_compl_singleton (cover d) (show 1 ≤ 4 by decide)
  have h : δ ∘ push (project d) 5 = push (restrict (project d) (d.U ∩ d.V)) 4 ∘
      mayerVietorisBoundary ℤ (openA d) (openB d) (coverAB d) 4 := by
    funext x
    exact (boundary_map ℤ (project d) isOpen_compl_singleton isOpen_compl_singleton
      (cover d) (openA d) (openB d) (coverAB d) 4 x).symm
  apply (δ.bijective.of_comp_iff' _).mp
  rw [h]
  exact (overlap_bijective d s).comp (boundary_bijective d)

end TopologyByExample.CWGMV
