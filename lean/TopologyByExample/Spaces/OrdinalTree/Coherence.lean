/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTree.Extension
public import TopologyByExample.Spaces.UpperChain.Preservation

/-!
# Coherence of the extension by ordinal trees

The trace of a compact saturated set on the original space is closed.
Once this part of the intersection is covered, only finitely many
forests can remain to be considered. Otherwise a choice of one remaining
point in each would be an infinite closed discrete set in a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrdinalTree

open Space Vertex

variable {X : Type} [TopologicalSpace X]

private theorem selected_closed {S V : Set (Space X)} (hV : IsOpen V)
    (hs : ∀ x, old x ∉ S) (ht : ∀ i, (tree i ⁻¹' S).Subsingleton)
    (hroot : ∀ i x, tree i (root x) ∈ S → old x ∈ V) (hd : Disjoint S V) :
    IsClosed S := by
  apply isOpen_compl_iff.mp
  change Good _
  refine ⟨fun x ↦ ?_, fun i ↦ ?_, fun _ _ _ _ x _ ↦ hs x⟩
  · refine isOpen_iff_forall_mem_open.mpr fun j hj ↦ ?_
    induction j using WithTop.recTopCoe with
    | coe i => exact ⟨_, singleton_subset_iff.mpr hj, OrdinalLayers.root_open i, rfl⟩
    | top =>
      by_cases hx : old x ∈ V
      · exact ⟨_, preimage_mono (show V ⊆ Sᶜ from disjoint_left.mp hd.symm),
          (show Good _ from hV).1 x, hx⟩
      · refine ⟨univ, ?_, isOpen_univ, trivial⟩
        intro k _
        induction k using WithTop.recTopCoe with
        | top => exact hs x
        | coe i => exact fun h ↦ hx (hroot i x h)
  · rw [preimage_compl]
    exact (ht i).finite.isClosed.isOpen_compl

private theorem few_copies {A B V : Set (Space X)} (ha : IsCompact A) (sa : IsSaturated A)
    (sb : IsSaturated B) (hv : IsOpen V) (hbase : ∀ x, old x ∈ A ∩ B → old x ∈ V) :
    {i | ∃ v, tree i v ∈ (A ∩ B) \ V}.Finite := by
  let I := {i | ∃ v, tree i v ∈ (A ∩ B) \ V}
  choose v hv' using (show ∀ i : I, ∃ v, tree i.val v ∈ (A ∩ B) \ V from fun i ↦ i.property)
  let f : I → Space X := fun i ↦ tree i.val (v i)
  have hS (S : Set (Space X)) (hs : S ⊆ range f) : IsClosed S := by
    refine selected_closed hv ?_ ?_ ?_ ?_
    · intro x hx
      obtain ⟨i, h⟩ := hs hx
      cases h
    · intro i a ha b hb
      obtain ⟨j, hj⟩ := hs ha
      obtain ⟨k, hk⟩ := hs hb
      have eq : j = k := Subtype.ext ((Space.tree.inj hj).1.trans (Space.tree.inj hk).1.symm)
      subst k
      exact (Space.tree.inj (hj.symm.trans hk)).2
    · intro i x hx
      have hm : tree i (root x) ∈ A ∩ B := by
        obtain ⟨j, hj⟩ := hs hx
        rw [← hj]
        exact (hv' j).1
      have h := specLE_iff_specializes.mpr (root_spec i x)
      exact hbase x ⟨isSaturated_iff_forall_specLE.mp sa _ hm.1 _ h,
        isSaturated_iff_forall_specLE.mp sb _ hm.2 _ h⟩
    · refine disjoint_left.mpr fun z hz hV ↦ ?_
      obtain ⟨i, rfl⟩ := hs hz
      exact (hv' i).2 hV
  have hc : IsCompact (range f) :=
    ha.of_isClosed_subset (hS _ subset_rfl) (by rintro _ ⟨i, rfl⟩; exact (hv' i).1.1)
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun S h ↦ ⟨S, hS S h, inter_eq_self_of_subset_left h⟩
  have hinj : Function.Injective f := fun _ _ h ↦ Subtype.ext (Space.tree.inj h).1
  exact finite_coe_iff.mp ((finite_range_iff hinj).mp (hc.finite hd))

variable [ZeroDimensionalSpace X]

private theorem closed_trace {A : Set (Space X)} (ha : IsCompact A) (sa : IsSaturated A) :
    IsClosed (old ⁻¹' A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
  have hx' : old x ∉ saturation A := by rw [sa]; exact hx
  rw [saturation, mem_sInter] at hx'
  push Not at hx'
  obtain ⟨U, ⟨hu, hau⟩, hxu⟩ := hx'
  let L := {W : Set X // IsClopen W ∧ x ∉ W}
  have cov : A ⊆ ⋃ W : L, liftOpen W.val := by
    intro z hz
    apply mem_iUnion.mpr
    cases z with
    | old y =>
      obtain ⟨W, hw, hy, hsub⟩ := exists_isClopen_mem_of_isOpen
        (hu.preimage embedding.continuous) (show y ∈ old ⁻¹' U from hau hz)
      exact ⟨⟨W, hw, fun h ↦ hxu (hsub h)⟩, hy⟩
    | tree i v =>
      obtain ⟨G, hg, _, hgu⟩ := finite_tests hu i v (hau hz)
      have hn : x ∉ ⋂₀ G := fun h ↦ hxu (hgu h)
      rw [mem_sInter] at hn
      push Not at hn
      obtain ⟨W, hw, hxw⟩ := hn
      exact ⟨⟨W, clopen v (hg hw), hxw⟩, hg hw⟩
  obtain ⟨F, hF⟩ := ha.elim_finite_subcover _ (fun W ↦ open_lift W.property.1) cov
  refine ⟨(⋃ W ∈ F, W.val)ᶜ, ?_, (isClosed_biUnion_finset fun W _ ↦
    W.property.1.isClosed).isOpen_compl, ?_⟩
  · intro y hy hya
    obtain ⟨W, hw, h⟩ := mem_iUnion₂.mp (hF hya)
    exact hy (mem_iUnion₂.mpr ⟨W, hw, h⟩)
  · intro h
    obtain ⟨W, _, hw⟩ := mem_iUnion₂.mp h
    exact W.property.2 hw

/-- The extension of a compact zero-dimensional space is coherent. -/
theorem coherent [CompactSpace X] : CoherentSpace (Space X) := by
  classical
  refine ⟨fun A B ha sa hb sb ↦ isCompact_of_finite_subcover fun U hu hc ↦ ?_⟩
  let K := old ⁻¹' A ∩ old ⁻¹' B
  have hk : IsCompact (old '' K) :=
    ((closed_trace ha sa).inter (closed_trace hb sb)).isCompact.image embedding.continuous
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover U hu (by rintro _ ⟨_, h, rfl⟩; exact hc h)
  let V := ⋃ j ∈ F, U j
  have hv : IsOpen V := isOpen_biUnion fun j _ ↦ hu j
  have hx (x : X) (h : old x ∈ A ∩ B) : old x ∈ V := hF ⟨x, h, rfl⟩
  let I := {i | ∃ v, tree i v ∈ (A ∩ B) \ V}
  let L := ⋃ i ∈ I, tree i '' (tree i ⁻¹' (A ∩ B))
  have hl : IsCompact L := by
    refine (few_copies ha sa sb hv hx).isCompact_biUnion fun i _ ↦ ?_
    rw [preimage_inter]
    exact (((closed_tree i).isCompact_preimage ha).inter_right
      ((closed_tree i).isCompact_preimage hb).isClosed).image (closed_tree i).continuous
  obtain ⟨G, hG⟩ := hl.elim_finite_subcover U hu (by
    intro z hz
    obtain ⟨i, _, v, hm, rfl⟩ := mem_iUnion₂.mp hz
    exact hc hm)
  refine ⟨F ∪ G, fun z hz ↦ ?_⟩
  by_cases h : z ∈ V
  · obtain ⟨j, hj, huj⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_union_left _ hj, huj⟩
  have hL : z ∈ L := by
    cases z with
    | old x => exact (h (hx x hz)).elim
    | tree i v => exact mem_iUnion₂.mpr ⟨i, ⟨v, hz, h⟩, v, hz, rfl⟩
  obtain ⟨j, hj, huj⟩ := mem_iUnion₂.mp (hG hL)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_union_right _ hj, huj⟩

end TopologyByExample.OrdinalTree
