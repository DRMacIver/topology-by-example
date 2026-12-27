/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.ClosureCoverImages
import Mathlib.Tactic.TypeStar

/-!
# Projection of σ-locally finite π-bases

For descent it suffices that the second factor have a somewhere dense
quasi-H-closed subspace. This applies in particular when it has a compact
neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A somewhere dense quasi-H-closed subspace suffices for descent. -/
theorem of_prod_of_somewhereDense_quasiHClosed (h : SigmaLocallyFinitePiBase (X × Y))
    {K : Set Y} (hk : QuasiHClosedSpace K) (hn : (interior (closure K)).Nonempty) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hl⟩ := h
  let f : X × K → X × Y := fun z ↦ (z.1, z.2.val)
  have hc : Continuous f := continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)
  let F (n : ℕ) (b : B n) := f ⁻¹' (b : Set (X × Y))
  have ho (n) (b : B n) : IsOpen (F n b) :=
    (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1.preimage hc
  have hf (n) : LocallyFinite (F n) := (hl n).preimage_continuous hc
  refine of_indexed (F := fun n b ↦ Prod.fst '' F n b)
    (fun n b ↦ isOpenMap_fst _ (ho n b)) (fun n ↦ hk.locallyFinite_fst (hf n) (ho n)) ?_
  intro U hu hnu
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hu.prod isOpen_interior) (hnu.prod hn)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  obtain ⟨⟨x, y⟩, hxy⟩ := (hb.1 V hv).2
  obtain ⟨z, hz, hzk⟩ := mem_closure_iff.mp (interior_subset (hs hxy).2)
    _ ((hb.1 V hv).1.preimage (continuous_const.prodMk continuous_id)) hxy
  refine ⟨n, ⟨V, hn⟩, ⟨x, (x, ⟨z, hzk⟩), hz, rfl⟩, ?_⟩
  rintro _ ⟨p, hp, rfl⟩
  exact (hs hp).1

/-- Projection along a nonempty quasi-H-closed space permits descent. -/
theorem of_prod_of_quasiHClosed [Nonempty Y] (h : SigmaLocallyFinitePiBase (X × Y))
    (hy : QuasiHClosedSpace Y) : SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hl⟩ := h
  have ho (n) (b : B n) : IsOpen (b.val) := (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1
  refine of_indexed (F := fun n (b : B n) ↦ Prod.fst '' b.val)
    (fun n b ↦ isOpenMap_fst _ (ho n b)) (fun n ↦ hy.locallyFinite_fst (hl n) (ho n)) ?_
  intro U hu hnu
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hu.prod isOpen_univ) (hnu.prod univ_nonempty)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨n, ⟨V, hn⟩, (hb.1 _ hv).2.image _, image_subset_iff.mpr fun _ hp ↦ (hs hp).1⟩

/-- Projection along a nonempty weakly locally compact space permits descent. -/
theorem of_prod_of_weaklyLocallyCompact [Nonempty Y] [WeaklyLocallyCompactSpace Y]
    (h : SigmaLocallyFinitePiBase (X × Y)) : SigmaLocallyFinitePiBase X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact h.of_prod_of_somewhereDense_quasiHClosed (K := K) QuasiHClosedSpace.of_compact
    ⟨y, interior_mono subset_closure (mem_interior_iff_mem_nhds.mpr hy)⟩

end TopologyByExample.SigmaLocallyFinitePiBase
