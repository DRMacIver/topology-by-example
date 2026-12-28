/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedBranchLevels
public import TopologyByExample.Spaces.BranchTailsCover

/-!
# A compact transversal with no countable-character compact enlargement

A compact set meets only finitely many markers. Above the marker bound,
open sets of the level can be extended to neighbourhoods of the compact
set whenever they cover its trace on that level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedBranchLevels

open Point

private def extend (j : ℕ) (V : Set BranchTails.Space) : Set Point := {x | match x with
  | marker n => n < j
  | level n y => n = j → y ∈ V}

private theorem preimage_extend (j : ℕ) (V : Set BranchTails.Space) :
    level j ⁻¹' extend j V = V :=
  Set.ext fun _ ↦ ⟨fun h ↦ h rfl, fun h _ ↦ h⟩

private theorem open_extend (j : ℕ) {V : Set BranchTails.Space} (hv : IsOpen V) :
    IsOpen (extend j V) := by
  refine ⟨fun n ↦ ?_, fun n h m hm ↦ ?_, fun _ _ ↦ ⟨j + 1, fun n hn _ h ↦ ?_⟩⟩
  · by_cases h : n = j
    · rw [h, preimage_extend]
      exact hv
    have he : level n ⁻¹' extend j V = univ := eq_univ_of_forall fun _ e ↦ (h e).elim
    rw [he]
    exact isOpen_univ
  · have hlt : m < j := hm.trans_lt h
    exact ⟨hlt, fun _ he ↦ (hlt.ne he).elim⟩
  exact (Nat.ne_of_gt hn h).elim

private theorem inducing_level (j : ℕ) : IsInducing (level j) := by
  refine ⟨TopologicalSpace.ext (funext fun V ↦ propext ⟨fun h ↦
    ⟨_, open_extend j h, preimage_extend _ _⟩, ?_⟩)⟩
  rintro ⟨U, hu, rfl⟩
  exact hu.1 j

private theorem compact_transversal (y : BranchTails.Space) :
    IsCompact (range fun n ↦ level n y) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  choose f hf using fun n ↦ mem_iUnion.mp (hc (mem_range_self n))
  obtain ⟨k, hk⟩ := (ho (f 0)).2.2 _ (hf 0)
  refine ⟨insert (f 0) ((Finset.range k).image f), ?_⟩
  rintro _ ⟨n, rfl⟩
  rcases lt_or_ge n k with hn | hn
  · exact mem_iUnion₂.mpr ⟨f n, Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn)), hf n⟩
  exact mem_iUnion₂.mpr ⟨f 0, Finset.mem_insert_self .., hk n hn y⟩

private theorem compact_bound {K : Set Point} (hk : IsCompact K) :
    ∃ j, K ⊆ extend j univ := by
  have hm : Monotone fun j ↦ extend j univ := by
    rintro i j h (n | ⟨n, _⟩) hn
    · exact lt_of_lt_of_le (show n < i from hn) h
    exact fun _ ↦ trivial
  refine hk.elim_directed_cover _ (fun j ↦ open_extend j isOpen_univ) ?_ hm.directed_le
  rintro (n | ⟨n, _⟩) _
  · exact mem_iUnion.mpr ⟨n + 1, Nat.lt_succ_self n⟩
  exact mem_iUnion.mpr ⟨0, fun _ ↦ trivial⟩

/-- A transversal is compact but cannot be enlarged to any compact set
of countable character. -/
theorem not_countableType : ¬CountableTypeSpace Point := by
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty BranchTails.Space)
  obtain ⟨K, hs, hk, hb⟩ := h _ (compact_transversal y)
  obtain ⟨j, hj⟩ := compact_bound hk
  let T := level j ⁻¹' K
  have he : level j '' T = K ∩ (extend j ∅)ᶜ := by
    apply Subset.antisymm
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨ha, fun h ↦ h rfl⟩
    rintro (n | ⟨n, a⟩) ⟨hn, hn'⟩
    · exact (hn' (hj hn)).elim
    have he : n = j := by_contra fun h ↦ hn' (fun h' ↦ (h h').elim)
    subst n
    exact ⟨a, hn, rfl⟩
  have ht : IsCompact T := (inducing_level j).isCompact_iff.mpr
    (he.symm ▸ hk.inter_right (open_extend j isOpen_empty).isClosed_compl)
  refine BranchTails.noCompactCharacter ⟨T, ⟨y, hs (mem_range_self j)⟩, ht, ?_⟩
  obtain ⟨U, hu, hc⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  suffices (𝓝ˢ T).HasBasis (fun _ ↦ True) (fun n ↦ level j ⁻¹' U n) from
    this.isCountablyGenerated
  refine hasBasis_iff.mpr fun V ↦ ⟨fun hv ↦ ?_, ?_⟩
  · obtain ⟨W, hw, hw', hs⟩ := mem_nhdsSet_iff_exists.mp hv
    have hm : K ⊆ extend j W := by
      rintro (n | ⟨n, a⟩) hn
      · exact hj hn
      intro h
      subst n
      exact hw' hn
    obtain ⟨n, _, hn⟩ := hc.toHasBasis.mem_iff.mp ((open_extend j hw).mem_nhdsSet.mpr hm)
    exact ⟨n, trivial, fun _ h ↦ hs (hn h rfl)⟩
  rintro ⟨n, _, hn⟩
  exact mem_of_superset (((hu n).1.1 j).mem_nhdsSet.mpr (preimage_mono (hu n).2)) hn

end TopologyByExample.MarkedBranchLevels
