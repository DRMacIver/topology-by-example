/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition

/-!
# A model of Souslin's hypothesis with large cardinal invariants and no uncountable `Q`-set

Iterate Mathias forcing, Cohen forcing and the poset of countable trees which destroys Souslin
trees, each at cofinally many stages. In the last model `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and `non(ℳ)` are all
uncountably large, that is, greater than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration

/-- **Souslin's hypothesis with `𝔰, 𝔟, cov(ℳ) > ℵ₁` and without uncountable `Q`-sets** is realised,
with `2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_mathias_cohen (power : Bool) :
    (withoutTree power false true true true true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  let C := cohenSpec M (mathiasIterSpec M).κ_mem (mathiasIterSpec M).κ_ord
  have hA : Supplies (limitMix (mathiasIterSpec M) C) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
      (supplies_cohen_isPicIn M _ _)
  refine ⟨limitMix (mathiasIterSpec M) C, hA,
    supplies_limitMix (supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _)
      (supplies_cohen_addsReal M _ _), fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_limit
  have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_limit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
  have hd := fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hn := fun h ↦ hb (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_true rfl hb, iff_of_true rfl hd,
    iff_of_true rfl hcov, iff_of_true rfl hn, iff_of_false Bool.false_ne_true hB,
    iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing
