/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Spaces.RudinCollectionwiseNormal
public import TopologyByExample.Spaces.RudinProfileBasic

/-!
# Collectionwise normality does not imply full T4

The original Rudin space has arbitrary indexed disjoint open expansions but
fails countable paracompactness, so it cannot have the full T4 covering property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.RudinDowker

instance : CollectionwiseNormalSpace Space where
  expand S _ hS := collectionwise_normal (fun s : S ↦ s.val) hS

/-- Collectionwise normality need not imply the full T4 covering property. -/
theorem collectionwiseNormal_not_fullyT4 :
    CollectionwiseNormalSpace Space ∧ ¬FullyT4Space Space :=
  ⟨inferInstance, not_fullyT4Space⟩

end TopologyByExample.RudinDowker
