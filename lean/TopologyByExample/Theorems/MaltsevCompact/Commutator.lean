/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Tactic.Group

/-!
# Moving powers between commuting boundary values

If two nullhomotopic maps to a group commute on a subspace, the
commutator of their powers depends up to pointed homotopy on the
product of the exponents. The homotopies are constant on the subspace.
The proof expands each commutator as a product of conjugates and then
contracts the conjugating maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open ContinuousMap
open scoped unitInterval

variable {G Z : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [TopologicalSpace Z] {A : Set Z} {a b a' b' : C(Z, G)}

/-- Commutator written as the discrepancy between the two orders of multiplication. -/
def discrepancy {H : Type} [Group H] (x y : H) : H := x⁻¹ * y⁻¹ * x * y

theorem discrepancy_eq_one {H : Type} [Group H] {x y : H} (h : Commute x y) :
    discrepancy x y = 1 := by
  rw [discrepancy, mul_assoc _ x y, h.eq]
  group

/-- Multiply two homotopies which are stationary on the same subspace. -/
theorem relative_mul (ha : a.HomotopicRel a' A) (hb : b.HomotopicRel b' A) :
    (a * b).HomotopicRel (a' * b') A := by
  obtain ⟨H⟩ := ha
  obtain ⟨J⟩ := hb
  refine ⟨{ toFun := fun p ↦ H p * J p
            continuous_toFun := H.continuous.mul J.continuous
            map_zero_left := fun z ↦ congrArg₂ (· * ·) (H.apply_zero z) (J.apply_zero z)
            map_one_left := fun z ↦ congrArg₂ (· * ·) (H.apply_one z) (J.apply_one z)
            prop' := fun t _ h ↦ congrArg₂ (· * ·) (H.eq_fst t h) (J.eq_fst t h) }⟩

/-- Conjugation by a nullhomotopic map preserves the relative homotopy
class of a map equal to the identity on the given subspace. -/
theorem relative_conjugate (ha : a.Homotopic 1) (hb : ∀ z ∈ A, b z = 1) :
    (a⁻¹ * b * a).HomotopicRel b A := by
  obtain ⟨H⟩ := ha
  refine ⟨{ toFun := fun p ↦ (H p)⁻¹ * b p.2 * H p
            continuous_toFun := (H.continuous.inv.mul
              (b.continuous.comp continuous_snd)).mul H.continuous
            map_zero_left := ?_
            map_one_left := ?_
            prop' := ?_ }⟩
  · intro z
    simp
  · intro z
    simp
  · intro t z hz
    simp [hb z hz]

/-- Powers of nullhomotopic maps are nullhomotopic. -/
theorem null_power (ha : a.Homotopic 1) (m : ℕ) : (a ^ m).Homotopic 1 := by
  obtain ⟨H⟩ := ha
  exact ⟨⟨⟨fun p ↦ H p ^ m, H.continuous.pow m⟩, by simp, by simp⟩⟩

private theorem power_left (ha : a.Homotopic 1) (h : ∀ z ∈ A, Commute (a z) (b z)) (m : ℕ) :
    (discrepancy (a ^ m) b).HomotopicRel (discrepancy a b ^ m) A := by
  induction m with
  | zero =>
    simp only [pow_zero, discrepancy, inv_one, one_mul, mul_one, inv_mul_cancel]
    exact .refl _
  | succ m ih =>
    have ht (z : Z) (hz : z ∈ A) : discrepancy (a ^ m) b z = 1 := by
      simpa [discrepancy] using discrepancy_eq_one ((h z hz).pow_left m)
    have eq : discrepancy (a ^ (m + 1)) b =
        (a⁻¹ * discrepancy (a ^ m) b * a) * discrepancy a b := by
      unfold discrepancy
      group
    rw [eq, pow_succ]
    exact relative_mul ((relative_conjugate ha ht).trans ih) (.refl _)

private theorem power_right (hb : b.Homotopic 1) (h : ∀ z ∈ A, Commute (a z) (b z)) (m : ℕ) :
    (discrepancy a (b ^ m)).HomotopicRel (discrepancy a b ^ m) A := by
  induction m with
  | zero =>
    simp only [pow_zero, discrepancy, inv_one, mul_one, inv_mul_cancel]
    exact .refl _
  | succ m ih =>
    have ht (z : Z) (hz : z ∈ A) : discrepancy a (b ^ m) z = 1 := by
      simpa [discrepancy] using discrepancy_eq_one ((h z hz).pow_right m)
    have eq : discrepancy a (b ^ (m + 1)) =
        discrepancy a b * (b⁻¹ * discrepancy a (b ^ m) * b) := by
      unfold discrepancy
      group
    rw [eq, pow_succ']
    exact relative_mul (.refl _) ((relative_conjugate hb ht).trans ih)

/-- Move an exponent across a commutator relative to the commuting locus. -/
theorem discrepancy_powers (ha : a.Homotopic 1) (hb : b.Homotopic 1)
    (h : ∀ z ∈ A, Commute (a z) (b z)) (m n : ℕ) :
    (discrepancy (a ^ m) (b ^ n)).HomotopicRel (discrepancy a (b ^ (n * m))) A := by
  rw [pow_mul]
  have hc (z : Z) (hz : z ∈ A) : Commute (a z) ((b ^ n) z) := by
    simpa using (h z hz).pow_right n
  exact (power_left ha hc m).trans (power_right (null_power hb n) hc m).symm

end TopologyByExample.MaltsevCompact
