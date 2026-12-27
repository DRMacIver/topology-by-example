/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.StableSquare
public import TopologyByExample.Theorems.Banach.Reflexivity.LpSeparable

/-!
# Separable complete groups with stable norms

Bundling the group together with its stability and topological hypotheses
allows constructions by well-founded induction using sup products and
countable ℓ² sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.Banach

/-- A complete separable normed additive group with stable norm. -/
structure StableGroup where
  /-- Underlying space. -/
  Carrier : Type
  /-- The normed group structure. -/
  [group : NormedAddCommGroup Carrier]
  /-- Norm completeness. -/
  [complete : CompleteSpace Carrier]
  /-- A countable dense set exists. -/
  [separable : SeparableSpace Carrier]
  /-- Iterated ultralimits of the squared norm commute on bounded families. -/
  stable : HasStableNorm Carrier

attribute [instance] StableGroup.group StableGroup.complete StableGroup.separable

namespace StableGroup

/-- The additive group of the real line. -/
def real : StableGroup where
  Carrier := ℝ
  stable := hasStableNorm_real

/-- Sup product. -/
def prod (E F : StableGroup) : StableGroup where
  Carrier := E.Carrier × F.Carrier
  stable := E.stable.prod F.stable

/-- A countable ℓ² sum of stable groups. -/
def sum₂ {ι : Type} [Countable ι] (E : ι → StableGroup) : StableGroup where
  Carrier := lp (fun i ↦ (E i).Carrier) 2
  separable := separableSpace_lp_sum _ (by simp)
  stable := HasStableNorm.lp_two fun i ↦ (E i).stable

end StableGroup

end TopologyByExample.Banach
