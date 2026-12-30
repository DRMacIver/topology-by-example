/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StarUltrafilters.FortTests
public import TopologyByExample.Spaces.StarUltrafilters.LargeFort
public import TopologyByExample.Theorems.CozeroFibres.Open

/-!
# Two obstructions from the Fort factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

theorem not_complemented : ¬ CozeroComplementedSpace Example := by
  intro h
  exact target_not_complemented
    (Full.complemented (realize code) (inducing code) firstScale.bound_infinite
      (mk_target.le.trans firstScale.stage_le_bound))

theorem not_f : ¬ FSpace Example := by
  have ho := Full.open_fst (realize code) firstScale.bound_infinite (inducing code)
  exact fun h ↦ target_not_f (CozeroFibres.fSpace_image
    (ho.isQuotientMap (eval_continuous code).fst (onto code)) ho h)

end

end TopologyByExample.StarUltrafilters
