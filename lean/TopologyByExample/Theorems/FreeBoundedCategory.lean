/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeBounded
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Normed.Operator.NormedSpace

/-!
# Unbounded evaluations in neighbourhoods of a free group

If a functionally Hausdorff generator space is nondiscrete, arbitrarily large powers
of differences of letters occur in each identity neighbourhood. Thus
no nonempty open set is contained in a norm sublevel set, while every
compact set is. This rules out first countability and local compactness
and makes the group meagre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace Multiplicative BoundedContinuousFunction

namespace TopologyByExample

variable {X G : Type*} [TopologicalSpace X] [FunctionallyHausdorffSpace X]

namespace FreeAbelianTopGroup

/-- The norm counts all the letters in a power of a difference of distinct generators. -/
theorem norm_evaluation_difference {x y : X} (hxy : x ≠ y) (n : ℕ) :
    ‖evaluation ((ι x * (ι y)⁻¹) ^ n)‖ = (n : ℝ) * 2 := by
  classical
  have he : evaluation ((ι x * (ι y)⁻¹) ^ n) =
      n • (evaluation (ι x) + -evaluation (ι y)) := by
    rw [← evaluation_inv, ← evaluation_mul, evaluation, map_pow, toAdd_pow]
    rfl
  rw [he, ← Nat.cast_smul_eq_nsmul ℝ, norm_smul, Real.norm_natCast]
  congr 1
  have hι (z : X) : ‖evaluation (ι z)‖ ≤ 1 := by
    refine ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun f ↦ ?_
    rw [one_mul, evaluation_ι]
    exact f.norm_coe_le_norm z
  refine le_antisymm ((norm_add_le _ _).trans ?_) ?_
  · rw [norm_neg, ← one_add_one_eq_two]
    exact add_le_add (hι x) (hι y)
  obtain ⟨u, hux, huy⟩ := FunctionallyHausdorffSpace.exists_continuousMap x y hxy
  let v (z : X) : ℝ := 1 - 2 * (u z : ℝ)
  have hv : Continuous v :=
    continuous_const.sub (continuous_const.mul (continuous_subtypeVal.comp u.continuous))
  have hb (z : X) : ‖v z‖ ≤ 1 := by
    rw [Real.norm_eq_abs, abs_le]
    unfold v
    constructor <;> linarith [(u z).property.1, (u z).property.2]
  let f := ofNormedAddCommGroup v hv 1 hb
  have hf : ‖f‖ ≤ 1 := norm_ofNormedAddCommGroup_le hv zero_le_one hb
  have hx : f x = 1 := by change v x = 1; simp [v, hux]
  have hy : f y = -1 := by change v y = -1; norm_num [v, huy]
  have hl := (evaluation (ι x) + -evaluation (ι y)).le_opNorm_of_le hf
  have hval : (evaluation (ι x) + -evaluation (ι y)) f = 2 := by
    rw [evaluation_ι, evaluation_ι]
    change f x + -f y = 2
    rw [hx, hy, neg_neg, one_add_one_eq_two]
  rw [hval, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2), mul_one] at hl
  exact hl

end FreeAbelianTopGroup

namespace MarkovFree

open FreeAbelianTopGroup

