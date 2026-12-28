/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Core
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Connected neighbourhoods in the space of clopen tests

Each basic neighbourhood contains the hub except for singletons at
leaves. Within a wing, all joints, the tip and all core points specialize
from the hub. A leaf belongs to the same connected component as its joint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

/-! ## The compact-open basis of the space of clopen tests

An open set covering the tip misses only finitely many leaves and joints.
The core part of each wing is compact, so each wing is compact as well.
-/

section

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

theorem compact_wing [CompactSpace K] (D : Diagram K L) (G : Finset L) :
    IsCompact (wing D G) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (tip_mem _ _))
  obtain ⟨H, _, hh⟩ := open_iff.mp (ho i) tip hi
  let F : Set (Space D) := leaf '' (H : Set L) ∪ joint '' (H : Set L)
  have hF : F.Finite := (H.finite_toSet.image _).union (H.finite_toSet.image _)
  have hK : IsCompact (wing D G ∩ range (inside D)) := by
    rw [← image_preimage_eq_inter_range]
    exact (clopen_trace D G).isClosed.isCompact.image (continuous_inside D)
  have h := hK.union (hF.inter_of_left (wing D G)).isCompact
  obtain ⟨s, hs⟩ := h.elim_finite_subcover U ho
    ((union_subset inter_subset_left inter_subset_right).trans hc)
  refine ⟨insert i s, ?_⟩
  intro z hz
  by_cases he : z ∈ wing D H
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hh he⟩
  have ha : z ∈ (wing D G ∩ range (inside D)) ∪ (F ∩ wing D G) := by
    cases z with
    | hub => exact (he (hub_mem _ _)).elim
    | tip => exact (he (tip_mem _ _)).elim
    | leaf l =>
      exact Or.inr ⟨Or.inl ⟨l, not_not.mp (mt leaf_mem.mpr he), rfl⟩, hz⟩
    | joint l =>
      exact Or.inr ⟨Or.inr ⟨l, not_not.mp (mt joint_mem.mpr he), rfl⟩, hz⟩
    | core x => exact Or.inl ⟨hz, mem_range_self x⟩
  obtain ⟨j, hj, hu⟩ := mem_iUnion₂.mp (hs ha)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hu⟩

theorem basic_cases (z : Space D) (G : Finset L) :
    (basic z G).Finite ∨ basic z G = wing D G := by
  cases z with
  | tip | core _ => exact Or.inr rfl
  | hub | leaf _ => exact Or.inl (finite_singleton _)
  | joint l => exact Or.inl (by simp [basic, fork])

theorem compact_basic [CompactSpace K] (z : Space D) (G : Finset L) :
    IsCompact (basic z G) := by
  rcases basic_cases z G with h | h
  · exact h.isCompact
  rw [h]
  exact compact_wing _ _

instance [CompactSpace K] : CompactSpace (Space D) where
  isCompact_univ := (wing_empty D) ▸ compact_wing D ∅

instance [CompactSpace K] : PrespectralSpace (Space D) :=
  .of_isTopologicalBasis' (basis D) fun _ ↦ compact_basic _ _

instance [CompactSpace K] : QuasiSeparatedSpace (Space D) := by
  classical
  apply QuasiSeparatedSpace.of_isTopologicalBasis (basis D)
  rintro ⟨x, G⟩ ⟨y, H⟩
  change IsCompact (basic x G ∩ basic y H)
  rcases basic_cases x G with hx | hx
  · exact (hx.subset inter_subset_left).isCompact
  rcases basic_cases y H with hy | hy
  · exact (hy.subset inter_subset_right).isCompact
  rw [hx, hy, wing_inter]
  exact compact_wing _ _

end

/-! ## Spectrality of the space of clopen tests

An irreducible closed set meeting a fork has a relatively isolated point.
Otherwise it either contains the tip, which then serves as a generic point,
or lies in the core. Complementary tests separate points in that last case.
-/

section

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

theorem core_one {x : K} {l : L} :
    core x ∈ wing D {l} ↔ x ∉ D.test l := by simp [core_mem]

theorem hub_joint (D : Diagram K L) (l : L) : hub ⤳ (joint l : Space D) := by
  apply specializes_iff_forall_open.mpr
  intro U ho h
  obtain ⟨_, _, he⟩ := open_iff.mp ho (joint l) h
  exact he (by simp [basic, fork])

