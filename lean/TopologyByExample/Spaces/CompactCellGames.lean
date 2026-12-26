/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactCellColumns
public import TopologyByExample.Theorems.CountableErrors
public import TopologyByExample.Spaces.CountableDeletion
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.Order
import Mathlib.Data.Nat.Pairing

/-!
# Finite choices and single choices for compact sets

A neighbourhood of the tip must meet every cell at all sufficiently high levels.
When a nonempty open set in a cell misses at most countably many labels, this
gives a winning strategy for finite choices. For single choices a family of
covers by complements of cells gives a diagonal obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactCellColumns

open Space CoverGames

variable {Z : Type} [TopologicalSpace Z] {e : Label → Z}

/-- A label can choose a missed cell at every level where there is one. -/
theorem eventually_meets {U : Set (Space e)} (hu : IsOpen U) (hp : tip ∈ U) :
    ∀ᶠ n in atTop, ∀ i : Fin (n + 1), (pt ⟨n, i⟩ ⁻¹' U).Nonempty := by
  classical
  let B (n : ℕ) := ∃ i : Fin (n + 1), ¬ (pt ⟨n, i⟩ ⁻¹' U).Nonempty
  let g : Label := fun n ↦ if h : B n then h.choose else 0
  filter_upwards [hu.2 hp g] with n hn
  intro i
  by_contra hi
  have h : B n := ⟨i, hi⟩
  have hgn : g n = h.choose := dite_eq_left h
  exact h.choose_spec (hgn ▸ (show (pt ⟨n, g n⟩ ⁻¹' U).Nonempty from ⟨e g, hn⟩))

/-- An open set containing the tip contains whole columns for an open set of
labels in the countable-deletion refinement of the product. -/
theorem isOpen_labels
    (ho : ∀ V : Set Z, IsOpen V → V.Nonempty → (e ⁻¹' V)ᶜ.Countable)
    {U : Set (Space e)} (hu : IsOpen U) (hp : tip ∈ U) :
    IsOpen {g : CountableDeletion Label | ∀ n, mark e g.out n ∈ U} := by
  classical
  obtain ⟨m, hm⟩ := eventually_atTop.1 (eventually_meets hu hp)
  let I := {s : Slot | (pt s ⁻¹' U).Nonempty}
  let C := ⋃ s ∈ I, (e ⁻¹' (pt s ⁻¹' U))ᶜ
  have hc : C.Countable :=
    (to_countable I).biUnion fun s hs ↦ ho _ (hu.1 s) hs
  intro g hg
  let V := ⋂ n ∈ Iio m, {f : Label | f n = g.out n}
  have hv : IsOpen V :=
    (finite_Iio m).isOpen_biInter fun n _ ↦
      (isOpen_discrete ({g.out n} : Set (Fin (n + 1)))).preimage
        (show Continuous (fun f : Label ↦ f n) from continuous_apply n)
  refine ⟨V, hv, mem_iInter₂.mpr fun _ _ ↦ rfl, C, hc, fun f hf hf' n ↦ ?_⟩
  have hi : (⟨n, f.out n⟩ : Slot) ∈ I := by
    rcases lt_or_ge n m with h | h
    · have hn : f.out n = g.out n := mem_iInter₂.mp hf n h
      exact ⟨e g.out, by rw [mem_preimage, hn]; exact hg n⟩
    · exact hm n h _
  exact by_contra fun hx ↦ hf' (mem_iUnion₂.mpr ⟨_, hi, hx⟩)

private theorem label_errors :
    CountableErrors (CountableDeletion.out (X := Label)) CountableDeletion.mk := by
  refine ⟨fun _ ↦ rfl, fun y W hw hy ↦ ?_⟩
  obtain ⟨V, hv, hyv, C, hc, h⟩ := hw y hy
  refine ⟨V, hv, hyv, C \ {y}, hc.mono sdiff_subset, fun h ↦ h.2 rfl, fun x hx hxC _ ↦ ?_⟩
  by_cases hxy : x = y
  · exact hxy ▸ hy
  exact h x hx fun h' ↦ hxC ⟨h', hxy⟩

/-- Finite responses win the k-Menger game, using the earlier covers to keep
track of the exceptional labels. -/
theorem strategicKMenger [CompactSpace Z] [T1Space Z] (he : Function.Injective e)
    (ho : ∀ V : Set Z, IsOpen V → V.Nonempty → (e ⁻¹' V)ᶜ.Countable) :
    Wins .compact .fin .history (Space e) := by
  have : Nonempty (CountableDeletion Label) := ⟨CountableDeletion.mk (fun _ ↦ 0)⟩
  refine label_errors.wins (fun m F ↦ hull e m F) (fun _ _ _ h ↦ hull_mono le_rfl h)
    (fun K hk ↦ ?_) fun U hu m F hf ↦ ?_
  · obtain ⟨m, G, hg, hs⟩ := compact_bound he hk
    exact ⟨m, G, hg, fun _ hn ↦ hs.trans (hull_mono hn Subset.rfl)⟩
  · obtain ⟨u, hut, hs⟩ := hu.2.2.2 _ (isCompact_hull m hf)
    have hp := hs (mem_insert _ _)
    refine ⟨u, hut, _, isOpen_labels ho (hu.2.1 _ hut) hp, fun g hg n ↦
      hs (Or.inr (Or.inr (mem_iUnion₂.mpr ⟨g, hg, mem_range_self n⟩))), ?_⟩
    rintro x (rfl | hx | hx)
    · exact hp
    · exact hs (Or.inr (Or.inl hx))
    obtain ⟨g, hg, n, rfl⟩ := mem_iUnion₂.mp hx
    exact hg n

/-- The covers use disjoint infinite sets of levels on successive turns. -/
private def covers (e : Label → Z) (n : ℕ) : Set (Set (Space e)) :=
  {u | ∃ (k : ℕ) (i : Fin (k + 1)), k.unpair.1 = n ∧ u = (range (pt ⟨k, i⟩))ᶜ}

private theorem legal [T1Space Z] (he : Function.Injective e) (n : ℕ) :
    Legal .compact (covers e n) := by
  classical
  refine ⟨⟨_, Nat.pair n 0, 0, by simp, rfl⟩, ?_, fun _ ⟨k, i, _, h⟩ ↦ ?_, fun K hk ↦ ?_⟩
  · rintro _ ⟨k, i, _, rfl⟩
    exact (isClosedEmbedding_pt ⟨k, i⟩).isClosed_range.isOpen_compl
  · have hv : (pt ⟨k, i⟩ (e fun _ ↦ 0) : Space e) ∈ (range (pt ⟨k, i⟩))ᶜ :=
      h ▸ mem_univ _
    exact hv (mem_range_self _)
  obtain ⟨m, F, hf, hs⟩ := compact_bound he hk
  let k := Nat.pair n (m + hf.toFinset.card)
  have hk' : m + hf.toFinset.card ≤ k := Nat.right_le_pair _ _
  obtain ⟨i, _, hi⟩ : ∃ i ∈ (Finset.univ : Finset (Fin (k + 1))),
      i ∉ hf.toFinset.image fun g ↦ g k := by
    refine Finset.exists_mem_notMem_of_card_lt_card (Finset.card_image_le.trans_lt ?_)
    rw [Finset.card_univ, Fintype.card_fin]
    omega
  refine ⟨_, ⟨k, i, by simp [k], rfl⟩, ?_⟩
  rintro _ hx ⟨z, rfl⟩
  rcases hs hx with heq | h | h
  · cases heq
  · have : k < m := mem_first.mp h
    omega
  obtain ⟨g, hg, l, hl⟩ := mem_iUnion₂.mp h
  have heq : (⟨l, g l⟩ : Slot) = ⟨k, i⟩ := (pt.inj hl).1
  obtain rfl : l = k := congrArg Sigma.fst heq
  exact hi (Finset.mem_image.mpr ⟨g, hf.mem_toFinset.mpr hg, by simpa using heq⟩)

/-- For any single selections one column meets every omitted cell. -/
theorem not_kRothberger [T1Space Z] (he : Function.Injective e) :
    ¬ Wins .compact .one .sequence (Space e) := by
  classical
  rintro ⟨F, -, hF⟩
  obtain ⟨hs, hc⟩ := hF _ (legal he)
  have hex (n : ℕ) : ∃ (k : ℕ) (i : Fin (k + 1)), k.unpair.1 = n ∧
      F (covers e) n = {(range (pt ⟨k, i⟩))ᶜ} := by
    obtain ⟨u, hu⟩ := (hs n).2
    obtain ⟨k, i, hk, rfl⟩ := (hs n).1 (hu ▸ mem_singleton u)
    exact ⟨k, i, hk, hu⟩
  choose k i hk hsel using hex
  let g : Label := fun m ↦ if h : k m.unpair.1 = m then
    Fin.cast (congrArg Nat.succ h) (i m.unpair.1) else 0
  have hg (n : ℕ) : g (k n) = i n := by
    apply Fin.ext
    simp only [g, show k (k n).unpair.1 = k n by rw [hk], dite_true, Fin.val_cast]
    exact congrArg (fun m ↦ (i m).val) (hk n)
  obtain ⟨u, hu, hsub⟩ := hc _ (isCompact_column g)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [hsel n] at hn
  obtain rfl := hn
  exact hsub (mem_insert_of_mem _ (mem_range_self (k n))) ⟨e g, by simp [mark, hg n]⟩

end TopologyByExample.CompactCellColumns
