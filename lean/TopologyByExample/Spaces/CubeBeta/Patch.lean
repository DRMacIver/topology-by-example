/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Connected
public import Mathlib.Topology.Spectral.ConstructibleTopology

/-!
# The patch topology of a space of clopen tests

In the patch the core is clopen with its old topology, and the remaining
part is a one-point compactification at the tip. We give the full
open-set condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L} {U : Set (Space D)}

theorem finite_of_misses_tip (ho : IsOpen U) (hc : IsCompact U) (hn : tip ∉ U) :
    U.Finite := by
  obtain ⟨F, hf, he⟩ := hc.elim_nhds_subcover (fun z ↦ basic z ∅)
    fun z _ ↦ (open_basic z ∅).mem_nhds (basic_empty _)
  refine (F.finite_toSet.biUnion (t := fun z ↦ basic z ∅) ?_).subset he
  rintro (⟨⟩ | ⟨⟩ | l | l | x) hz
  · exact finite_singleton _
  · exact (hn (hf _ hz)).elim
  · exact finite_singleton _
  · simp [basic, fork]
  exact (hn ((tip_core D _).mem_open ho (hf _ hz))).elim

private theorem patch_tip :
    ∀ U : Set (Space D), U ∈ constructibleTopologySubbasis (Space D) → tip ∈ U →
      ∀ᶠ l in cofinite, leaf l ∈ U ∧ joint l ∈ U := by
  rintro U (⟨ho, _⟩ | ⟨ho, hc⟩) ht
  · obtain ⟨G, _, hs⟩ := open_iff.mp ho _ ht
    filter_upwards [G.finite_toSet.compl_mem_cofinite] with l hl
    exact ⟨hs (leaf_mem.mpr hl), hs (joint_mem.mpr hl)⟩
  have he := finite_of_misses_tip ho.isOpen_compl hc (not_not.mpr ht)
  have h₁ : Injective (leaf : L → Space D) := fun _ _ h ↦ Space.leaf.inj h
  have h₂ : Injective (joint : L → Space D) := fun _ _ h ↦ Space.joint.inj h
  filter_upwards [(he.preimage h₁.injOn).compl_mem_cofinite,
    (he.preimage h₂.injOn).compl_mem_cofinite] with l h h'
  exact ⟨not_not.mp h, not_not.mp h'⟩

variable [CompactSpace K] [Nonempty L]

private theorem patch_inside [T2Space K] :
    Continuous[_, constructibleTopology (Space D)] (inside D) := by
  apply continuous_generateFrom_iff.mpr
  rintro V (⟨ho, _⟩ | ⟨_, hc⟩)
  · exact ho.preimage (continuous_inside D)
  have h := ((closed_embedding D).isCompact_preimage hc).isClosed
  simpa only [preimage_compl, compl_compl] using h.isOpen_compl

private theorem patch_core (D : Diagram K L) :
    IsOpen[constructibleTopology (Space D)] (range (inside D)) := by
  obtain ⟨G, hg⟩ := wing_disjoint D
  have he : (range (inside D))ᶜ =
      wing D G ∪ (leaf '' (G : Set L) ∪ joint '' (G : Set L)) := by
    refine Subset.antisymm ?_ (union_subset (disjoint_left.mp hg) ?_)
    · rintro (⟨⟩ | ⟨⟩ | l | l | x) h
      · exact Or.inl (hub_mem _ _)
      · exact Or.inl (tip_mem _ _)
      · exact or_iff_not_imp_left.mpr fun he ↦ Or.inl ⟨l, not_not.mp (mt leaf_mem.mpr he), rfl⟩
      · exact or_iff_not_imp_left.mpr fun he ↦ Or.inr ⟨l, not_not.mp (mt joint_mem.mpr he), rfl⟩
      exact (h (mem_range_self _)).elim
    rintro _ (⟨l, _, rfl⟩ | ⟨l, _, rfl⟩) ⟨_, h⟩ <;> cases h
  apply IsCompact.isOpen_constructibleTopology_of_isClosed _ (closed_core D)
  rw [he]
  exact (compact_wing _ _).union
    ((G.finite_toSet.image _).union (G.finite_toSet.image _)).isCompact

