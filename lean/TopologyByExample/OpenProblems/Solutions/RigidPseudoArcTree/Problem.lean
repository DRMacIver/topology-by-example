/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Fibres
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Geometry
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Limit
public import TopologyByExample.OpenProblems.Solutions.RigidPseudoArcTree.Marks

/-!
# A rigid Polish continuum with only constant paths

Each marked point of the tree of pseudo-arcs has a different finite number of
components in its complement. Every unmarked point has a connected complement.
Consequently every homeomorphism fixes the dense set of marks pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree.Schedule

open RigidPseudoArcTree

/-- A marked point is distinguished by the number of components in its complement. -/
theorem mark_component_count (i k : ℕ) :
    punctureComponentCount (markPoint i k) = 1 + (Nat.pair i k + 1) := by
  classical
  obtain ⟨N, hN, hc, hlate, hcount⟩ := exists_stage_mark_count i k
  have hf := fibre_of_no_late_attachment parent_lt (fun n _ ↦ attachment_ne_base n) hlate
  rw [punctureComponentCount_eq_of_finite_equiv parent_lt hc hf
    (treeStages.puncturePartition hN hc).componentsEquiv]
  simp only [PunctureStages.punctureCount, treeStages]
  apply congrArg (1 + ·)
  refine Eq.trans (congrArg Finset.card ?_) hcount
  exact Finset.filter_congr_decidable _ _ _

/-- Every point outside the set of marks has exactly one puncture component. -/
theorem unmarked_component_count {c : Space} (h : ∀ i k, markPoint i k ≠ c) :
    punctureComponentCount c = 1 := by
  classical
  by_cases hex : ∃ N, c ∈ finiteStage N
  · obtain ⟨N, hc⟩ := hex
    have ha {n : ℕ} (hn : n ≠ 0) : stagePiece parent_lt base attachment n base ≠ c := by
      rw [stagePiece_base parent_lt hn]
      exact h (parent n) (markIndex n)
    have hlate (n : ℕ) (hn : N + 1 ≤ n) := ha (n := n) (by omega)
    have hf := fibre_of_no_late_attachment parent_lt (fun n _ ↦ attachment_ne_base n) hlate
    have hc' := mem_later_stage (Nat.le_succ _) hc
    rw [punctureComponentCount_eq_of_finite_equiv parent_lt hc' hf
      (treeStages.puncturePartition (Nat.succ_pos _) hc').componentsEquiv]
    simp only [PunctureStages.punctureCount, treeStages]
    simp only [Nat.add_eq_left, Finset.card_eq_zero]
    refine (Finset.filter_congr_decidable _ (fun n ↦
      stagePiece parent_lt base attachment n base = c) _).trans ?_
    exact Finset.filter_eq_empty_iff.mpr fun n hn ↦ ha (Finset.mem_Ioo.mp hn).1.ne'
  · exact punctureComponentCount_of_infinite parent_lt (fun N hN ↦ hex ⟨N, hN⟩)

/-- Every homeomorphism fixes the dense set of marks pointwise. -/
theorem rigid : RigidSpace Space := by
  classical
  apply rigidSpace_of_dense_unique_punctureComponentCount denseRange_markPoint
  rintro _ ⟨⟨i, k⟩, rfl⟩ y hy
  change punctureComponentCount y = punctureComponentCount (markPoint i k) at hy
  rw [mark_component_count] at hy
  by_cases hm : ∃ j l, markPoint j l = y
  · obtain ⟨j, l, rfl⟩ := hm
    rw [mark_component_count] at hy
    have hij : (j, l) = (i, k) := multiplicity_injective (Nat.add_left_cancel hy)
    exact congrArg (fun p : ℕ × ℕ ↦ markPoint p.1 p.2) hij
  · rw [unmarked_component_count (fun j l h ↦ hm ⟨j, l, h⟩)] at hy
    omega

end TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5371

open FrontierMined RigidPseudoArcTree RigidPseudoArcTree.Schedule

/-- A tree of pseudo-arcs has the required combination of rigidity and path properties. -/
theorem proved : PolishSpacesRowMUA3x016NotPathConnectedAndTotallyPathDisconnectedAndRigid := by
  let : IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  let : PolishSpace Space := polishSpace_attached base parent attachment
  let : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
    PseudoArcConstruction.totallyPathDisconnectedSpace
  let : TotallyPathDisconnectedSpace Space := totallyPathDisconnectedSpace_attached _ _ _
  let : Nontrivial Space := (stagePiece_injective (o := base) (attachment := attachment)
    parent_lt 0).nontrivial
  exact ⟨Space, inferInstance, inferInstance,
    fun _ ↦ not_subsingleton Space TotallyPathDisconnectedSpace.subsingleton,
    rigid, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5371
