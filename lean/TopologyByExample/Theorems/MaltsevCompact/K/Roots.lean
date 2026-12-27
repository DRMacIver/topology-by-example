/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Splitting

/-!
# Root constraints for the two summands

A root in the closed disk gives a bounded geometric sequence. The
reciprocal equation controls the other summand by a backward geometric
sequence. Consequently one may contract the unwanted term of each pencil
while preserving invertibility along the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

theorem inner {x : X} {v : E.V} (hv : E.p x v = v) {a : ℂ} (ha : ‖a‖ ≤ 1)
    (he : L.A.a x v + a • L.B.a x v = 0) : L.positive.p x v = v := by
  apply (L.pos_fixed x v).mpr
  refine ⟨fun i ↦ a ^ i • v, ⟨fun i ↦ by rw [map_smul, hv], ⟨‖v‖, fun i ↦ ?_⟩,
    fun i ↦ ?_⟩, by simp⟩
  · rw [norm_smul, norm_pow]
    exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) ha)
  · rw [map_smul, pow_succ, map_smul, mul_smul, ← smul_add, he, smul_zero]

theorem outer {x : X} {v : E.V} (hv : E.p x v = v) {a : ℂ} (ha : ‖a‖ ≤ 1)
    (he : a • L.A.a x v + L.B.a x v = 0) : L.positive.p x v = 0 := by
  let u := fun i : ℤ ↦ if i ≤ 0 then -(a ^ (1 - i).toNat • v) else 0
  have h : L.Impulse x (L.B.a x v) u := by
    refine ⟨fun i ↦ by simp [u, apply_ite (E.p x), hv], ⟨‖v‖, fun i ↦ ?_⟩, fun i ↦ ?_⟩
    · unfold u
      split
      · rw [norm_neg, norm_smul, norm_pow]
        exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) ha)
      · rw [norm_zero]
        exact norm_nonneg _
    · rcases lt_trichotomy i 0 with hi | rfl | hi
      · simp only [u, hi.le, show i + 1 ≤ 0 from by omega, hi.ne, ↓reduceIte]
        rw [show (1 - i).toNat = (1 - (i + 1)).toNat + 1 from by omega, pow_succ,
          map_neg, map_neg, map_smul, map_smul, mul_smul, ← neg_add, ← smul_add, he,
          smul_zero, neg_zero]
      · simp [u, eq_neg_of_add_eq_zero_left he]
      · simp [u, hi.not_ge, show ¬ i + 1 ≤ 0 from by omega, hi.ne']
  rw [L.pos_apply x v hv]
  exact congrFun ((L.of_fixed x _ (L.B.maps x _ hv)).unique h) 1

/-- No loss of injectivity when scaling the constant coefficient on
the positive part and the linear coefficient on the negative part. -/
theorem regular_split (x : X) (z : Circle) (t : ℂ) (ht : ‖t‖ ≤ 1) (v w : E.V)
    (hv : L.positive.p x v = v) (hw : L.negative.p x w = w)
    (he : t • L.A.a x v + (z : ℂ) • L.B.a x v +
      (L.A.a x w + t • (z : ℂ) • L.B.a x w) = 0) : v = 0 ∧ w = 0 := by
  have pv := L.pos_source hv
  have pw := L.neg_source hw
  have hv' := congrArg (L.target x) he
  rw [map_add, map_add, map_smul, map_smul, map_add, map_smul, map_smul,
    L.target_A x v pv, L.target_B x v pv, L.target_A x w pw, L.target_B x w pw, hv,
    L.neg_kernel hw, map_zero, map_zero, smul_zero, smul_zero, add_zero, add_zero, map_zero] at hv'
  rw [hv', zero_add, smul_smul] at he
  have e := congrArg ((z : ℂ)⁻¹ • ·) hv'
  rw [smul_add, smul_smul, inv_smul_smul₀ z.coe_ne_zero, smul_zero] at e
  exact ⟨hv.symm.trans (L.outer pv (by simpa using ht) e),
    (L.inner pw (by simpa using ht) he).symm.trans (L.neg_kernel hw)⟩

end Pencil

end TopologyByExample.MaltsevCompact.K
