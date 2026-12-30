/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Space
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# The private marker at high coordinates

One coordinate beyond all the heights in a countable set and
one further height isolates the given point from the others.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

open Cardinal hiding univ

namespace Data

variable {Y : Type} (D : Data Y)

/-- The size of the space is determined by the tree. -/
theorem cardinality : #D.Space = ℵ₁ := mk_tree (SouslinDowker.ofBinary D.tree)

variable [TopologicalSpace Y]

/-- A single clopen coordinate test singles out a prescribed point
against any countable family of other points. -/
theorem marker {S : Set D.Space} (hs : S.Countable) (x : D.Space) :
    ∃ C, IsClopen C ∧ x ∈ C ∧ ∀ y ∈ S, y ∈ C → y = x := by
  let height (y : D.Space) := D.tree.height y
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable ((hs.insert x).image height)
  obtain ⟨b,hb,hm⟩ := D.fresh x a
  have hle (y : D.Space) (hy : y ∈ insert x S) : D.tree.height y ≤ b :=
    (ha (mem_image_of_mem height hy)).trans hb
  have hc : IsClopen ({true} : Set Bool) := ⟨isClosed_singleton,isOpen_discrete _⟩
  refine ⟨_,hc.preimage ((continuous_apply b).comp D.continuous_code),?_,fun y hy h ↦ ?_⟩
  · change D.bit x b = true
    simp [bit,(hle x (mem_insert _ _)).not_gt,hm]
    rfl
  change D.bit y b = true at h
  simp [bit,(hle y (mem_insert_of_mem _ hy)).not_gt,hm] at h
  exact h.symm

/-- Every countable set is closed. -/
theorem countable_closed : CountableSetsClosed D.Space := by
  refine ⟨fun S hs ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)⟩
  obtain ⟨C,hc,hm,he⟩ := D.marker hs x
  exact ⟨C,fun y hy hy' ↦ hx (he y hy' hy ▸ hy'),hc.isOpen,hm⟩

/-- In particular clopen sets separate distinct points. -/
theorem totally_separated : TotallySeparatedSpace D.Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hne ↦ ?_
  obtain ⟨C,hc,hm,he⟩ := D.marker (countable_singleton y) x
  exact ⟨C,hc,hm,fun hy ↦ hne (he y rfl hy).symm⟩

end Data

end TopologyByExample.ProjectiveTree
