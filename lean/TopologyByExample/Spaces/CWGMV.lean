/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVFibre

/-!
# Two-torsion in the total space of the six-sphere bundle

Suppose the fibre of the six-sphere bundle is itself the total space
of a three-sphere bundle over the five-sphere. In the Mayer–Vietoris
presentation of degree-five homology the relations supported on the
southern piece come precisely from the equatorial transition map.
If its projection has degree two up to sign, a generator on the southern
piece therefore maps to an element of order two in the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open CWGBundle

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)
  [ContinuousSMul G (S E)] [IsTopologicalGroup G]

theorem south_relation [PathConnectedSpace d.H] (s : d.Equator ≃ₜ EuclSphere 5)
    (y : H (B d) 5) :
    mayerVietorisOut ℤ (A d) (B d) 5 (0, -y) = 0 ↔
      ∃ x : H d.Equator 5, push d.transition 5 x = push (southern d).toFun 5 y := by
  rw [mayerVietoris_exact_mid ℤ (openA d) (openB d) (coverAB d) 5 (0, -y)]
  constructor
  · rintro ⟨z, hz⟩
    obtain ⟨w, rfl⟩ := (push_bijective (strip d) 5).2 z
    have hu : push (mvInclUVToU (A d) (B d)) 5 (push (strip d).toFun 5 w) = 0 :=
      congrArg Prod.fst hz
    have hv : push (mvInclUVToV (A d) (B d)) 5 (push (strip d).toFun 5 w) = y :=
      neg_injective (congrArg Prod.snd hz)
    have h : push ContinuousMap.snd 5 w = 0 := by rw [← north_map d, hu, map_zero]
    refine ⟨push ContinuousMap.fst 5 w, ?_⟩
    rw [← south_map d, of_snd_zero s (by decide) (1 : d.H) w h, hv]
  · rintro ⟨x, hx⟩
    refine ⟨push (strip d).toFun 5 (push (axis d.Equator (1 : d.H)) 5 x), ?_⟩
    apply Prod.ext
    · change push (mvInclUVToU (A d) (B d)) 5 _ = 0
      apply (push_bijective (northern d) 5).1
      rw [north_map, snd_axis _ (by decide), map_zero]
    · change -push (mvInclUVToV (A d) (B d)) 5 _ = -y
      apply congrArg Neg.neg
      apply (push_bijective (southern d) 5).1
      rw [south_map, hx]

variable [FiniteDimensional ℝ E]
  {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  [MulAction d.H (S F)] [ContinuousSMul d.H (S F)] (d' : Data d.H F)
  (he : Module.finrank ℝ E = 7) (hf : Module.finrank ℝ F = 6) (k : d'.H ≃ₜ EuclSphere 3)
  (h : ∃ e : H d.Equator 5 ≃ₗ[ℤ] H (S F) 5, ∀ x,
    singularHomologyMap ℤ ((project d').comp d.transition) 5 x = (2 : ℤ) • e x)

include he hf k h

/-- A class of order two in degree five. -/
theorem order_two : ∃ x : H G 5, x ≠ 0 ∧ (2 : ℕ) • x = 0 := by
  obtain ⟨e, heq⟩ := h
  have hc (x : H d.Equator 5) :
      push (project d') 5 (push d.transition 5 x) = (2 : ℤ) • e x := by
    rw [push_comp]
    exact heq x
  have := connected_five d' hf k
  let s : d.Equator ≃ₜ EuclSphere 5 := sphereHomeo (d.perp_finrank he)
  let b := topEquiv s (by decide)
  let a := b.symm 1
  have hp := project_bijective d' hf k
  obtain ⟨y, hy⟩ := (hp.comp (push_bijective (southern d) 5)).2 (e a)
  change push (project d') 5 (push (southern d).toFun 5 y) = e a at hy
  refine ⟨mayerVietorisOut ℤ (A d) (B d) 5 (0, -y), ?_, ?_⟩
  · intro hz
    obtain ⟨z, hz⟩ := (south_relation d s y).mp hz
    have hza : (2 : ℤ) • z = a := by
      apply e.injective
      rw [map_zsmul, ← hc, hz, hy]
    have hn := congrArg b hza
    rw [map_zsmul, show b a = 1 from b.apply_symm_apply _, zsmul_eq_mul] at hn
    exact (show ¬∃ m : ℤ, 2 * m = 1 by omega) ⟨b z, hn⟩
  · rw [← map_nsmul]
    change mayerVietorisOut ℤ (A d) (B d) 5 ((2 : ℕ) • (0 : H (A d) 5), (2 : ℕ) • -y) = 0
    rw [smul_zero, smul_neg]
    apply (south_relation d s _).mpr
    refine ⟨a, hp.1 ?_⟩
    rw [hc, map_nsmul, map_nsmul, hy]
    rw [two_zsmul, two_nsmul]

theorem torsion : ¬TorsionFreeHomologySpace G := by
  obtain ⟨x, hx, hx2⟩ := order_two d d' he hf k h
  exact fun ht ↦ hx (ht.out 5 x 2 (by decide) hx2)

end TopologyByExample.CWGMV
