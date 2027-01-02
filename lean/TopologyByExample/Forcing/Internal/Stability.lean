/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.SpaceLaw
public import TopologyByExample.Forcing.Preservation.Stability

/-!
# Descending space laws to smaller models

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Internal.SpaceLaw

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {P : ZFProperty.{u}}
  (L : SpaceLaw P) {X τ : ZFSet.{u}}

/-- Apply the upper model's universal result to one lower space. -/
theorem descend {e : Agreement M N} (hx : e.Protects X) (ht : τ ∈ M)
    (ho : IsTopology M X τ) (hp : P N) : L.test M X τ := by
  have h := Agreement.OnSpace.of_carrier hx.carrier hx.parts ht ho
  exact (L.agrees h hx.parts ho).mp ((L.spec N).mp hp _ (e.subset hx.mem)
    _ (e.subset ht) (h.topology.mpr ho))

include L

/-- Every individual failure persists above some bound, with the very same space. -/
theorem failure (hp : ¬ P M) : StableAbove M (fun N _ ↦ ¬ P N) := by
  by_contra hn
  refine hp ((L.spec M).mpr fun X hx τ ht ho ↦ ?_)
  by_contra h
  exact hn ⟨X, hx, fun _ he h' ↦ h (L.descend he ht ho h')⟩

end Internal.SpaceLaw

end TopologyByExample.Forcing
