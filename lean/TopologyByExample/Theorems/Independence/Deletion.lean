/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Punctured
import TopologyByExample.Theorems.FibrePatchMaximal

/-!
# Countably many coordinates controlling deletions

Choose countably many finite cylinders with dense union inside an open set.
Deleting coordinates outside those cylinders can move a point to the
frontier but never out of the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} {C : Set (Finset E)}

/-- Deleting coordinates while retaining at least one gives another point. -/
theorem restrict_bits {x : Space C} (g : E → Bool)
    (h : ∀ i, g i = true → bits x i = true) (hne : ∃ i, g i = true) :
    ∃ y : Space C, bits y = g :=
  ⟨⟨⟨g, fun F hf ↦ x.val.property F fun i hi ↦ h i (hf i hi)⟩, hne⟩, rfl⟩

/-- Requiring a coordinate to be present gives a compact neighbourhood. -/
theorem compact_hit (i : E) : IsCompact (hit (C := C) i) := by
  rw [IsEmbedding.subtypeVal.isCompact_iff]
  have he : Subtype.val '' hit (C := C) i = {x : CccComplexSpace C | x.val i = true} := by
    ext x
    exact ⟨by rintro ⟨y, hy, rfl⟩; exact hy, fun hx ↦ ⟨⟨x, i, hx⟩, hx, rfl⟩⟩
  rw [he]
  have hc : Continuous (fun x : CccComplexSpace C ↦ x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact ((isClosed_singleton (x := true)).preimage hc).isCompact

private def cell (x : Space C) (I : Finset E) : Set (Space C) :=
  {y | ∀ i ∈ I, bits y i = bits x i}

private theorem open_cell (x : Space C) (I : Finset E) : IsOpen (cell x I) := by
  have he : cell x I = ⋂ i ∈ I, {y | bits y i = bits x i} := by
    ext z
    rw [mem_iInter₂]
    rfl
  rw [he]
  refine isOpen_biInter_finset fun i _ ↦ ?_
  exact (isClopen_discrete ({bits x i} : Set Bool)).isOpen.preimage
    (show Continuous (fun y : Space C ↦ bits y i) from
      (continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal))

variable (h : IsCccComplex C)

include h in
private theorem dense_cylinders (U : Set (Space C)) :
    ∃ S : Set E, S.Countable ∧ ∀ W : Set (Space C), IsOpen W → W.Nonempty → W ⊆ U →
      ∃ z ∈ W, ∀ w : Space C, (∀ i ∈ S, bits w i = bits z i) → w ∈ U := by
  classical
  let K := {V : Set (Space C) | V ⊆ U ∧ ∃ x I, V = cell x I}
  obtain ⟨A, ha⟩ := SquareExtent.maximal_pairwise K Disjoint
  choose x I he using fun V : A ↦ (ha.1.1 V.property).2
  have hc : A.Countable := by
    refine ccc h A ?_ ha.1.2
    intro V hv
    rw [show V = _ from he ⟨V, hv⟩]
    exact ⟨open_cell _ _, ⟨_, fun _ _ ↦ rfl⟩⟩
  have := hc.to_subtype
  refine ⟨⋃ V : A, (I V : Set E), countable_iUnion fun V ↦ (I V).finite_toSet.countable,
    fun W hw hn hsub ↦ ?_⟩
  have hex : ∃ V : A, (W ∩ V.val).Nonempty := by
    by_contra hno
    obtain ⟨y, hy⟩ := hn
    obtain ⟨J, hj⟩ := cylinder hw hy
    have hd : ∀ V ∈ A, Disjoint (cell y J) V := fun V hv ↦
      disjoint_left.mpr fun {z} hz hzv ↦ hno ⟨⟨V, hv⟩, z, hj z hz, hzv⟩
    have hpair : (insert (cell y J) A).Pairwise Disjoint := by
      rintro V (rfl | hv) V' (rfl | hv') hne
      · exact (hne rfl).elim
      · exact hd V' hv'
      · exact (hd V hv).symm
      · exact ha.1.2 hv hv' hne
    have hk : cell y J ∈ K := ⟨fun z hz ↦ hsub (hj z hz), y, J, rfl⟩
    have hm := ha.2 ⟨insert_subset hk ha.1.1, hpair⟩ (subset_insert _ _) (mem_insert _ _)
    exact hno ⟨⟨_, hm⟩, y, hy, fun _ _ ↦ rfl⟩
  obtain ⟨V, z, hz, hzv⟩ := hex
  refine ⟨z, hz, fun w hwz ↦ (ha.1.1 V.property).1 ?_⟩
  rw [he V] at hzv ⊢
  exact fun i hi ↦ (hwz i (mem_iUnion.mpr ⟨V, hi⟩)).trans (hzv i hi)

include h in
/-- After deleting coordinates outside a countable set, points of the open
set remain in its closure. -/
theorem open_control {U : Set (Space C)} (hu : IsOpen U) :
    ∃ S : Set E, S.Countable ∧ ∀ x ∈ U, ∀ y : Space C,
      (∀ i, bits y i = true → bits x i = true) →
      (∀ i ∈ S, bits y i = bits x i) → y ∈ closure U := by
  classical
  obtain ⟨S, hs, hd⟩ := dense_cylinders h U
  refine ⟨S, hs, fun x hx y hle he ↦ mem_closure_iff.mpr fun V hv hy ↦ ?_⟩
  obtain ⟨J, hj⟩ := cylinder hv hy
  obtain ⟨a, ha⟩ := y.property
  obtain ⟨z, ⟨_, hz⟩, hu'⟩ := hd (U ∩ cell x (insert a J))
    (hu.inter (open_cell _ _)) ⟨x, hx, fun _ _ ↦ rfl⟩ inter_subset_left
  let g i := if i ∈ insert a J then bits y i else bits z i
  have hg : ∀ i, g i = true → bits z i = true := by
    intro i
    unfold g
    split
    · rename_i hi
      rw [hz i hi]
      exact hle i
    · exact id
  obtain ⟨w, hw⟩ := restrict_bits g hg ⟨a, by simp [g, show bits y a = true from ha]⟩
  refine ⟨w, hj w (fun i hi ↦ ?_), hu' w (fun i hi ↦ ?_)⟩
  · rw [hw]
    exact ite_eq_left (Finset.mem_insert_of_mem hi)
  · rw [hw]
    unfold g
    split
    · rename_i hi'
      exact (he i hi).trans (hz i hi').symm
    · rfl

end Punctured

end TopologyByExample.Independence
