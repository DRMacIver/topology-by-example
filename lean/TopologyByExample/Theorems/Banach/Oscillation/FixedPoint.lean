/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Orbit
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Algebra.MulAction

/-!
# The orthogonal fixed point theorem

For any finite list of group elements and continuous unit interval
observations, a single orbit point passes every displacement test with
tolerance one half. Compactness gives a point passing every such test.
Urysohn's lemma separates a moved point from its image by distance one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open scoped Strong

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X] [Nonempty X]

/-- The strong orthogonal group of any infinite-dimensional real inner
product space is extremely amenable. -/
theorem fixed_point (hi : ¬ FiniteDimensional ℝ H) (a : (H ≃ₗᵢ[ℝ] H) → X → X)
    (ha : Continuous (uncurry a)) (h₁ : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x)) :
    ∃ x : X, ∀ g, a g x = x := by
  classical
  let I := (H ≃ₗᵢ[ℝ] H) × C(X, unitInterval)
  let C := fun i : I ↦ {x | dist (i.2 (a i.1 x)) (i.2 x) ≤ 1 / 2}
  have hc (i : I) : IsClosed (C i) := by
    have h : Continuous (a i.1) := ha.comp (continuous_const.prodMk continuous_id)
    exact isClosed_le ((i.2.continuous.comp h).dist i.2.continuous) continuous_const
  have hf (s : Finset I) : (univ ∩ ⋂ i ∈ s, C i).Nonempty := by
    let φ := fun x : X ↦ fun i : s ↦ i.val.2 x
    have hφ : Continuous φ := continuous_pi fun i ↦ i.val.2.continuous
    let y := Classical.arbitrary X
    let A := insert (1 : H ≃ₗᵢ[ℝ] H) (s.image fun i ↦ i.1⁻¹)
    obtain ⟨T, hT⟩ := (strongUniform_orbit a ha h₁ hm hφ y).small_translate hi A
      (show (0 : ℝ) < 1 / 2 by norm_num)
    refine ⟨a T⁻¹ y, mem_univ _, mem_iInter₂.mpr fun i hi ↦ ?_⟩
    have hmem : i.1⁻¹ ∈ A := Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hi)
    have hd := hT i.1⁻¹ hmem 1 (Finset.mem_insert_self _ _)
    rw [mul_one, mul_inv_rev, inv_inv, hm] at hd
    exact (dist_le_pi_dist _ _ (⟨i, hi⟩ : s)).trans hd.le
  obtain ⟨x, -, hx⟩ := isCompact_univ.inter_iInter_nonempty C hc hf
  refine ⟨x, fun g ↦ ?_⟩
  by_contra hg
  obtain ⟨f, h₀, h₁, hf⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a g x)) (isClosed_singleton (x := x)) (disjoint_singleton.mpr hg)
  let p : C(X, unitInterval) := ⟨fun z ↦ ⟨f z, hf z⟩, f.continuous.subtype_mk _⟩
  have hd : dist (f (a g x)) (f x) ≤ 1 / 2 := mem_iInter.mp hx (g, p)
  rw [h₀ (mem_singleton _), h₁ (mem_singleton _)] at hd
  norm_num [Real.dist_eq] at hd

/-- The fixed point theorem with a bundled group action. -/
theorem fixed_of_continuousSMul (hi : ¬ FiniteDimensional ℝ H)
    [MulAction (H ≃ₗᵢ[ℝ] H) X] [ContinuousSMul (H ≃ₗᵢ[ℝ] H) X] :
    ∃ x : X, ∀ g : H ≃ₗᵢ[ℝ] H, g • x = x :=
  fixed_point hi (· • ·) continuous_smul (one_smul _) mul_smul

end TopologyByExample.Banach.Oscillation
