/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ReflectedPower.Permutation
public import TopologyByExample.Spaces.ReflectedPower.Action
public import TopologyByExample.Spaces.PermutedPower.Base

/-!
# The reflected-base permuted power bundle

Use the second triangle's original label for the permutation action,
while the new label determines the group acting on the base planes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Reflected

open PermutedPower (Fibre)
open PairedPlanes (Cover)

instance fibreAction : MulAction Deck Fibre := FlatBundle.reindex ρ PairedPlanes.Space

theorem fibreAction_apply (g : Deck) (x : Fibre) (i : Fin 17) :
    (g • x) i = x ((ρ g)⁻¹ i) := rfl

instance continuous_fibre : ContinuousConstSMul Deck Fibre :=
  FlatBundle.continuous_reindex ρ PairedPlanes.Space

/-- The total space over the reflected base. -/
abbrev Space := FlatBundle.Total Deck Cover Fibre

/-- Quotient map from the trivial bundle upstairs. -/
def bundle : C(Cover × Fibre, Space) :=
  ⟨FlatBundle.mk Deck, (FlatBundle.cover base_cover).continuous⟩

theorem bundle_cover : IsQuotientCoveringMap bundle Deck := FlatBundle.cover base_cover

end TopologyByExample.TriangleGroups.Reflected
