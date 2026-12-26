/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.ProductFrechetUrysohn

/-!
# Strong selection in regular countably compact spaces

The diagonal selection used for products with first-countable spaces
gives strong selection by reindexing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.StronglyFrechetUrysohn

/-- A regular countably compact Fréchet–Urysohn space is strongly Fréchet–Urysohn. -/
theorem of_countablyCompact {X : Type*} [TopologicalSpace X] [RegularSpace X]
    [CountablyCompactSpace X] [FrechetUrysohnSpace X] : StronglyFrechetUrysohn X := by
  intro A x hd hx
  obtain ⟨k, u, hk, ht, hu⟩ := exists_tendsto_of_forall_mem_closure hx
  exact reindex hd hk ht hu

end TopologyByExample.StronglyFrechetUrysohn
