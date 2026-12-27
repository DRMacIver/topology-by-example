/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionSequence
public import TopologyByExample.Spaces.ThinDeletionSubspaces
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SeparationVariants

/-!
# Zero-dimensional subspaces are nowhere dense

A clopen neighbourhood in a dense piece would have to contain
the tail of an original sequence converging to its centre, while
a single deletion removes the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [FirstCountableTopology X] [T2Space X]
  [PerfectSpace X] [BaireSpace X] {κ : Cardinal.{0}}

theorem no_dense_piece {S : Set (Space X κ)} [ZeroDimensionalSpace S] {W : Set X}
    (hw : IsOpen W) (hs : W ⊆ closure (toBase '' S)) (p : S) (hp : toBase p.val ∈ W) :
    False := by
  let x := toBase p.val
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  have hy (n : ℕ) : ∃ y : S, toBase y.val ∈ U n ∧ toBase y.val ≠ x := by
    obtain ⟨V, hv, hvo, hx⟩ := _root_.mem_nhds_iff.mp (hu.mem n)
    obtain ⟨z, hz, hz'⟩ := (dense_compl_singleton x).inter_open_nonempty _
      (hw.inter hvo) ⟨x, hp, hx⟩
    obtain ⟨_, ⟨hy, hy'⟩, y, hys, rfl⟩ := mem_closure_iff.mp (hs hz.1) _
      (hvo.sdiff isClosed_singleton) ⟨hz.2, hz'⟩
    exact ⟨⟨y, hys⟩, hv hy, hy'⟩
  choose y hy hn using hy
  let D := ⋃ n, {toBase (y n).val}
  have hd : D ∈ ideal X κ :=
    small_choices hu (fun _ ↦ finite_singleton _) fun n ↦ singleton_subset_iff.mpr (hy n)
  have ho := (isClosed_of_mem hd).isOpen_compl.preimage
    (continuous_subtypeVal (p := (· ∈ S)))
  have hpD : x ∉ D := fun h ↦ by
    obtain ⟨n, hn'⟩ := mem_iUnion.mp h
    exact hn n (mem_singleton_iff.mp hn').symm
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
    (inferInstance : ZeroDimensionalSpace S)
  obtain ⟨A, ha, hpa, he⟩ := hb.exists_subset_of_mem_open (a := p) hpD ho
  obtain ⟨G, hg, hpG, hA⟩ := clopen_patch ha hpa hw hp hs
  obtain ⟨n, hng⟩ := hu.mem_iff.mp (hg.mem_nhds hpG)
  exact he (hA (y n) (hng (hy n))) (mem_iUnion.mpr ⟨n, rfl⟩)

theorem zero_nowhere (S : Set (Space X κ)) [ZeroDimensionalSpace S] :
    IsNowhereDense (toBase '' S) := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨_, hy, y, hs, rfl⟩ := mem_closure_iff.mp (interior_subset hx) _ isOpen_interior hx
  exact no_dense_piece isOpen_interior interior_subset (⟨y, hs⟩ : S) hy

theorem no_countable_dimension [Nonempty X] : ¬CountableDimensionalSpace (Space X κ) := by
  intro h
  obtain ⟨A, ha, hz⟩ := h.out
  have hm := isMeagre_iUnion fun n ↦ (zero_nowhere (A n)).isMeagre
  rw [← image_iUnion, ha, image_univ, toBase.surjective.range_eq] at hm
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm

end TopologyByExample.ThinDeletion
