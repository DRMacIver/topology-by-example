/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle016
import all TopologyByExample.Spaces.LeafBundle016
import Mathlib.Analysis.Real.Cardinality

/-!
# The homeomorphism action on the integer-shift chain

Each point lies in the interior of two consecutive copies taken together.
The gluing points form a discrete orbit on which the integer shifts act freely.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.IntegerShiftRigidSpace

/-- All self-homeomorphisms commute since they are integer shifts. -/
theorem abelianHomeomorphismGroup : AbelianHomeomorphismGroup Point := by
  refine ⟨fun f g ↦ Homeomorph.ext fun p ↦ ?_⟩
  obtain ⟨k, hk⟩ := homeomorph_is_shift f
  obtain ⟨l, hl⟩ := homeomorph_is_shift g
  simp only [Homeomorph.trans_apply, hk, hl, add_assoc, add_comm k l]

/-- The shift by one has no fixed point. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Point := by
  intro h
  obtain ⟨p, hp⟩ := h.out shift
  have he : p.1 + 1 = p.1 := congrArg Prod.fst hp
  omega

/-- The half-chains meet in the central gluing point. -/
theorem preconnectedSpace : PreconnectedSpace Point := by
  have h := (isPreconnected_leftClosed 0).union (glue 0) (mem_insert ..)
    (mem_insert ..) (isPreconnected_rightClosed 0)
  have he : insert (glue 0) (leftHalf 0) ∪ insert (glue 0) (rightHalf 0) = univ := by
    apply eq_univ_of_forall
    intro p
    rcases lt_or_ge p.1 0 with h | h
    · exact .inl (.inr h)
    by_cases hp : p = glue 0
    · exact .inl (.inl hp)
    exact .inr (.inr ⟨h, hp⟩)
  exact ⟨he ▸ h⟩

/-- The closure of an open half-chain fails to be compact. -/
theorem not_compactSpace : ¬CompactSpace Point := by
  intro h
  obtain ⟨_, _, _, _, _, _, hn, _⟩ := isCutIntoTwoNonCompact_glue 0
  exact hn isClosed_closure.isCompact

/-- A horizontal edge in one square already gives uncountably many points. -/
theorem not_countableSpace : ¬Countable Point := by
  intro h
  have : Uncountable unitInterval :=
    Cardinal.aleph0_lt_mk_iff.mp (by
      rw [Cardinal.mk_unitInterval]
      exact Cardinal.aleph0_lt_continuum)
  let f (x : unitInterval) := copy 0 (RigidAttachment.baseIncl (x, (0 : unitInterval)))
  have hi : Function.Injective f := by
    intro x y hxy
    exact congrArg (fun z : RigidSquare ↦ (RigidAttachment.baseRetract z).1)
      (copy_injective 0 hxy)
  exact not_countable hi.countable

private noncomputable def window (m : ℤ) : Set Point := rightHalf (m - 1) ∩ leftHalf (m + 1)

private theorem isOpen_window (m : ℤ) : IsOpen (window m) :=
  (isOpen_rightHalf _).inter (isOpen_leftHalf _)

private theorem mem_window (p : Point) : p ∈ window p.1 := by
  refine ⟨⟨show p.1 - 1 ≤ p.1 by omega, fun hp ↦ ?_⟩, show p.1 < p.1 + 1 by omega⟩
  have he : p.1 = p.1 - 1 := congrArg Prod.fst hp
  omega

private theorem glue_mem_window {m n : ℤ} (h : glue n ∈ window m) : n = m := by
  obtain ⟨⟨hle, hn⟩, hlt⟩ := h
  change n < m + 1 at hlt
  change m - 1 ≤ n at hle
  have : n ≠ m - 1 := fun h ↦ hn (congrArg glue h)
  omega

/-- The image of the central gluing point determines a shift and is isolated
among gluing points. Hence the compact-open topology on the group is discrete. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup Point := by
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  have : DiscreteTopology (Point ≃ₜ Point) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro f
    obtain ⟨k, hk⟩ := homeomorph_is_shift f
    have he : {f} = {g : Point ≃ₜ Point | MapsTo g {glue 0} (window k)} := by
      ext g
      constructor
      · rintro rfl _ rfl
        rw [hk]
        simp only [glue, zero_add]
        exact mem_window (glue k)
      · intro hg
        obtain ⟨l, hl⟩ := homeomorph_is_shift g
        have hp : g (glue 0) ∈ window k := hg (mem_singleton _)
        rw [hl] at hp
        have he : l = k := glue_mem_window (by simpa only [glue, zero_add] using hp)
        exact Homeomorph.ext fun x ↦ by rw [hl, hk, he]
    rw [he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (isOpen_window k)).preimage continuous_induced_dom
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

