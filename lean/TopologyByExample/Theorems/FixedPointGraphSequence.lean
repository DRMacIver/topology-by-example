/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphCoordinate
public import TopologyByExample.Theorems.FixedPointMixedProjection

/-!
# Adding the coordinates of a displacement in succession

For each coordinate use the projection to all the others and a single
graph shift. Each coordinate of each point moves at most once, so the
bound for the maximum norm is independent of the number of steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

private theorem mixed_bounds {u v : V} (hu : ‖u‖ ≤ 1 / 6) (hv : ‖u + v‖ ≤ 1 / 4)
    (i : Fin m) : |addBefore u v i i| ≤ 1 / 6 ∧ ‖addBefore u v i‖ ≤ 1 / 4 := by
  constructor
  · simpa [addBefore, Real.norm_eq_abs] using (norm_le_pi_norm u i).trans hu
  rw [pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 4)]
  intro j
  unfold addBefore
  split_ifs
  · exact (norm_le_pi_norm (u + v) j).trans hv
  rw [add_zero]
  exact (norm_le_pi_norm u j).trans (hu.trans (by norm_num))

private theorem addBefore_step (u v : V) {k : ℕ} (hk : k < m)
    (H : Isotopy V) (hs : ∀ y j, j ≠ ⟨k, hk⟩ → H.map 1 y j = y j)
    (he : H.map 1 (addBefore u v k) ⟨k, hk⟩ =
      addBefore u v k ⟨k, hk⟩ + v ⟨k, hk⟩) :
    H.map 1 (addBefore u v k) = addBefore u v (k + 1) := by
  ext j
  by_cases hj : j = ⟨k, hk⟩
  · subst j
    rw [he]
    simp [addBefore]
  rw [hs _ _ hj]
  have : j.val ≠ k := fun h ↦ hj (Fin.ext h)
  simp only [addBefore, show j.val < k + 1 ↔ j.val < k by omega]

/-- Realise all the given displacements by an isotopy when each successive
projection away from the coordinate being changed is injective. -/
theorem graph_sequence {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {u b : X → V} (hu : Continuous u) (hb : Continuous b)
    (hi : ∀ i : Fin m, ∀ x y, (∀ j, j ≠ i →
      addBefore (u x) (b x) i j = addBefore (u y) (b y) i j) → x = y)
    {A : ℝ} (hA : 0 ≤ A) (hB : ∀ x, ‖b x‖ ≤ min A (1 / 4))
    (hm : ∀ x, b x ≠ 0 → ‖u x‖ ≤ 1 / 6 ∧ ‖u x + b x‖ ≤ 1 / 4) :
    ∃ H : Isotopy V, (∀ t y, dist (H.map t y) y ≤ A) ∧
      (∀ t y, 1 / 2 ≤ ‖y‖ → H.map t y = y) ∧ ∀ x, H.map 1 (u x) = u x + b x := by
  have aux (k : ℕ) (hk : k ≤ m) :
      ∃ H : Isotopy V, (∀ t y j, k ≤ j.val → H.map t y j = y j) ∧
        (∀ t y j, dist (H.map t y j) (y j) ≤ A) ∧
        (∀ t y, 1 / 2 ≤ ‖y‖ → H.map t y = y) ∧
        ∀ x, H.map 1 (u x) = addBefore (u x) (b x) k := by
    induction k with
    | zero =>
      exact ⟨.refl _, fun _ _ _ _ ↦ rfl, fun _ y j ↦ (dist_self (y j)).trans_le hA,
        fun _ _ _ ↦ rfl, fun x ↦ (addBefore_zero _ _).symm⟩
    | succ k ih =>
      obtain ⟨F, hs, hd, hf, he⟩ := ih (Nat.le_of_succ_le hk)
      let i : Fin m := ⟨k, hk⟩
      have hb' (x) : |b x i| ≤ min A (1 / 4) := by
        rw [← Real.norm_eq_abs]
        exact (norm_le_pi_norm _ i).trans (hB x)
      have hm' (x) (hx : b x i ≠ 0) :
          |addBefore (u x) (b x) k i| ≤ 1 / 6 ∧ ‖addBefore (u x) (b x) k‖ ≤ 1 / 4 := by
        obtain ⟨h₁, h₂⟩ := hm x fun h ↦ hx (congrFun h i)
        exact mixed_bounds h₁ h₂ i
      obtain ⟨G, hs', hd', hf', he'⟩ := graph_coordinate i (continuous_addBefore hu hb k)
        (continuous_pi_iff.mp hb i) (hi i) hA hb' hm'
      refine ⟨F.trans G, fun t y j hj ↦ ?_, fun t y j ↦ ?_, fun t y hy ↦ ?_, fun x ↦ ?_⟩
      · have hji : j ≠ i := fun h ↦ by rw [h] at hj; exact Nat.not_succ_le_self k hj
        exact (hs' t (F.map t y) j hji).trans (hs t y j (Nat.le_of_succ_le hj))
      · change dist (G.map t (F.map t y) j) (y j) ≤ A
        by_cases hji : j = i
        · subst j
          exact (congrArg (dist (G.map t (F.map t y) i)) (hs t y i le_rfl)) ▸
            hd' t (F.map t y)
        rw [hs' _ _ _ hji]
        exact hd t y j
      · change G.map t (F.map t y) = y
        rw [hf t y hy, hf' t y hy]
      · change G.map 1 (F.map 1 (u x)) = _
        rw [he]
        exact addBefore_step _ _ hk G (hs' 1) (he' x)
  obtain ⟨H, -, hd, hs, he⟩ := aux m le_rfl
  refine ⟨H, fun t y ↦ ?_, hs, fun x ↦ (he x).trans (addBefore_all _ _)⟩
  rw [dist_pi_le_iff hA]
  exact hd t y

end TopologyByExample.FixedPointIndex
