/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrefixStructure

/-!
# Projecting onto the coloured fan

Collapsing each level to a single tip is a closed finite-to-one map, and
its restriction to any compact set is continuous. Thus compact sets have
compact images and preimages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.PrefixTips

open Coloured (I Supports)
open Fan

variable {d : Supports}

/-- Collapse the tips at each level to the corresponding tip of the coloured fan. -/
def project : Fan d → Coloured.Fan d
  | apex => .tip 0
  | tip s => .tip s.1
  | pt a => .pt a

/-- Every level contains at least one tip. -/
theorem surjective_project : Function.Surjective (project (d := d)) := by
  rintro (n | a)
  · exact ⟨tip ⟨n, fun _ ↦ False⟩, rfl⟩
  exact ⟨pt a, rfl⟩

/-- Each fibre of the projection is finite. -/
theorem finite_fibre (y : Coloured.Fan d) : (project ⁻¹' {y}).Finite := by
  cases y with
  | pt a =>
    refine (finite_singleton (pt a)).subset ?_
    rintro (_ | s | b) h <;> simp_all [project]
  | tip n =>
    refine (((finite_level n).image tip).insert apex).subset ?_
    rintro (_ | s | b) h <;> simp_all [project]

/-- The points whose entire fibre is in the given set. -/
def upper (U : Set (Fan d)) : Set (Coloured.Fan d) :=
  {y | ∀ x, project x = y → x ∈ U}

/-- The fibres contained in an open set form an open set downstairs. -/
theorem open_upper {U : Set (Fan d)} (ho : IsOpen U) : IsOpen (upper U) := by
  intro i hi
  refine (ho.2 i).subset ?_
  rintro a ⟨ha, h⟩
  refine ⟨ha, hi (tip (initial a (d.t i))) rfl, fun hx ↦ h ?_⟩
  rintro (_ | s | b) he <;> simp_all [project]

/-- Transfer finite choices from a cover of B to a cover of its inverse image. -/
theorem lift_cover {ι : Type} (U : ι → Set (Fan d)) (ho : ∀ i, IsOpen (U i))
    {B C : Set (Coloured.Fan d)} (hc : project ⁻¹' B ⊆ ⋃ i, U i)
    (h : ∀ W : Finset ι → Set (Coloured.Fan d), (∀ j, IsOpen (W j)) →
      B ⊆ ⋃ j, W j → ∃ F : Finset (Finset ι), C ⊆ ⋃ j ∈ F, W j) :
    ∃ G : Finset ι, project ⁻¹' C ⊆ ⋃ i ∈ G, U i := by
  classical
  let W (j : Finset ι) := upper (⋃ i ∈ j, U i)
  have hw : B ⊆ ⋃ j, W j := by
    intro y hy
    have hs : project ⁻¹' {y} ⊆ ⋃ i, U i :=
      (preimage_mono (singleton_subset_iff.mpr hy)).trans hc
    obtain ⟨j, hj⟩ := (finite_fibre y).isCompact.elim_finite_subcover U ho hs
    exact mem_iUnion.mpr ⟨j, fun _ he ↦ hj he⟩
  obtain ⟨F, hF⟩ := h W (fun j ↦ open_upper (isOpen_biUnion fun i _ ↦ ho i)) hw
  refine ⟨F.biUnion id, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hF hx)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hm x rfl)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨j, hj, hi⟩, hxi⟩

