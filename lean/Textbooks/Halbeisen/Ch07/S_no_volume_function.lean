/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_robinson_two_balls

/-!
# Halbeisen 7.S.no_volume_function: there is no volume function on all subsets of ℝ³

The item concludes that no volume function can be defined on all subsets of three-dimensional space. Its
justification is that a unit ball is equidecomposable with two disjoint unit balls, which the book proves
as Robinson's decomposition (7.S.robinson_two_balls); that fact is not a hypothesis of the statement and
is used in the proof. The proof: a volume function is additive over finitely many pairwise disjoint pieces,
so it takes equal values on equidecomposable figures; applied to the ball and to two disjoint congruent copies
of it, this gives `μ(B₁) = 2 μ(B₁)`, hence `μ(B₁) = 0`, contradicting positivity on the ball.

The statement says that no total function `μ` from
the subsets of `ℝ³` to the reals satisfies `IsVolumeFunction` (the glossary's definition of a volume
function, 7.D.volume_function), which is the book's reading of "μ is not defined for all subsets". No
degenerate-case hypothesis is added.

The item's aside that the same conclusion follows from Hausdorff's result is not formalized as a separate
claim: it is a remark pointing to the Hausdorff partition of the sphere and is not stated here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- A volume function is additive over a finite family of pairwise disjoint sets: the measure of a finite
union of pairwise disjoint pieces is the sum of their measures. Proved by induction on the index set. -/
private lemma volume_biUnion_finset {μ : Set R3 → ℝ} (h0 : μ ∅ = 0)
    (hadd : ∀ X Y : Set R3, Disjoint X Y → μ (X ∪ Y) = μ X + μ Y) {ι : Type} [DecidableEq ι]
    (P : ι → Set R3) (hP : Pairwise (fun i j => Disjoint (P i) (P j))) (s : Finset ι) :
    μ (⋃ i ∈ s, P i) = ∑ i ∈ s, μ (P i) := by
  induction s using Finset.induction_on with
  | empty => simpa using h0
  | insert a s ha ih =>
    have hdisj : Disjoint (P a) (⋃ i ∈ s, P i) := by
      rw [Set.disjoint_iUnion₂_right]
      intro i hi
      exact hP (fun h => ha (by rw [h]; exact hi))
    rw [Finset.set_biUnion_insert, Finset.sum_insert ha, hadd _ _ hdisj, ih]

/-- The measure of a union of a finite family of pairwise disjoint sets indexed by `Fin n` is the sum
of the measures of the pieces. -/
private lemma volume_iUnion_fin {μ : Set R3 → ℝ} (h0 : μ ∅ = 0)
    (hadd : ∀ X Y : Set R3, Disjoint X Y → μ (X ∪ Y) = μ X + μ Y) {n : ℕ}
    (P : Fin n → Set R3) (hP : Pairwise (fun i j => Disjoint (P i) (P j))) :
    μ (⋃ i, P i) = ∑ i, μ (P i) := by
  have h := volume_biUnion_finset h0 hadd P hP Finset.univ
  simpa using h

/-- Two disjoint copies of the closed unit ball exist: the ball itself together with its translate by
`3` along the first coordinate axis, which is congruent to the ball (the rotation is the identity). The
translate is at distance `3 > 2` from the origin, so it misses the closed unit ball. -/
private lemma exists_two_disjoint_copies_ball :
    ∃ D : Set R3, IsTwoDisjointCopies (Metric.closedBall (0 : R3) 1) D := by
  refine ⟨Metric.closedBall (0 : R3) 1 ∪
      ((fun x => rotate (1 : SO3) x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) ''
        Metric.closedBall (0 : R3) 1), Metric.closedBall (0 : R3) 1,
    ((fun x => rotate (1 : SO3) x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) ''
        Metric.closedBall (0 : R3) 1), ?_, rfl, ⟨1, 0, by simp [rotate_one]⟩,
    ⟨1, EuclideanSpace.single (0 : Fin 3) (3 : ℝ), rfl⟩⟩
  rw [Set.disjoint_left]
  rintro y hy ⟨x, hx, rfl⟩
  simp only [Metric.mem_closedBall, dist_zero_right, rotate_one] at hy hx
  have hv : ‖EuclideanSpace.single (0 : Fin 3) (3 : ℝ)‖ = 3 := by simp
  have h3 := norm_sub_le (x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ)) x
  have e : x + EuclideanSpace.single (0 : Fin 3) (3 : ℝ) - x =
      EuclideanSpace.single (0 : Fin 3) (3 : ℝ) := by
    abel
  rw [e, hv] at h3
  linarith

/-- Halbeisen 7.S.no_volume_function. No function `μ` on all subsets of `ℝ³` is a volume function. -/
theorem not_exists_isVolumeFunction : ¬ ∃ μ : Set R3 → ℝ, IsVolumeFunction μ := by
  rintro ⟨μ, hnn, h0, hpos, hadd, hcong⟩
  obtain ⟨D, hD⟩ := exists_two_disjoint_copies_ball
  obtain ⟨P, P', hPd, hPu, hP'd, hP'u, hpieces⟩ := robinson_two_balls D hD
  have hsplit : μ (Metric.closedBall (0 : R3) 1) = μ D := by
    rw [← hPu, ← hP'u, volume_iUnion_fin h0 hadd P hPd, volume_iUnion_fin h0 hadd P' hP'd]
    exact Finset.sum_congr rfl fun i _ => hcong _ _ (hpieces i)
  have hdouble : μ D = μ (Metric.closedBall (0 : R3) 1) + μ (Metric.closedBall (0 : R3) 1) := by
    obtain ⟨A₁, A₂, hdisj, hDeq, h1, h2⟩ := hD
    rw [hDeq, hadd A₁ A₂ hdisj, hcong _ _ h1, hcong _ _ h2]
  linarith

end Halbeisen
