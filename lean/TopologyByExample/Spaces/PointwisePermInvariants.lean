/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermDiscrete

/-!
# Global cardinal invariants of permutation groups

Thirteen local and global invariants are independent of the choice of
subgroup. Here we compute the ten global invariants squeezed between
cellularity or extent and weight.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

theorem density_lower : #d.I ≤ density d.Space :=
  d.cellularity_lower.trans (cellularity_le_density _)

theorem spread_lower : #d.I ≤ spread d.Space :=
  d.extent_lower.trans (extent_le_spread _)

theorem globalCardinals :
    weight d.Space = #d.I ∧ networkWeight d.Space = #d.I ∧ piWeight d.Space = #d.I ∧
    density d.Space = #d.I ∧ cellularity d.Space = #d.I ∧
    extent d.Space = #d.I ∧ spread d.Space = #d.I ∧ lindelofDegree d.Space = #d.I ∧
    hereditaryDensity d.Space = #d.I ∧ hereditaryLindelof d.Space = #d.I := by
  have hd := (density_le_weight d.Space).trans d.weight_le
  have hl := (lindelofDegree_le_weight d.Space).trans d.weight_le
  have hh := (hereditaryDensity_le_weight d.Space).trans d.weight_le
  exact ⟨d.weight_le.antisymm (d.density_lower.trans (density_le_weight _)),
    ((networkWeight_le_weight _).trans d.weight_le).antisymm
      (d.density_lower.trans (density_le_networkWeight _)),
    ((piWeight_le_weight _).trans d.weight_le).antisymm
      (d.density_lower.trans (density_le_piWeight _)),
    hd.antisymm d.density_lower,
    ((cellularity_le_density _).trans hd).antisymm d.cellularity_lower,
    ((extent_le_lindelofDegree _).trans hl).antisymm d.extent_lower,
    ((spread_le_hereditaryDensity _).trans hh).antisymm d.spread_lower,
    hl.antisymm (d.extent_lower.trans (extent_le_lindelofDegree _)),
    hh.antisymm (d.spread_lower.trans (spread_le_hereditaryDensity _)),
    ((hereditaryLindelof_le_weight _).trans d.weight_le).antisymm
      (d.spread_lower.trans (spread_le_hereditaryLindelof _))⟩

end Data

end TopologyByExample.PointwisePerm
