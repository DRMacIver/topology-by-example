/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOneTopNoetherian
public import TopologyByExample.Theorems.GenericPoints

/-!
# A generic point of uncountable π-character

The endpoint of the space of countable ordinals with an upper-ray
endpoint belongs to every nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.OmegaOneTopNoetherian

/-- Every nonempty upper set contains the endpoint. -/
theorem hasGenericPoint : HasGenericPoint OmegaOneTopNoetherian := by
  refine HasGenericPoint.iff_dense.mpr ⟨⊤, dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨x, hx⟩
  exact ⟨⊤, hu.1 le_top hx, rfl⟩

end TopologyByExample.OmegaOneTopNoetherian
