/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceValidity

/-!
# Transport of the lifted topology

The map respecting both sets of labels is a homeomorphism whenever
compact open sets realise the prescribed traces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.Presentation

open Set Topology Filter MooreTraces MooreTraces.Data MooreTraces.Data.Space

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (P : Presentation X Y)
  (M : Data X)

/-- The identification respecting the old and the isolated points. -/
def identify : M.Space → Y
  | Space.old x => P.old x
  | Space.added n => P.added n

theorem bijective : Function.Bijective (P.identify M) := by
  constructor
  · rintro (x | n) (y | m) he
    · exact congrArg Space.old (P.embedding.injective he)
    · exact (P.apart x m he).elim
    · exact (P.apart y n he.symm).elim
    exact congrArg Space.added (P.inj he)
  intro y
  rcases P.covers y with ⟨x, rfl⟩ | ⟨n, rfl⟩
  · exact ⟨Space.old x, rfl⟩
  exact ⟨Space.added n, rfl⟩

variable {M} {K : M.base → Set Y}

theorem continuous (hc : ∀ i, IsCompact (K i)) (he : ∀ i, P.old ⁻¹' K i = i.val)
    (ha : ∀ i, P.added ⁻¹' K i = M.trace i) : Continuous (P.identify M) := by
  refine continuous_def.mpr fun U hu ↦ Data.isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hvx, hs⟩ := M.basis.exists_subset_of_mem_open
    (show x ∈ P.old ⁻¹' U from hx) (hu.preimage P.embedding.continuous)
  let i : M.base := ⟨V, hv⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (P.eventual (hc i) hu ((he i).subset.trans hs))
  refine ⟨i, k, hvx, ?_⟩
  rintro (y | n) hy
  · exact hs (old_patch.mp hy)
  exact hk n hy.2 ((ha i).symm.subset hy.1)

theorem isOpenMap [T1Space Y] (ho : ∀ i, IsOpen (K i)) (he : ∀ i, P.old ⁻¹' K i = i.val)
    (ha : ∀ i, P.added ⁻¹' K i = M.trace i) : IsOpenMap (P.identify M) := by
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨x | n, hx, rfl⟩
  · obtain ⟨i, k, hi, hs⟩ := patch_of_open hu hx
    have h : P.old x ∈ K i \ (P.added '' Iio k) :=
      ⟨(he i).symm.subset hi, fun ⟨n, _, he⟩ ↦ P.apart x n he.symm⟩
    refine mem_of_superset (((ho i).sdiff ((finite_Iio k).image _).isClosed).mem_nhds h) ?_
    rintro y ⟨hy, hn⟩
    rcases P.covers y with ⟨z, rfl⟩ | ⟨m, rfl⟩
    · exact ⟨Space.old z, hs (old_patch.mpr ((he i).subset hy)), rfl⟩
    exact ⟨Space.added m, hs (added_patch.mpr ⟨(ha i).subset hy, le_of_not_gt
      (fun hh ↦ hn (mem_image_of_mem _ hh))⟩), rfl⟩
  exact mem_of_superset ((P.isolated n).mem_nhds rfl)
    (singleton_subset_iff.mpr ⟨Space.added n, hx, rfl⟩)

end TopologyByExample.CompactTraces.Presentation
