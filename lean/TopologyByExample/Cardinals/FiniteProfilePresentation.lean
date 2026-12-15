/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileCheck
public import TopologyByExample.Spaces.FinitePresentation22851dff
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The 93-point presentation space

Six minimal opens and 42 closed points give the density and the
Lindelöf degree. An antichain of 45 points consists of the labels
20 through 39, 62 through 85, and 88. A chain cover with 45 colors
certifies that this antichain has maximum size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open FinitePoset FinitePoset.Pi1Cert.Examples

namespace Examples

private def presentation : Table (Fin 93) sample22851dffSpaceCode.Space where
  point := (Code.equivFin (c := sample22851dffSpaceCode)).symm
  rel i j := (sample22851dffSpaceCode.row i).testBit j
  spec i j := Topology.IsUpperSet.specializes_iff_le (a := ⟨i, i.isLt⟩)
    (b := (⟨j, j.isLt⟩ : sample22851dffSpaceCode.Space))

private def sources : Fin 6 → Fin 93 := ![86, 87, 89, 90, 91, 92]

private def sinks : Fin 42 → Fin 93 :=
  ![0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
    40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61]

private def middle : Fin 45 → Fin 93 :=
  ![20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39,
    62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81,
    82, 83, 84, 85, 88]

private def chains : Fin 93 → Fin 45 :=
  ![14, 43, 38, 41, 42, 0, 1, 39, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13,
    43, 38, 41, 42, 0, 1, 39, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
    35, 44, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
    44, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
    36, 37, 38, 39, 40, 41, 42, 43, 44]

set_option maxHeartbeats 1200000 in
-- Verify comparability for the chain cover and antichain on all 93 points in the kernel.
/-- The 93-point finite presentation example has spread 45. -/
theorem finitePresentation22851dff :
    Profile sample22851dffSpaceCode.Space 93 93 6 42 45 42 :=
  presentation.profile_t0 sources sinks middle chains (by decide +kernel)

assert_standard_axioms finitePresentation22851dff

end Examples

end TopologyByExample.Cardinals.Unfloored
