/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_generators_facts

/-!
# Halbeisen 7.S.robinson_chi_powers: explicit forms of the powers of Robinson's rotation chi

The item gives closed forms for the positive powers of the rotation `χ = ψφψ` and for the powers of its inverse,
written as alternating products of the two rotations `φ` and `ψ`. The Lean statements use `robinsonChi` for `χ`,
`hausdorffPhi` and `hausdorffPsi` for `φ` and `ψ`, and the integer power `χ ^ (-m)` for the inverse power. Both
formulas are stated for every positive natural number `m`. The proofs are by induction on the exponent: the
positive formula needs only the definition of `χ`, and the inverse formula first identifies `χ⁻¹` using
`φ² = 1` and `ψ³ = 1` (proved earlier in the book, 7.S.hausdorff_generators_facts), then runs the same kind of
induction. The item has no deferred parts, and no degenerate-case hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The inverse of `χ` is `ψ² φ ψ²`: the product `χ · ψ² φ ψ²` collapses using `ψ³ = 1` and `φ² = 1`. -/
private theorem robinsonChi_inv_eq :
    robinsonChi⁻¹ = hausdorffPsi ^ 2 * hausdorffPhi * hausdorffPsi ^ 2 := by
  apply inv_eq_of_mul_eq_one_right
  have h3 : hausdorffPsi * hausdorffPsi ^ 2 = 1 := by
    rw [← pow_succ']
    exact hausdorffPsi_cube_eq_one
  have h2 : hausdorffPhi * hausdorffPhi = 1 := by
    rw [← pow_two]
    exact hausdorffPhi_sq_eq_one
  calc hausdorffPsi * hausdorffPhi * hausdorffPsi * (hausdorffPsi ^ 2 * hausdorffPhi * hausdorffPsi ^ 2)
      = hausdorffPsi * hausdorffPhi * (hausdorffPsi * hausdorffPsi ^ 2) * hausdorffPhi * hausdorffPsi ^ 2 := by
        simp only [mul_assoc]
    _ = hausdorffPsi * (hausdorffPhi * hausdorffPhi) * hausdorffPsi ^ 2 := by
        rw [h3]
        simp only [mul_one, mul_assoc]
    _ = hausdorffPsi * hausdorffPsi ^ 2 := by
        rw [h2, mul_one]
    _ = 1 := h3

/-- Positive powers of `χ`, indexed by the successor `n + 1`, in the book's form. -/
private theorem robinsonChi_pow_succ_formula (n : ℕ) :
    robinsonChi ^ (n + 1) = hausdorffPsi * (hausdorffPhi * hausdorffPsi ^ 2) ^ n * hausdorffPhi * hausdorffPsi := by
  induction n with
  | zero => simp [robinsonChi]
  | succ k ih =>
    rw [pow_succ robinsonChi (k + 1), ih, pow_succ (hausdorffPhi * hausdorffPsi ^ 2) k]
    simp only [robinsonChi, mul_assoc, sq]

/-- The `ψ⁴` collapse used in the inverse formula: `ψ² · ψ² = ψ`, from `ψ³ = 1`. -/
private theorem psi_sq_mul_psi_sq : hausdorffPsi ^ 2 * hausdorffPsi ^ 2 = hausdorffPsi := by
  rw [← pow_add, show (2 : ℕ) + 2 = 1 + 3 from rfl, pow_add, hausdorffPsi_cube_eq_one, pow_one, mul_one]

/-- The inverse powers of `χ`, indexed by the successor `n + 1`, in the book's form. -/
private theorem robinsonChi_inv_pow_succ_formula (n : ℕ) :
    (robinsonChi ^ (n + 1))⁻¹ = hausdorffPsi ^ 2 * hausdorffPhi * (hausdorffPsi * hausdorffPhi) ^ n * hausdorffPsi ^ 2 := by
  induction n with
  | zero => simp [robinsonChi_inv_eq]
  | succ k ih =>
    have hcollapse : ∀ Z : SO3, hausdorffPsi ^ 2 * (hausdorffPsi ^ 2 * Z) = hausdorffPsi * Z := by
      intro Z
      rw [← mul_assoc, psi_sq_mul_psi_sq]
    rw [pow_succ robinsonChi (k + 1), mul_inv_rev, ih, robinsonChi_inv_eq,
      pow_succ' (hausdorffPsi * hausdorffPhi) k]
    simp only [mul_assoc]
    rw [hcollapse]

/-- Halbeisen 7.S.robinson_chi_powers. For every positive `m`, the `m`-th power of `χ` equals
`ψ (φ ψ²)^{m-1} φ ψ`. -/
theorem robinsonChi_pow_eq_psi_phi_psi_sq_pow (m : ℕ) (hm : 0 < m) :
    robinsonChi ^ m = hausdorffPsi * (hausdorffPhi * hausdorffPsi ^ 2) ^ (m - 1) * hausdorffPhi * hausdorffPsi := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  rw [Nat.add_sub_cancel]
  exact robinsonChi_pow_succ_formula n

/-- Halbeisen 7.S.robinson_chi_powers. For every positive `m`, the inverse of the `m`-th power of `χ`, that is
`χ ^ (-m)`, equals `ψ² φ (ψ φ)^{m-1} ψ²`. -/
theorem robinsonChi_zpow_neg_eq_psi_sq_phi_psi_phi_pow (m : ℕ) (hm : 0 < m) :
    robinsonChi ^ (-(m : ℤ)) = hausdorffPsi ^ 2 * hausdorffPhi * (hausdorffPsi * hausdorffPhi) ^ (m - 1) * hausdorffPsi ^ 2 := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  rw [Nat.add_sub_cancel, zpow_neg, zpow_natCast, robinsonChi_inv_pow_succ_formula n]

end Halbeisen
