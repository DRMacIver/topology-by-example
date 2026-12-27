/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.Gaps
public import TopologyByExample.Theorems.GammaSelection

/-!
# Adjacent intervals and eventual γ-cover selections

One member of an unbounded family has enough gaps for all rows of an open array. A
single eventual bound deals with all preceding members of the family. Later members
are handled either by almost inclusion or by a spacing condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

variable {f : BoundingIndex → ℕ → ℕ} {U : ℕ → ℕ → Set (ℕ → Bool)}

private theorem pairs (hf : ∀ a, StrictMono (f a)) (hu : IsUnbounded (range f))
    (ho : ∀ n i, IsOpen (U n i))
    (he : ∀ x ∈ withFiniteSupport f, ∀ n, ∀ᶠ i in atTop, x ∈ U n i) :
    ∃ (a : BoundingIndex) (p q k l m : ℕ → ℕ),
      (∀ n, p n < q n) ∧ Tendsto k atTop atTop ∧
      (∀ n, k n < l n ∧ l n < m n ∧ Gap (range (f a)) (k n) (m n)) ∧
      (∀ n x, Gap (support x) (k n) (l n) → x ∈ U n (p n)) ∧
      (∀ n x, Gap (support x) (l n) (m n) → x ∈ U n (q n)) ∧
      (∀ x ∈ finiteSupport, ∀ᶠ n in atTop, x ∈ U n (p n)) ∧
      (∀ b < a, ∀ᶠ n in atTop, rangeCode (f b) ∈ U n (p n)) := by
  have hc (n k r : ℕ) := exists_capture (ho n)
    (fun _ hx ↦ he _ (Or.inl hx) n) k r
  choose P hp L hl h1 using fun n k ↦ hc n k k
  choose Q hq M hm h2 using fun n k ↦ hc n (L n k) (P n k + 1)
  let g (k : ℕ) := (Finset.range (k + 1)).sup fun n ↦ M n k
  obtain ⟨a, ha⟩ := exists_frequent_gaps hf hu g
  choose b hb using fun (i : Iio a) (n : ℕ) ↦ eventually_atTop.mp
    (he _ (Or.inr (mem_range_self i.val)) n)
  obtain ⟨c, hbc⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt (cardinal_initial_boundingIndex a) : #(range b) < boundingNumber)
  choose k hk hgap using fun n ↦ frequently_atTop.mp ha (max n (c n))
  have hk' (n) : n ≤ k n := (le_max_left _ _).trans (hk n)
  have ht := tendsto_atTop_mono hk' tendsto_id
  refine ⟨a, fun n ↦ P n (k n), fun n ↦ Q n (k n), k,
    fun n ↦ L n (k n), fun n ↦ M n (k n), fun n ↦ hq n _, ht,
    fun n ↦ ⟨hl n _, hm n _, ?_⟩, fun n ↦ h1 n _, fun n ↦ h2 n _, ?_, ?_⟩
  · have hM : M n (k n) ≤ g (k n) :=
      Finset.le_sup (f := fun i ↦ M i (k n)) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hk' n)))
    exact fun i hi hki him ↦ hgap n i hi hki (him.trans_le hM)
  · intro x hx
    filter_upwards [ht.eventually (Gap.of_finite hx)] with n hn
    exact h1 n (k n) x (hn _)
  · intro i hi
    let j : Iio a := ⟨i, hi⟩
    filter_upwards [hbc _ (mem_range_self j)] with n hn
    exact hb j n _ (hn.trans (((le_max_right _ _).trans (hk n)).trans (hp n _)))

