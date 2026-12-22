/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle015
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.FreeCountability
import TopologyByExample.Cardinals.StandardQualitative
import all TopologyByExample.Spaces.LeafBundle015
import all TopologyByExample.Spaces.RigidAttachments

/-!
# The compact Boolean homeomorphism space

The one-point compactification of a sequence of dendrites is metrizable. Its components are the
point at infinity and the dendrites, so it is neither connected, totally disconnected nor locally
connected. A countable set whose complement is totally disconnected exists in each dendrite and
hence in the whole space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

/-- A countable dispersion set pulls back along a continuous injection. -/
theorem HasCountableDispersionSet.of_continuous_injective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hi : Injective f)
    (h : HasCountableDispersionSet Y) : HasCountableDispersionSet X := by
  obtain ⟨D, hD, ht⟩ := h.exists_set
  refine ⟨f ⁻¹' D, hD.preimage hi, fun s hs hc x hx y hy ↦ hi ?_⟩
  exact ht _ (image_subset_iff.mpr hs) (hc.image f hf.continuousOn) (mem_image_of_mem f hx)
    (mem_image_of_mem f hy)

open RigidAttachmentsConstruction RigidDendriteConstruction in
/-- The subtrees of the rigid dendrite have countable dispersion sets. -/
theorem RigidSubtree.hasCountableDispersionSet (n : ℕ) :
    HasCountableDispersionSet (RigidSubtree n) := by
  have h0 : IsDendritePoint (unshift n 0) := by
    have hz : ∀ e, e ≠ 0 → unshift n 0 e = 0 := fun e he ↦ by simp [unshift, he]
    refine ⟨fun e ↦ ?_, fun e he hp ↦ ?_, fun a b ha _ _ _ ↦ Or.inl (by simp [hz a ha])⟩
    · by_cases he : e = 0
      · subst he
        simp only [unshift, dyadicI, update_self, edgeLen_zero, (dyadic_lt_one n).le]
      · simp [hz e he, (edgeLen_pos e).le]
    · simp [hz e he] at hp
  have hd : ∀ z : RigidSubtree n, IsDendritePoint (unshift n z.val) := by
    rintro ⟨z, rfl | hz⟩
    · exact h0
    · exact hz.2.2
  refine .of_continuous_injective (f := fun z : RigidSubtree n ↦
    (⟨unshift n z.val, hd z⟩ : RigidDendrite))
    (((continuous_unshift n).comp continuous_subtypeVal).subtype_mk _) ?_
    RigidDendrite.hasCountableDispersionSet
  intro x y hxy
  have h : unshift n x.val = unshift n y.val := congrArg Subtype.val hxy
  refine Subtype.ext (funext fun e ↦ ?_)
  by_cases he : e = 0
  · subst he
    rw [isSubtreePoint_coord_zero x.property, isSubtreePoint_coord_zero y.property]
  · simpa [unshift, he] using congrFun h e

namespace Spaces.CompactBooleanHomeoSpace

open Point

private theorem isClopen_range_piece (n : ℕ) (b : Bool) : IsClopen (range (piece n b)) := by
  refine ⟨?_, image_univ (f := piece n b) ▸ isOpen_piece_image n b isOpen_univ⟩
  have := t2Space
  exact (isCompact_range (continuous_piece n b)).isClosed

private theorem countableNetwork : CountableNetwork Point := by
  have (p : ℕ × Bool) : SecondCountableTopology (RigidSubtree p.1) :=
    (⟨rfl⟩ : IsInducing (Subtype.val : RigidSubtree p.1 → _)).secondCountableTopology
  have h : CountableNetwork (Σ p : ℕ × Bool, RigidSubtree p.1) :=
    (CountableKNetwork.of_secondCountable).network
  refine .of_iUnion_range (I := Bool) (Y := fun _ ↦ Σ p : ℕ × Bool, RigidSubtree p.1)
    (fun _ ↦ h) (fun i z ↦ if i then apex else piece z.1.1 z.1.2 z.2) (fun i ↦ ?_) ?_
  · cases i
    · exact continuous_sigma fun p ↦ continuous_piece p.1 p.2
    · exact continuous_const
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  cases x with
  | apex => exact ⟨true, ⟨(0, true), RigidSubtree.root 0⟩, rfl⟩
  | piece n b x => exact ⟨false, ⟨(n, b), x⟩, rfl⟩

