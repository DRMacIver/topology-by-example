/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Candidate
public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction

/-!
# A surviving candidate and its least possible closure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set
open TopologicalSpace Conj5Restoration

variable {X : Type*} [TopologicalSpace X]

/-- The remaining set contains a nontrivial connected Gδ without a dispersion point. -/
def Survives (Y : Set X) : Prop := ∃ C ⊆ Y, Good C

variable [PolishSpace X]

/-- Deleting a countable set from a candidate leaves a relatively dense set. -/
theorem subset_closure_sdiff {C D : Set X} (hc : Good C) (hd : D.Countable) :
    C ⊆ closure (C \ D) := by
  let : PolishSpace C := hc.1.polishSpace
  let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hc.2.1
  let : Nontrivial C := hc.nontrivial.coe_sort
  have hd' : (Subtype.val ⁻¹' D : Set C).Countable := hd.preimage Subtype.val_injective
  have hdense := Conj5ClosedCoreObstruction.dense_compl_of_countable hd'
  intro x hx
  have hmem := hdense (⟨x, hx⟩ : C)
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hmem
  apply closure_mono (s := Subtype.val '' (Subtype.val ⁻¹' D : Set C)ᶜ) _ hmem
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨y.property, hy⟩

variable [BiconnectedSpace X]

/-- Among surviving candidates there is a largest one, relatively closed in Y. -/
private theorem largest {Y : Set X} (hg : IsGδ Y) (hs : Survives Y) :
    ∃ C ⊆ Y, Good C ∧ closure C ∩ Y = C ∧ ∀ K ⊆ Y, Good K → K ⊆ C := by
  obtain ⟨E, he, hge⟩ := hs
  obtain ⟨x, hx, hc⟩ := exists_good_connectedComponentIn hg (fun h ↦ hge.2.2 (h.mono he))
  let C := connectedComponentIn Y x
  have hsub : C ⊆ Y := connectedComponentIn_subset _ _
  have hmax (K : Set X) (hk : K ⊆ Y) (hgk : Good K) : K ⊆ C := by
    obtain ⟨z, hz, hzc⟩ := nonempty_inter_of_preconnected_nontrivial
      hgk.2.1 hc.2.1 hgk.nontrivial hc.nontrivial
    exact (hgk.2.1.subset_connectedComponentIn hz hk).trans
      (connectedComponentIn_eq hzc).symm.subset
  have hh : C ⊆ closure C ∩ Y := subset_inter subset_closure hsub
  refine ⟨C, hsub, hc, Subset.antisymm (hmax _ inter_subset_right ?_) hh, hmax⟩
  exact ⟨isClosed_closure.isGδ.inter hg, hc.2.1.subset_closure hh inter_subset_left,
    fun h ↦ hc.2.2 (h.mono hh)⟩

namespace Ideal

variable (I : Ideal X) {S A : Set X}

/-- A single candidate survives every small deletion from the given labels,
possibly after replacing the original ambient set by this subspace. -/
theorem robust_candidate (hs : IsGδ S) (ha : A.Countable)
    (h : ∀ D ⊆ A, I.small D → Survives (S \ D)) :
    ∃ C ⊆ S, ∀ D ⊆ A, I.small D → Good (C \ D) := by
  classical
  let T := {D : Set X // D ⊆ A ∧ I.small D}
  let E : T := ⟨∅, empty_subset _, I.finite finite_empty⟩
  choose C hsub hc hclosed hmax using fun D : T ↦
    largest (hs.inter (ha.mono D.property.1).isGδ_compl) (h D.val D.property.1 D.property.2)
  have hmono (D B : T) (hf : (D.val \ B.val).Finite) : closure (C B) ⊆ closure (C D) := by
    apply closure_minimal _ isClosed_closure
    apply (subset_closure_sdiff (hc B) hf.countable).trans
    apply closure_mono
    refine hmax D _ ?_ ((hc B).diff_finite hf)
    have := hsub B
    change C B ⊆ S \ B.val at this
    change C B \ (D.val \ B.val) ⊆ S \ D.val
    grind
  obtain ⟨L, hl, heq⟩ := isOpen_iUnion_countable
    (fun D ↦ (closure (C D))ᶜ) fun _ ↦ isClosed_closure.isOpen_compl
  obtain ⟨f, hf⟩ := (hl.insert E).exists_eq_range (insert_nonempty _ _)
  obtain ⟨U, hu, hub⟩ := I.bound (fun n ↦ (f n).val) fun n ↦ (f n).property.2
  let J : T := ⟨U ∩ A, inter_subset_right, I.lower inter_subset_left hu⟩
  have hleast (D : T) : closure (C J) ⊆ closure (C D) := by
    intro x hx
    by_contra hn
    have hxU : x ∈ ⋃ B, (closure (C B))ᶜ := mem_iUnion.mpr ⟨D, hn⟩
    rw [← heq] at hxU
    obtain ⟨B, hb, hxb⟩ := mem_iUnion₂.mp hxU
    obtain ⟨n, rfl⟩ := (show B ∈ range f from hf ▸ mem_insert_of_mem E hb)
    apply hxb
    exact hmono _ J ((hub n).subset fun y hy ↦
      ⟨hy.1, fun hyu ↦ hy.2 ⟨hyu, (f n).property.1 hy.1⟩⟩) hx
  refine ⟨C J, (hsub J).trans sdiff_subset, fun D hd hi ↦ ?_⟩
  let K : T := ⟨J.val ∪ D, union_subset J.property.1 hd, I.union J.property.2 hi⟩
  have he : closure (C J) = closure (C K) :=
    Subset.antisymm (hleast K) (hmono J K (by
      exact finite_empty.subset fun x hx ↦ (hx.2 (Or.inl hx.1)).elim))
  have he' : C J \ D = C K := by
    rw [← hclosed J, ← hclosed K, he]
    change (closure (C K) ∩ (S \ J.val)) \ D = closure (C K) ∩ (S \ (J.val ∪ D))
    grind
  rw [he']
  exact hc K

/-- The candidate surviving small deletions may depend on the deletion. -/
theorem exists_survives (hs : IsGδ S) (ha : A.Countable) (hA : ¬I.small A)
    (h : ∀ D ⊆ A, I.small D → Survives (S \ D)) :
    ∃ B ⊆ A, ¬I.small B ∧ Survives (S \ B) := by
  obtain ⟨C, hcs, hc⟩ := I.robust_candidate hs ha h
  by_cases hm : I.small (A \ C)
  · have hp : ¬I.small (A ∩ C) := by simpa using I.positive_sdiff hA hm
    obtain ⟨B, hb, _, hbp, hg⟩ := I.exists_good inter_subset_right hp
      fun D hd ↦ hc D (hd.trans inter_subset_left)
    exact ⟨B, hb.trans inter_subset_left, hbp, _, sdiff_subset_sdiff_left hcs, hg⟩
  · have hg : Good C := by simpa using hc ∅ (empty_subset _) (I.finite finite_empty)
    exact ⟨_, sdiff_subset, hm, C, fun _ hx ↦ ⟨hcs hx, fun hy ↦ hy.2 hx⟩, hg⟩

end Ideal

end TopologyByExample.WeightedRemoval
