/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.TopSphere
public import TopologyByExample.Theorems.FixedPointCubical.Down

/-!
# A single rectangular block as a cubical wall

Use the one-element nerve on Euclidean space. For a prescribed
connected subset of the boundary its containing component suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

theorem Block.component (R : Block) (hc : Component (frontier R.region) S) :
    Sphere id S := by
  let A : Nerve Unit := ⟨fun _ _ ↦ True, fun _ ↦ trivial, fun _ ↦ trivial⟩
  let U (_ : Unit) : Set Pt := univ
  let P (_ : Unit) := R
  have ha : Atlas id U A U :=
    ⟨fun _ ↦ isOpen_univ, fun _ ↦ isOpen_univ, fun _ ↦ image_id _,
      fun _ ↦ ⟨(), trivial⟩, fun _ _ _ _ _ ↦ rfl,
      fun _ _ _ _ ↦ iff_of_true trivial ⟨trivial, trivial⟩⟩
  have hp : Packed id U A U P :=
    ⟨ha, ⟨fun _ _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl, fun _ _ l ↦ (R.width l).ne⟩,
      fun _ ↦ subset_univ _, fun _ _ _ ↦ R.width⟩
  have hs : A.Splits := by
    intro c h
    refine ⟨fun _ ↦ 0, fun i j _ ↦ ?_⟩
    rw [Subsingleton.elim j i, h.diag, add_zero]
  apply hp.top_sphere hs
  simpa [solid, brick, U, P, iUnion_const] using hc

theorem Block.contains (R : Block) (hk : IsConnected K) (hs : K ⊆ frontier R.region) :
    ∃ S, Sphere id S ∧ K ⊆ S ∧ S ⊆ R.region := by
  obtain ⟨x, hx⟩ := hk.nonempty
  have hc := component_of (hs hx)
  exact ⟨_, R.component hc, hk.isPreconnected.subset_connectedComponentIn hx hs,
    hc.subset.trans R.compact.isClosed.frontier_subset⟩

end TopologyByExample.FixedPointIndex.Cubical