/-- The space is metrizable. -/
theorem metrizableSpace : MetrizableSpace Point := by
  have := compactSpace
  have := t2Space
  have := countableNetwork
  have := Cardinals.Standard.secondCountable_of_compact (X := Point)
  exact metrizableSpace_of_t3_secondCountable Point

/-- The dendrites are proper clopen subsets, so the space is not connected. -/
theorem not_preconnectedSpace : ¬ PreconnectedSpace Point := by
  intro h
  have he := (isClopen_range_piece 0 false).eq_univ (range_nonempty _)
  obtain ⟨x, hx⟩ := he.symm ▸ mem_univ apex
  cases hx

/-- The dendrites are pathwise connected. -/
theorem not_totallyPathDisconnectedSpace : ¬ TotallyPathDisconnectedSpace Point := by
  intro h
  obtain ⟨x, hx⟩ := exists_ne (RigidSubtree.root 0)
  have hj : Joined x (RigidSubtree.root 0) := ⟨{
    toFun := fun t ↦ RigidSubtree.subtreeGeodesic ((1 - (t : ℝ)) *
      RigidAttachmentsConstruction.subTotalLen x.val) x
    continuous_toFun := RigidSubtree.continuous_subtreeGeodesic.comp
      (((continuous_const.sub continuous_subtypeVal).mul continuous_const).prodMk
        continuous_const)
    source' := by simp [RigidSubtree.subtreeGeodesic_totalLen]
    target' := by simp [RigidSubtree.subtreeGeodesic_zero] }⟩
  exact hx (piece.inj (h.eq_of_joined _ _ (hj.map (continuous_piece 0 false)))).2.2.eq

private theorem subset_piece {s : Set Point} (hs : IsPreconnected s) {n : ℕ} {b : Bool}
    {x : RigidSubtree n} (hx : piece n b x ∈ s) : s ⊆ range (piece n b) :=
  hs.subset_isClopen (isClopen_range_piece n b) ⟨_, hx, mem_range_self x⟩

/-- No connected set is a neighbourhood of the point at infinity. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Point := by
  intro h
  obtain ⟨N, hN⟩ := (isOpen_connectedComponent (x := apex)).2 mem_connectedComponent
  have h1 := subset_piece isPreconnected_connectedComponent
    (hN (show piece N false (RigidSubtree.root N) ∈ hood N from le_refl N))
  obtain ⟨x, hx⟩ := h1 (mem_connectedComponent (x := apex))
  cases hx

/-- Countable dispersion sets of the dendrites and the point at infinity form a countable
dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Point := by
  choose D hD ht using fun n ↦ (RigidSubtree.hasCountableDispersionSet n).exists_set
  refine ⟨insert apex (⋃ n, ⋃ b, piece n b '' D n), (countable_iUnion fun n ↦
    countable_iUnion fun b ↦ (hD n).image _).insert _, fun s hs hc x hx y hy ↦ ?_⟩
  cases x with
  | apex => exact ((hs hx) (mem_insert _ _)).elim
  | piece n b x =>
    have hsub := subset_piece hc hx
    obtain ⟨y, rfl⟩ := hsub hy
    have hpre : IsPreconnected (piece n b ⁻¹' s) :=
      hc.preimage_of_isOpenMap (fun _ _ h ↦ (piece.inj h).2.2.eq)
        (fun _ h ↦ isOpen_piece_image n b h) hsub
    refine congrArg _ (ht n _ (fun z hz hzD ↦ hs hz (mem_insert_of_mem _ ?_)) hpre hx hy)
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨b, mem_image_of_mem _ hzD⟩⟩

end Spaces.CompactBooleanHomeoSpace

end TopologyByExample
