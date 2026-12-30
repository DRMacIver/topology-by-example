/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaDiagonalCompact
public import TopologyByExample.Theorems.SubparacompactPairs
import all TopologyByExample.Theorems.CompactGDeltaBounds

/-!
# Compact intersections from a local separation of pairs

A countably compact subset of a compact set is compact if every point of
the difference belongs to a Gδ set missing the subset. Apply this in the
square to an intersection lifted to the diagonal. In a subparacompact
space with unique sequential limits, sequential compactness of compact
sets then gives coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

universe u

namespace TopologyByExample.CompactGDelta



variable {X : Type u} [TopologicalSpace X]

/-- If the points of a compact set outside a countably compact subset are
separated from the subset by Gδ sets, the subset is compact. -/
theorem compact_of_separated {A K : Set X} (hk : IsCompact K) (ha : IsCountablyCompact A)
    (hs : A ⊆ K) (hg : ∀ x ∈ K, x ∉ A → ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧
      (∀ n, x ∈ U n) ∧ ∀ y ∈ A, ¬ ∀ n, y ∈ U n) :
    IsCompact A := by
  by_contra h
  obtain ⟨M, hm, hc⟩ := extend_cover h
  have he : ¬ K ⊆ ⋃₀ M := by
    intro he
    obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image
      (c := id) hm.1.1 (by simpa only [id, ← sUnion_eq_biUnion] using he)
    exact hm.1.2 F hf hfin (hs.trans (by simpa only [id, ← sUnion_eq_biUnion] using hcov))
  obtain ⟨x, hx, hout⟩ := not_subset.mp he
  obtain ⟨U, hu, hu', hmiss⟩ := hg x hx (fun hh ↦ hout (hc hh))
  choose F hf hfin hcov using fun n ↦ finite_supplement hm (hu n)
    (fun h ↦ hout (mem_sUnion_of_mem (hu' n) h))
  have hsub : A ⊆ ⋃ n, ⋃₀ F n := by
    intro y hy
    obtain ⟨n, hn⟩ := not_forall.mp (hmiss y hy)
    exact mem_iUnion.mpr ⟨n, (hcov n hy).resolve_left hn⟩
  obtain ⟨t, ht⟩ := ha.elim_finite_subcover
    (fun n ↦ isOpen_sUnion (fun V hv ↦ hm.1.1 V (hf n hv))) hsub
  refine hm.1.2 (⋃ n ∈ t, F n) (iUnion₂_subset fun n _ ↦ hf n)
    (t.finite_toSet.biUnion fun n _ ↦ hfin n) (fun y hy ↦ ?_)
  obtain ⟨n, hn, V, hv, hyv⟩ := mem_iUnion₂.mp (ht hy)
  exact ⟨V, mem_iUnion₂.mpr ⟨n, hn, hv⟩, hyv⟩

/-- In a subparacompact T₁ space a countably compact intersection of
two compact sets is compact. -/
theorem compact_inter [SubparacompactSpace X] [T1Space X] {A B : Set X}
    (ha : IsCompact A) (hb : IsCompact B) (hi : IsCountablyCompact (A ∩ B)) :
    IsCompact (A ∩ B) := by
  let d (x : X) := (x, x)
  have hs : d '' (A ∩ B) ⊆ A ×ˢ B := image_subset_iff.mpr fun _ hx ↦ hx
  have hc : IsCompact (d '' (A ∩ B)) := by
    refine compact_of_separated (ha.prod hb) (hi.image (continuous_id.prodMk continuous_id)) hs ?_
    rintro ⟨x, y⟩ ⟨hx, hy⟩ hn
    have hne : x ≠ y := by
      rintro rfl
      exact hn ⟨x, ⟨hx, hy⟩, rfl⟩
    obtain ⟨G, ho, hm, he⟩ := CompactRemainders.pair_gdelta hne
    refine ⟨G, ho, hm, ?_⟩
    rintro _ ⟨z, _, rfl⟩
    exact he z
  simpa only [image_image, d, image_id'] using hc.image continuous_fst

/-- Unique sequential limits suffice for coherence if the space is
subparacompact and every compact subset is sequentially compact. -/
theorem coherent_of_subparacompact [SubparacompactSpace X] [UniqueSequentialLimitsSpace X]
    (hs : ∀ K : Set X, IsCompact K → IsSeqCompact K) : CoherentSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  exact ⟨fun A B ha _ hb _ ↦ compact_inter ha hb
    (CompactSequenceTests.inter (hs A ha) (hs B hb)).isCountablyCompact⟩

end TopologyByExample.CompactGDelta
