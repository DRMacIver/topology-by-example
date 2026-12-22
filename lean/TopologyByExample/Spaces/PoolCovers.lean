/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionGame
public import TopologyByExample.Theorems.SmallCompactCofinality
import all TopologyByExample.Spaces.CompactSelectionGame
import all TopologyByExample.Spaces.CompactSelectionCompact
import all TopologyByExample.Theorems.CoverGames

/-!
# k-covers of labelled ladders below the dominating number

For each finite family of pieces choose one cover member for every
realisable finite test. A closure point for the exceptional sets reduces
the choices to countably many. Finite unions of pieces are cofinal, so
the strict bound on the dominating number gives finite selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics CoverGames Point

private theorem cover_pieces {d : System} {U : Set (Set (Point d))} (hu : Legal .compact U)
    (s : Finset I) : ∃ (W : Set (Set (Point d))) (D : Set I),
      W ⊆ U ∧ W.Countable ∧ D.Countable ∧
      ∀ A ∈ d.F, ∃ V ∈ W, (∀ b ∈ s, piece d b ⊆ V) ∧
        ∀ i ∉ D, A ⊆ d.label i → mk i ∈ V := by
  classical
  let K := ⋃ b ∈ s, piece d b
  have hk : IsCompact K := s.finite_toSet.isCompact_biUnion fun b _ ↦ compact_piece b
  let P := {t : Finset ℕ | ∃ V ∈ U, K ⊆ V ∧
    {i | mk i ∉ V ∧ (t : Set ℕ) ⊆ d.label i}.Countable}
  choose V hv hsub hc using fun t : P ↦ t.property
  refine ⟨range V, _, range_subset_iff.mpr hv, countable_range V, countable_iUnion hc, ?_⟩
  intro A ha
  obtain ⟨i, hi⟩ := d.base A ha
  obtain ⟨B, hb, hs⟩ := hu.2.2.2 _ (hk.insert (mk i))
  obtain ⟨t, ht, he⟩ := test_of_open (hu.2.1 B hb) (hs (mem_insert _ _))
  let p : P := ⟨t, B, hb, (subset_insert _ _).trans hs, he⟩
  refine ⟨V p, mem_range_self _, fun b hbs _ hx ↦ hsub p (mem_iUnion₂.mpr ⟨b, hbs, hx⟩), ?_⟩
  exact fun j hj hj' ↦ by_contra fun hn ↦
    hj (mem_iUnion.mpr ⟨p, hn, (ht.trans hi).trans hj'⟩)

/-- Every k-cover of a labelled ladder space has a countable k-subcover. -/
theorem kLindelof (d : System) : CountableSubcover .compact (Point d) := by
  classical
  constructor
  intro U hu
  choose W D hsub hw hd hit using cover_pieces hu
  have bound (b : I) : ∃ c : I, ∀ s, (∀ j ∈ s, j ≤ b) → D s ⊆ Iio c := by
    obtain ⟨c, hc⟩ := exists_bound_of_countable ((countable_lists b).biUnion fun s _ ↦ hd s)
    exact ⟨c, fun s hs _ hx ↦ hc (mem_iUnion₂.mpr ⟨s, hs, hx⟩)⟩
  choose f hf using bound
  obtain ⟨a, ha, he, hcl⟩ := d.quiet f
  let B := {s : Finset I | ∀ i ∈ s, i < a}
  have hc : B.Countable := (countable_lists a).mono fun s hs ↦
    show ∀ i ∈ s, i ≤ a from fun i hi ↦ (hs i hi).le
  refine ⟨⋃ s ∈ B, W s, iUnion₂_subset fun s _ ↦ hsub s,
    hc.biUnion fun s _ ↦ hw s, fun K hk ↦ ?_⟩
  obtain ⟨s, hs, hK⟩ := early_cover hk ha he
  obtain ⟨A, haF, hA⟩ := compact_label hk
  obtain ⟨V, hv, hvp, hvt⟩ := hit s A haF
  have hsa : s.sup id < a := (Finset.sup_lt_iff ha.bot_lt).mpr hs
  have hd' : D s ⊆ Iio a := (hf _ s fun _ hj ↦ Finset.le_sup (f := id) hj).trans
    (Iio_subset_Iio (hcl _ hsa).le)
  refine ⟨V, mem_iUnion₂.mpr ⟨s, hs, hv⟩, ?_⟩
  rintro ⟨i⟩ hi
  by_cases h : i ∈ D s
  · obtain ⟨b, hb, hp⟩ := hK i (hd' h) hi
    exact hvp b hb hp
  exact hvt i h (hA _ hi)

/-- Finite unions of ladder pieces form a cofinal family of compact subsets
indexed by a set of cardinality at most the first uncountable cardinal. -/
theorem compact_cofinality (d : System) :
    ∃ (ι : Type) (C : ι → Set (Point d)), Cardinal.mk ι ≤ Cardinal.aleph 1 ∧
      (∀ i, IsCompact (C i)) ∧ ∀ K, IsCompact K → ∃ i, K ⊆ C i := by
  have hcard : Cardinal.mk I = Cardinal.aleph 1 := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have : Infinite I := Cardinal.aleph0_le_mk_iff.mp
    (Cardinal.aleph0_lt_aleph_one.le.trans_eq hcard.symm)
  refine ⟨Finset I, fun s ↦ ⋃ b ∈ s, piece d b, ?_, ?_, fun K hk ↦ ?_⟩
  · exact ((Cardinal.mk_finset_of_infinite I).trans hcard).le
  · exact fun s ↦ s.finite_toSet.isCompact_biUnion fun b _ ↦ compact_piece b
  obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_trace hk)
  obtain ⟨a, ha, he, hcl⟩ := d.quiet fun _ ↦ c
  obtain ⟨s, _, hs⟩ := early_cover hk ha he
  refine ⟨s, ?_⟩
  rintro ⟨i⟩ hi
  obtain ⟨b, hb, hp⟩ := hs i ((show i < c from hc hi).trans (hcl ⊥ ha.bot_lt)) hi
  exact mem_iUnion₂.mpr ⟨b, hb, hp⟩

/-- Above the first uncountable cardinal, the dominating number ensures
finite selections from every sequence of k-covers of a labelled ladder space. -/
theorem kMenger (d : System) (hd : Cardinal.aleph 1 < CardinalCharacteristics.dominatingNumber) :
    Wins .compact .fin .sequence (Point d) := by
  obtain ⟨_, C, hι, hc, hco⟩ := compact_cofinality d
  exact kMenger_of_small_cofinality (kLindelof d) C hc hco (hι.trans_lt hd)

end TopologyByExample.LabelledLadders
