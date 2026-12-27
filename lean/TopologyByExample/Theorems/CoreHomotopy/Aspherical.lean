/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof

/-!
# Asphericity of an open wedge in a locally contractible space

Local contractibility yields a simply connected atlas and hence a
universal cover. When the summands are aspherical, the universal
cover of the wedge is acyclic, so Hurewicz supplies asphericity.
The converse follows by retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreHomotopy

open TopologicalSpace
open scoped Function

open Wedge LocalHomotopy

variable {W : Type} [TopologicalSpace W] [PathConnectedSpace W] {A B : Set W} {p : W}

/-- An open wedge in a locally contractible space is aspherical if and only
if each of its two summands is aspherical. -/
theorem aspherical_iff_of_local (h : IsOpenWedge A B p) (hl : LocalContractible W) :
    AsphericalSpace W ↔ AsphericalSpace A ∧ AsphericalSpace B := by
  refine ⟨fun _ ↦ ⟨h.asphericalSpace_left, h.asphericalSpace_right⟩, ?_⟩
  rintro ⟨_, _⟩
  have hs := simple_of_local hl
  have := local_of_one (one_of_simple hs)
  choose c hm ho _ hsc using fun w : W ↦ hs w univ Filter.univ_mem
  let atlas : FinitePoset.SimplyConnectedAtlas W W :=
    ⟨c, ho, hsc, id, fun w ↦ mem_of_mem_nhds (hm w)⟩
  let D := atlas.regularUniversalCover p
  have := D.simplyConnectedSpace
  exact h.asphericalSpace D.isQuotientCoveringMap.isCoveringMap
    D.isQuotientCoveringMap.surjective (hurewiczAcyclic D.TotalSpace)

/-- In an Alexandrov space the least open neighborhoods are contractible. -/
theorem aspherical_iff [AlexandrovDiscrete W] (h : IsOpenWedge A B p) :
    AsphericalSpace W ↔ AsphericalSpace A ∧ AsphericalSpace B :=
  aspherical_iff_of_local h local_of_alexandrov

end TopologyByExample.CoreHomotopy
