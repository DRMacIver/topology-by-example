/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.DispersionDouble

/-!
# Compact-open composition on the two-point Erdős dispersion double

A norm-preserving homeomorphism of complete dyadic Erdős space, extended over the point at
infinity, preserves the distances to infinity and to the image of the zero vector. So it
preserves the displacement used to build the double, and it acts on both copies at once. The
composition argument for the complete Erdős dispersion space therefore applies to the double:
composition in `Homeo(X)` is not continuous for the compact-open topology.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.DispersionDouble

open CompleteErdosSpace CompleteErdosInfinity

/-- The distance from an original point to the image of the zero vector depends only on the
norm. -/
theorem dist_ofErdos_join (x : CompleteErdosSpace) :
    dist (ofErdos x) join = max (NormInfinity.height x.val ^ 2 * ‖x.val‖)
      |NormInfinity.height x.val - 1| := by
  change dist (NormInfinity.embed x.val) (NormInfinity.embed (0 : CompleteErdosSpace).val) = _
  rw [Prod.dist_eq]
  have h0 : NormInfinity.height ((0 : CompleteErdosSpace).val) = 1 := by
    simp [NormInfinity.height]
    rfl
  change max (dist (NormInfinity.height x.val ^ 2 • x.val)
    (NormInfinity.height (0 : CompleteErdosSpace).val ^ 2 • (0 : CompleteErdosSpace).val))
    (dist (NormInfinity.height x.val) (NormInfinity.height (0 : CompleteErdosSpace).val)) = _
  rw [h0, show (0 : CompleteErdosSpace).val = 0 from rfl, smul_zero, dist_zero_right, norm_smul,
    Real.norm_of_nonneg (sq_nonneg _), Real.dist_eq]

/-- An extended norm-preserving homeomorphism preserves the displacement. -/
theorem displacement_extend (T : CompleteErdosSpace ≃ₜ CompleteErdosSpace)
    (hT : ∀ x, ‖(T x).val‖ = ‖x.val‖) (z : Seed) :
    displacement (extend T hT z) = displacement z := by
  unfold displacement
  rw [dist_extend_point]
  congr 1
  obtain rfl | ⟨c, rfl⟩ := eq_point_or_mem_range z
  · rw [extend_point]
  · rw [extend_ofErdos, dist_ofErdos_join, dist_ofErdos_join, hT]
    simp [NormInfinity.height, hT]

/-- A self-map of the seed preserving the displacement acts on the double. -/
def liftFun (F : Seed → Seed) (hF : ∀ z, displacement (F z) = displacement z) (z : Space) :
    Space :=
  ⟨(F z.val.1, z.val.2), by
    rcases z.property with h | h
    · exact Or.inl (by rw [hF]; exact h)
    · exact Or.inr (by rw [hF]; exact h)⟩

/-- A displacement-preserving homeomorphism of the seed acts on the double. -/
def lift (F : Seed ≃ₜ Seed) (hF : ∀ z, displacement (F z) = displacement z) :
    Space ≃ₜ Space where
  toFun := liftFun F hF
  invFun := liftFun F.symm fun z ↦ by rw [← hF (F.symm z), F.apply_symm_apply]
  left_inv z := Subtype.ext (Prod.ext (F.symm_apply_apply _) rfl)
  right_inv z := Subtype.ext (Prod.ext (F.apply_symm_apply _) rfl)
  continuous_toFun := (((F.continuous.comp continuous_fst).prodMk continuous_snd).comp
    continuous_subtypeVal).subtype_mk _
  continuous_invFun := (((F.symm.continuous.comp continuous_fst).prodMk continuous_snd).comp
    continuous_subtypeVal).subtype_mk _

/-- A lifted homeomorphism moves a point exactly as far as its projection is moved. -/
theorem dist_lift (F : Seed ≃ₜ Seed) (hF : ∀ z, displacement (F z) = displacement z)
    (z : Space) : dist (lift F hF z) z = dist (F (projection z)) (projection z) := by
  change dist (F z.val.1, z.val.2) z.val = _
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
  rfl

/-- The two-point Erdős dispersion double does not have a compact-open topological
homeomorphism group: composition is discontinuous. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  set x₀ := ofErdos geometricPoint
  have hh₀pos : 0 < dist x₀ CompleteErdosInfinity.point := dist_pos.mpr (ofErdos_ne_point _)
  refine HomeoGroups.not_compactOpenHomeoGroup_of_uniform_composition Topology.IsInducing.id
    (upper x₀) (W := ball (upper x₀) (dist x₀ CompleteErdosInfinity.point ^ 2 / 2)) isOpen_ball
    (mem_ball_self (by positivity)) ?_
  intro K hK V hV
  obtain ⟨ε, hε, hεV⟩ := mem_uniformity_dist.mp hV
  obtain ⟨T, S, hT, hS, h₁, h₂, h₃⟩ :=
    exists_swaps (projection '' K) (hK.image continuous_projection) hε
  refine ⟨lift (extend T hT) (displacement_extend T hT), lift (extend S hS)
    (displacement_extend S hS), fun k hk ↦ hεV ?_, fun k hk ↦ hεV ?_, fun h ↦ ?_⟩
  · rw [id, id, dist_lift]
    exact h₁ _ ⟨k, hk, rfl⟩
  · rw [id, id, dist_lift]
    exact h₂ _ ⟨k, hk, rfl⟩
  · rw [mem_ball] at h
    have hd : dist (lift (extend S hS) (displacement_extend S hS)
        (lift (extend T hT) (displacement_extend T hT) (upper x₀))) (upper x₀) ≥
        dist (extend S hS (extend T hT x₀)) x₀ := by
      change dist (extend S hS (extend T hT x₀), (upper x₀).val.2) (x₀, (upper x₀).val.2) ≥ _
      rw [Prod.dist_eq]
      exact le_max_left _ _
    linarith

end TopologyByExample.DispersionDouble