theorem leaf_joint (D : Diagram K L) (l : L) : leaf l ⤳ (joint l : Space D) := by
  apply specializes_iff_forall_open.mpr
  intro U ho h
  obtain ⟨_, _, he⟩ := open_iff.mp ho (joint l) h
  exact he (by simp [basic, fork])

theorem hub_tip (D : Diagram K L) : hub ⤳ (tip : Space D) := by
  apply specializes_iff_forall_open.mpr
  intro U ho h
  obtain ⟨_, _, he⟩ := open_iff.mp ho tip h
  exact he (hub_mem _ _)

theorem tip_core (D : Diagram K L) (x : K) : tip ⤳ (core x : Space D) := by
  apply specializes_iff_forall_open.mpr
  intro U ho h
  obtain ⟨_, _, he⟩ := open_iff.mp ho (core x) h
  exact he (tip_mem _ _)

private theorem iso_eq {z w : Space D} (h : Inseparable z w) (ho : IsOpen {z}) :
    z = w := (mem_singleton_iff.mp ((h.mem_open_iff ho).mp rfl)).symm

private theorem joint_eq {l : L} {z : Space D} (h : Inseparable (joint l) z) :
    joint l = z := by
  have hz : z ∈ fork D l := (h.mem_open_iff (open_fork _ _)).mp (by simp [fork])
  rcases hz with rfl | rfl | rfl
  · rfl
  · exact (iso_eq h.symm (open_leaf _ _)).symm
  exact (iso_eq h.symm (open_hub _)).symm

private theorem tip_ne_core [Nonempty L] (D : Diagram K L) (x : K) :
    ¬Inseparable (tip : Space D) (core x) := by
  intro h
  obtain ⟨l, hl⟩ := exists_test D x
  exact core_one.mp ((h.mem_open_iff (open_wing D {l})).mp (tip_mem _ _)) hl

instance [Nonempty L] : T0Space (Space D) where
  t0 := by
    intro z w h
    cases z <;> cases w <;> try first
      | rfl
      | exact iso_eq h (open_hub _)
      | exact iso_eq h (open_leaf _ _)
      | exact joint_eq h
      | exact (iso_eq h.symm (open_hub _)).symm
      | exact (iso_eq h.symm (open_leaf _ _)).symm
      | exact (joint_eq h.symm).symm
      | exact (tip_ne_core _ _ h).elim
      | exact (tip_ne_core _ _ h.symm).elim
    rename_i x y
    by_contra hne
    obtain ⟨l, hx, hy⟩ := D.separates x y (fun e ↦ hne (congrArg core e))
    exact core_one.mp ((h.mem_open_iff (open_wing D {l})).mpr (core_one.mpr hy)) hx

private theorem generic_local {C : Set (Space D)} (hi : IsIrreducible C) (hc : IsClosed C)
    {x : Space D} (hx : x ∈ C) {U} (ho : IsOpen U) (hu : x ∈ U) (h : C ∩ U ⊆ {x}) :
    ∃ z, IsGenericPoint z C := by
  have hd := (isPreirreducible_iff_subset_closure_inter_open C).mp hi.2 U ho ⟨x, hx, hu⟩
  exact ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc)
    (hd.trans (closure_mono h))⟩

private theorem core_singleton {C : Set (Space D)} (hi : IsIrreducible C)
    (h : C ⊆ range (inside D)) : C.Subsingleton := by
  intro z hz w hw
  obtain ⟨x, rfl⟩ := h hz
  obtain ⟨y, rfl⟩ := h hw
  by_contra hne
  obtain ⟨l, hx, hy⟩ := D.separates x y (fun e ↦ hne (congrArg (inside D) e))
  obtain ⟨m, hm⟩ := D.complements l
  have hxm : x ∉ D.test m := by rw [hm]; exact not_not.mpr hx
  obtain ⟨z, hz, hu, hv⟩ := hi.2 _ _ (open_wing D {l}) (open_wing D {m})
    ⟨_, hw, core_one.mpr hy⟩ ⟨_, hz, core_one.mpr hxm⟩
  obtain ⟨u, rfl⟩ := h hz
  exact core_one.mp hv (by rw [hm]; exact core_one.mp hu)

