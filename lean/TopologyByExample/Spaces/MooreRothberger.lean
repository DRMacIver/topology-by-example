/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Spaces.PairedMoore
import TopologyByExample.Theorems.DeletionSelection

/-!
# Rothberger's property for Moore's L-space

The first summand of the paired construction is Moore's original L-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblemFrontierSpaces

/-- Moore's L-space is a retract of the Rothberger sum of two Moore spaces. -/
theorem mooreZfcLSpace_rothberger :
    CoverGames.Wins .point .one .sequence MooreZfcLSpace := by
  let f : PairedMoore.Space → MooreZfcLSpace
    | ⟨false, x⟩ => x
    | ⟨true, _⟩ => ⟨⊥⟩
  refine PairedMoore.rothberger.rothberger_image (g := f) (continuous_sigma ?_) ?_
  · rintro (_ | _)
    · exact continuous_id
    · exact continuous_const
  · exact fun x ↦ ⟨⟨false, x⟩, rfl⟩

end TopologyByExample.OpenProblemFrontierSpaces
