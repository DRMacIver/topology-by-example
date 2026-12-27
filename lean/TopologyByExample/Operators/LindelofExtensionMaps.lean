/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LindelofExtension
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Further properties of one-point Lindelöf extensions

The new point is either isolated or outside the open dense old space.
Separating it from a point of the latter requires a countable neighbourhood
of the old point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.LindelofExtension

variable {X : Type*} [TopologicalSpace X]

/-- Cover the new point first, then the countably many missed points. -/
theorem strategicallyRothberger :
    CoverGames.Wins .point .one .history (LindelofExtension X) :=
  CoverGames.strategic_of_cocountable top fun _ h ↦ h.2

/-- Hausdorffness passes back to the old space. -/
theorem t2_of_extension [T2Space (LindelofExtension X)] : T2Space X :=
  isOpenEmbedding_point.isEmbedding.t2Space

/-- The complement of each neighbourhood of the new point is countable. -/
theorem locallyCountable_of_t2 [T2Space (LindelofExtension X)] :
    LocallyCountableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, V, hu, hv, hx, ht, hd⟩ := t2_separation (show point x ≠ top by simp)
  refine ⟨point ⁻¹' U, hu.1.mem_nhds hx, ((hv.2 ht).preimage point_injective).mono ?_⟩
  exact fun _ ha hb ↦ disjoint_left.mp hd ha hb

/-- A countable closed neighbourhood separates each old point from the new point. -/
theorem t2_of_locallyCountable [RegularSpace X] [T2Space X] [LocallyCountableSpace X] :
    T2Space (LindelofExtension X) := by
  have sep (x : X) : ∃ U V : Set (LindelofExtension X),
      IsOpen U ∧ IsOpen V ∧ point x ∈ U ∧ top ∈ V ∧ Disjoint U V := by
    obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset hs
    refine ⟨point '' interior t, (point '' t)ᶜ, isOpenEmbedding_point.isOpenMap _ isOpen_interior,
      ⟨?_, fun _ ↦ by simpa only [compl_compl] using (hc.mono hts).image point⟩,
      mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr ht), by simp,
      disjoint_left.mpr (fun _ hu hv ↦ hv (image_mono interior_subset hu))⟩
    rw [preimage_compl, point_injective.preimage_image]
    exact htc.isOpen_compl
  refine ⟨fun p q h ↦ ?_⟩
  cases p <;> cases q
  · rename_i x y
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
      t2_separation (show x ≠ y from fun he ↦ h (congrArg point he))
    exact ⟨_, _, isOpenEmbedding_point.isOpenMap _ hu, isOpenEmbedding_point.isOpenMap _ hv,
      mem_image_of_mem _ hx, mem_image_of_mem _ hy, disjoint_image_of_injective point_injective hd⟩
  · exact sep _
  · rename_i x
    obtain ⟨U, V, hu, hv, hx, ht, hd⟩ := sep x
    exact ⟨_, _, hv, hu, ht, hx, hd.symm⟩
  exact (h rfl).elim

omit [TopologicalSpace X] in
private theorem only_top {U : Set (LindelofExtension X)} (hn : U.Nonempty)
    (he : ¬ (point ⁻¹' U).Nonempty) : U = {top} := by
  have hu : U ⊆ {top} := by
    rintro (x | _) hx
    · exact (he ⟨x, hx⟩).elim
    exact rfl
  obtain ⟨x, hx⟩ := hn
  exact Subset.antisymm hu (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hu hx)) ▸ hx))

/-- Every nonempty Gδ either meets the old space or consists of an isolated new point. -/
theorem almostP_iff : AlmostPSpace (LindelofExtension X) ↔ AlmostPSpace X := by
  refine ⟨AlmostPSpace.of_isOpenEmbedding isOpenEmbedding_point, fun h A hg hn ↦ ?_⟩
  by_cases he : (point ⁻¹' A).Nonempty
  · obtain ⟨x, hx⟩ := h _ (hg.preimage isOpenEmbedding_point.continuous) he
    exact ⟨point x, interior_maximal (image_subset_iff.mpr interior_subset)
      (isOpenEmbedding_point.isOpenMap _ isOpen_interior) (mem_image_of_mem _ hx)⟩
  obtain rfl := only_top hn he
  have ho := open_top_iff.mpr (countable_of_top_gδ hg)
  exact ⟨top, interior_maximal Subset.rfl ho (mem_singleton _)⟩

/-- Dense Gδ sets meet densely in every open set meeting the old space, and in the
remaining open singleton when there is one. -/
theorem volterra_iff : VolterraSpace (LindelofExtension X) ↔ VolterraSpace X := by
  refine ⟨VolterraSpace.of_isOpenEmbedding isOpenEmbedding_point, fun h A B da ga db gb ↦ ?_⟩
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_cases he : (point ⁻¹' U).Nonempty
  · have f := isOpenEmbedding_point (X := X)
    obtain ⟨x, hx, hxd⟩ := (h _ _ (da.preimage f.isOpenMap) (ga.preimage f.continuous)
      (db.preimage f.isOpenMap) (gb.preimage f.continuous)).inter_open_nonempty _ hu.1 he
    exact ⟨point x, hx, hxd⟩
  obtain rfl := only_top hn he
  exact ⟨top, rfl, da.mem_of_isOpen_singleton hu, db.mem_of_isOpen_singleton hu⟩

/-- Weak Volterra passes both ways for an uncountable old space. -/
theorem weaklyVolterra_iff : WeaklyVolterraSpace (LindelofExtension X) ↔
    Countable X ∨ WeaklyVolterraSpace X := by
  by_cases hc : Countable X
  · have : HasIsolatedPoint (LindelofExtension X) := isolated_iff.mpr (.inl hc)
    exact iff_of_true .of_isolated (.inl hc)
  have hd : DenseRange (point : X → LindelofExtension X) := by
    rw [DenseRange, range_point, dense_compl_singleton_iff_not_open]
    exact fun h ↦ hc (countable_of_top_gδ h.isGδ)
  rw [WeaklyVolterraSpace.dense_open_iff isOpenEmbedding_point hd, or_iff_right hc]

end TopologyByExample.LindelofExtension
