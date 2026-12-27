/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionSelection
public import TopologyByExample.Theorems.CountableDeletionGames
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.ChoquetCharacterization
import TopologyByExample.Theorems.CoverPairs

/-!
# Selection on compact spaces with countable deletions

The refinement of a nonempty compact Hausdorff space without isolated
points cannot be Rothberger. Under second countability the refinement
is nevertheless ω-Menger.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames

variable {X : Type} [TopologicalSpace X]

/-- A compact Hausdorff original with no isolated points cannot be
Rothberger, since Rothberger strong Choquet spaces are scattered. -/
theorem not_rothberger [CompactSpace X] [T2Space X] [Nonempty X] (hn : ¬HasIsolatedPoint X) :
    ¬Wins .point .one .sequence (CountableDeletion X) := by
  intro h
  have hs : StronglyChoquetSpace X := CScattered.stronglyChoquet fun F _ hf ↦
    ⟨_, hf.choose_spec, univ, isOpen_univ, mem_univ _, isClosed_closure.isCompact⟩
  have := StronglyChoquetSpace.scattered_of_rothberger (point_original h)
  exact (isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint hn).false (Classical.arbitrary X)

/-- A second-countable σ-compact T₁ original gives ω-Menger selection
after countable deletions. -/
theorem omegaMenger [SigmaCompactSpace X] [T1Space X] [SecondCountableTopology X] :
    Wins .omega .fin .sequence (CountableDeletion X) := by
  have := sigmaRelative_of_sigmaCompact (X := X)
  exact omega_selection omega_of_sigmaRelative

end TopologyByExample.CountableDeletion
