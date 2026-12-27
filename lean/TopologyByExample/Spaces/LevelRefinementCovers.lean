/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinement
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selections and point-finite refinements

On a compact original set, finitely many members of any open cover in the
refinement miss at most a small set. Its points have point-finite expansions.
On finitely many levels there are only finitely many missed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

variable {Y : Type} [TopologicalSpace Y] {h : Y → ℕ} {K A : Set (Space h)}
  {U : Set (Set (Space h))}

/-- Finitely many cover members miss at most a small set. -/
theorem reduce_cover (hk : IsCompact (Space.val '' K)) (ho : ∀ u ∈ U, IsOpen u)
    (hu : K ⊆ ⋃₀ U) :
    ∃ F ⊆ U, F.Finite ∧ Small h (Space.val '' (K \ ⋃₀ F)) := by
  classical
  choose W hw hw' using fun p : K ↦ mem_sUnion.mp (hu p.property)
  choose O h₁ h₂ S hs _ h₃ using fun p : K ↦
    isOpen_iff.mp (ho _ (hw p)) p.val (hw' p)
  have cov : Space.val '' K ⊆ ⋃ p, O p := by
    rintro _ ⟨p, hp, rfl⟩
    exact mem_iUnion.mpr ⟨⟨p, hp⟩, h₂ _⟩
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover O h₁ cov
  refine ⟨W '' (I : Set K), image_subset_iff.mpr (fun p _ ↦ hw p), I.finite_toSet.image _,
    (small_biUnion I.finite_toSet S fun p _ ↦ hs p).mono ?_⟩
  rintro _ ⟨p, ⟨hp, hn⟩, rfl⟩
  obtain ⟨q, hq, hq'⟩ := mem_iUnion₂.mp (hi (mem_image_of_mem _ hp))
  refine mem_iUnion₂.mpr ⟨q, hq, ?_⟩
  exact by_contra fun h ↦ hn (mem_sUnion.mpr ⟨W q, mem_image_of_mem _ hq, h₃ q ⟨hq', h⟩⟩)

/-- Finitely many extra choices cover the missed points on finitely many levels. -/
theorem finite_cover (hk : IsCompact (Space.val '' K)) (ho : ∀ u ∈ U, IsOpen u)
    (hu : K ⊆ ⋃₀ U) (ha : A ⊆ K) (hf : (h '' (Space.val '' A)).Finite) :
    ∃ F ⊆ U, F.Finite ∧ A ⊆ ⋃₀ F := by
  classical
  obtain ⟨F, hF, hfin, hs⟩ := reduce_cover hk ho hu
  have ht : (A \ ⋃₀ F).Finite :=
    Finite.of_finite_image ((hs.finite_inter hf).subset (by
      rintro _ ⟨p, hp, rfl⟩
      exact ⟨⟨p, ⟨ha hp.1, hp.2⟩, rfl⟩, ⟨p, hp.1, rfl⟩⟩)) (equiv h).injective.injOn
  choose W hw hw' using fun p : ↥(A \ ⋃₀ F) ↦ mem_sUnion.mp (hu (ha p.property.1))
  have : Finite (↥(A \ ⋃₀ F)) := ht
  refine ⟨F ∪ range W, union_subset hF (range_subset_iff.mpr hw),
    hfin.union (finite_range _), fun p hp ↦ ?_⟩
  by_cases hm : p ∈ ⋃₀ F
  · exact sUnion_mono subset_union_left hm
  exact mem_sUnion.mpr ⟨_, .inr (mem_range_self ⟨p, hp, hm⟩), hw' _⟩

/-- A compact set remains compact under the refinement if it has finite height image. -/
theorem compact_of_finite_levels (hk : IsCompact (Space.val '' K))
    (hf : (h '' (Space.val '' K)).Finite) : IsCompact K := by
  rw [isCompact_iff_finite_subcover]
  intro I V ho hu
  classical
  have hU : K ⊆ ⋃₀ range V := by simpa only [sUnion_range] using hu
  obtain ⟨F, hF, hfin, hs⟩ := finite_cover hk (by rintro _ ⟨i, rfl⟩; exact ho i) hU
    Subset.rfl hf
  choose i hi using fun U : F ↦ hF U.property
  have : Finite F := hfin
  refine ⟨(finite_range i).toFinset, fun p hp ↦ ?_⟩
  obtain ⟨u, hu', h⟩ := mem_sUnion.mp (hs hp)
  let a : F := ⟨u, hu'⟩
  exact mem_iUnion₂.mpr ⟨i a, (finite_range i).mem_toFinset.mpr (mem_range_self a),
    (hi a).symm ▸ h⟩

variable [CompactSpace Y]

/-- The whole set has compact image in the original topology. -/
theorem compact_image_univ :
    IsCompact (Space.val '' (univ : Set (Space h))) := by
  rw [image_univ, show range (Space.val : Space h → Y) = univ from (equiv h).surjective.range_eq]
  exact isCompact_univ

/-- Finite unions of levels are relatively compact. -/
theorem relative_of_finite_levels (hf : (h '' (Space.val '' A)).Finite) :
    WayBelowOpen A univ :=
  ⟨subset_univ _, fun _ ho hu ↦ finite_cover compact_image_univ ho hu (subset_univ _) hf⟩

/-- The levels give a countable cover by relatively compact sets. -/
theorem sigmaRelative : CoverGames.SigmaRelative (Space h) := by
  refine ⟨fun n ↦ {p | h p.val = n}, eq_univ_of_forall fun p ↦
    mem_iUnion.mpr ⟨h p.val, rfl⟩, ?_⟩
  intro n U hu
  have hf : (h '' (Space.val '' {p : Space h | h p.val = n})).Finite := by
    apply (finite_singleton n).subset
    rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    exact hp
  apply (relative_of_finite_levels hf).2 U hu.2.1
  intro p _
  obtain ⟨u, hu, h⟩ := hu.2.2.2 {p} ⟨p, rfl⟩
  exact mem_sUnion.mpr ⟨u, hu, h rfl⟩

/-- Use the point-finite expansion of the missed set to complete an open refinement. -/
theorem metacompact : MetacompactSpace (Space h) := by
  classical
  constructor
  intro U ho hu
  obtain ⟨F, hF, hfin, hs⟩ := reduce_cover compact_image_univ ho hu.ge
  let S := Space.val '' ((univ : Set (Space h)) \ ⋃₀ F)
  obtain ⟨V, hv, hf⟩ := hs.expand
  choose W hw hw' using fun y : Y ↦ mem_sUnion.mp (hu.ge (mem_univ (Space.mk y)))
  let B (y : Y) := Space.val ⁻¹' V y ∩ W y
  refine ⟨F ∪ B '' S, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro u (h | ⟨y, hy, rfl⟩)
    · exact ho u (hF h)
    exact ((hv _ hy).1.preimage continuous_val).inter (ho _ (hw _))
  · intro p
    by_cases hm : p ∈ ⋃₀ F
    · exact sUnion_mono subset_union_left hm
    have hp : p.val ∈ S := ⟨p, ⟨trivial, hm⟩, rfl⟩
    exact mem_sUnion.mpr ⟨B p.val, .inr (mem_image_of_mem B hp), (hv _ hp).2, hw' _⟩
  · intro p
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hfin.union ((hf p.val).image B)).subset
    rintro _ ⟨⟨u, h | ⟨y, hy, rfl⟩⟩, hp, rfl⟩
    · exact .inl h
    exact .inr ⟨y, ⟨hy, hp.1⟩, rfl⟩
  rintro u (h | ⟨y, _, rfl⟩)
  · exact ⟨u, hF h, Subset.rfl⟩
  exact ⟨W y, hw y, inter_subset_right⟩

end TopologyByExample.LevelRefinement
