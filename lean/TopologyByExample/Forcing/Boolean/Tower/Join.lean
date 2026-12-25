/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Tower.Projection
public import TopologyByExample.Forcing.Boolean.Total.Pairs
public import TopologyByExample.Forcing.Boolean.History

/-!
# Composition of two realised forcing steps

Choose three names for the second order in the first extension.
The resulting single forcing in the first ground remembers the two
actual generics and the original final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

variable {M N K U V : CTM.{u}}

namespace Step

/-- View the intermediate ground using the presentation from the first step. -/
theorem toEndpoint (s : Step M N) : N.carrier ⊆ (M.extend _ s.generic).carrier := by
  rw [s.endpoint]

/-- A two-step presentation retaining both actual filters. -/
structure Join (s : Step M N) (t : Step N K) where
  /-- A ground set of labels for the second step. -/
  labels : GroundLabels M.carrier
  /-- A ground comparison table presenting the second step. -/
  stage : BooleanStage s.poset labels
  /-- The projection from the labels onto the second forcing. -/
  projection : CompleteEmbedding (stage.eval s.generic) (t.poset.over s.toEndpoint)
  /-- This projection has dense image. -/
  dense : projection.Dense
  /-- The filter used for the whole iteration. -/
  filter : Set ZFSet.{u}
  /-- The assembled filter is generic. -/
  generic : IsGeneric stage.total filter
  /-- The original final universe is recovered. -/
  endpoint : M.extend stage.total generic = K
  /-- The original first filter is recovered. -/
  first : stage.first.preimage filter = s.filter
  /-- The original second filter is recovered. -/
  second : projection.push (stage.second filter) = t.filter

theorem exists_join (s : Step M N) (t : Step N K) : Nonempty (Join s t) := by
  obtain ⟨P, G, hg, rfl⟩ := s
  obtain ⟨Q, H, hh, rfl⟩ := t
  obtain ⟨L, F, i, hi, -⟩ := OrderNames.exists_stage hg Q
  have hl := i.preimage_isGeneric hh
  exact ⟨⟨L, F, i, hi, F.combine hg (i.preimage H), F.combine_isGeneric hg hl,
    (F.combine_extend hg hl).trans (hi.extend_preimage hh), F.combine_first hg hl,
    (congrArg i.push (F.combine_second hg hl)).trans (hi.push_preimage hh)⟩⟩

/-- One choice of names, used consistently when composing a longer tower. -/
def join (s : Step M N) (t : Step N K) : Join s t := (s.exists_join t).some

/-- Regard the two steps together as a single step. -/
def Join.result {s : Step M N} {t : Step N K} (j : Join s t) : Step M K :=
  ⟨j.stage.total, j.filter, j.generic, j.endpoint⟩

end Step

end CTM

end TopologyByExample.Forcing
