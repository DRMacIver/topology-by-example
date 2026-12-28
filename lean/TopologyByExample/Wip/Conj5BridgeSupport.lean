/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5Restoration

/-!
# Countable supports for biconnected Polish subspaces

Suppose deleting any countable set outside a prescribed countable set
leaves a space that no finite deletion can disperse. Pass to the unique
nondegenerate components. By second countability, countably many of their
closures have the same intersection as all of them. Deleting the union
of the corresponding countable sets gives a component whose closure is
least. It stays a candidate after every further allowed deletion.

This is the countable support argument of the connectedness study.
The intersection theorem shows directly that two supports must meet,
even when they protect different subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  {Y Z T U : Set X}

/-- A countable set protecting a candidate under countable deletions off it. -/
def Protects (Y T : Set X) : Prop :=
  Good Y ∧ T ⊆ Y ∧ T.Countable ∧ ∀ S : Set X, S.Countable → Disjoint S T → Good (Y \ S)

omit [PolishSpace X] in
private theorem inside {F C : Set X} {x : X} (hg : Good (connectedComponentIn F x))
    (hc : Good C) (hs : C ⊆ F) : C ⊆ connectedComponentIn F x := by
  obtain ⟨y, hy, hy'⟩ :=
    nonempty_inter_of_preconnected_nontrivial hc.2.1 hg.2.1 hc.nontrivial hg.nontrivial
  rw [connectedComponentIn_eq hy']
  exact hc.2.1.subset_connectedComponentIn hy hs

/-- Robustness up to passing to a subcandidate implies robustness of a
single subcandidate under all the allowed deletions simultaneously. -/
theorem exists_protected (hy : Good Y) (ht : T.Countable)
    (h : ∀ S : Set X, S.Countable → Disjoint S T → ¬Small (Y \ S)) :
    ∃ Z : Set X, Z ⊆ Y ∧ Protects Z (Z ∩ T) := by
  let I := {S : Set X // S.Countable ∧ Disjoint S T}
  choose x hx hg using fun S : I ↦ exists_good_connectedComponentIn
    (hy.1.inter S.property.1.isGδ_compl) (h S S.property.1 S.property.2)
  let C (S : I) := connectedComponentIn (Y \ S.val) (x S)
  have sub (S : I) : C S ⊆ Y \ S.val := connectedComponentIn_subset _ _
  have mono {A B : I} (hab : A.val ⊆ B.val) : C B ⊆ C A :=
    inside (hg A) (hg B) ((sub B).trans (sdiff_subset_sdiff_right hab))
  obtain ⟨L, hl, he⟩ := isOpen_iUnion_countable (fun S : I ↦ (closure (C S))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl)
  let A : I := ⟨⋃ S ∈ L, S.val, hl.biUnion fun S _ ↦ S.property.1,
    disjoint_iUnion_left.mpr fun S ↦ disjoint_iUnion_left.mpr fun _ ↦ S.property.2⟩
  have least (S : I) : C A ⊆ closure (C S) := by
    intro y hy'
    by_contra hn
    have hu : y ∈ ⋃ i, (closure (C i))ᶜ := mem_iUnion.mpr ⟨S, hn⟩
    rw [← he] at hu
    obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp hu
    exact hni (subset_closure (mono (fun z hz ↦ mem_iUnion₂.mpr ⟨i, hi, hz⟩) hy'))
  refine ⟨C A, (sub A).trans sdiff_subset, hg A, inter_subset_left, ht.mono inter_subset_right, ?_⟩
  intro D hd hdT
  let B : I := ⟨A.val ∪ (C A ∩ D), A.property.1.union (hd.mono inter_subset_right),
    disjoint_union_left.mpr ⟨A.property.2,
      disjoint_left.mpr fun _ hz hzt ↦ disjoint_left.mp hdT hz.2 ⟨hz.1, hzt⟩⟩⟩
  have hs : C B ⊆ C A \ D := by
    intro y hy'
    have hca : y ∈ C A := mono (B := B) (A := A) subset_union_left hy'
    exact ⟨hca, fun hyd ↦ (sub B hy').2 (Or.inr ⟨hca, hyd⟩)⟩
  exact ⟨(hg A).1.inter hd.isGδ_compl,
    (hg B).2.1.subset_closure hs (sdiff_subset.trans (least B)), fun hn ↦ (hg B).2.2 (hn.mono hs)⟩

/-- Disjoint supports would yield two subcandidates whose intersection
contains no countable dispersion set for either one. -/
theorem Protects.meet (ht : Protects Y T) (hu : Protects Z U) : (T ∩ U).Nonempty := by
  by_contra hn
  have hd : Disjoint T U := disjoint_left.mpr fun x hx hy ↦ hn ⟨x, hx, hy⟩
  have ha := ht.2.2.2 U hu.2.2.1 hd.symm
  have hb := hu.2.2.2 T ht.2.2.1 hd
  have : PolishSpace ↥(Y \ U) := ha.1.polishSpace
  have : PolishSpace ↥(Z \ T) := hb.1.polishSpace
  obtain ⟨E, he, hs, htd⟩ :=
    exists_countable_dispersion_subset_inter_of_polish_biconnected ha.2.1 hb.2.1
  rcases htd with htd | htd
  · have hg := ht.2.2.2 (U ∪ E) (hu.2.2.1.union he)
      (disjoint_union_left.mpr ⟨hd.symm, disjoint_left.mpr fun _ hx ↦ (hs hx).2.2⟩)
    rw [sdiff_sdiff] at htd
    exact hg.2.2 (small_of_totallyDisconnected htd)
  · have hg := hu.2.2.2 (T ∪ E) (ht.2.2.1.union he)
      (disjoint_union_left.mpr ⟨hd, disjoint_left.mpr fun _ hx ↦ (hs hx).1.2⟩)
    rw [sdiff_sdiff] at htd
    exact hg.2.2 (small_of_totallyDisconnected htd)

end TopologyByExample.Conj5Bridge
