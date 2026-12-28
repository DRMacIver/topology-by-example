/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGapConstruction
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Tactic

/-!
# A gap with countably directed, tall unions

Use a two-sided gap partitioning complements of a tower. Adjoin to the
first side all subsets meeting every paired layer only finitely. These
subsets form a P-ideal. When the bounding number is ℵ₁, capture makes
them all finite. Otherwise the bounding number gives an upper bound
modulo finite by taking a union of suitable tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileGap

open CardinalCharacteristics TwoSidedGap

/-- A gap with the two properties needed for sequential closure. -/
structure Gap {ι : Type} (L R : ι → Set ℕ) : Prop where
  cross : ∀ i j, (L i ∩ R j).Finite
  gap : ∀ S T : Set ℕ, (∀ i, (R i ∩ S).Finite) → (∀ i, (L i ∩ T).Finite) →
    ∃ n, n ∉ S ∧ n ∉ T
  tall : ∀ S : Set ℕ, S.Infinite → ∃ i, (S ∩ (L i ∪ R i)).Infinite
  bound : ∀ f : ℕ → ι, ∃ i, ∀ n, ((L (f n) ∪ R (f n)) \ (L i ∪ R i)).Finite

private abbrev W := towerPartition.cleared

private def U (i : OmegaOne) := W.layer false i ∪ W.layer true i

private def small (T : Set ℕ) := ∀ i, (T ∩ U i).Finite

private theorem empty : small ∅ := by intro i; simp

private theorem bound (T : ℕ → Set ℕ) (h : ∀ n, small (T n)) :
    ∃ S : Set ℕ, small S ∧ ∀ n, (T n \ S).Finite := by
  rcases aleph_one_le_boundingNumber.eq_or_lt with hb | hb
  · have ht : towerNumber = ℵ₁ :=
      le_antisymm (towerNumber_le_boundingNumber.trans_eq hb.symm) aleph_one_le_towerNumber
    have hc := W.captures_of_partitions partitions_cleared ht
    refine ⟨∅, empty, fun n ↦ ?_⟩
    rw [sdiff_empty]
    by_contra hn
    obtain ⟨s, i, hi⟩ := hc _ hn
    refine hi ((h n i).subset ?_)
    rintro k ⟨hk, hki, _⟩
    refine ⟨hk, ?_⟩
    cases s
    · exact Or.inl hki
    exact Or.inr hki
  choose f hf using fun i n ↦ (h n i).bddAbove
  have size : #(range f) < boundingNumber := by
    have he : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
    exact mk_range_le.trans_lt (he.trans_lt hb)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt size
  let S := ⋃ n, T n \ Iic (g n)
  refine ⟨S, fun i ↦ ?_, fun n ↦ (finite_Iic (g n)).subset fun k hk ↦
    by_contra fun hn ↦ hk.2 (mem_iUnion.mpr ⟨n, hk.1, hn⟩)⟩
  obtain ⟨m, hm⟩ := eventually_atTop.1 (hg (f i) (mem_range_self _))
  refine ((finite_Iio m).biUnion fun n _ ↦ h n i).subset ?_
  rintro k ⟨hk, hi⟩
  obtain ⟨n, hn, hnk⟩ := mem_iUnion.mp hk
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hmn ↦ hnk ((hf i n ⟨hn, hi⟩).trans
    (hm n hmn)), hn, hi⟩

private abbrev Label := OmegaOne × {T : Set ℕ // small T}
private def L (a : Label) := W.layer false a.1 ∪ a.2.val
private def R (a : Label) := W.layer true a.1

/-- Existence of a gap whose paired unions capture all infinite sets
and bound countable families of such unions modulo finite sets. -/
theorem exists_gap : ∃ (ι : Type) (_ : Nonempty ι) (L R : ι → Set ℕ), Gap L R := by
  let e (i : OmegaOne) : Label := (i, ⟨∅, empty⟩)
  refine ⟨Label, ⟨e ⊥⟩, L, R, ?_, ?_, ?_, ?_⟩
  · intro i j
    apply ((W.cross Bool.false_ne_true i.1 j.1).union (i.2.property j.1)).subset
    rintro _ ⟨h | h, hh⟩
    · exact Or.inl ⟨h, hh⟩
    exact Or.inr ⟨h, Or.inr hh⟩
  · intro S T hs ht
    by_contra hn
    apply W.gap S
    intro i
    refine ⟨(ht (e i)).subset fun n h ↦ ⟨Or.inl h.1, by_contra fun h' ↦ hn ⟨n, h.2, h'⟩⟩, ?_⟩
    rw [inter_comm]
    exact hs (e i)
  · intro S hs
    by_cases h : small S
    · exact ⟨(⊥, ⟨S, h⟩), hs.mono fun n hn ↦ ⟨hn, Or.inl (Or.inr hn)⟩⟩
    obtain ⟨i, hi⟩ := not_forall.mp h
    refine ⟨e i, (show (S ∩ U i).Infinite from hi).mono ?_⟩
    rintro _ ⟨hn, hl | hr⟩
    · exact ⟨hn, Or.inl (Or.inl hl)⟩
    exact ⟨hn, Or.inr hr⟩
  intro f
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (f n).1)
  obtain ⟨S, hs, ht⟩ := bound (fun n ↦ (f n).2.val) fun n ↦ (f n).2.property
  refine ⟨(i, ⟨S, hs⟩), fun n ↦ ?_⟩
  have hn : (f n).1 ≤ i := hi (mem_range_self n)
  apply (((W.mono false hn).union (ht n)).union (W.mono true hn)).subset
  rintro k ⟨(h | h) | h, hk⟩
  · exact Or.inl (Or.inl ⟨h, fun hh ↦ hk (Or.inl (Or.inl hh))⟩)
  · exact Or.inl (Or.inr ⟨h, fun hh ↦ hk (Or.inl (Or.inr hh))⟩)
  exact Or.inr ⟨h, fun hh ↦ hk (Or.inr hh)⟩

end TopologyByExample.OpenProblems.Resolved.ProfileGap
