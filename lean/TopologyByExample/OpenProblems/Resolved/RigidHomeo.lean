/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.Spaces.RigidSplit.Basic
import TopologyByExample.Spaces.RigidSplit.Measure
import TopologyByExample.OpenProblems.Resolved.RigidMoves

/-!
# A strongly 2-homogeneous space whose homeomorphism group is a topological group

Let `X` be a locally compact zero-dimensional Hausdorff space such that no homeomorphism of `X` maps
a compact open set onto a proper subset of itself. Then inversion is continuous in the compact-open
topology on the homeomorphism group. Indeed, if a homeomorphism `g` maps a compact open set `D` into
its image under a homeomorphism `f`, then `g` and `f` map `D` onto the same set.

We take the group of sequences of integers modulo two with the points of a rigid subgroup doubled
and remove one point. This space has the property by the results on the measure of images under
continuous injections. It is not compact, not connected and not discrete, and every pair
of different points can be moved to every other such pair by a homeomorphism.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RigidHomeo

/-- Between a compact set and an open set there is a compact open set. -/
theorem exists_compact_open {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [ZeroDimensionalSpace X] {C U : Set X} (hC : IsCompact C) (hU : IsOpen U) (h : C ⊆ U) :
    ∃ D, IsCompact D ∧ IsOpen D ∧ D ⊆ U ∧ C ⊆ D := by
  refine hC.induction_on (p := fun S ↦ ∃ D, IsCompact D ∧ IsOpen D ∧ D ⊆ U ∧ S ⊆ D)
    ⟨∅, isCompact_empty, isOpen_empty, empty_subset _, subset_rfl⟩ ?_ ?_ fun x hx ↦ ?_
  · rintro S T hST ⟨D, h1, h2, h3, h4⟩
    exact ⟨D, h1, h2, h3, hST.trans h4⟩
  · rintro S T ⟨D, h1, h2, h3, h4⟩ ⟨E, h5, h6, h7, h8⟩
    exact ⟨D ∪ E, h1.union h5, h2.union h6, union_subset h3 h7, union_subset_union h4 h8⟩
  · obtain ⟨L, hL, hLU, hLc⟩ := local_compact_nhds (hU.mem_nhds (h hx))
    obtain ⟨V, ⟨hV, hxV⟩, hVL⟩ := (nhds_basis_isClopen x).mem_iff.1 hL
    exact ⟨V, mem_nhdsWithin_of_mem_nhds (hV.isOpen.mem_nhds hxV), V,
      hLc.of_isClosed_subset hV.isClosed hVL, hV.isOpen, hVL.trans hLU, subset_rfl⟩

/-- The homeomorphism group is a topological group if no compact open set is mapped onto a proper
subset of itself. -/
public theorem compactOpenHomeoGroup {X : Type*} [TopologicalSpace X] [LocallyCompactSpace X]
    [ZeroDimensionalSpace X]
    (hX : ∀ C : Set X, IsCompact C → IsOpen C → ∀ h : X ≃ₜ X, h '' C ⊆ C → h '' C = C) :
    CompactOpenHomeoGroup X := by
  let t : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous fun h : X ≃ₜ X ↦ h.toContinuousMap := continuous_induced_dom
  refine ⟨continuous_induced_rng.2 ?_, continuous_induced_rng.2 ?_⟩
  · exact (hc.comp continuous_snd).compCM (hc.comp continuous_fst)
  · refine ContinuousMap.continuous_compactOpen.2 fun C hC U hU ↦ ?_
    refine isOpen_iff_mem_nhds.2 fun f hf ↦ ?_
    obtain ⟨D, hD, hDo, hDU, hCD⟩ : ∃ D, IsCompact D ∧ IsOpen D ∧ D ⊆ U ∧ f.symm '' C ⊆ D :=
      exists_compact_open (hC.image f.symm.continuous) hU (image_subset_iff.2 hf)
    have h1 : {g : X ≃ₜ X | MapsTo g D (f '' D)} ∈ 𝓝 f := by
      refine ((ContinuousMap.isOpen_setOfPred_mapsTo hD ?_).preimage hc).mem_nhds (mapsTo_image f D)
      exact f.isOpenMap D hDo
    refine mem_of_superset h1 fun g hg x hx ↦ ?_
    have h2 := hX D hD hDo (g.trans f.symm) (by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, h3⟩ := hg hy
      change f.symm (g y) ∈ D
      rwa [← h3, f.symm_apply_apply])
    have h5 : f.symm x ∈ D := hCD ⟨x, hx, rfl⟩
    rw [← h2] at h5
    obtain ⟨y, hy, h3⟩ := h5
    have h4 : g y = x := f.symm.injective h3
    change g.symm x ∈ U
    rw [← h4, g.symm_apply_apply]
    exact hDU hy

open FrontierMined _root_.TopologyByExample.RigidSplit

/-- The base point that is removed from the space. -/
noncomputable def base : Split := pt 0 0

/-- The space without the base point. -/
abbrev Punctured : Type := {x : Split // x ≠ base}

theorem isOpen_punctured : IsOpen {x : Split | x ≠ base} := isOpen_ne

theorem isOpenEmbedding : IsOpenEmbedding (Subtype.val : Punctured → Split) :=
  isOpen_punctured.isOpenEmbedding_subtypeVal

instance : LocallyCompactSpace Punctured := isOpenEmbedding.locallyCompactSpace

open Classical in
/-- No homeomorphism maps a compact open set onto a proper subset of itself. -/
theorem image_eq (C : Set Punctured) (hC : IsCompact C) (hCo : IsOpen C)
    (h : Punctured ≃ₜ Punctured) (hh : h '' C ⊆ C) : h '' C = C := by
  let u (x : Split) : Split := if hx : x ≠ base then h ⟨x, hx⟩ else x
  have hu (x : Punctured) : u x = h x := dite_eq_left x.property
  have hD : IsClopen (Subtype.val '' C : Set Split) :=
    ⟨(hC.image continuous_subtypeVal).isClosed, isOpenEmbedding.isOpenMap C hCo⟩
  have him : u '' (Subtype.val '' C) = Subtype.val '' (h '' C) := by
    rw [image_image, image_image]
    exact image_congr fun x _ ↦ hu x
  have h1 : u '' (Subtype.val '' C) = Subtype.val '' C := by
    refine RigidSplit.image_eq hD ?_ ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      refine ContinuousAt.continuousWithinAt ?_
      rw [← isOpenEmbedding.continuousAt_iff]
      have h2 : u ∘ Subtype.val = Subtype.val ∘ h := funext hu
      rw [h2]
      exact (continuous_subtypeVal.comp h.continuous).continuousAt
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
      rw [hu, hu] at hxy
      exact congrArg _ (h.injective (Subtype.ext hxy))
    · rw [him]
      exact image_mono hh
  exact Subtype.val_injective.image_injective (him.symm.trans h1)

/-- There is a space that is not compact, not connected and not discrete, is strongly
2-homogeneous and has a topological homeomorphism group in the compact-open topology. -/
public theorem op5110 :
    HomeomorphismGroupsRowMUA5x097CompactOpenHomeoGroupAndStrongly2HomogeneouH895F9F := by
  have hinf : (univ : Set Split).Infinite := infinite_of_mem_nhds base univ_mem
  obtain ⟨p, -, hp⟩ := (hinf.sdiff (finite_singleton base)).nonempty
  obtain ⟨q, -, hq⟩ := (hinf.sdiff (toFinite {base, p})).nonempty
  let p' : Punctured := ⟨p, hp⟩
  let q' : Punctured := ⟨q, fun h ↦ hq (.inl h)⟩
  have hpq : p' ≠ q' := fun h ↦ hq (.inr (congrArg Subtype.val h).symm)
  refine ⟨Punctured, inferInstance, fun h ↦ ?_, compactOpenHomeoGroup image_eq, fun h ↦ ?_,
    fun h ↦ ?_, ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩, inferInstance⟩
  · have h1 : IsClosed {x : Split | x ≠ base} := (isCompact_iff_compactSpace.2 h).isClosed
    have h2 : base ∈ closure {base}ᶜ := mem_closure_iff_nhdsWithin_neBot.2 (neBot base)
    exact h1.closure_subset h2 rfl
  · obtain ⟨V, ⟨hV, hpV⟩, h1⟩ := (nhds_basis_isClopen p').mem_iff.1 (isOpen_ne.mem_nhds hpq)
    rcases isClopen_iff.1 hV with h2 | h2
    · exact (h2 ▸ hpV : p' ∈ (∅ : Set Punctured))
    · exact h1 (h2 ▸ mem_univ q') rfl
  · have h1 : IsOpen ({p} : Set Split) := by
      have := isOpenEmbedding.isOpenMap _ (isOpen_discrete ({p'} : Set Punctured))
      rwa [image_singleton] at this
    have h2 : p ∈ closure {p}ᶜ := mem_closure_iff_nhdsWithin_neBot.2 (neBot p)
    exact h1.isClosed_compl.closure_subset h2 rfl
  · obtain ⟨h, h1, h2, h3⟩ := exists_move_two (fun h ↦ hx (Subtype.ext h))
      (fun h ↦ hy (Subtype.ext h)) (finite_singleton base) x₁.property x₂.property y₁.property
      y₂.property
    have h4 (x : Split) : x ≠ base ↔ h x ≠ base :=
      not_congr ⟨fun h5 ↦ h5 ▸ h3 base rfl, fun h5 ↦ h.injective (h5.trans (h3 base rfl).symm)⟩
    exact ⟨h.subtype h4, Subtype.ext h1, Subtype.ext h2⟩

end TopologyByExample.OpenProblems.Resolved.RigidHomeo
