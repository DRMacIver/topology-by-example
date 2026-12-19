/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerClasses

/-!
# A parity obstruction for the two odd-dimensional multipliers

A natural operation that detects precisely the nonzero classes in degree
three forces the multipliers in degrees three and five to have the same
parity. Their sum cannot be one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- On a class detected modulo two, a scalar action is zero precisely
when the multiplier is even. -/
theorem exact_pull_iff (f : C(X, X)) (a : Co X (n + 1)) (ha : δ a = 0) (hn : ¬Exact a)
    (k : ℤ) (hk : (singularHomologyMap F f (n + 1)).hom = k • LinearMap.id) :
    Exact (pull f a) ↔ (k : F) = 0 := by
  have hp : δ (pull f a) = 0 := by simp [ha]
  rw [← cls_zero_iff _ hp, cls_pull f a ha hp, hk]
  have eq : (cls a ha).comp (k • LinearMap.id) = (k : F) • cls a ha := by
    apply LinearMap.ext
    intro x
    simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearMap.id_apply,
      map_zsmul, Int.cast_smul_eq_zsmul]
  rw [eq, smul_eq_zero, cls_zero_iff, or_iff_left hn]

/-- A cocycle representing a generator in the rank-one case. -/
theorem exists_detected (e : SingularHomology F X (n + 1) ≃ₗ[F] F) :
    ∃ a : Co X (n + 1), δ a = 0 ∧ ¬Exact a := by
  obtain ⟨a, ha, he⟩ := exists_co e.toLinearMap
  refine ⟨a, ha, ?_⟩
  rw [← cls_zero_iff _ ha, he]
  intro hz
  have h := LinearMap.congr_fun hz (e.symm 1)
  simp at h

/-- Any natural operation from degree three to degree five which detects
nonvanishing forces an odd Lefschetz number when these are the only
positive degrees. -/
theorem obstruction (e : SingularHomology F X 3 ≃ₗ[F] F) (op : Co X 3 → Co X 5)
    (closed : ∀ a, δ a = 0 → δ (op a) = 0)
    (detect : ∀ a, δ a = 0 → (Exact (op a) ↔ Exact a)) (f : C(X, X))
    (nat : ∀ a, pull f (op a) = op (pull f a)) (r s : ℤ)
    (hr : (singularHomologyMap F f 3).hom = r • LinearMap.id)
    (hs : (singularHomologyMap F f 5).hom = s • LinearMap.id) :
    1 - (r : ℚ) - (s : ℚ) ≠ 0 := by
  obtain ⟨a, ha, hn⟩ := exists_detected e
  have par : (s : F) = 0 ↔ (r : F) = 0 := by
    rw [← exact_pull_iff f (op a) (closed a ha) (mt (detect a ha).mp hn) s hs, nat,
      detect _ (by simp [ha]), exact_pull_iff f a ha hn r hr]
  intro h
  have he : 1 - r - s = 0 := by exact_mod_cast h
  have hz : 1 - (r : F) - (s : F) = 0 := by exact_mod_cast congrArg (Int.cast (R := F)) he
  exact (show ∀ x y : F, (y = 0 ↔ x = 0) → 1 - x - y ≠ 0 by decide) _ _ par hz

end TopologyByExample.CWPower
