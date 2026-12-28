/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GolombSheets
public import TopologyByExample.Operators.KatetovDisjoint
import TopologyByExample.Theorems.FeebleDenseSets
import all TopologyByExample.Spaces.GolombSheets

/-!
# The Katětov extension of joined Golomb sheets

The disjoint open odd parts each support a sequence locally finite in
the joined space. This obstructs a countable point star selection in the
extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GolombSheets

open ArithProgSpace GolombSpace Space

private theorem golomb_not_feeblyCompact : ¬ FeeblyCompactSpace GolombSpace :=
  fun h ↦ GolombSpace.not_hasIsolatedPoint h.isolated

/-- The projection onto one copy of the Golomb space is onto and continuous. -/
theorem not_feeblyCompact : ¬ FeeblyCompactSpace Space := by
  intro h
  exact golomb_not_feeblyCompact (h.dense_image continuous_num
    (show Function.Surjective num from fun x ↦ ⟨incl ∅ x, rfl⟩).denseRange)

private theorem odds_dense : Dense odds := by
  intro x
  by_cases h : x ∈ odds
  · exact subset_closure h
  rw [mem_odds] at h
  exact GolombSpace.mem_closure_prog_of_dvd two_pos one (Nat.dvd_of_mod_eq_zero (by omega))

/-- A locally finite sequence of nonempty opens in the Golomb space. -/
private theorem sequence :
    ∃ U : ℕ → Set GolombSpace, LocallyFinite U ∧ ∀ n, IsOpen (U n) ∧ (U n).Nonempty := by
  by_contra hn
  refine golomb_not_feeblyCompact (FeeblyCompactSpace.iff_locallyFinite.mpr fun U hl ho ↦ ?_)
  by_contra hf
  let e := Set.Infinite.natEmbedding _ hf
  exact hn ⟨fun n ↦ U (e n), hl.comp_injective (Subtype.val_injective.comp e.injective),
    fun n ↦ ⟨ho _, (e n).property⟩⟩

private theorem localSequence (i : Index) : ∃ U : ℕ → Set Space, LocallyFinite U ∧
    ∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ U n ⊆ part i := by
  obtain ⟨U, hl, hu⟩ := sequence
  refine ⟨fun n ↦ (num ⁻¹' U n) ∩ part i,
    (hl.preimage_continuous continuous_num).subset fun _ ↦ inter_subset_left, fun n ↦
      ⟨((hu n).1.preimage continuous_num).inter (isOpen_part i), ?_, inter_subset_right⟩⟩
  obtain ⟨x, hx, hm⟩ := odds_dense.inter_open_nonempty _ (hu n).1 (hu n).2
  exact ⟨incl i x, hx, hm, sheet_incl hm i⟩

/-- The extension has more than one point. -/
theorem extension_nontrivial : Nontrivial (KatetovExtension Space) :=
  KatetovExtension.nontrivial_iff.mpr inferInstance

/-- The extension is inhabited. -/
theorem extension_nonempty : Nonempty (KatetovExtension Space) :=
  ⟨KatetovExtension.base joint⟩

/-- Distinct sheets produce added points with pairwise disjoint neighbourhoods. -/
theorem extension_not_stronglyStarLindelof :
    ¬ StarCover.StronglyStarLindelof (KatetovExtension Space) := by
  intro h
  refine uncountable_index (countable_univ_iff.mpr
    (KatetovExtension.countable_of_stronglyStarLindelof h part isOpen_part ?_ localSequence))
  exact fun i j hij ↦ disjoint_left.mpr fun x hi hj ↦ hij (hi.2.symm.trans hj.2)

end TopologyByExample.GolombSheets
