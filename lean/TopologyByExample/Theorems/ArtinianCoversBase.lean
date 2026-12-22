/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
import Mathlib.Tactic.TypeStar

/-!
# Induced Artinian topologies

Taking the largest ambient open set with a prescribed preimage embeds
the opens of the induced topology into the opens of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A topology induced from an Artinian space is Artinian. -/
theorem of_isInducing [ArtinianSpace X] {f : Y → X} (hf : IsInducing f) : ArtinianSpace Y := by
  let g : Opens Y → Opens X := fun U ↦
    ⟨(closure (f '' (U : Set Y)ᶜ))ᶜ, isClosed_closure.isOpen_compl⟩
  have hg (U : Opens Y) : f ⁻¹' (g U : Set X) = U := by
    change f ⁻¹' (closure (f '' (U : Set Y)ᶜ))ᶜ = U
    rw [preimage_compl, ← hf.closure_eq_preimage_closure_image,
      U.isOpen.isClosed_compl.closure_eq, compl_compl]
  suffices StrictMono g from this.wellFoundedLT
  intro U V huv
  refine lt_of_le_not_ge (compl_subset_compl.mpr
    (closure_mono (image_mono (compl_subset_compl.mpr huv.le)))) fun h ↦ huv.not_ge ?_
  change (V : Set Y) ⊆ U
  rw [← hg V, ← hg U]
  exact preimage_mono h

end TopologyByExample.ArtinianSpace
