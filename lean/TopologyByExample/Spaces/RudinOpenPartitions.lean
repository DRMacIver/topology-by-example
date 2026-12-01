/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinCellRefinement

/-!
# Open partitions and countable common refinements

Partitions are indexed by the points they cover; two selected cells are equal
or disjoint. Countable intersections of these cells remain open in Rudin's
P-space. Applying the local refinement to each common cell preserves the
partition and decreases a coordinate supremum on every remaining bad cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Open cells partitioning a neighbourhood of a specified subset. -/
structure OpenPartition (K : Set Space) where
  /-- The cell selected by a covered point. -/
  cell : K → Set Space
  /-- Every selected cell is open. -/
  isOpen : ∀ x, IsOpen (cell x)
  /-- Every covered point belongs to its selected cell. -/
  mem : ∀ x, x.val ∈ cell x
  /-- Selected cells are equal or disjoint. -/
  eq_or_disjoint : ∀ x y, cell x = cell y ∨ Disjoint (cell x) (cell y)

/-- Countably many open partitions have an open common refinement in a P-space. -/
def commonPartition {K : Set Space} {κ : Type*} [Countable κ]
    (p : κ → OpenPartition K) : OpenPartition K where
  cell x := ⋂ i, (p i).cell x
  isOpen x := PSpace.isOpen_iInter _ (fun i ↦ (p i).isOpen x)
  mem x := mem_iInter.2 (fun i ↦ (p i).mem x)
  eq_or_disjoint x y := by
    classical
    by_cases h : ∀ i, (p i).cell x = (p i).cell y
    · exact Or.inl (iInter_congr h)
    · push Not at h
      obtain ⟨i, hi⟩ := h
      rcases (p i).eq_or_disjoint x y with he | hd
      · exact False.elim (hi he)
      · exact Or.inr (hd.mono (iInter_subset _ i) (iInter_subset _ i))

/-- The common refinement lies in each selected original cell. -/
theorem commonPartition_subset {K : Set Space} {κ : Type*} [Countable κ]
    (p : κ → OpenPartition K) (x : K) (i : κ) :
    (commonPartition p).cell x ⊆ (p i).cell x := iInter_subset _ i

variable {ι : Type*} (H : ι → Set Space) (hH : IsDiscreteFamily H)

/-- A fixed choice of the local refinement for each open set. -/
def chosenCellRefinement (U : Set Space) (hU : IsOpen U) : CellRefinement H U :=
  Classical.choice (nonempty_cellRefinement H hH hU)

/-- Apply the chosen local refinement to the cell selected by a point. -/
def refinedCell (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i)) : Set Space :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).cell
    ⟨x.val, p.mem x, x.property⟩

/-- Refining each cell by its local disjoint refinement produces an open partition. -/
def refinePartition (p : OpenPartition (⋃ i, H i)) : OpenPartition (⋃ i, H i) where
  cell := refinedCell H hH p
  isOpen x := (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).isOpen _
  mem x := (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).mem _
  eq_or_disjoint x y := by
    rcases p.eq_or_disjoint x y with he | hd
    · have same {U V : Set Space} (hU : IsOpen U) (hV : IsOpen V) (hUV : U = V)
          (u : ↥(U ∩ ⋃ i, H i)) (v : ↥(V ∩ ⋃ i, H i)) :
          (chosenCellRefinement H hH U hU).cell u =
              (chosenCellRefinement H hH V hV).cell v ∨
            Disjoint ((chosenCellRefinement H hH U hU).cell u)
              ((chosenCellRefinement H hH V hV).cell v) := by
        subst V
        exact (chosenCellRefinement H hH U hU).eq_or_disjoint u v
      exact same (p.isOpen x) (p.isOpen y) he
        ⟨x.val, p.mem x, x.property⟩ ⟨y.val, p.mem y, y.property⟩
    · exact Or.inr (hd.mono
        ((chosenCellRefinement H hH (p.cell x) (p.isOpen x)).subset _)
        ((chosenCellRefinement H hH (p.cell y) (p.isOpen y)).subset _))

/-- A locally refined cell stays inside its original cell. -/
theorem refinePartition_subset (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i)) :
    (refinePartition H hH p).cell x ⊆ p.cell x :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).subset _

/-- A bad refined cell has a strictly smaller coordinate supremum. -/
theorem refinePartition_progress (p : OpenPartition (⋃ i, H i)) (x : ↥(⋃ i, H i))
    (hbad : ¬GoodCell H ((refinePartition H hH p).cell x)) :
    ∃ k, upper ((refinePartition H hH p).cell x) k < upper (p.cell x) k :=
  (chosenCellRefinement H hH (p.cell x) (p.isOpen x)).progress _ hbad

end TopologyByExample.RudinDowker
