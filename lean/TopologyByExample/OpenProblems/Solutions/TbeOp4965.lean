/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.KleinBottle

/-!
# Resolution of TBE-OP-4965

The Klein bottle `KleinBottle` is a compact connected CW-complex that is aspherical
(covered by the contractible plane `ℝ × ℝ`) and whose integral homology has 2-torsion
(`H₁(K; ℤ) ≅ ℤ ⊕ ℤ/2ℤ`), so it does not have torsion-free homology.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Resolution of `TBE-OP-4965`: the Klein bottle is an aspherical compact connected
CW-complex without torsion-free integral homology. -/
theorem tbe_op_4965 :
    FrontierMined.CompactConnectedCwComplexesRowMUA2x004AsphericalAndNotTorsionFreeHomology :=
  ⟨KleinBottle, inferInstance, KleinBottle.asphericalSpace, inferInstance, inferInstance,
    KleinBottle.cwComplexSpace, KleinBottle.not_torsionFreeHomologySpace⟩

end TopologyByExample.OpenProblems.Solutions