omit [CompactSpace K] [Nonempty L] in
private theorem patch_joint (D : Diagram K L) (l : L) :
    IsOpen[constructibleTopology (Space D)] {joint l} := by
  have hf : (fork D l).Finite := by simp [fork]
  have ha := hf.isCompact.isOpen_constructibleTopology_of_isOpen (open_fork _ _)
  have hb := isCompact_singleton.isClosed_constructibleTopology_of_isOpen (open_hub D)
  have hc := isCompact_singleton.isClosed_constructibleTopology_of_isOpen (open_leaf D l)
  have he : ({joint l} : Set (Space D)) = fork D l \ ({hub} ∪ {leaf l}) := by
    ext z
    cases z <;> simp [fork]
  rw [he]
  exact @IsOpen.sdiff _ _ _ (constructibleTopology (Space D)) ha
    (@IsClosed.union _ _ _ (constructibleTopology (Space D)) hb hc)

/-- In the constructible topology, open trace on the core and the cofinite
condition at the tip are the only restrictions on an open set. -/
theorem patch_open_iff [T2Space K] :
    IsOpen[constructibleTopology (Space D)] U ↔
      IsOpen (inside D ⁻¹' U) ∧ (tip ∈ U → ∀ᶠ l in cofinite, leaf l ∈ U ∧ joint l ∈ U) := by
  classical
  constructor
  · intro h
    refine ⟨@IsOpen.preimage _ _ _ (constructibleTopology (Space D)) _ patch_inside _ h,
      fun ht ↦ ?_⟩
    have h₁ : Tendsto leaf cofinite (@nhds _ (constructibleTopology (Space D)) tip) :=
      tendsto_nhds_generateFrom_iff.mpr fun V hv he ↦
        (patch_tip V hv he).mono fun _ hk ↦ hk.1
    have h₂ : Tendsto joint cofinite (@nhds _ (constructibleTopology (Space D)) tip) :=
      tendsto_nhds_generateFrom_iff.mpr fun V hv he ↦
        (patch_tip V hv he).mono fun _ hk ↦ hk.2
    have hn := @IsOpen.mem_nhds _ (constructibleTopology (Space D)) _ _ h ht
    exact (h₁.eventually hn).and (h₂.eventually hn)
  rintro ⟨ho, ht⟩
  apply (@isOpen_iff_forall_mem_open _ (constructibleTopology (Space D)) U).mpr
  rintro (⟨⟩ | ⟨⟩ | l | l | x) hz
  · exact ⟨_, singleton_subset_iff.mpr hz,
      isCompact_singleton.isOpen_constructibleTopology_of_isOpen (open_hub _), rfl⟩
  · obtain ⟨G, hg⟩ := wing_disjoint D
    have he := mem_cofinite.mp (ht hz)
    let F := G ∪ he.toFinset
    have ha := (compact_wing D F).isOpen_constructibleTopology_of_isOpen (open_wing _ _)
    have hb := isCompact_singleton.isClosed_constructibleTopology_of_isOpen (open_hub D)
    refine ⟨_, ?_, @IsOpen.sdiff _ _ _ (constructibleTopology (Space D)) ha hb,
      tip_mem _ _, by simp⟩
    have key (l) (h : l ∉ F) : leaf l ∈ U ∧ joint l ∈ U := by
      by_contra hn
      exact h (Finset.mem_union_right _ (he.mem_toFinset.mpr hn))
    rintro (⟨⟩ | ⟨⟩ | l | l | x) ⟨hu, hn⟩
    · exact (hn rfl).elim
    · exact hz
    · exact (key l (leaf_mem.mp hu)).1
    · exact (key l (joint_mem.mp hu)).2
    exact (disjoint_left.mp hg (wing_mono Finset.subset_union_left hu) (mem_range_self x)).elim
  · exact ⟨_, singleton_subset_iff.mpr hz,
      isCompact_singleton.isOpen_constructibleTopology_of_isOpen (open_leaf _ _), rfl⟩
  · exact ⟨_, singleton_subset_iff.mpr hz, patch_joint D l, rfl⟩
  obtain ⟨G, hg, hs⟩ := trace_basis D x (ho.mem_nhds hz)
  have ha := (compact_wing D G).isOpen_constructibleTopology_of_isOpen (open_wing _ _)
  refine ⟨_, ?_, @IsOpen.inter _ (constructibleTopology (Space D)) _ _ ha (patch_core D),
    hg, mem_range_self x⟩
  rintro _ ⟨hh, y, rfl⟩
  exact hs hh

end TopologyByExample.CubeBeta
