/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RealUpperFaces

/-!
# The nonempty finite sets of reals with the upper set topology are hyperconnected

The union of a member of `U` and a member of `V` lies in both nonempty open sets `U` and `V`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster, extracted by Gemini (Google's AI model) and restated for the present space by an
AI system, both working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UpperSetFinsetReal

/-- The space is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace Space where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    exact ⟨⟨a.val ∪ b.val, a.property.mono Finset.subset_union_left⟩, trivial,
      isOpen_iff.mp hu (show a.val ⊆ a.val ∪ b.val from Finset.subset_union_left) ha,
      isOpen_iff.mp hv (show b.val ⊆ a.val ∪ b.val from Finset.subset_union_right) hb⟩

end TopologyByExample.UpperSetFinsetReal