/-- Inverse images of compact sets are compact. -/
theorem compact_preimage {L : Set (Coloured.Fan d)} (hl : IsCompact L) :
    IsCompact (project ⁻¹' L) :=
  isCompact_iff_finite_subcover.mpr fun U ho hc ↦ lift_cover U ho hc hl.elim_finite_subcover

/-- A compact set can contain only finitely many tips. -/
theorem finite_tips {K : Set (Fan d)} (hk : IsCompact K) : (tip ⁻¹' K).Finite := by
  by_contra h
  obtain ⟨W, hw, hi, he⟩ := admissible_subset h
  have hc : IsClosed (tip '' W : Set (Fan d)) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun _ ↦ ?_, by simp⟩
    simpa using he
  have hd : IsDiscrete (tip '' W : Set (Fan d)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨s, hs, rfl⟩
    refine ⟨_, open_cone s finite_empty, ?_⟩
    ext x
    cases x with
    | apex => simp
    | tip t =>
      by_cases h : t = s
      · subst t
        simp [cone, hs]
      simp [cone, h]
    | pt a => simp
  have hf := (hk.of_isClosed_subset hc (image_subset_iff.mpr hw)).finite hd
  exact hi (hf.of_finite_image (fun _ _ _ _ h ↦ tip.inj h))

private theorem missing {K : Set (Fan d)} (hk : IsCompact K) (i : I) :
    {a ∈ d.A i | pt a ∈ K ∧ tip (initial a (d.t i)) ∉ K}.Finite := by
  let A := {a ∈ d.A i | pt a ∈ K ∧ tip (initial a (d.t i)) ∉ K}
  let T := {s : Node | s.1 = d.t i ∧ tip s ∉ K}
  let L : Set (Fan d) := pt '' A ∪ tip '' T
  have hc : IsClosed L := by
    rw [← isOpen_compl_iff]
    constructor
    · intro _
      refine admissible_finite ((finite_level (d.t i)).subset ?_)
      intro s hs
      have ht : s ∈ T := by simpa [L] using hs
      exact ht.1
    intro j
    by_cases h : j = i
    · subst j
      refine finite_empty.subset ?_
      rintro a ⟨_, ht, hn⟩
      have ha : a ∈ A := by simpa [L] using hn
      exact (ht (Or.inr ⟨_, ⟨rfl, ha.2.2⟩, rfl⟩)).elim
    refine (d.almost j i h).subset ?_
    rintro a ⟨ha, _, hn⟩
    have hx : a ∈ A := by simpa [L] using hn
    exact ⟨ha, hx.1⟩
  have hd : IsDiscrete (K ∩ L) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨hk', ⟨a, ha, rfl⟩ | ⟨s, hs, rfl⟩⟩
    · exact ⟨_, isolated a, inter_eq_left.mpr
        (singleton_subset_iff.mpr ⟨hk', Or.inl ⟨a, ha, rfl⟩⟩)⟩
    exact (hs.2 hk').elim
  have hf := (hk.inter_right hc).finite hd
  refine (hf.preimage (show Function.Injective pt from fun _ _ he ↦ pt.inj he).injOn).subset ?_
  exact fun a ha ↦ ⟨ha.2.1, Or.inl ⟨a, ha, rfl⟩⟩

/-- The restriction of the projection to any compact subset is continuous. -/
theorem continuousOn_project {K : Set (Fan d)} (hk : IsCompact K) : ContinuousOn project K := by
  intro x hx
  refine tendsto_nhds.mpr fun V hv hp ↦ ?_
  have hw : IsOpen (project ⁻¹' V ∪ Kᶜ) := by
    constructor
    · intro _
      refine admissible_finite ((finite_tips hk).subset ?_)
      exact fun _ h ↦ by_contra fun hn ↦ h (Or.inr hn)
    intro i
    by_cases h : Coloured.Fan.tip (d.t i) ∈ V
    · refine (hv i h).subset ?_
      rintro a ⟨ha, _, hn⟩
      exact ⟨ha, fun hp ↦ hn (Or.inl hp)⟩
    refine (missing hk i).subset ?_
    rintro a ⟨ha, ht | ht, hn⟩
    · exact (h ht).elim
    exact ⟨ha, by_contra fun hp ↦ hn (Or.inr hp), ht⟩
  filter_upwards [mem_nhdsWithin_of_mem_nhds (hw.mem_nhds (Or.inl hp)),
    self_mem_nhdsWithin] with y hy hky
  exact hy.resolve_right (not_not.mpr hky)

/-- Images of compact sets are compact. -/
theorem compact_image {K : Set (Fan d)} (hk : IsCompact K) :
    IsCompact (project '' K) :=
  hk.image_of_continuousOn (continuousOn_project hk)

end TopologyByExample.PrefixTips
