/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Basic

/-!
# Cofinite amalgamation with finite sections

If every row has finite sections in the last coordinate, one function
bounds the entries in the first few rows at each pair of coordinates.
This handles all sufficiently late tests. The earlier tests have a
common eventual bound on how much to discard from each row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ} {s : ℕ → Set D}

private theorem passes {A : Set D} : Good f A ↔
    ∀ i, ∀ᶠ n in atTop, ∀ k m, ((n, k), m) ∈ A → k ≤ f i n → m ≤ f i (n + 1) := by
  constructor
  · intro h i
    obtain ⟨N, hN⟩ := (h i).bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn k m hm hk
    exact le_of_not_gt fun he ↦ hn.not_ge (hN ⟨k, m, hm, hk, he⟩)
  intro h i
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h i)
  refine (finite_Iio N).subset ?_
  rintro n ⟨k, m, hm, hk, he⟩
  exact lt_of_not_ge fun hn ↦ he.not_ge (hN n hn k m hm hk)

private theorem early (i : BoundingIndex) (hg : ∀ r, Good f (s r)) :
    ∃ H : ℕ → ℕ, ∀ j < i, ∀ᶠ n in atTop, ∀ r, H r ≤ n →
      ∀ k m, ((n, k), m) ∈ s r → k ≤ f j n → m ≤ f j (n + 1) := by
  choose N hN using fun (b : Iio i) r ↦ eventually_atTop.mp (passes.mp (hg r) b)
  obtain ⟨H, hH⟩ := BoundingScale.bounded_history i N
  refine ⟨H, fun j hj ↦ ?_⟩
  obtain ⟨R, hR⟩ := eventually_atTop.mp (hH _ (mem_range_self (⟨j, hj⟩ : Iio i)))
  have hs : ∀ᶠ n in atTop, ∀ r ∈ Iio R,
      ∀ k m, ((n, k), m) ∈ s r → k ≤ f j n → m ≤ f j (n + 1) :=
    (finite_Iio R).eventually_all.mpr fun r _ ↦ passes.mp (hg r) j
  filter_upwards [hs] with n hn r hr
  rcases lt_or_ge r R with h | h
  · exact hn r h
  exact hN ⟨j, hj⟩ r n ((hR r h).trans hr)

private theorem losses {A : Set D} (hs : ∀ n k, {m | ((n, k), m) ∈ A}.Finite)
    {u : ℕ → ℕ} (hu : StrictMono u) {r b : ℕ} {B : Set D}
    (h : ∀ n k m, ((n, k), m) ∈ A → r ≤ n + k → b ≤ n ∨ u n < k → ((n, k), m) ∈ B) :
    (A \ B).Finite := by
  have hc := ((finite_Iio r).prod (finite_Iio r)).union
    ((finite_Iio b).prod (finite_Iic (u b)))
  have hv (x : ℕ × ℕ) : (Prod.mk x '' {m | (x, m) ∈ A}).Finite :=
    (hs x.1 x.2).image _
  apply (hc.biUnion fun x _ ↦ hv x).subset
  rintro ⟨⟨n, k⟩, m⟩ ⟨hm, hn⟩
  refine mem_iUnion₂.mpr ⟨(n, k), ?_, m, hm, rfl⟩
  rcases lt_or_ge (n + k) r with hr | hr
  · exact .inl ⟨(Nat.le_add_right _ _).trans_lt hr, (Nat.le_add_left _ _).trans_lt hr⟩
  have he : ¬ (b ≤ n ∨ u n < k) := fun ho ↦ hn (h n k m hm hr ho)
  have hb : n < b := lt_of_not_ge fun e ↦ he (.inl e)
  have hk : k ≤ u n := le_of_not_gt fun e ↦ he (.inr e)
  exact .inr ⟨hb, hk.trans (hu.monotone hb.le)⟩

/-- For good rows with finite sections over each pair of coordinates,
one good set contains almost all of every row. -/
theorem finite_sections (hf : Fast f) (s : ℕ → Set D) (hg : ∀ r, Good f (s r))
    (hs : ∀ r n k, {m | ((n, k), m) ∈ s r}.Finite) :
    ∃ B, Good f B ∧ ∀ r, (s r \ B).Finite := by
  have hu (x : ℕ × ℕ) :
      (⋃ r ∈ Iic (x.1 + x.2), {m | (x, m) ∈ s r}).Finite :=
    (finite_Iic _).biUnion fun r _ ↦ hs r x.1 x.2
  choose g hg' using fun x ↦ (hu x).bddAbove
  obtain ⟨i, hi⟩ := hf.absorbs g
  obtain ⟨H, hH⟩ := early i hg
  let B := {z : D | ∃ r, z ∈ s r ∧ r ≤ z.1.1 + z.1.2 ∧
    (H r ≤ z.1.1 ∨ f i z.1.1 < z.1.2)}
  refine ⟨B, passes.mpr fun j ↦ ?_, fun r ↦
    losses (hs r) (hf.strict i) (r := r) (b := H r)
      fun _ _ _ hm hr he ↦ ⟨r, hm, hr, he⟩⟩
  rcases lt_or_ge j i with hj | hj
  · filter_upwards [hf.increasing j i hj, hH j hj] with n hn he k m hm hk
    obtain ⟨r, hr, -, ht⟩ := hm
    exact he r (ht.resolve_right (hk.trans hn.le).not_gt) k m hr hk
  filter_upwards [hi j hj] with n hn k m hm hk
  obtain ⟨r, hr, he, -⟩ := hm
  exact (hg' (n, k) (mem_iUnion₂.mpr ⟨r, he, hr⟩)).trans (hn k hk)

end TopologyByExample.Alpha.Transversal.Band
