/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapFilterMenger
public import TopologyByExample.Theorems.TinyBundle047

/-!
# A Menger filter with arbitrarily long gaps below the dominating number

Choose a strictly increasing unbounded scale and a function escaping
every scale member. The places where a scale member is smaller than
the escaping function form a decreasing base modulo finite sets.
A common eventual bound on the next point of each basic set would
bound the scale. The small size of the base gives finite selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.GapFilter

open CardinalCharacteristics

private theorem escape (h : boundingNumber < dominatingNumber) (f : BoundingIndex → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ a, ∀ k : ℕ, ∃ n ≥ k, f a n < g n := by
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt (cardinal_boundingIndex.trans_lt h))
  refine ⟨g, fun a k ↦ ?_⟩
  by_contra! he
  exact hg _ (mem_range_self a) (eventually_atTop.mpr ⟨k, he⟩)

private theorem finite_selections (h : boundingNumber < dominatingNumber)
    (F : Filter ℕ) (B : BoundingIndex → Set ℕ)
    (hb : ∀ a n, B a ∩ Ici n ∈ F)
    (hc : ∀ A ∈ F, ∃ a, ∀ᶠ n in atTop, n ∈ B a → n ∈ A) :
    Menger F := by
  intro P hp
  choose s hs hsub using fun a n ↦ hp n _ (hb a n)
  obtain ⟨g, hg⟩ := escape h (fun a n ↦ (s a n).sup id)
  let R (n : ℕ) := P n ∩ ↑(Finset.Iic (g n)).powerset
  refine ⟨R, fun n ↦ ⟨inter_subset_left, (Finset.finite_toSet _).subset inter_subset_right⟩, ?_⟩
  intro A ha
  obtain ⟨a, h⟩ := hc A ha
  obtain ⟨k, hk⟩ := eventually_atTop.mp h
  obtain ⟨n, hn, hg'⟩ := hg a k
  refine ⟨n, s a n, ⟨hs _ _, Finset.mem_powerset.mpr ?_⟩, fun m hm ↦ ?_⟩
  · intro m hm
    exact Finset.mem_Iic.mpr ((Finset.le_sup (f := id) hm).trans hg'.le)
  obtain ⟨hm', hmn⟩ := hsub a n hm
  exact hk m (hn.trans hmn) hm'

/-- The filter from a scale has a base modulo finite sets of length 𝔟,
decreasing modulo finite sets. -/
theorem exists_menger_filter_with_scale (h : boundingNumber < dominatingNumber) :
    ∃ F : Filter ℕ, CofiniteBasis F ∧ Gaps F ∧ Menger F ∧
      ∃ B : BoundingIndex → Set ℕ, (∀ a, B a ∈ F) ∧
        (∀ a b, a ≤ b → ∀ᶠ n in atTop, n ∈ B b → n ∈ B a) ∧
        ∀ A ∈ F, ∃ a, ∀ᶠ n in atTop, n ∈ B a → n ∈ A := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  obtain ⟨g, hg⟩ := escape h f
  have hne : Nonempty BoundingIndex := by
    apply Cardinal.mk_ne_zero_iff.mp
    rw [cardinal_boundingIndex]
    exact (aleph0_pos.trans aleph0_lt_boundingNumber).ne'
  let a₀ := Classical.choice hne
  let B (a : BoundingIndex) := {n | f a n < g n}
  have dec (a b : BoundingIndex) (hab : a ≤ b) : ∀ᶠ n in atTop, n ∈ B b → n ∈ B a := by
    rcases hab.eq_or_lt with rfl|hlt
    · exact Eventually.of_forall fun _ ↦ id
    filter_upwards [hi a b hlt] with n hn hb
    exact hn.trans hb
  let F : Filter ℕ := {
    sets := {A | ∃ a, ∀ᶠ n in atTop, n ∈ B a → n ∈ A}
    univ_sets := ⟨a₀, Eventually.of_forall fun _ _ ↦ mem_univ _⟩
    sets_of_superset := by
      rintro A D ⟨a, ha⟩ had
      exact ⟨a, ha.mono fun _ he hb ↦ had (he hb)⟩
    inter_sets := by
      rintro A D ⟨a, ha⟩ ⟨d, hd⟩
      refine ⟨max a d, ?_⟩
      filter_upwards [ha, hd, dec a _ (le_max_left a d), dec d _ (le_max_right a d)]
        with n hn hk he he' hb
      exact ⟨hn (he hb), hk (he' hb)⟩ }
  refine ⟨F, ⟨?_, ?_⟩, ?_, finite_selections h F B ?_ (fun _ ha ↦ ha),
    B, fun a ↦ ⟨a, Eventually.of_forall fun _ ↦ id⟩, dec, fun _ ha ↦ ha⟩
  · apply forall_mem_nonempty_iff_neBot.mp
    rintro A ⟨a, ha⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp ha
    obtain ⟨n, hn, hn'⟩ := hg a k
    exact ⟨n, hk n hn hn'⟩
  · intro A ha
    exact ⟨a₀, (eventually_mem_set.mpr (atTop_le_cofinite ha)).mono fun _ hn _ ↦ hn⟩
  · intro k
    obtain ⟨u, um, ug⟩ := exists_strictMono_majorant g
    by_contra he
    apply hu
    refine ⟨u ∘ k, ?_⟩
    rintro _ ⟨a, rfl⟩
    have hb : B a ∈ F := ⟨a, Eventually.of_forall fun _ ↦ id⟩
    by_contra hn
    apply he
    refine ⟨B a, hb, fun l ↦ ?_⟩
    obtain ⟨n, hl, hn⟩ : ∃ n ≥ l, u (k n) < f a n := by
      by_contra! hg'
      exact hn (eventually_atTop.mpr ⟨l, hg'⟩)
    refine ⟨n, hl, disjoint_left.mpr ?_⟩
    intro m hm' hmem
    have hle := (ug m).trans (um.monotone hmem.2)
    exact (hn.trans_le ((hm a).monotone hmem.1)).not_ge ((le_of_lt hm').trans hle)
  · intro a n
    exact ⟨a, (eventually_ge_atTop n).mono fun _ hm hb ↦ ⟨hb, hm⟩⟩

/-- Below the dominating number a scale gives the required filter. -/
theorem exists_menger_filter_of_lt (h : boundingNumber < dominatingNumber) :
    ∃ F : Filter ℕ, CofiniteBasis F ∧ Gaps F ∧ Menger F := by
  obtain ⟨F, hf, hg, hm, _⟩ := exists_menger_filter_with_scale h
  exact ⟨F, hf, hg, hm⟩

/-- In ZFC there is a free Menger filter with arbitrarily late prescribed gaps. -/
theorem exists_menger_filter_zfc : ∃ F : Filter ℕ, CofiniteBasis F ∧ Gaps F ∧ Menger F := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with he|hlt
  · exact exists_menger_filter he
  exact exists_menger_filter_of_lt hlt

end TopologyByExample.GapFilter
