/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailExtensions
public import TopologyByExample.Spaces.OrdinalTailDisjoint
public import TopologyByExample.Spaces.OrdinalTailExtent

/-!
# Realcompactness and disjoint refinement by cofinality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [Nonempty I] [WellFoundedLT I]

theorem realcompact (h : ¬ Long I) : RealcompactSpace (Space I) := by
  have := ultra h
  exact realcompact_of_disjoint (((degree aleph0_lt_aleph_one.le).mpr
    (not_long h)).trans (aleph_one_le_continuum.trans (cantor _).le))

theorem Long.not_realcompact (h : Long I) : ¬RealcompactSpace (Space I) := by
  intro hr
  have hd : IsDenseInducing (incl I) := ⟨(embedding I).isInducing, dense_incl h.not_short⟩
  let F := comap (incl I) (𝓝 (last I))
  have : F.NeBot := hd.comap_nhds_neBot _
  have ht : Tendsto (incl I) F (𝓝 (last I)) := tendsto_comap
  have hf : RealConvergent F := by
    intro f
    obtain ⟨g, hg, he⟩ := extend_functions (Or.inr h) f f.continuous
    exact ⟨_, ((hg.tendsto (last I)).comp ht).congr he⟩
  obtain ⟨x, hx⟩ := hf.exists_tendsto_of_realcompactSpace continuous_id
  have he : incl I x = last I := tendsto_nhds_unique (((continuous_incl I).tendsto x).comp hx) ht
  exact last_outside ⟨x, he⟩

theorem realcompact_iff : RealcompactSpace (Space I) ↔ ¬ Long I :=
  ⟨fun h hl ↦ hl.not_realcompact h, realcompact⟩

theorem Long.not_ultra (h : Long I) : ¬UltraparacompactSpace (Space I) := by
  intro hu
  have he : Short I := (covers I).1.mp (isLindelof_univ_iff.mp (by
    apply isLindelof_of_countable_subcover
    intro J U ho hc
    have hs : ⋃₀ range U = Set.univ := by
      rw [sUnion_range]
      exact Set.eq_univ_of_univ_subset hc
    obtain ⟨V, hv, hd⟩ := hu.refineCover _
      (show ∀ v ∈ range U, IsOpen v by rintro _ ⟨i, rfl⟩; exact ho i) hs
    let S := {v ∈ V 0 | v.Nonempty}
    have hl : LocallyFinite (fun v : S ↦ v.val) := by
      intro x
      obtain ⟨v, hm, hx⟩ := Refinements.member (hv 0).cover x
      refine ⟨_, ((hv 0).isOpen v hm).mem_nhds hx, (finite_singleton
        (⟨v, hm, x, hx⟩ : S)).subset ?_⟩
      rintro u ⟨y, hy, hy'⟩
      exact Subtype.ext (hd y ⟨u.property.1, hy⟩ ⟨hm, hy'⟩)
    have := (small (Or.inr h)).pseudo _ _ (fun v ↦ ⟨(hv 0).isOpen _ v.property.1,
      v.property.2⟩) hl
    have hit (v : S) : ∃ i, v.val ⊆ U i := by
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (hv 0).refines _ v.property.1
      exact ⟨i, hi⟩
    choose f hf using hit
    refine ⟨_, countable_range f, fun x _ ↦ ?_⟩
    obtain ⟨v, hm, hx⟩ := Refinements.member (hv 0).cover x
    exact mem_biUnion (mem_range_self (⟨v, hm, x, hx⟩ : S)) (hf _ hx)))
  exact h.not_short he

end TopologyByExample.OrdinalTail
