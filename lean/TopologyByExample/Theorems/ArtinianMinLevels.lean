/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinSums
public import TopologyByExample.Theorems.ArtinianMinIntervals
public import TopologyByExample.Theorems.ArtinianLevelGroups
public import TopologyByExample.Theorems.ArtinianEndModels
import all TopologyByExample.Theorems.ArtinianCyclicOrder
import TopologyByExample.Theorems.DistinguishedPoints
import Mathlib.Tactic.TypeStar

/-!
# Countably many rotating levels below an Artinian space

The level rotations move every point. A fixed-point-free action on
the upper summand then gives a fixed-point-free homeomorphism of
the ordinal sum. The upper summand controls the covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample

namespace ChainCycle

/-- The rotation on a level moves every point, in each of its three layers. -/
theorem rotate_moves {a : Bool} {n : ℕ} (x : ChainCycle a n) : rotate x ≠ x := by
  have : Fact (1 < n + 3) := ⟨by omega⟩
  have h (i : ZMod (n + 3)) : i + 1 ≠ i := by
    intro he
    exact one_ne_zero (add_left_cancel (he.trans (add_zero i).symm))
  change reindex (· + 1) x ≠ x
  cases x <;> simp [reindex, h]

/-- Simultaneous rotation on every level is fixed-point-free. -/
theorem not_homeoFixed (a t : Bool) :
    ¬HomeomorphismFixedPointProperty (Levels (blocks a t)) := by
  let g : ∀ i, blocks a t i ≃o blocks a t i := fun _ ↦ rotate
  intro h
  obtain ⟨⟨i, x⟩, hx⟩ := h.out (Levels.act g)
  have he : Levels.point i (g i x) = Levels.point (A := blocks a t) i x :=
    (Levels.iterate_act g i x 1).symm.trans hx
  exact rotate_moves x (Levels.point_injective i he)

end ChainCycle

namespace ArtinianEnds.End

universe u v

variable {Z : Type u} {T : Type v}

/-- With a directed lower summand, a coherent ordinal sum of nonempty
Artinian T₀ spaces has the homeomorphism fixed-point property. -/
theorem homeoFixed_of_coherent [TopologicalSpace Z] [TopologicalSpace T]
    [Nonempty Z] [Nonempty T] [T0Space Z] [T0Space T]
    [ArtinianSpace Z] [ArtinianSpace T] [UltraconnectedSpace Z] [CoherentSpace (End Z T)] :
    HomeomorphismFixedPointProperty (End Z T) := by
  apply homeoFixed_iff.mpr
  rcases (coherent_iff.mp (inferInstance : CoherentSpace (End Z T))).2.2 with h | h
  · have : HasClosedPoint Z := hasClosedPoint_of_compactSpace_t0Space
    exact Or.inl HasClosedPoint.fixedPoint_of_ultraconnected
  obtain ⟨p, hp, _⟩ := MarkedFibres.InfiniteBase.isolated (Classical.arbitrary T)
  right
  refine ⟨fun e ↦ ⟨p, ?_⟩⟩
  obtain ⟨u, hu, hv⟩ := h p (e p)
  have he : IsOpen ({e p} : Set T) := by
    simpa only [image_singleton] using e.isOpenMap _ hp
  exact (show u = e p from hv.mem_open he (mem_singleton _)).symm.trans
    (hu.mem_open hp (mem_singleton _))

/-- Cardinality is unchanged by a countably infinite initial summand. -/
theorem size [Countable Z] [Infinite Z] [Infinite T] :
    #(End Z T) = Cardinal.lift.{u} #T := by
  rw [Cardinal.mk_congr (equivSum (Z := Z) (T := T)), mk_sum, mk_eq_aleph0 Z,
    lift_aleph0]
  have h := Cardinal.lift_le.{u}.mpr (aleph0_le_mk T)
  rw [lift_aleph0] at h
  exact Cardinal.add_eq_right h h

end ArtinianEnds.End

end TopologyByExample
