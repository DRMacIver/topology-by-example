/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.StarCountableCovers
import all TopologyByExample.Theorems.StarCountableCovers

/-!
# Discrete layers in locally countable spaces

A meta-Lindelöf refinement gives countable open pieces, each of which
can be labelled using the same set of colours.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Relation Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Number the points within each component of the intersection graph. -/
theorem sigmaDiscrete_of_locallyCountable_metaLindelof
    [LocallyCountableSpace X] [MetaLindelofSpace X] : SigmaDiscreteSpace X := by
  obtain ⟨V, h, hc⟩ := countablePieces (X := X)
  let U (i : V) := i.val
  let block (i : V) : {s : Set X // s.Countable} :=
    ⟨⋃ j ∈ StarCountableCover.component U i, U j,
      (h.component_countable i).biUnion fun j _ ↦ hc j⟩
  have same {i j : V} (hij : (U j ∩ U i).Nonempty) : block i = block j := by
    have he : StarCountableCover.component U i = StarCountableCover.component U j := by
      ext a
      exact ⟨fun ha ↦ ReflTransGen.head (inter_comm _ _ ▸ hij) ha,
        fun ha ↦ ReflTransGen.head hij ha⟩
    exact Subtype.ext (by simp only [block, he])
  choose i hi using fun x ↦ mem_iUnion.mp (h.cover.ge (mem_univ x))
  choose l hl using fun s : {s : Set X // s.Countable} ↦ countable_iff_exists_injOn.mp s.property
  let c (x : X) := l (block (i x)) x
  refine ⟨fun n ↦ {x | c x = n},
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨c x, rfl⟩, fun n ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨U (i x), h.isOpen _, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hi x, hx⟩)⟩
  rintro y ⟨hy, hy'⟩
  have he := same (show (U (i y) ∩ U (i x)).Nonempty from ⟨y, hi y, hy⟩)
  have eq : l (block (i y)) y = l (block (i x)) x := hy'.trans hx.symm
  rw [← he] at eq
  exact hl (block (i x)) (mem_iUnion₂.mpr ⟨i x, ReflTransGen.refl, hy⟩)
    (mem_iUnion₂.mpr ⟨i x, ReflTransGen.refl, hi x⟩) eq

end TopologyByExample
