/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceEmbedding
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Compact-open lifts across isolated integers

In a locally compact extension by isolated points, each compact open
subset of the closed remainder lifts to a compact open subset. Any two
lifts with that trace differ at only finitely many isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology Filter

/-- A space with a closed remainder and a dense copy of the discrete integers. -/
structure Presentation (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The inclusion of the remainder. -/
  old : X → Y
  /-- The enumeration of the isolated integers. -/
  added : ℕ → Y
  /-- The old points form a closed copy of the given space. -/
  embedding : IsClosedEmbedding old
  /-- The new points are distinct. -/
  inj : Function.Injective added
  /-- No new point is an old one. -/
  apart : ∀ x n, old x ≠ added n
  /-- These two parts exhaust the space. -/
  covers : ∀ y, y ∈ range old ∨ y ∈ range added
  /-- Each integer is isolated. -/
  isolated : ∀ n, IsOpen {added n}
  /-- Every nonempty open set contains an integer. -/
  dense : Dense (range added)

namespace Presentation

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (P : Presentation X Y)

theorem lift [LocallyCompactSpace Y] {B : Set X} (hc : IsCompact B) (ho : IsOpen B) :
    ∃ K : Set Y, IsCompact K ∧ IsOpen K ∧ P.old ⁻¹' K = B := by
  have hd : P.old '' B ⊆ (P.old '' Bᶜ)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hy (P.embedding.injective he ▸ hx)
  obtain ⟨K, hk, hb, hs⟩ := exists_compact_between (hc.image P.embedding.continuous)
    (P.embedding.isClosedMap _ ho.isClosed_compl).isOpen_compl hd
  have he : P.old ⁻¹' K = B := by
    ext x
    exact ⟨fun h ↦ by_contra fun hn ↦ hs h ⟨x, hn, rfl⟩,
      fun h ↦ show P.old x ∈ K from interior_subset (hb (mem_image_of_mem _ h))⟩
  refine ⟨K, hk, isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_, he⟩
  rcases P.covers y with ⟨x, rfl⟩ | ⟨n, rfl⟩
  · have hx : x ∈ B := he ▸ (show x ∈ P.old ⁻¹' K from hy)
    exact mem_interior_iff_mem_nhds.mp (hb (mem_image_of_mem _ hx))
  exact mem_of_superset ((P.isolated n).mem_nhds rfl) (singleton_subset_iff.mpr hy)

theorem finite_added {K : Set Y} (hc : IsCompact K) (hn : ∀ x, P.old x ∉ K) :
    (P.added ⁻¹' K).Finite := by
  have hs : K ⊆ ⋃ n, {P.added n} := by
    intro y hy
    rcases P.covers y with ⟨x, rfl⟩ | ⟨n, rfl⟩
    · exact (hn x hy).elim
    exact mem_iUnion.mpr ⟨n, rfl⟩
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover _ P.isolated hs
  refine F.finite_toSet.subset fun n hn ↦ ?_
  obtain ⟨m, hm, he⟩ := mem_iUnion₂.mp (hf hn)
  exact P.inj (mem_singleton_iff.mp he) ▸ hm

theorem eventual {K U : Set Y} (hc : IsCompact K) (hu : IsOpen U)
    (hs : P.old ⁻¹' K ⊆ P.old ⁻¹' U) : ∀ᶠ n in atTop, P.added n ∈ K → P.added n ∈ U := by
  obtain ⟨k, hk⟩ := (P.finite_added (hc.diff hu) (fun _ h ↦ h.2 (hs h.1))).bddAbove
  refine eventually_atTop.mpr ⟨k + 1, fun n hn hp ↦ ?_⟩
  exact by_contra fun he ↦ (Nat.not_succ_le_self k) (hn.trans (hk ⟨hp, he⟩))

theorem agree {K L : Set Y} (hk : IsCompact K) (ho : IsOpen K) (hl : IsCompact L)
    (ho' : IsOpen L) (he : P.old ⁻¹' K = P.old ⁻¹' L) :
    ∀ᶠ n in atTop, P.added n ∈ K ↔ P.added n ∈ L := by
  filter_upwards [P.eventual hk ho' he.subset, P.eventual hl ho he.symm.subset]
    with n hn hh using ⟨hn, hh⟩

end Presentation

end TopologyByExample.CompactTraces
