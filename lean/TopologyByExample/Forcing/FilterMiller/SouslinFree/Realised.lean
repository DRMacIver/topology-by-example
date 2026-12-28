/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# The forcing with big families and Souslin's hypothesis

Alternate the forcing with big families with the poset of countable trees which destroys all Souslin
trees. Cofinally many iterands add unsplit sets, so `𝔰 > ℵ₁`. All iterands preserve P-points, so
`𝔟 = cov(ℳ) = ℵ₁`, and Borel's conjecture fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open ProperIteration

/-- **Souslin's hypothesis with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem realised_noSouslin_filterMiller (power : Bool) :
    (withoutTree power false false true false true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ⟨FilterMiller.iterSpec M,
    FilterMiller.supplies_isPicIn, FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal,
    fun G hG ↦ ?_⟩
  have hs := (allPic_souslinFree FilterMiller.supplies_isPicIn).not_splitting hCH hG
    FilterMiller.supplies_addsUnsplit.cofinally_left
  have hr := souslinFree_reaping hCH FilterMiller.supplies_isPicIn
    FilterMiller.supplies_preservesPPoints hG
  have hb := hr.boundingNumberEqAleph1In
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_true rfl hd,
    iff_of_false Bool.false_ne_true (not_not_intro hr.meagreCoveringEqAleph1In),
    iff_of_true rfl hn, iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing.UniverseProfile