variable [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {i : X → G}
  {π : G →* FreeAbelianTopGroup X}

/-- A continuous family of letters mapping to the generators of the free abelian
group forces the evaluation norms to be unbounded on every neighbourhood. -/
theorem unbounded_evaluations (hi : Continuous i) (he : ∀ x, π (i x) = ι x)
    (hd : ¬ DiscreteTopology X) {g : G} {U : Set G} (hU : U ∈ 𝓝 g) (r : ℝ) :
    ∃ w ∈ U, r < ‖evaluation (π w)‖ := by
  rw [discreteTopology_iff_singleton_mem_nhds] at hd
  push Not at hd
  obtain ⟨x, hx⟩ := hd
  obtain ⟨n, hn⟩ := exists_nat_gt (r + ‖evaluation (π g)‖)
  let u (y : X) := g * (i x * (i y)⁻¹) ^ n
  have hu : Continuous u :=
    continuous_const.mul ((continuous_const.mul hi.inv).pow n)
  have hV : u ⁻¹' U ∈ 𝓝 x :=
    hu.continuousAt.preimage_mem_nhds (by simpa [u] using hU)
  obtain ⟨y, hy, hyx⟩ := not_subset.mp (show ¬u ⁻¹' U ⊆ {x} from
    fun h ↦ hx (mem_of_superset hV h))
  refine ⟨u y, hy, ?_⟩
  unfold u
  rw [map_mul, map_pow, map_mul, map_inv, he, he, evaluation_mul]
  rw [← add_lt_add_iff_right ‖evaluation (π g)‖]
  let a := evaluation (π g)
  let b := evaluation ((ι x * (ι y)⁻¹) ^ n)
  have heq : ‖b‖ = (n : ℝ) * 2 := norm_evaluation_difference (Ne.symm hyx) n
  have hle : ‖b‖ ≤ ‖a + b‖ + ‖a‖ := by
    simpa only [add_sub_cancel_left] using norm_sub_le (a + b) a
  exact (hn.trans_le (by rw [heq]; linarith [Nat.cast_nonneg (α := ℝ) n] :
    (n : ℝ) ≤ ‖b‖)).trans_le hle

/-- A group admitting such a map onto the free abelian group on nondiscrete
functionally Hausdorff generators is meagre, nowhere locally compact and not first countable. -/
theorem obstruction_of_abelianization (hi : Continuous i) (hp : Continuous π)
    (he : ∀ x, π (i x) = ι x) (hd : ¬ DiscreteTopology X) :
    IsMeagre (univ : Set G) ∧ NowhereLocallyCompactSpace G ∧ ¬ FirstCountableTopology G := by
  have hthin {S : Set G} (r : ℝ) (hr : ∀ g ∈ S, ‖evaluation (π g)‖ ≤ r) : interior S = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.mpr fun g hg ↦ ?_
    obtain ⟨w, hw, hw'⟩ := unbounded_evaluations hi he hd
      (mem_interior_iff_mem_nhds.mp hg) r
    exact hw'.not_ge (hr w hw)
  refine ⟨?_, ⟨fun K hk ↦ ?_⟩, ?_⟩
  · let S (n : ℕ) := {g : G | ‖evaluation (π g)‖ ≤ (n : ℝ)}
    have hS : (⋃ n, S n) = univ := by
      apply eq_univ_of_forall
      intro g
      obtain ⟨n, hn⟩ := exists_nat_gt ‖evaluation (π g)‖
      exact mem_iUnion.mpr ⟨n, hn.le⟩
    rw [← hS]
    apply isMeagre_iUnion
    intro n
    have hc : IsClosed (S n) :=
      (isClosed_norm_evaluation_le (X := X) (Nat.cast_nonneg n)).preimage hp
    exact (hc.isNowhereDense_iff.mpr (hthin n (fun _ h ↦ h))).isMeagre
  · obtain ⟨C, hC⟩ := exists_bound_of_isCompact (hk.image hp)
    exact hthin C fun g hg ↦ hC _ (mem_image_of_mem _ hg)
  intro h
  obtain ⟨U, hu⟩ := (𝓝 (1 : G)).exists_antitone_basis
  choose w hw hw' using fun n ↦ unbounded_evaluations hi he hd (hu.mem n) n
  have ht : Tendsto w atTop (𝓝 (1 : G)) := by
    apply hu.toHasBasis.tendsto_right_iff.mpr
    intro n _
    exact (eventually_ge_atTop n).mono fun m hm ↦ hu.antitone hm (hw m)
  obtain ⟨C, hc⟩ := exists_bound_of_isCompact (ht.isCompact_insert_range.image hp)
  obtain ⟨n, hn⟩ := exists_nat_gt C
  exact (hn.trans (hw' n)).not_ge (hc _ (mem_image_of_mem _ (Or.inr (mem_range_self n))))

end MarkovFree

end TopologyByExample
