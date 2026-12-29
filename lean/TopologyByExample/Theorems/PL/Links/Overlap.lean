/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Theorems.HomotopyMoreCross

/-!
# Intersections in a simply connected realization

If two path-connected open sets cover a simply connected space, their
intersection is preconnected. Apply this to the inverse images of
principal upper sets under the McCord map of a finite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PL

/-- An open cover by two path-connected sets in a simply connected space
has preconnected intersection. -/
theorem isPreconnected_inter_of_open_cover {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] {U W : Set X} (hu : IsOpen U) (hw : IsOpen W)
    (hpu : IsPathConnected U) (hpw : IsPathConnected W) (hc : ∀ x, x ∈ U ∨ x ∈ W) :
    IsPreconnected (U ∩ W) := by
  rintro L R hl hr hs ⟨x, hx, hxl⟩ ⟨y, hy, hyr⟩
  by_contra h
  have hd : Disjoint ((U ∩ W) ∩ L) ((U ∩ W) ∩ R) :=
    disjoint_left.mpr fun z hz hz' ↦ h ⟨z, hz.1, hz.2, hz'.2⟩
  have hc' : U ∩ W ⊆ ((U ∩ W) ∩ L) ∪ ((U ∩ W) ∩ R) := by
    intro z hz
    exact (hs hz).imp (fun hl' ↦ ⟨hz, hl'⟩) (fun hr' ↦ ⟨hz, hr'⟩)
  obtain ⟨p, hp⟩ := hpu.joinedIn x hx.1 y hy.1
  obtain ⟨q, hq⟩ := hpw.joinedIn x hx.2 y hy.2
  exact HomotopyMore.obstruct hu hw ((hu.inter hw).inter hl) ((hu.inter hw).inter hr)
    hc hd hc' ⟨hx, hxl⟩ ⟨hy, hyr⟩ p q hp hq (SimplyConnectedSpace.paths_homotopic p q)

open McCord McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The point supported on a single vertex has that greatest vertex. -/
theorem greatestVertex_vertex (a : α) : (vertex a).greatestVertex = a :=
  congrArg WithUpperSet.ofUpperSet (comparison_vertex a)

/-- Pullback by the greatest supported vertex takes upper sets to open sets. -/
theorem isOpen_greatestVertex {s : Set α} (h : IsUpperSet s) :
    IsOpen {w : McCord.Realization α | w.greatestVertex ∈ s} :=
  (WithUpperSet.isOpen_ofUpperSet_preimage.mpr h).preimage comparison.continuous

private theorem isPathConnected_greatestVertex_Ici (a : α) :
    IsPathConnected {w : McCord.Realization α | w.greatestVertex ∈ Ici a} := by
  let := contractibleSpace_openFiber_Ici a
  exact isPathConnected_iff_pathConnectedSpace.mpr (inferInstanceAs
    (PathConnectedSpace (OpenFiber (Ici a))))

/-- For two principal upper sets covering a finite order with simply connected
order realization, the locus over their intersection is preconnected. -/
theorem isPreconnected_greatestVertex_overlap [SimplyConnectedSpace (McCord.Realization α)]
    (a b : α) (h : ∀ z : α, a ≤ z ∨ b ≤ z) :
    IsPreconnected {w : McCord.Realization α | a ≤ w.greatestVertex ∧ b ≤ w.greatestVertex} :=
  isPreconnected_inter_of_open_cover (isOpen_greatestVertex (IsUpperSet.Ici a))
    (isOpen_greatestVertex (IsUpperSet.Ici b)) (isPathConnected_greatestVertex_Ici a)
    (isPathConnected_greatestVertex_Ici b) (fun w ↦ h w.greatestVertex)

end TopologyByExample.PL
