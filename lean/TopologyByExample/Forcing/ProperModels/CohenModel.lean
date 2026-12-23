/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Souslin's hypothesis, a large covering number and a large power of `ℵ₁`

Alternate Cohen forcing with the poset of countable trees which destroys Souslin trees. The Cohen
reals give `cov(ℳ) = ℵ₂`. Both iterands are row preserving, so `non(ℳ) = ℵ₁`. The last model has no
Souslin tree and satisfies `𝔠 < 2^ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration

/-- **Souslin's hypothesis with `non(ℳ) = ℵ₁ < cov(ℳ)` and `𝔠 < 2^ℵ₁`** is realised. -/
theorem UniverseProfile.realised_noSouslin_cohen_power :
    (withoutTree true true false true true false false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  have hA := supplies_cohen_isPicIn M aleph2In_mem ho
  refine ⟨cohenSpec M aleph2In_mem ho, hA, supplies_cohen_addsReal M _ ho, fun G hG ↦ ?_⟩
  have hn := souslinFree_meagreUniformityEqAleph1In hCH
    (supplies_cohen_rowPreserving M aleph2In_mem ho) hG
  have hcov := (allPic_souslinFree hA).not_meagreCovering hCH hG
    (supplies_cohen_addsCohen M aleph2In_mem ho).cofinally_left
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := fun h ↦ hcov (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_true rfl hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_true rfl hd, iff_of_true rfl hcov, iff_of_false Bool.false_ne_true (not_not_intro hn),
    iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing
