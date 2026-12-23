/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingStripBounds
public import TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Baire.Lemmas
import all TopologyByExample.Theorems.CoverGames

/-!
# Separation, covering and category in the descending strip

Any two nonempty open subsets of the strip meet, and the points below a small
height form a dense open set. The countable projections of compact sets prevent
σ-compactness. For covers by open sets, a single point at a given height
accounts for the points below that height outside countably many fibres, which
gives a strategy in the Rothberger game.

This file was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The second player wins the Rothberger game if the space is a countable union
of pieces, and each open set around a point assigned to a piece misses only
points of the piece that lie in all neighbourhoods of one of countably many points. -/
theorem CoverGames.strategic_of_countable_pieces {X : Type*} [TopologicalSpace X]
    (E : ℕ → Set X) (he : ⋃ k, E k = univ) (p : ℕ → X)
    (hp : ∀ k, ∀ u : Set X, IsOpen u → p k ∈ u →
      ∃ S : Set X, S.Countable ∧ ∀ x ∈ E k \ u, ∃ y ∈ S, x ⤳ y) :
    Wins .point .one .history X := by
  classical
  have : Nonempty X := ⟨p 0⟩
  choose! f hf hmem using pick (X := X)
  have aux (k : ℕ) (U : Set (Set X)) (hu : Legal .point U) :
      ∃ g : ℕ → X, ∀ x ∈ E k \ f (p k) U, ∃ n, x ⤳ g n := by
    obtain ⟨S, hS, hx⟩ := hp k _ (hu.2.1 _ (hf (p k) U hu)) (hmem (p k) U hu)
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hS
    refine ⟨g, fun x h ↦ ?_⟩
    obtain ⟨y, hy, hxy⟩ := hx x h
    obtain ⟨n, rfl⟩ := hg hy
    exact ⟨n, hxy⟩
  choose! g hg using aux
  let a (k : ℕ) (U : Set (Set X)) : ℕ → X := fun n ↦ Nat.casesOn n (p k) (g k U)
  let s (U : ℕ → Set (Set X)) (m : ℕ) : X :=
    a m.unpair.1 (U (Nat.pair m.unpair.1 0)) m.unpair.2
  refine ⟨fun U m ↦ {f (s U m) (U m)}, ?_, ?_⟩
  · intro U V m h
    have hle : Nat.pair m.unpair.1 0 ≤ m := by
      conv_rhs => rw [← Nat.pair_unpair m]
      rcases Nat.eq_zero_or_pos m.unpair.2 with h0|h0
      · rw [h0]
      exact (Nat.pair_lt_pair_right _ h0).le
    simp only [s, h _ hle, h m le_rfl]
  intro U hu
  refine ⟨fun m ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu m)), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hit (k n : ℕ) (hx : x ∈ f (a k (U (Nat.pair k 0)) n) (U (Nat.pair k n))) :
      ∃ u ∈ ⋃ i, ({f (s U i) (U i)} : Set (Set X)), ({x} : Set X) ⊆ u :=
    ⟨_, mem_iUnion.mpr ⟨Nat.pair k n, by simp [s]⟩, singleton_subset_iff.mpr hx⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (he ▸ mem_univ x)
  by_cases hx : x ∈ f (p k) (U (Nat.pair k 0))
  · exact hit k 0 hx
  obtain ⟨n, hn⟩ := hg k _ (hu _) x ⟨hk, hx⟩
  exact hit k (n + 1) (hn.mem_open ((hu _).2.1 _ (hf _ _ (hu _))) (hmem _ _ (hu _)))

namespace Escaping.Base

variable (b : Base)

private theorem ht_pos (p : b.Strip) : 0 < b.ht p := p.val.2.val.property.1

private theorem ht_lt (p : b.Strip) : b.ht p < 1 := p.val.2.val.property.2