private theorem mem_copy (m : ℤ) (x : {x : RigidSquare // x ≠ ptB}) :
    (m, x) ∈ range (copy m) :=
  ⟨x.val, by simp [copy, x.property]⟩

/-- Two consecutive squares give a compact neighbourhood. -/
theorem locallyCompactSpace : LocallyCompactSpace Point := by
  have : CompactSpace RigidSquare := RigidSquare.compactSpace
  have : T2Space Point := t2Space
  have : WeaklyLocallyCompactSpace Point := by
    constructor
    intro p
    refine ⟨_, (isCompact_range (continuous_copy (p.1 - 1))).union
      (isCompact_range (continuous_copy p.1)), Filter.mem_of_superset
        ((isOpen_window p.1).mem_nhds (mem_window p)) ?_⟩
    rintro ⟨m, x⟩ ⟨⟨hm, _⟩, hlt⟩
    change m < p.1 + 1 at hlt
    change p.1 - 1 ≤ m at hm
    rcases show m = p.1 - 1 ∨ m = p.1 by omega with rfl | rfl
    · exact .inl (mem_copy _ _)
    · exact .inr (mem_copy _ _)
  infer_instance

/-- A basis consists of open images of basis elements and open unions of
two such images from adjacent squares. -/
theorem secondCountableTopology : SecondCountableTopology Point := by
  have : T2Space RigidSquare := RigidSquare.t2Space
  have : SecondCountableTopology RigidSquare := RigidSquare.secondCountableTopology
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis RigidSquare
  let D (m : ℤ) (U V : Set RigidSquare) := copy (m - 1) '' V ∪ copy m '' U
  let B := ⋃ m : ℤ, (image (copy m) '' b ∪ image2 (D m) b b)
  have hB : B.Countable :=
    countable_iUnion fun _ ↦ (hc.image _).union (hc.image2 hc _)
  refine IsTopologicalBasis.secondCountableTopology
    (isTopologicalBasis_of_isOpen_of_nhds (s := {U ∈ B | IsOpen U}) (fun _ h ↦ h.2) ?_)
    (hB.mono (fun _ h ↦ h.1))
  rintro ⟨m, x⟩ O hx ho
  have he : copy m x.val = (m, x) := by simp [copy, x.property]
  have hxo : x.val ∈ copy m ⁻¹' O := by rwa [mem_preimage, he]
  by_cases ha : x.val = ptA
  · have hg : glue m ∈ O := by rwa [mem_preimage, ha, copy_ptA] at hxo
    have hbo : ptB ∈ copy (m - 1) ⁻¹' O := by
      simpa only [mem_preimage, copy_ptB, sub_add_cancel] using hg
    obtain ⟨U, hu, hxu, huo⟩ := hb.mem_nhds_iff.mp
      (((ho m).inter isClosed_singleton.isOpen_compl).mem_nhds
        (show x.val ∈ copy m ⁻¹' O ∩ {ptB}ᶜ from ⟨hxo, x.property⟩))
    obtain ⟨V, hv, hbv, hvo⟩ := hb.mem_nhds_iff.mp
      (((ho (m - 1)).inter isClosed_singleton.isOpen_compl).mem_nhds
        (show ptB ∈ copy (m - 1) ⁻¹' O ∩ {ptA}ᶜ from ⟨hbo, ptA_ne_ptB.symm⟩))
    refine ⟨D m U V, ⟨mem_iUnion.mpr ⟨m, .inr ⟨U, hu, V, hv, rfl⟩⟩,
      isOpen_glue_nbhd m (hb.isOpen hu) (hb.isOpen hv) (ha ▸ hxu)
        (fun h ↦ (huo h).2 rfl) (fun h ↦ (hvo h).2 rfl) hbv⟩, .inr ⟨_, hxu, he⟩, ?_⟩
    exact union_subset (image_subset_iff.mpr fun _ h ↦ (hvo h).1)
      (image_subset_iff.mpr fun _ h ↦ (huo h).1)
  have hop : IsOpen (copy m ⁻¹' O ∩ ({ptA, ptB}ᶜ : Set RigidSquare)) :=
    (ho m).inter (isClosed_singleton.union isClosed_singleton).isOpen_compl
  obtain ⟨U, hu, hxu, huo⟩ := hb.mem_nhds_iff.mp
    (hop.mem_nhds (show x.val ∈ _ from ⟨hxo, by simp [ha, x.property]⟩))
  refine ⟨_, ⟨mem_iUnion.mpr ⟨m, .inl ⟨U, hu, rfl⟩⟩,
    isOpen_interior_image m (hb.isOpen hu) (fun h ↦ (huo h).2 (.inl rfl))
      (fun h ↦ (huo h).2 (.inr rfl))⟩, ⟨_, hxu, he⟩, ?_⟩
  exact image_subset_iff.mpr fun _ h ↦ (huo h).1

end TopologyByExample.Spaces.IntegerShiftRigidSpace
