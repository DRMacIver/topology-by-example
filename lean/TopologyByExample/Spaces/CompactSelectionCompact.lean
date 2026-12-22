/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionSpace

/-!
# Compact sets in the labelled ladder topology

At a stage with an empty ladder the earlier part of a compact set lies in
finitely many earlier pieces. The same closure points bound the ranks of
compact sets. Each compact set therefore has a common filter member contained
in all its labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Filter

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics Point

variable {d : System} {K : Set (Point d)}

private theorem countable_trace (hk : IsCompact K) : {i | Point.mk i ∈ K}.Countable := by
  by_contra hu
  have hex (b : I) : ∃ c, Point.mk c ∈ K ∧ b < c := by
    obtain ⟨b', hb⟩ := exists_gt b
    obtain ⟨c, hc, hl⟩ := isCofinal_of_uncountable hu b'
    exact ⟨c, hc, hb.trans_le hl⟩
  choose f hf hgt using hex
  obtain ⟨a, ha, hrow, hcl⟩ := d.quiet f
  obtain ⟨L, hL⟩ := exists_ladder_in ⟨a, ha⟩ (A := {i | Point.mk i ∈ K} ∩ Iio a)
    inter_subset_right (fun b hb ↦ ⟨f b, ⟨hf b, hcl b hb⟩, hgt b⟩)
  apply infinite_range_of_injective L.strictMono.injective
  refine finite_trace hk (fun b ↦ ?_) (fun _ hx ↦ (hL hx).1)
  rcases lt_trichotomy b a with h | rfl | h
  · obtain ⟨n, hn⟩ := L.cofinal b h
    refine ((finite_Iio n).image L.point).subset ?_
    rintro x ⟨hx, ⟨m, rfl⟩⟩
    exact ⟨m, L.strictMono.lt_iff_lt.mp ((show L.point m < b from d.below b hx).trans hn), rfl⟩
  · rw [hrow, empty_inter]
    exact finite_empty
  exact (d.thin b a h).subset fun _ hx ↦ ⟨hx.1, (hL hx.2).2⟩

/-- The trace below an empty stage is contained in finitely many earlier pieces. -/
theorem early_cover (hk : IsCompact K) {a : I} (ha : IsSuccLimit a) (he : d.row a = ∅) :
    ∃ s : Finset I, (∀ b ∈ s, b < a) ∧
      ∀ i < a, Point.mk i ∈ K → ∃ b ∈ s, Point.mk i ∈ piece d b := by
  classical
  obtain ⟨e, hsurj⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, ha.bot_lt⟩
  let g : ℕ → I := fun n ↦ (e n).val
  let s (n : ℕ) := (Finset.range (n + 1)).image g
  have hs (n : ℕ) : ∀ b ∈ s n, b < a := by
    intro b hb
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hb
    exact (e k).property
  have late (b : I) (hb : b < a) : ∀ᶠ n in atTop, b ∈ s n := by
    obtain ⟨k, hk⟩ := hsurj ⟨b, hb⟩
    refine (eventually_ge_atTop k).mono fun n hn ↦ Finset.mem_image.mpr ?_
    exact ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), congrArg Subtype.val hk⟩
  by_contra! hn
  choose x hx hkx hm using fun n ↦ hn (s n) (hs n)
  have hf : (range x).Finite := by
    refine finite_trace hk (fun b ↦ ?_) (by rintro _ ⟨n, rfl⟩; exact hkx n)
    rcases lt_trichotomy b a with h | rfl | h
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (late b h)
      refine ((finite_Iio N).image x).subset ?_
      rintro _ ⟨hi, ⟨n, rfl⟩⟩
      refine ⟨n, lt_of_not_ge fun hn ↦ hm n b (hN n hn) ?_, rfl⟩
      exact mem_insert_of_mem _ (mem_insert_of_mem _ (mem_image_of_mem _ hi))
    · rw [he, empty_inter]
      exact finite_empty
    exact (d.thin b a h).subset fun _ hi ↦ ⟨hi.1, range_subset_iff.mpr hx hi.2⟩
  obtain ⟨n, h⟩ := ((eventually_all_finite hf).mpr fun i hi ↦ late i
    (show i ∈ Iio a from range_subset_iff.mpr hx hi)).exists
  exact hm n _ (h _ (mem_range_self n)) (mem_insert_of_mem _ (mem_insert _ _))

/-- Every compact set has a common lower bound among the filter labels. -/
theorem compact_label (hk : IsCompact K) :
    ∃ A ∈ d.F, ∀ x ∈ K, A ⊆ d.label x.idx := by
  obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_trace hk)
  obtain ⟨a, ha, he, hcl⟩ := d.quiet (fun _ ↦ c)
  obtain ⟨s, -, hs⟩ := early_cover hk ha he
  choose B hB hsub using d.common
  let C (i : I) := d.label (d.tip i) ∩ d.label i ∩ B i
  have hmem (i : I) : C i ∈ d.F :=
    inter_mem (inter_mem (d.mem _) (d.mem _)) (hB i)
  refine ⟨_, (biInter_mem s.finite_toSet).mpr (fun i _ ↦ hmem i), ?_⟩
  rintro ⟨i⟩ hi
  obtain ⟨b, hb, h⟩ := hs i ((show i < c from hc hi).trans (hcl ⊥ ha.bot_lt)) hi
  have hC : C b ⊆ d.label i := by
    rcases h with heq | heq | ⟨j, hj, heq⟩
    · rw [Point.mk.inj heq]
      exact fun _ h ↦ h.1.1
    · rw [Point.mk.inj heq]
      exact fun _ h ↦ h.1.2
    rw [← Point.mk.inj heq]
    exact fun _ h ↦ hsub b j hj h.2
  exact fun _ ht ↦ hC (mem_iInter₂.mp ht b hb)

end TopologyByExample.LabelledLadders