instance : QuasiSober (Space D) where
  sober := by
    intro C hi hc
    by_cases h : hub ∈ C
    · exact generic_local hi hc h (open_hub _) rfl inter_subset_right
    by_cases hl : ∃ l, leaf l ∈ C
    · obtain ⟨l, hl⟩ := hl
      exact generic_local hi hc hl (open_leaf _ _) rfl inter_subset_right
    by_cases hj : ∃ l, joint l ∈ C
    · obtain ⟨l, hj⟩ := hj
      refine generic_local hi hc hj (open_fork D l) (by simp [fork]) ?_
      rintro _ ⟨hz, rfl | rfl | rfl⟩
      · rfl
      · exact (hl ⟨_, hz⟩).elim
      exact (h hz).elim
    have hC : ∀ z ∈ C, z = tip ∨ z ∈ range (inside D) := by
      rintro (⟨⟩ | ⟨⟩ | l | l | x) hz
      · exact (h hz).elim
      · exact Or.inl rfl
      · exact (hl ⟨_, hz⟩).elim
      · exact (hj ⟨_, hz⟩).elim
      exact Or.inr (mem_range_self _)
    by_cases ht : tip ∈ C
    · refine ⟨tip, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr ht) hc) ?_⟩
      intro z hz
      rcases hC z hz with rfl | ⟨x, rfl⟩
      · exact subset_closure rfl
      exact specializes_iff_mem_closure.mp (tip_core D x)
    have hs := core_singleton hi (fun z hz ↦ (hC z hz).resolve_left (by
      rintro rfl
      exact ht hz))
    obtain ⟨x, hx⟩ := hi.1
    exact generic_local hi hc hx isOpen_univ trivial fun _ hy ↦ hs hy.1 hx

instance [Nonempty L] [CompactSpace K] : SpectralSpace (Space D) where

end

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

private theorem through (z : Space D) (h : ∀ l, z ≠ leaf l) : hub ⤳ z := by
  cases z with
  | hub => exact specializes_rfl
  | leaf l => exact (h l rfl).elim
  | joint l => exact hub_joint _ _
  | tip => exact hub_tip _
  | core _ => exact (hub_tip _).trans (tip_core _ _)

theorem connected_of_forks {S : Set (Space D)} (hs : hub ∈ S)
    (hf : ∀ l, leaf l ∈ S → joint l ∈ S) : IsConnected S := by
  have aux (U V : Set (Space D)) (hu : IsOpen U) (hv : IsOpen V) (hc : S ⊆ U ∪ V)
      (he : hub ∈ U) (hn : (S ∩ V).Nonempty) : (S ∩ (U ∩ V)).Nonempty := by
    obtain ⟨z, hz, h⟩ := hn
    by_cases hx : ∃ l, z = leaf l
    · obtain ⟨l, rfl⟩ := hx
      rcases hc (hf l hz) with hl | hl
      · exact ⟨_, hz, (leaf_joint _ _).mem_open hu hl, h⟩
      exact ⟨_, hs, he, (hub_joint _ _).mem_open hv hl⟩
    exact ⟨_, hs, he, (through z (not_exists.mp hx)).mem_open hv h⟩
  refine ⟨⟨_, hs⟩, ?_⟩
  intro U V hu hv hc hn hm
  rcases hc hs with he | he
  · exact aux U V hu hv hc he hm
  rw [inter_comm U]
  exact aux V U hv hu (union_comm U V ▸ hc) he hn

theorem wing_connected (D : Diagram K L) (G : Finset L) : IsConnected (wing D G) :=
  connected_of_forks (hub_mem _ _) fun _ h ↦ joint_mem.mpr (leaf_mem.mp h)

theorem basic_connected (z : Space D) (G : Finset L) : IsConnected (basic z G) := by
  cases z with
  | tip | core _ => exact wing_connected _ _
  | leaf _ | hub => exact isConnected_singleton
  | joint l =>
    change IsConnected (fork D l)
    apply connected_of_forks (by simp [fork])
    simp [fork]

instance : ConnectedSpace (Space D) :=
  connectedSpace_iff_univ.mpr (connected_of_forks trivial fun _ _ ↦ trivial)

instance : LocallyConnectedSpace (Space D) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro z U hu
  obtain ⟨G, hg, hs⟩ := nhds_basis hu
  exact ⟨_, hs, open_basic _ _, hg, basic_connected _ _⟩

end TopologyByExample.CubeBeta
