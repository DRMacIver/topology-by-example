/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionSpace
public import TopologyByExample.Theorems.CompactFiniteDichotomy
import Mathlib.Logic.Equiv.List

/-!
# The obstruction to the P-ideal dichotomy from labelled ladders

A set meeting every ladder finitely must be countable by the hitting
property. Empty ladder stages provide both upper bounds modulo finite sets
and infinite members of the ideal inside any uncountable set. These two
facts exclude both outcomes of the dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics CoverGames

private def misses (d : System) : Set (Set I) :=
  {D | ∀ a, (d.row a ∩ D).Finite}

private theorem misses_countable (d : System) (D : Set I) (hd : D ∈ misses d) :
    D.Countable := by
  let test (t : Finset ℕ) := {i ∈ D | (t : Set ℕ) ⊆ d.label i}
  let U := {t : Finset ℕ | (test t).Countable}
  refine ((to_countable U).biUnion (fun t ht ↦ show (test t).Countable from ht)).mono ?_
  intro x hx
  by_contra hn
  obtain ⟨a, -, hi⟩ := d.hit x D fun t ht hc ↦
    hn (mem_iUnion₂.mpr ⟨t, hc, hx, ht⟩)
  exact hi (hd a)

private theorem misses_directed (d : System) : DirectedModFinite (misses d) := by
  intro D hd
  obtain ⟨c, hc⟩ := exists_bound_of_countable
    (countable_iUnion fun n ↦ misses_countable d _ (hd n))
  obtain ⟨a, ha, hrow, hcl⟩ := d.quiet (fun _ ↦ c)
  have hca : c < a := hcl ⊥ ha.bot_lt
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, ha.bot_lt⟩
  let R (n : ℕ) := D n \ ⋃ k ∈ Iic n, d.row (e k)
  refine ⟨⋃ n, R n, ?_, ?_⟩
  · intro b
    rcases lt_trichotomy b a with h | rfl | h
    · obtain ⟨k, hk⟩ := he ⟨b, h⟩
      refine ((finite_Iio k).biUnion fun n _ ↦ hd n b).subset ?_
      rintro x ⟨hx, hx'⟩
      obtain ⟨n, hxn, hn⟩ := mem_iUnion.mp hx'
      refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hkn ↦ hn ?_), hx, hxn⟩
      exact mem_iUnion₂.mpr ⟨k, hkn, by rw [hk]; exact hx⟩
    · rw [hrow, empty_inter]
      exact finite_empty
    refine (d.thin b a h).subset fun x hx ↦ ⟨hx.1, ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx.2
    exact (show x < c from hc (mem_iUnion.mpr ⟨n, hn.1⟩)).trans hca
  intro n
  refine ((finite_Iic n).biUnion fun k _ ↦ hd n (e k)).subset ?_
  rintro x ⟨hx, hn⟩
  have hm : x ∈ ⋃ k ∈ Iic n, d.row (e k) :=
    by_contra fun h ↦ hn (mem_iUnion.mpr ⟨n, hx, h⟩)
  obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hm
  exact mem_iUnion₂.mpr ⟨k, hk, hxk, hx⟩

private theorem orthogonal_countable (d : System) (C : Set I)
    (hc : ∀ A ∈ misses d, (C ∩ A).Finite) : C.Countable := by
  by_contra hu
  have next (b : I) : ∃ x ∈ C, b < x := by
    obtain ⟨b', hb⟩ := exists_gt b
    obtain ⟨x, hx, hbx⟩ := isCofinal_of_uncountable hu b'
    exact ⟨x, hx, hb.trans_le hbx⟩
  choose f hf hgt using next
  obtain ⟨a, ha, hrow, hcl⟩ := d.quiet f
  obtain ⟨L, hL⟩ := exists_ladder_in ⟨a, ha⟩ (A := C ∩ Iio a)
    inter_subset_right (fun b hb ↦ ⟨f b, ⟨hf b, hcl b hb⟩, hgt b⟩)
  have hm : range L.point ∈ misses d := by
    intro b
    rcases lt_trichotomy b a with h | rfl | h
    · obtain ⟨n, hn⟩ := L.cofinal b h
      refine ((finite_Iio n).image L.point).subset ?_
      rintro _ ⟨hx, ⟨m, rfl⟩⟩
      exact ⟨m, L.strictMono.lt_iff_lt.mp ((show L.point m < b from d.below b hx).trans hn), rfl⟩
    · rw [hrow, empty_inter]
      exact finite_empty
    exact (d.thin b a h).subset fun _ hx ↦ ⟨hx.1, (hL hx.2).2⟩
  exact infinite_range_of_injective L.strictMono.injective
    ((hc _ hm).subset fun _ hx ↦ ⟨(hL hx).1, hx⟩)

/-- A labelled ladder system refutes the P-ideal dichotomy on the
first uncountable ordinal. -/
theorem System.not_dichotomy (d : System) : ¬CoverGames.PIdealDichotomy I := by
  intro pid
  have hu (A) (ha : A ∈ misses d) (B) (hb : B ∈ misses d) : A ∪ B ∈ misses d := by
    intro b
    rw [inter_union_distrib_left]
    exact (ha b).union (hb b)
  rcases pid (misses d) (fun _ hf _ ↦ hf.inter_of_right _) (misses_countable d)
      (fun _ _ h hb i ↦ (hb i).subset (inter_subset_inter_right _ h)) hu
      (misses_directed d) with ⟨Y, hy, hY⟩ | ⟨C, hC, hc⟩
  · apply hy
    refine misses_countable d Y fun a ↦ ?_
    have hcount : (d.row a ∩ Y).Countable :=
      (to_countable (Iio a)).mono (inter_subset_left.trans (d.below a))
    exact (hY _ inter_subset_right hcount a).subset fun _ hx ↦ ⟨hx.1, hx⟩
  have ht := countable_iUnion fun n ↦ orthogonal_countable d (C n) (hc n)
  rw [hC] at ht
  obtain ⟨a, ha⟩ := exists_bound_of_countable ht
  exact lt_irrefl a (ha (mem_univ _))

end TopologyByExample.LabelledLadders
