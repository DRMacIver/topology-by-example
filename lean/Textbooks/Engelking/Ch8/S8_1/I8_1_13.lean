import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_11
open Set Topology
namespace Engelking

universe u

/-- Uniform continuity of a pseudometric from a fixed point: if `ρ` is a pseudometric which is
uniform with respect to `𝒰`, then `y ↦ min 1 (ρ x y)` is continuous for the topology induced by `𝒰`.
Given `y`, the ball of radius `δ` around `min 1 (ρ x y)` pulls back to a neighbourhood of `y`
because `|ρ x z - ρ x y| ≤ ρ y z` by the triangle inequality. -/
private lemma continuous_min_one_dist_of_uniform {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (hunif : ∀ ε : ℝ, 0 < ε → ∃ V ∈ U, ∀ a b : X, (a, b) ∈ V → ρ a b < ε) (x : X) :
    @Continuous X ℝ (topOfUniformity U hU) _ (fun y => min 1 (ρ x y)) := by
  refine continuous_def.2 fun S hS => ?_
  refine (isOpen_topOfUniformity_iff hU).2 ?_
  intro y hy
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hS (min 1 (ρ x y)) hy
  obtain ⟨V, hV, hVρ⟩ := hunif δ hδ
  refine ⟨V, hV, fun z hz => ?_⟩
  have hyz : ρ y z < δ := hVρ y z (mem_ballOf.1 hz)
  have htri1 : ρ x z ≤ ρ x y + ρ y z := hρ.2.2.2 x y z
  have htri2 : ρ x y ≤ ρ x z + ρ z y := hρ.2.2.2 x z y
  have hsym : ρ z y = ρ y z := hρ.2.2.1 z y
  have hab : |ρ x z - ρ x y| < δ := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
  have hmin := abs_min_sub_min_le_max (1 : ℝ) (ρ x z) 1 (ρ x y)
  rw [sub_self, abs_zero, max_eq_right (abs_nonneg _)] at hmin
  have hd : dist (min 1 (ρ x z)) (min 1 (ρ x y)) < δ := by
    rw [Real.dist_eq]
    exact lt_of_le_of_lt hmin hab
  exact hball (Metric.mem_ball.2 hd)

/-- Engelking 8.1.13. For every uniformity `𝒰` on a set `X`, the set `X` with the topology induced
by `𝒰` is a Tychonoff space. -/
theorem isTychonoff_topOfUniformity {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U) :
    @IsTychonoff X (topOfUniformity U hU) := by
  unfold IsTychonoff
  refine ⟨topOfUniformity_t1 U hU, fun x F hF hx => ?_⟩
  -- The complement of `F` is a neighbourhood of `x`, so some ball of `x` misses `F`.
  obtain ⟨V, hV, hball⟩ := (isOpen_topOfUniformity_iff hU).1 hF.isOpen_compl x hx
  -- Engelking's pseudometric `ρ` (8.1.11) is uniform and has `{ρ < 1} ⊆ V`.
  obtain ⟨ρ, hρ, hlt⟩ := exists_isUniformPseudometric_setOf_lt_one_subset_of_mem U hU V hV
  have hcont := continuous_min_one_dist_of_uniform hU ρ hρ.1 (fun ε hε => by
    obtain ⟨W, hW, hWρ⟩ := hρ.2 ε hε
    exact ⟨W, hW, hWρ⟩) x
  refine ⟨fun y => ⟨min 1 (ρ x y), le_min zero_le_one (hρ.1.2.1 x y), min_le_left _ _⟩, ?_, ?_, ?_⟩
  · exact continuous_induced_rng.2 hcont
  · apply Subtype.ext
    simp [hρ.1.1 x]
  · intro y hy
    have h1 : 1 ≤ ρ x y := by
      by_contra h
      push Not at h
      have hmem : (x, y) ∈ {p : X × X | ρ p.1 p.2 < 1} := h
      exact hball (mem_ballOf.2 (hlt hmem)) hy
    apply Subtype.ext
    exact min_eq_left h1

end Engelking
