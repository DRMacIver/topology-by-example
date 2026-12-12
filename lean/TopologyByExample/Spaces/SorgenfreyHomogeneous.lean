/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Homogeneity of the Sorgenfrey line

Every translation is a homeomorphism since translation by the opposite constant is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.SorgenfreyLine

/-- Translations act transitively on the Sorgenfrey line. -/
theorem homogeneousSpace : HomogeneousSpace SorgenfreyLine := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addLeft (y - x), ?_⟩⟩
  exact sub_add_cancel y x

end TopologyByExample.SorgenfreyLine
