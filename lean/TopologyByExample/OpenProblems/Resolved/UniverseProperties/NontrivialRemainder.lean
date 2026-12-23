/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Forcing.JointProfiles.OneBound
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.OpenProblems.Resolved.RemainderNontrivialUnderCH

/-!
# A nontrivial autohomeomorphism of `ℕ*` from localisation below one bound

If `ℵ₁` slaloms of width `w` capture all functions below one function which is much larger than
`w`, then some autohomeomorphism of `βℕ \ ℕ` is not induced by a bijection between cofinite sets.
The argument is that of S. Shelah and J. Steprāns, *Non-trivial automorphisms of `𝒫(ℕ)/[ℕ]^{<ℵ₀}`
from variants of small dominating number* (2015).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RemainderSlaloms

/-- Localisation below one bound gives a nontrivial autohomeomorphism of `ℕ*`. -/
theorem exists_not_isTrivial_of_oneBoundLocalization (hL : SetTheory.OneBoundLocalization) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h := by
  obtain ⟨h, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_oneBoundLocalization hL
  let r := TbeOp2653.remainderHomeomorph
  refine ⟨(r.trans h).trans r.symm, fun ht ↦ ?_⟩
  obtain ⟨g, hg⟩ := RemainderCH.exists_map_of_isTrivial ht
  obtain ⟨u, hu⟩ := hh g
  refine hu ?_
  have := hg (r.symm u)
  simp only [Homeomorph.trans_apply, r.apply_symm_apply] at this
  exact this

assert_standard_axioms exists_not_isTrivial_of_oneBoundLocalization

end TopologyByExample.OpenProblems.Solutions.RemainderSlaloms
