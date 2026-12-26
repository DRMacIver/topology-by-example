/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementCovers
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Compactness and relative compactness in the level refinement

Every set of unbounded height in a compact Hausdorff space contains an
infinite small set. In the refinement this is a closed discrete obstruction
to relative compactness. On a finite union of levels the topology is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] {h : Y → ℕ}
  {T : Set Y} {K : Set (Space h)}

/-- Separate infinitely many points of the set by open neighbourhoods in the ambient space. -/
theorem exists_separated (ht : T.Infinite) :
    ∃ u : ℕ → Y, range u ⊆ T ∧ ∃ V : ℕ → Set Y, (∀ n, IsOpen (V n) ∧ u n ∈ V n) ∧
      Pairwise (fun i j ↦ Disjoint (V i) (V j)) := by
  classical
  obtain ⟨p, _, hp⟩ := isCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ _) ht
  let P (W : Set Y) := IsOpen W ∧ (W ∩ T).Nonempty ∧ Wᶜ ∈ 𝓝 p
  have : Std.Symm (α := Set Y) Disjoint := ⟨fun _ _ h ↦ h.symm⟩
  have next (D : Finset (Set Y)) (hd : ∀ W ∈ D, P W) :
      ∃ V, P V ∧ ∀ W ∈ D, Disjoint W V := by
    let H := ⋂ W ∈ D, interior Wᶜ
    have hn : H ∈ 𝓝 p := (biInter_finset_mem _).mpr fun W hw ↦
      interior_mem_nhds.mpr (hd W hw).2.2
    obtain ⟨x, ⟨hx, ht⟩, hne⟩ := accPt_iff_nhds.mp hp H hn
    obtain ⟨U, V, hu, hv, hx', hp', hdis⟩ := t2_separation hne
    refine ⟨U ∩ H, ⟨hu.inter (isOpen_biInter_finset fun _ _ ↦ isOpen_interior),
      ⟨x, ⟨hx', hx⟩, ht⟩, mem_of_superset (hv.mem_nhds hp') fun y hy h ↦
        disjoint_left.mp hdis h.1 hy⟩, ?_⟩
    intro W hw
    exact disjoint_left.mpr fun y hy h ↦ interior_subset (mem_iInter₂.mp h.2 W hw) hy
  obtain ⟨V, hv, hd⟩ := exists_seq_of_forall_finset_exists' P Disjoint next
  choose u hu ht using fun n ↦ (hv n).2.1
  exact ⟨u, range_subset_iff.mpr ht, V, fun n ↦ ⟨(hv n).1, hu n⟩, hd⟩

/-- Keep one point per level, then shrink to an infinite set with disjoint neighbourhoods. -/
theorem infinite_small (ht : (h '' T).Infinite) :
    ∃ S ⊆ T, Small h S ∧ S.Infinite := by
  classical
  obtain ⟨A, ha, hi, he⟩ :=
    (show SurjOn h T (h '' T) from Subset.rfl).exists_subset_injOn_image_eq
  have hinf : A.Infinite := fun h ↦ ht (he ▸ h.image _)
  obtain ⟨u, hu, V, hv, hd⟩ := exists_separated hinf
  have hj : Injective u := by
    intro i j h
    exact hd.eq (not_disjoint_iff.mpr ⟨u i, (hv i).2, h ▸ (hv j).2⟩)
  refine ⟨range u, hu.trans ha, ⟨fun n ↦ ?_, V ∘ invFun u, ?_, ?_⟩,
    infinite_range_of_injective hj⟩
  · apply Subsingleton.finite
    exact fun _ hx _ hy ↦ hi (hu hx.1) (hu hy.1) (hx.2.trans hy.2.symm)
  · rintro _ ⟨i, rfl⟩
    simp only [comp_apply, leftInverse_invFun hj i]
    exact hv i
  intro y
  apply Subsingleton.finite
  rintro _ ⟨⟨i, rfl⟩, hy⟩ _ ⟨⟨j, rfl⟩, hz⟩
  simp only [comp_apply, leftInverse_invFun hj i, leftInverse_invFun hj j] at hy hz
  exact congrArg u (hd.eq (not_disjoint_iff.mpr ⟨y, hy, hz⟩))

/-- A subset is relatively compact exactly when its set of levels is finite. -/
theorem relative_iff :
    WayBelowOpen K univ ↔ (h '' (Space.val '' K)).Finite := by
  refine ⟨fun hk ↦ ?_, relative_of_finite_levels⟩
  by_contra hi
  obtain ⟨S, hs, hsmall, hinf⟩ := infinite_small hi
  have hsub : (Space.val : Space h → Y) ⁻¹' S ⊆ K :=
    (preimage_mono hs).trans (preimage_image_eq K (equiv h).injective).le
  have hc := SatQ.isCompact_of_wayBelowOpen hk hsub (isOpen_univ.sdiff hsmall.isClosed)
  have hf := (hc.finite hsmall.isDiscrete).image Space.val
  exact hinf (hf.subset fun y hy ↦ ⟨⟨y⟩, hy, rfl⟩)

/-- The compact sets are precisely the original compact sets with finite height image. -/
theorem compact_iff :
    IsCompact K ↔ IsCompact (Space.val '' K) ∧ (h '' (Space.val '' K)).Finite := by
  refine ⟨fun hk ↦ ⟨hk.image continuous_val, relative_iff.mp ?_⟩,
    fun hc ↦ compact_of_finite_levels hc.1 hc.2⟩
  refine ⟨subset_univ _, ?_⟩
  intro U ho hu
  rw [sUnion_eq_biUnion] at hu
  obtain ⟨F, hf, hfin, hs⟩ := hk.elim_finite_subcover_image (c := id) ho
    ((subset_univ _).trans hu)
  exact ⟨F, hf, hfin, by rw [sUnion_eq_biUnion]; exact hs⟩

/-- Infinite compacta meet infinitely many levels in the original space. -/
def Splits (h : Y → ℕ) : Prop :=
  ∀ K : Set Y, IsCompact K → K.Infinite → (h '' K).Infinite

/-- A splitting function makes the expansion anticompact. -/
theorem anticompact (hs : Splits h) : AnticompactSpace (Space h) := by
  constructor
  intro K hk
  obtain ⟨hc, hf⟩ := compact_iff.mp hk
  exact Finite.of_finite_image (not_not.mp fun hi ↦ hs _ hc hi hf) (equiv h).injective.injOn

end TopologyByExample.LevelRefinement
