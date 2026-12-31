/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.RemainderSingleFixedPoint

/-!
# A nontrivial bounded finite-to-one surjection of ℕ* under CH

The autohomeomorphism with a single fixed point realizes the bound one.
Conjugating by the identification of the two presentations of the remainder
preserves the action on ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.RemainderSurjection

/-- TBE-OP-2997 holds under CH. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.NontrivialFiniteToOneSurjectionBetaNatRemainder := by
  obtain ⟨h, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_ch hch
  let r := Solutions.TbeOp2653.remainderHomeomorph
  let f := (r.trans h).trans r.symm
  refine ⟨1, f, zero_lt_one, f.continuous, f.surjective, ?_, ?_⟩
  · intro y
    have he : f ⁻¹' {y} = {f.symm y} := by
      ext x
      exact ⟨fun h ↦ f.injective (h.trans (f.apply_symm_apply y).symm),
        fun h ↦ (congrArg f h).trans (f.apply_symm_apply y)⟩
    simp [he]
  rintro ⟨g, hg⟩
  obtain ⟨u, hu⟩ := hh g
  apply hu
  have he := hg (r.symm u)
  simp only [f, Homeomorph.trans_apply, r.apply_symm_apply] at he
  exact he

end TopologyByExample.OpenProblems.Resolved.RemainderSurjection
