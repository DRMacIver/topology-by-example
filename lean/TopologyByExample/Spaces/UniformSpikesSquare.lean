/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikesRigid
public import TopologyByExample.Spaces.UniformSpikesGroup

/-!
# Metric hedgehogs times the rigid square

The second coordinate is unchanged on the fibres over poles. Thus
infinitely many orbits occur, and the whole fibre over a single
pole is fixed pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

namespace Product

local instance : Nontrivial RigidSquare := RigidSquare.nontrivial
local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace
local instance : T2Space RigidSquare := RigidSquare.t2Space
local instance : RigidSpace RigidSquare := RigidSquare.rigidSpace
local instance : Infinite RigidSquare :=
  Infinite.of_injective _ PuncturedRigidSquareSum.puncture_injective
local instance : SeparableSpace RigidSquare := RigidSquare.separableSpace

variable (J : Type) [Infinite J] (s : Bool)

theorem square_many : ¬FinitelyManyOrbitsSpace (Thick J s RigidSquare) :=
  many J s _

theorem square_fixed : HomeomorphismFixedPointProperty (Thick J false RigidSquare) :=
  fixed J _

theorem square_not_cdh [Countable J] :
    ¬CountableDenseHomogeneousSpace (Thick J s RigidSquare) := by
  intro h
  let := separable J s
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Space J s)
  obtain ⟨E, he, he'⟩ := exists_countable_dense RigidSquare
  let W := (D \ poles J s) ×ˢ E
  have hw : Dense W := (hd.sdiff_finite (finite_poles J s)).prod he'
  have hc' : W.Countable := (hc.mono sdiff_subset).prod he
  let x := axis J s 0
  let y := Classical.arbitrary RigidSquare
  obtain ⟨g, hg⟩ := h.out (insert (x, y) W) W
    (hc'.insert (x, y)) (hw.mono (subset_insert _ _)) hc' hw
  have hm : g (x, y) ∈ W := hg ▸ mem_image_of_mem g (mem_insert (x, y) W)
  have hp : x ∈ poles J s := (width_zero _ _).mpr (Or.inl rfl)
  exact hm.1.2 (preserves J s RigidSquare g hp y)

end Product

end TopologyByExample.UniformSpikes
