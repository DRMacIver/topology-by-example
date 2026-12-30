/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.PointFamilies
public import TopologyByExample.Spaces.Independence.DenseFedorchuk

/-!
# Pytkeev families on two Fedorchuk subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open OrdinalCombinatorics

/-- All subspaces of Fedorchuk's compactum inherit the Pytkeev property. -/
theorem fedorchuk_pytkeev {d : Diamond} (S : Set (Fedorchuk.Space d)) :
    PytkeevSpace S :=
  have := Fedorchuk.countablyTightSpace d
  pytkeev_compact_subtype S

/-- This applies to the small Fedorchuk subspace. -/
theorem small_pytkeev (d : Diamond) : PytkeevSpace (SmallFedorchuk.Space d) :=
  fedorchuk_pytkeev _

/-- This applies to the trace with dense isolated points too. -/
theorem dense_pytkeev (d : Diamond) : PytkeevSpace (DenseFedorchuk.Space d) :=
  fedorchuk_pytkeev _

end TopologyByExample.Independence
