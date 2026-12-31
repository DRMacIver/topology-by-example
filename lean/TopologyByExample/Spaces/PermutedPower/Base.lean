/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TrianglePair.Cover
public import TopologyByExample.Theorems.TriangleGroups.Permutation
public import TopologyByExample.Theorems.FlatBundle.Cover
public import TopologyByExample.Theorems.FlatBundle.Reindex

/-!
# The permuted power bundle

Over the triangle fibre product manifold, permute seventeen copies of
the same manifold by the common permutation label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

/-- The seventeen copies of the manifold in one fibre. -/
abbrev Fibre := Fin 17 → M

instance fibreAction : MulAction Gamma Fibre := FlatBundle.reindex ρ M

theorem fibreAction_apply (g : Gamma) (x : Fibre) (i : Fin 17) :
    (g • x) i = x ((ρ g)⁻¹ i) := rfl

instance continuous_fibre : ContinuousConstSMul Gamma Fibre :=
  FlatBundle.continuous_reindex ρ M

/-- The permuted power bundle. -/
abbrev Space := FlatBundle.Total Gamma U Fibre

/-- The orbit projection from the product with the fibre. -/
def bundle : C(U × Fibre, Space) :=
  ⟨FlatBundle.mk Gamma, (FlatBundle.cover PairedPlanes.covering).continuous⟩

theorem bundle_cover : IsQuotientCoveringMap bundle Gamma :=
  FlatBundle.cover PairedPlanes.covering

end TopologyByExample.TriangleGroups.PermutedPower
