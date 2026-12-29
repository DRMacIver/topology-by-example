/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLocalCoordinate
public import TopologyByExample.Theorems.FixedPointMixedProjection

/-!
# Keeping successive graph shifts near the original compactum

Every intermediate graph lies within the prescribed displacement of
the original one. A common neighbourhood therefore contains all motion
throughout the sequence of coordinate changes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

private theorem addBefore_dist (x y : V) (k : ℕ) :
    dist (addBefore x y k) x ≤ ‖y‖ := by
  rw [dist_eq_norm, pi_norm_le_iff_of_nonneg (norm_nonneg _)]
  intro j
  change ‖x j + (if j.val < k then y j else 0) - x j‖ ≤ _
  rw [add_sub_cancel_left]
  split_ifs
  · exact norm_le_pi_norm _ _
  rw [norm_zero]
  exact norm_nonneg _

/-- Successive coordinate shifts for arbitrary locations of the data.
The entire isotopy fixes points at distance at least four times the
displacement bound from the original set. -/
theorem local_graph_sequence {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {u b : X → V} (hu : Continuous u) (hb : Continuous b)
    (hi : ∀ i : Fin m, ∀ x y, (∀ j, j ≠ i →
      addBefore (u x) (b x) i j = addBefore (u y) (b y) i j) → x = y)
    {A : ℝ} (hA : 0 < A) (hB : ∀ x, ‖b x‖ ≤ A) :
    ∃ H : Isotopy V, (∀ t y, dist (H.map t y) y ≤ A) ∧
      (∀ t y, (∀ x, 4 * A ≤ dist y (u x)) → H.map t y = y) ∧
      ∀ x, H.map 1 (u x) = u x + b x := by
  let p (k : ℕ) (x : X) := addBefore (u x) (b x) k
  have hw (i : Fin m) (x : X) : |b x i| ≤ A := by
    rw [← Real.norm_eq_abs]
    exact (norm_le_pi_norm _ i).trans (hB x)
  choose G hs hd hf he using fun i : Fin m ↦ local_graph_coordinate i
    (continuous_addBefore hu hb i) (continuous_pi_iff.mp hb i) (hi i) hA (hw i)
  have hfix (i : Fin m) (t y) (hy : ∀ x, 4 * A ≤ dist y (u x)) : (G i).map t y = y := by
    apply hf
    intro x
    have h := (addBefore_dist (u x) (b x) i).trans (hB x)
    linarith only [h, hy x, dist_triangle y (addBefore (u x) (b x) i) (u x)]
  have aux (k : ℕ) (hk : k ≤ m) :
      ∃ H : Isotopy V, (∀ t y j, k ≤ j.val → H.map t y j = y j) ∧
        (∀ t y, dist (H.map t y) y ≤ A) ∧
        (∀ t y, (∀ x, 4 * A ≤ dist y (u x)) → H.map t y = y) ∧
        ∀ x, H.map 1 (u x) = p k x := by
    induction k with
    | zero =>
      exact ⟨.refl _, fun _ _ _ _ ↦ rfl, fun _ y ↦ (dist_self y).trans_le hA.le,
        fun _ _ _ ↦ rfl, fun x ↦ (addBefore_zero _ _).symm⟩
    | succ k ih =>
      obtain ⟨F, hs', hd', hf', he'⟩ := ih (Nat.le_of_succ_le hk)
      let i : Fin m := ⟨k, hk⟩
      refine ⟨F.trans (G i), fun t y j hj ↦ ?_, fun t y ↦ ?_,
        fun t y hy ↦ ?_, fun x ↦ ?_⟩
      · have hji : j ≠ i := fun h ↦ by rw [h] at hj; exact Nat.not_succ_le_self k hj
        exact (hs i t (F.map t y) j hji).trans (hs' t y j (Nat.le_of_succ_le hj))
      · rw [dist_pi_le_iff hA.le]
        intro j
        change dist ((G i).map t (F.map t y) j) (y j) ≤ A
        by_cases hji : j = i
        · subst j
          have h := hd i t (F.map t y)
          rw [hs' t y i le_rfl] at h
          exact h
        rw [hs _ _ _ _ hji]
        exact (dist_le_pi_dist (F.map t y) y j).trans (hd' t y)
      · change (G i).map t (F.map t y) = y
        rw [hf' _ _ hy, hfix i t y hy]
      · change (G i).map 1 (F.map 1 (u x)) = _
        rw [he']
        ext j
        by_cases hj : j = i
        · subst j
          exact (he i x).trans (by simp [p, i, addBefore])
        rw [hs _ _ _ _ hj]
        have : j.val ≠ k := fun h ↦ hj (Fin.ext h)
        simp only [p, addBefore, show j.val < k + 1 ↔ j.val < k by omega]
  obtain ⟨H, -, h₁, h₂, h₃⟩ := aux m le_rfl
  exact ⟨H, h₁, h₂, fun x ↦ (h₃ x).trans (addBefore_all _ _)⟩

end TopologyByExample.FixedPointIndex
