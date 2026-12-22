/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SharedFort

/-!
# Compact subsets of the Fortissimo extension

Away from the common interval a compact set projects onto only finitely
many points of the original Fortissimo space. This allows us to remove
all generalizations of its original points while preserving compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SharedInterval.Fort

open Space FortissimoCardinalities

/-- A compact set meets the closed Fortissimo layer in only finitely many points. -/
theorem finite_old (K : Set Fort) (hk : IsCompact K) :
    (K ∩ range (old (D := univ) : Fortissimo AlephOne → Fort)).Finite := by
  rw [← image_preimage_eq_inter_range]
  exact (Fortissimo.isCompact_iff_finite.mp ((oldEmbedding univ).isCompact_preimage hk)).image _

private def project : Fort → Fortissimo AlephOne
  | old x => x
  | strip (some d) _ => d.val
  | strip none _ => Fortissimo.point

private theorem finite_project (K : Set Fort) (hk : IsCompact K) :
    (project '' (K \ range (strip none))).Finite := by
  apply Fortissimo.isCompact_iff_finite.mp
  apply (hk.diff (stripEmbedding none).isOpen_range).image_of_continuousOn
  apply continuousOn_iff'.mpr
  intro U hu
  refine ⟨E univ U, open_E _ hu, ?_⟩
  ext z
  rcases z with x | ⟨(_ | d), t⟩
  · rfl
  · simp
  · rfl

/-- Removing all generalizations of the original points in a compact set
leaves a compact subset of the union of the intervals. -/
theorem compact_rest (K : Set Fort) (hk : IsCompact K) :
    IsCompact (K \ {z | ∃ s ∈ K ∩ range (old (D := univ) : Fortissimo AlephOne → Fort),
      z ⤳ s}) := by
  by_cases h : ∃ x, old x ∈ K
  · obtain ⟨x, hx⟩ := h
    let B := project '' (K \ range (strip none)) \ old ⁻¹' K
    have hb : B.Finite := (finite_project K hk).sdiff
    have ho := open_E (univ : Set (Fortissimo AlephOne)) hb.isClosed.isOpen_compl
    convert hk.diff ho using 1
    apply Subset.antisymm
    · rintro (y | ⟨(_ | d), t⟩) ⟨hz, hn⟩
      · exact (hn ⟨_, ⟨hz, mem_range_self y⟩, specializes_rfl⟩).elim
      · exact (hn ⟨_, ⟨hx, mem_range_self x⟩, common _ t x⟩).elim
      · refine ⟨hz, fun he ↦ hn ⟨_, ⟨?_, mem_range_self d.val⟩, private_strip d t⟩⟩
        by_contra hy
        exact he ⟨⟨strip (some d) t, ⟨hz, by simp⟩, rfl⟩, hy⟩
    · rintro z ⟨hz, hn⟩
      refine ⟨hz, ?_⟩
      rintro ⟨s, ⟨hs, y, rfl⟩, hzs⟩
      exact hn (hzs.mem_open ho (show y ∉ B from fun hy ↦ hy.2 hs))
  · have he : K ∩ range (old (D := univ) : Fortissimo AlephOne → Fort) = ∅ := by
      ext z
      simp only [mem_inter_iff, mem_range, notMem_empty, iff_false]
      rintro ⟨hz, x, rfl⟩
      exact h ⟨x, hz⟩
    simpa [he] using hk

end TopologyByExample.SharedInterval.Fort
