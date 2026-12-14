/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.Spaces.KleinBottle

/-!
# Resolution of TBE-OP-4966

The Klein bottle `KleinBottle` is a compact connected CW-complex with torsion-free
fundamental group (`π₁(K) ≅ ℤ ⋊ ℤ`) whose integral homology has 2-torsion
(`H₁(K; ℤ) ≅ ℤ ⊕ ℤ/2ℤ`), so it does not have torsion-free homology.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open FrontierMined in
/-- Resolution of `TBE-OP-4966`: the Klein bottle is a compact connected CW-complex with
torsion-free fundamental group and non-torsion-free integral homology. -/
theorem tbe_op_4966 :
    CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 :=
  ⟨KleinBottle, inferInstance, inferInstance, inferInstance, KleinBottle.cwComplexSpace,
    KleinBottle.torsionFreeFundamentalGroupSpace, KleinBottle.not_torsionFreeHomologySpace⟩

end TopologyByExample.OpenProblems.Solutions
