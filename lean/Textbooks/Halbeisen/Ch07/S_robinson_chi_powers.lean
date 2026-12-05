/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.robinson_chi_powers: explicit forms of the powers of Robinson's rotation chi

The item gives closed forms for the positive powers of the rotation `χ = ψφψ` and for the powers of its inverse,
written as alternating products of the two rotations `φ` and `ψ`. The Lean statements use `robinsonChi` for `χ`,
`hausdorffPhi` and `hausdorffPsi` for `φ` and `ψ`, and the integer power `χ ^ (-m)` for the inverse power. Both
formulas are stated for every positive natural number `m`. The book leaves the verification to the reader by
induction on `m`; no proof is given here yet. The item has no deferred parts, and no degenerate-case hypothesis
is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 7.S.robinson_chi_powers. For every positive `m`, the `m`-th power of `χ` equals
`ψ (φ ψ²)^{m-1} φ ψ`. -/
theorem robinsonChi_pow_eq_psi_phi_psi_sq_pow (m : ℕ) (hm : 0 < m) :
    robinsonChi ^ m = hausdorffPsi * (hausdorffPhi * hausdorffPsi ^ 2) ^ (m - 1) * hausdorffPhi * hausdorffPsi := by
  sorry

/-- Halbeisen 7.S.robinson_chi_powers. For every positive `m`, the inverse of the `m`-th power of `χ`, that is
`χ ^ (-m)`, equals `ψ² φ (ψ φ)^{m-1} ψ²`. -/
theorem robinsonChi_zpow_neg_eq_psi_sq_phi_psi_phi_pow (m : ℕ) (hm : 0 < m) :
    robinsonChi ^ (-(m : ℤ)) = hausdorffPsi ^ 2 * hausdorffPhi * (hausdorffPsi * hausdorffPhi) ^ (m - 1) * hausdorffPsi ^ 2 := by
  sorry

end Halbeisen
