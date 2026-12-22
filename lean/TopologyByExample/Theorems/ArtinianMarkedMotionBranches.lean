/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionBranch
import all TopologyByExample.Theorems.ArtinianBranchChoice
import all TopologyByExample.Theorems.ArtinianBranchProduct
import TopologyByExample.Theorems.ArtinianEnds
import TopologyByExample.Theorems.LeafBundle025

/-!
# Unbounded branches with a prescribed motion and separation property

A branch over a marked closed coordinate contributes a marked cut.
A countable branch obstructs pseudonormality even after enlarging
every unmarked fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open Branches
open ChainAttachment (Agreement mark marks_incomparable marks_permuted product_no_cut
  product_no_closed finite_closed_nonempty)

variable [Finite X] [T0Space X] [Nontrivial X] [PreconnectedSpace X] [Infinite Y]
  [T0Space Y] [ArtinianSpace Y]

/-- Prescribe pseudonormality while adding a marked isolated cut and
keeping the action of the marked product. -/
theorem branch_product (f : Motion P A B H D C) (hm : B) (g : Y ≃ₜ Y)
    (h : InitialChain Y (Nat.card X)) (hy : ¬HasClosedPoint Y)
    (U : Prop) (hu : U → ∀ S : Set Y, IsClosed S → S.Nonempty → ¬S.Countable)
    (hc : CountablyCompactSpace (X × Y) → U) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ∃ Q : E → Prop, Agreement E (X × Y) ∧
      ¬HasClosedPoint E ∧ HasCutPoint E ∧ CollectionwiseHausdorffSpace E ∧
      ¬NormalSpace E ∧ ¬ExtremallyDisconnected E ∧ (PseudonormalSpace E ↔ U) ∧
      (DimAtMostOneSpace E ↔ DimAtMostOneSpace (X × Y) ∧ UltraconnectedSpace Y) ∧
      Marks Q True False True True True ∧ (¬U → Conflict Q) ∧
      ({z | ¬Q z}.Finite ↔ {y | g y = y}.Finite ∧ D) ∧
      (Nonperiodic (stripes P g) → Nonperiodic Q) ∧
      (MarkedFibres.Controlled (stripes P g) → MarkedFibres.Controlled Q) := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : ArtinianSpace (X × Y) := ArtinianSpace.prod
  have : Nonempty (closedPoints X) := finite_closed_nonempty
  have : CollectionwiseHausdorffSpace Y := collectionwiseHausdorff_of_no_closed_point hy
  have := ArtinianSpace.alexandrov (X := Y)
  have hn : ¬HasClosedPoint (X × Y) := product_no_closed hy
  have hus (hp : U) (ht : Countable (X × Y)) : False := by
    have : Countable Y := Function.Surjective.countable (Prod.snd_surjective (α := X))
    exact hu hp univ isClosed_univ univ_nonempty (to_countable _)
  obtain ⟨a, ha, ht, hs, hf, hl, hcc, hll, hp⟩ := Branches.choice hn U hus hc
  let T := LowerOrdinal a
  have : Infinite T := ⟨fun _ ↦ ht hasClosedPoint_of_compactSpace_t0Space⟩
  have : UltraconnectedSpace T := HereditarilyConnectedSpace.ultraconnectedSpace
  obtain ⟨b, hb⟩ := (ArtinianEnds.End.generic_of_initial h).out
  have : PreconnectedSpace Y := by
    refine ⟨?_⟩
    rintro V W hv hw _ ⟨x, _, hx⟩ ⟨y, _, hy⟩
    exact ⟨b, mem_univ b, (hb x).mem_open hv hx, (hb y).mem_open hw hy⟩
  let E := Branches (mark (F := X) b) T
  let Q := branchMarks (a := mark (F := X) b) (T := T) (stripes P g)
  have ht' : Agreement E (X × Y) := agreement hn product_no_cut (Branches.incomparable hb)
    (marks_incomparable b) (marks_permuted h hb) ht hs hf hl hcc hll
  obtain ⟨w, hw, -⟩ := product_tests f g h
  have hi : ∃ i : closedPoints X, stripes P g (mark b i) := by
    obtain ⟨_, x, _, _, _, hx, _, _, hx'⟩ := f.low
    exact ⟨⟨x, hx⟩, Or.inl (hx' hm)⟩
  refine ⟨E, inferInstance, Q, ht', no_closed hn ht, hasCutPoint, collectionwise hn ht, not_normal,
    not_extremal b, (pseudo_iff hb).trans ⟨fun hh ↦ hp.mp hh.2, fun u ↦ ⟨hu u, hp.mpr u⟩⟩,
    dimension_mark_iff hb, branch_marks hn ht (marks_incomparable b) (marks_permuted h hb) w hi,
    fun h' ↦ branch_conflict hi (mt hp.mp h'), ?_,
    branch_nonperiodic (marks_incomparable b) (marks_permuted h hb),
    branch_controlled (preserves hn product_no_cut (Branches.incomparable hb))
      (marks_incomparable b) (marks_permuted h hb)⟩
  have hg : g b ⤳ b := by simpa using (hb (g.symm b)).map g.continuous
  have he : g b = b := (hg.antisymm (hb _)).eq
  unfold Q
  rw [branch_omissions, hw, ← f.kernel]
  exact and_congr_right fun _ ↦ ⟨fun hh x hx ↦ (hh ⟨x, hx⟩).resolve_right (not_not.mpr he),
    fun hh i ↦ Or.inl (hh _ i.property)⟩

end TopologyByExample.MarkedFibres.Moving
