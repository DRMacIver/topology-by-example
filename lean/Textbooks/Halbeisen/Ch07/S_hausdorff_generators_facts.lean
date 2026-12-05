/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_generators_facts: the generators of the Hausdorff group

The item records the geometry of the two rotations `φ` and `ψ` of `SO(3)` that generate Hausdorff's group `H`:
`φ` is a half-turn about the line through `(1, 0, 1)`, `ψ` is a rotation through `2π/3` about the `z`-axis, so
`φ² = ψ³ = ι`, `φ = φ⁻¹`, `ψ² = ψ⁻¹`, and `ψ⁻¹` has the displayed matrix. The glossary has no notion of
rotation angle or axis, so each rotation is stated by its action: the half-turn by fixing the axis and reversing
the orthogonal plane, the rotation through `2π/3` by its explicit action on coordinates (the sense of the turn is
the one fixed by the book's matrix `ψ`). The vector `(a, b, c)` is `hausdorffVec a b c`, a local definition.
Each claim of the item is a separate theorem whose proof is left for the proof stage. No hypothesis is added.
The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen 7.S.hausdorff_generators_facts. The vector of `ℝ³` with coordinates `a`, `b`, `c`. new
(a local notation for the coordinate vectors used in the statements below). -/
def hausdorffVec (a b c : ℝ) : R3 := WithLp.toLp 2 ![a, b, c]

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `φ` fixes the axis vector `(1, 0, 1)`. -/
theorem hausdorffPhi_fixes_axis : rotate hausdorffPhi (hausdorffVec 1 0 1) = hausdorffVec 1 0 1 := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `φ` acts as minus the identity on the plane
orthogonal to the axis `(1, 0, 1)`, which is the set of vectors with first and third coordinates summing to
zero. Together with the previous fact this says that `φ` is a half-turn about that axis. -/
theorem hausdorffPhi_negates_orthogonal_plane (v : R3) (hv : WithLp.ofLp v 0 + WithLp.ofLp v 2 = 0) :
    rotate hausdorffPhi v = -v := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `ψ` fixes the `z`-axis vector `(0, 0, 1)`. -/
theorem hausdorffPsi_fixes_z_axis : rotate hausdorffPsi (hausdorffVec 0 0 1) = hausdorffVec 0 0 1 := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The linear map `ψ` is a rotation through the angle `2π/3`
about the `z`-axis: it acts on the first two coordinates by the rotation matrix of that angle and fixes the
third. -/
theorem hausdorffPsi_rotation_through_two_pi_over_three (v : R3) :
    rotate hausdorffPsi v =
      hausdorffVec
        (Real.cos (2 * Real.pi / 3) * WithLp.ofLp v 0 - Real.sin (2 * Real.pi / 3) * WithLp.ofLp v 1)
        (Real.sin (2 * Real.pi / 3) * WithLp.ofLp v 0 + Real.cos (2 * Real.pi / 3) * WithLp.ofLp v 1)
        (WithLp.ofLp v 2) := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The square of `φ` is the identity `ι`. -/
theorem hausdorffPhi_sq_eq_one : hausdorffPhi ^ 2 = 1 := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The cube of `ψ` is the identity `ι`. -/
theorem hausdorffPsi_cube_eq_one : hausdorffPsi ^ 3 = 1 := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The generator `φ` is its own inverse, `φ = φ⁻¹`. -/
theorem hausdorffPhi_eq_inv : hausdorffPhi = hausdorffPhi⁻¹ := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The square of `ψ` is its inverse, `ψ² = ψ⁻¹`. -/
theorem hausdorffPsi_sq_eq_inv : hausdorffPsi ^ 2 = hausdorffPsi⁻¹ := by
  sorry

/-- Halbeisen 7.S.hausdorff_generators_facts. The matrix of `ψ⁻¹` is one half times the matrix with rows
`(-1, √3, 0)`, `(-√3, -1, 0)`, `(0, 0, 2)`. -/
theorem hausdorffPsi_inv_matrix :
    (((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ)) =
      (1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2] := by
  sorry

end Halbeisen
