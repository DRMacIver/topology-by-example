/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import TopologyByExample.Theorems.IsotopyPasting

/-!
# Combining isotopies in disjoint regions

Finitely many supported isotopies in pairwise disjoint sets may be
performed simultaneously. At every point and every time the result
equals the prescribed map in that region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {ι X : Type} [MetricSpace X]

/-- Combine supported isotopies, preserving all point tracks on
the disjoint supporting regions. -/
theorem combine {W : ι → Set X} (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    {F : ι → Isotopy X} (hf : ∀ i, F i ∈ supportedIn (W i)) (s : Finset ι) :
    ∃ H : Isotopy X, (∀ t x, (∀ i ∈ s, x ∉ W i) → H.map t x = x) ∧
      ∀ i ∈ s, ∀ t x, x ∈ W i → H.map t x = (F i).map t x :=
  combine_on hd (F := F) hf s

end TopologyByExample.FixedPointIndex.Isotopy