private theorem ext {p q : b.Strip} (h : b.proj p = b.proj q) (h' : b.ht p = b.ht q) :
    p = q :=
  Subtype.ext (Prod.ext (b.encode.symm.injective h) (LowerOpenUnit.ext (Subtype.ext h')))

/-- Distinct fibres are separated by cocompact sets and distinct heights by
lower rays. -/
theorem t0 : T0Space b.Strip := by
  let := b.t
  refine ⟨fun p q h ↦ ?_⟩
  have h1 : b.proj p = b.proj q := by
    by_contra hne
    exact ((h.mem_open_iff (b.open_box (isCompact_singleton (x := b.proj q)) 1)).mp
      ⟨hne, b.ht_lt p⟩).1 rfl
  have h2 (v : ℝ) : b.ht p < v ↔ b.ht q < v := by
    simpa using h.mem_open_iff (b.open_box isCompact_empty v)
  exact b.ext h1 (le_antisymm (not_lt.mp fun hl ↦ lt_irrefl _ ((h2 _).mpr hl))
    (not_lt.mp fun hl ↦ lt_irrefl _ ((h2 _).mp hl)))

/-- Each point lies in every open set around a higher point of its fibre. -/
theorem not_t1 : ¬T1Space b.Strip := by
  intro h
  let x := b.proj (Classical.arbitrary b.Strip)
  obtain ⟨p, hp, hp0, hp1⟩ := b.between x (u := 0) (v := 1 / 2) le_rfl (by norm_num) (by norm_num)
  obtain ⟨q, hq, hq0, hq1⟩ := b.between x (u := 1 / 2) (v := 1) (by norm_num) le_rfl (by norm_num)
  have hne : q ≠ p := by rintro rfl; exact lt_asymm hp1 hq0
  exact b.down (isOpen_compl_singleton (x := p)) hne (hp.trans hq.symm) (hp1.trans hq0).le rfl

private theorem uncountable : ¬(univ : Set I).Countable := by
  intro h
  obtain ⟨a, ha⟩ := OrdinalCombinatorics.exists_bound_of_countable h
  exact lt_irrefl a (ha (mem_univ a))

/-- Countably many compact sets project onto only countably many ordinals. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace b.Strip := by
  rintro ⟨⟨K, hk, he⟩⟩
  refine uncountable ((countable_iUnion fun n ↦ b.countable_projection (hk n)).mono fun x _ ↦ ?_)
  obtain ⟨p, hp, _⟩ := b.between x le_rfl le_rfl zero_lt_one
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he ▸ mem_univ p)
  exact mem_iUnion.mpr ⟨n, p, hn, hp⟩

/-- Two nonempty open sets contain points low in all but countably many fibres. -/
theorem hyperconnected : PreirreducibleSpace b.Strip := by
  refine ⟨fun U V hU hV ⟨p, _, hp⟩ ⟨q, _, hq⟩ ↦ ?_⟩
  obtain ⟨C, u, hC, _, hu, hu1, hs⟩ := b.box hU hp
  obtain ⟨D, v, hD, _, hv, _, ht⟩ := b.box hV hq
  obtain ⟨x, hx⟩ : ∃ x, x ∉ C ∪ D := by
    by_contra! h
    exact uncountable (((b.countable hC).union (b.countable hD)).mono fun x _ ↦ h x)
  obtain ⟨y, hy, _, hyv⟩ := b.between x (v := min u v) le_rfl ((min_le_left _ _).trans hu1)
    (lt_min ((b.ht_pos p).trans hu) ((b.ht_pos q).trans hv))
  exact ⟨y, trivial, hs y (hy ▸ fun h ↦ hx (Or.inl h)) (hyv.trans_le (min_le_left _ _)),
    ht y (hy ▸ fun h ↦ hx (Or.inr h)) (hyv.trans_le (min_le_right _ _))⟩

/-- The points below `1 / (n + 1)` form dense open sets with empty intersection. -/
theorem not_baire : ¬BaireSpace b.Strip := by
  intro h
  let := b.t
  have := b.hyperconnected
  let U (n : ℕ) : Set b.Strip := {p | b.ht p < 1 / ((n : ℝ) + 1)}
  have hU (n : ℕ) : IsOpen (U n) := by
    simpa [U] using b.open_box isCompact_empty (1 / ((n : ℝ) + 1))
  have hd (n : ℕ) : Dense (U n) := by
    refine (hU n).dense ?_
    obtain ⟨p, _, _, hp⟩ := b.between (b.proj (Classical.arbitrary b.Strip)) le_rfl
      (Nat.one_div_le_one_div (Nat.zero_le n) |>.trans (by simp))
      (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
    exact ⟨p, hp⟩
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen_nat hU hd).nonempty
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (b.ht_pos p)
  exact lt_asymm hn (mem_iInter.mp hp n)

/-- An open set around a point contains the lower points outside countably many
fibres, and one further point in each of these fibres accounts for the rest. -/
theorem strategicRothberger : CoverGames.Wins .point .one .history b.Strip := by
  have hr (n : ℕ) : 0 ≤ 1 - 1 / ((n : ℝ) + 1) ∧ 1 - 1 / ((n : ℝ) + 1) < 1 :=
    ⟨sub_nonneg.mpr (Nat.one_div_le_one_div (Nat.zero_le n) |>.trans (by simp)),
      sub_lt_self _ Nat.one_div_pos_of_nat⟩
  choose p _ hp _ using fun n ↦
    b.between (b.proj (Classical.arbitrary b.Strip)) (hr n).1 le_rfl (hr n).2
  refine CoverGames.strategic_of_countable_pieces
    (fun n ↦ {q | b.ht q ≤ 1 - 1 / ((n : ℝ) + 1)}) ?_ p fun n u hu hm ↦ ?_
  · refine eq_univ_of_forall fun q ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr (b.ht_lt q))
    exact mem_iUnion.mpr ⟨n, by simp only [mem_ofPred_eq]; linarith⟩
  obtain ⟨C, v, hC, _, hv, _, hs⟩ := b.box hu hm
  choose g hg hgt _ using fun j ↦ b.between j (hr n).1 le_rfl (hr n).2
  refine ⟨g '' C, (b.countable hC).image g, fun q ⟨hq, hqu⟩ ↦ ?_⟩
  have hc : b.proj q ∈ C := by
    by_contra h
    exact hqu (hs q h ((hq.trans_lt (hp n)).trans hv))
  exact ⟨_, mem_image_of_mem g hc, specializes_iff_forall_open.mpr fun w hw hgw ↦
    b.down hw hgw (hg _).symm (hq.trans (hgt _).le)⟩

end Escaping.Base

end TopologyByExample
