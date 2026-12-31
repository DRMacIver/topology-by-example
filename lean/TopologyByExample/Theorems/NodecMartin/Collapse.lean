/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecMartin.Decisions
public import TopologyByExample.Theorems.NodecMartin.Unions

/-!
# Simultaneous open decisions from coherent initial decisions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecMartin

variable {X : Type*} [TopologicalSpace X]

open Classical in
/-- An open set recording disagreement with a given decision on U. -/
def opposite (V U : Set X) := if Disjoint V U then U else (closure U)ᶜ

theorem opposite_open (V : Set X) {U : Set X} (ho : IsOpen U) : IsOpen (opposite V U) := by
  unfold opposite
  split
  · exact ho
  · exact isClosed_closure.isOpen_compl

theorem avoids {V W U : Set X} (hv : IsOpen V) (hw : IsOpen W)
    (h : (V ∩ W).Nonempty) (hV : Decides V U) (hW : Decides W U) :
    Disjoint W (opposite V U) := by
  obtain ⟨x, hx, hy⟩ := h
  unfold opposite
  split
  next hd =>
    rcases hW with hW | hW
    · obtain ⟨y, hy, h'⟩ := mem_closure_iff.mp (hW hy) V hv hx
      exact (disjoint_left.mp hd hy h').elim
    · exact hW
  next hd =>
    rcases hW with hW | hW
    · exact disjoint_left.mpr fun _ hz hz' ↦ hz' (hW hz)
    obtain ⟨y, hy, h'⟩ := mem_closure_iff.mp (Or.resolve_right hV hd hx) W hw hy
    exact (disjoint_left.mp hW hy h').elim

theorem decides_of_avoids {V W U : Set X} (h : Disjoint W (opposite V U)) : Decides W U := by
  unfold opposite at h
  split at h
  · exact .inr h
  · exact .inl fun _ hx ↦ by_contra fun hn ↦ disjoint_left.mp h hx hn

/-- In a ccc space a coherent family of open decisions through the
countable ordinals gives one region making all the decisions. -/
theorem collapse
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {U W : OmegaOne → Set X} (hu : ∀ i, IsOpen (U i)) (hw : ∀ i, IsOpen (W i))
    (hi : ∀ i j, (W i ∩ W j).Nonempty) (hd : ∀ i j, j ≤ i → Decides (W i) (U j)) :
    ∃ i, ∀ j, Decides (W i) (U j) := by
  let V (i : OmegaOne) := opposite (W i) (U i)
  obtain ⟨A, ha, hs⟩ := subunion hc V (fun i ↦ opposite_open _ (hu i))
  obtain ⟨i, hiA⟩ := OmegaOne.bddAbove_of_countable ha
  refine ⟨i, fun j ↦ decides_of_avoids (V := W j) (disjoint_left.mpr fun x hx hx' ↦ ?_)⟩
  have h := hs (mem_iUnion.mpr ⟨j, hx'⟩)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp h _ (hw i) hx
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp hy'
  exact disjoint_left.mp
    (avoids (hw k) (hw i) (hi k i) (hd k k le_rfl) (hd i k (hiA hk))) hy hyk

end TopologyByExample.NodecMartin