/-- An unbounded tower with the finite supports satisfies indexed single selections. -/
theorem eventual_selection_of_tower (hf : ∀ a, StrictMono (f a)) (hu : IsUnbounded (range f))
    (hd : ∀ a b, a < b → range (f b) ⊆* range (f a)) :
    IsEventualSelectionSet (withFiniteSupport f) := by
  intro U ho he
  obtain ⟨a, p, _, k, l, _, _, ht, hg, hfirst, _, hfin, hsmall⟩ := pairs hf hu ho he
  refine ⟨p, fun x hx ↦ ?_⟩
  rcases hx with hx | ⟨b, rfl⟩
  · exact hfin x hx
  rcases lt_or_ge b a with hb | hb
  · exact hsmall b hb
  have hsub : range (f b) ⊆* range (f a) := by
    rcases hb.eq_or_lt with rfl | hlt
    · exact .rfl
    · exact hd a b hlt
  filter_upwards [ht.eventually (Gap.of_almostSubset hsub)] with n hn
  apply hfirst
  rw [support_rangeCode]
  exact hn _ fun i hi hki hil ↦ (hg n).2.2 i hi hki (hil.trans (hg n).2.1)

/-- An increasing enumeration separates another set when each sufficiently late
pair of successive terms encloses a point of that set. -/
@[expose] def Slaloms (u v : ℕ → ℕ) : Prop :=
  ∀ᶠ i in atTop, ∃ j, u i ≤ v j ∧ v j < u (i + 1)

private theorem adjacent_gaps {u v : ℕ → ℕ} (hu : StrictMono u) (hs : Slaloms u v) :
    ∀ᶠ k in atTop, ∀ l m, Gap (range v) k m → Gap (range u) k l ∨ Gap (range u) l m := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp hs
  filter_upwards [eventually_ge_atTop (u N)] with k hk l m hg
  by_cases h : Gap (range u) k l
  · exact Or.inl h
  simp only [Gap, forall_mem_range, not_forall, not_false_eq_true] at h
  obtain ⟨i, hi, hil, -⟩ := h
  obtain ⟨j, hj, hj'⟩ := hn i (hu.le_iff_le.mp (hk.trans hi))
  right
  rintro _ ⟨s, rfl⟩ hls hsm
  have his := hu.lt_iff_lt.mp (hil.trans_le hls)
  exact hg _ (mem_range_self j) (hi.trans hj) (hj'.trans_le ((hu.monotone his).trans hsm.le))

/-- A slalom scale with the finite supports has two choices in each row whose unions
eventually contain every point. -/
theorem pair_selection_of_slaloms (hf : ∀ a, StrictMono (f a)) (hu : IsUnbounded (range f))
    (hs : ∀ a b, a < b → Slaloms (f b) (f a))
    (ho : ∀ n i, IsOpen (U n i))
    (he : ∀ x ∈ withFiniteSupport f, ∀ n, ∀ᶠ i in atTop, x ∈ U n i) :
    ∃ p q : ℕ → ℕ, (∀ n, p n < q n) ∧
      ∀ x ∈ withFiniteSupport f, ∀ᶠ n in atTop, x ∈ U n (p n) ∪ U n (q n) := by
  obtain ⟨a, p, q, k, l, m, hp, ht, hg, h1, h2, hfin, hsmall⟩ := pairs hf hu ho he
  refine ⟨p, q, hp, fun x hx ↦ ?_⟩
  rcases hx with hx | ⟨b, rfl⟩
  · exact (hfin x hx).mono fun _ hn ↦ Or.inl hn
  rcases lt_trichotomy b a with hb | rfl | hb
  · exact (hsmall b hb).mono fun _ hn ↦ Or.inl hn
  · refine Eventually.of_forall fun n ↦ Or.inl (h1 n _ ?_)
    rw [support_rangeCode]
    exact fun i hi hki hil ↦ (hg n).2.2 i hi hki (hil.trans (hg n).2.1)
  filter_upwards [ht.eventually (adjacent_gaps (hf b) (hs a b hb))] with n hn
  rcases hn (l n) (m n) (hg n).2.2 with h | h
  · exact Or.inl (h1 n _ (by rwa [support_rangeCode]))
  · exact Or.inr (h2 n _ (by rwa [support_rangeCode]))

end TopologyByExample.ScaleSets
