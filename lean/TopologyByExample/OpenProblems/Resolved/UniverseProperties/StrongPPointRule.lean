/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.StrongPPoint
public import TopologyByExample.Forcing.JointProfiles.StrongPPointKept
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules

/-!
# Strong P-points and sequential compactness: the rule

If `𝔠 = ℵ₂ = 2^ℵ₁` and no ultrafilter on `ℕ` has pseudointersections for its subfamilies of size
`ℵ₁`, then some compact Hausdorff space with at most `𝔠` points is not sequentially compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open UniverseProperty CardinalCharacteristics

/-- Rule: `𝔠 = ℵ₂`, `2^ℵ₁ = 𝔠` and no strong P-point refute `T`. -/
theorem C2_and_not_X_and_noStrongPPoint_imp_not_T (hc : C2) (hx : ¬X) (h : NoStrongPPoint) :
    ¬T := fun ht ↦
  (T_iff_library.mp ht).not_noStrongPPoint hc
    (by_contra fun hp ↦ hx (not_two_pow_aleph_one_eq_imp_X hp)) h

assert_standard_axioms C2_and_not_X_and_noStrongPPoint_imp_not_T
assert_standard_axioms TopologyByExample.Forcing.NoStrongPPointIn.univ_iff
assert_standard_axioms TopologyByExample.Forcing.NoStrongPPointIn.exists_sentence
assert_standard_axioms TopologyByExample.Forcing.NoStrongPPointIn.extend_small
assert_standard_axioms TopologyByExample.Forcing.NoStrongPPointIn.souslinTree

end TopologyByExample.UniversePrinciple
