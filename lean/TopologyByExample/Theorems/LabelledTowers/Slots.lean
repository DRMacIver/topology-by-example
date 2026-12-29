/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledTowers.Read

/-!
# Choosing the first successful interval test

In each gap, activate a test for one side if it selects a requested interval
on that side. The label of the gap lets us recover each activation decision
with finite error on the trace of the gap. On a requested interval one test
is eventually successful, and every earlier test for the opposite side
eventually fails. Taking the first successful test gives a single separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.LabelledTowers

open OrdinalCombinatorics GammaNSpace CardinalCharacteristics

variable {A : OmegaOne → Set ℕ} {C D : Set OmegaOne}
  {γ δ a b c d : OmegaOne} {W : Set ℕ}

/-- Inclusion of intervals gives almost inclusion of their traces. -/
private theorem trace_le (hA : IsIncreasingOmega1Tower A) (ha : γ ≤ a) (hb : b ≤ δ) :
    ∀ᶠ m in atTop, m ∈ A b \ A a → m ∈ A δ \ A γ := by
  obtain ⟨i, hi⟩ := (tower_almostSubset_le hA ha).bddAbove
  obtain ⟨j, hj⟩ := (tower_almostSubset_le hA hb).bddAbove
  filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j] with m hm hm' h
  exact ⟨by_contra fun hn ↦ hm'.not_ge (hj (show m ∈ A b \ A δ from ⟨h.1, hn⟩)),
    fun hn ↦ hm.not_ge (hi (show m ∈ A γ \ A a from ⟨hn, h.2⟩))⟩

/-- A test selecting a disjoint interval in the same gap eventually fails. -/
private theorem misses (hA : IsIncreasingOmega1Tower A) (ha : γ ≤ a) (hab : a < b)
    (hb : b ≤ δ) (hcd : c < d) (hi : Disjoint (Ioc a b) (Ioc c d))
    (hs : SelectsInterval A γ δ c d W) :
    ∀ᶠ m in atTop, m ∈ A b \ A a → m ∉ W := by
  rcases le_or_gt b c with h | h
  · filter_upwards [trace_le hA ha h, hs.2.1] with _ hm hn
    exact hn ∘ hm
  have h' : d ≤ a := le_of_not_gt fun hd ↦ disjoint_left.mp hi
    (show min b d ∈ Ioc a b from ⟨lt_min hab hd, min_le_left _ _⟩)
    ⟨lt_min h hcd, min_le_right _ _⟩
  filter_upwards [trace_le hA h' hb, hs.2.2] with _ hm hn
  exact hn ∘ hm

/-- Enclose the entire interval in a single gap of the chosen club. -/
private theorem enclose (hc : IsClub D) (hz : ⊥ ∈ D) (hs : D ⊆ insert ⊥ C)
    (t : OmegaOne → OmegaOne)
    (ht : ∀ i ∈ D, t i ∈ D ∧ i < t i)
    (h : Ioc a b ⊆ Cᶜ) : ∃ γ ∈ D, γ ≤ a ∧ b ≤ t γ := by
  let s := D ∩ Iic a
  have hn : s.Nonempty := ⟨⊥, hz, mem_Iic.mpr bot_le⟩
  have hbd : BddAbove s := ⟨a, fun _ hx ↦ hx.2⟩
  have hγ := hc.csSup_mem (show s ⊆ D from inter_subset_left) hn hbd
  refine ⟨_, hγ, csSup_le hn fun _ hx ↦ hx.2, ?_⟩
  by_contra! h'
  obtain ⟨hj, hlt⟩ := ht _ hγ
  have hgt : a < t (sSup s) := lt_of_not_ge fun h ↦ hlt.not_ge (le_csSup hbd ⟨hj, h⟩)
  exact h (show t (sSup s) ∈ Ioc a b from ⟨hgt, h'.le⟩)
    ((hs hj).resolve_left (bot_le.trans_lt hgt).ne')

variable {x : OmegaOne ↪ (ℕ → Bool)} {H U : ℕ → Set ℕ}

private def Active (A : OmegaOne → Set ℕ) (ξ t : OmegaOne → OmegaOne)
    (U : ℕ → Set ℕ) (E : Set OmegaOne) (k : ℕ) (γ : OmegaOne) : Prop :=
  ∃ i ∈ E, γ ≤ ξ i ∧ i ≤ t γ ∧ SelectsInterval A γ (t γ) (ξ i) i (U k)

/-- Read whether each test is active on this side and intersect with the test itself. -/
private theorem activate (hx : IsQSubset (range x)) (hb : ℵ₁ < boundingNumber)
    (ξ t : OmegaOne → OmegaOne) (U : ℕ → Set ℕ) (E : Set OmegaOne)
    (hr : ∀ γ ∈ D, ∀ n, ∀ᶠ m in atTop, m ∈ A (t γ) \ A γ → (m ∈ H n ↔ x γ n = true)) :
    ∃ V : ℕ → Set ℕ, ∀ γ ∈ D, ∀ k, ∀ᶠ m in atTop, m ∈ A (t γ) \ A γ →
      (m ∈ V k ↔ m ∈ U k ∧ Active A ξ t U E k γ) := by
  classical
  let X (γ) := if γ ∈ D then A (t γ) \ A γ else ∅
  have hr' (γ n) : ∀ᶠ m in atTop, m ∈ X γ → (m ∈ H n ↔ x γ n = true) := by
    by_cases h : γ ∈ D
    · simpa only [X, ite_eq_left h] using hr γ h n
    simp [X, h]
  choose V hv using fun k ↦ read hx hb H hr' (Active A ξ t U E k)
  refine ⟨fun k ↦ U k ∩ V k, fun γ hγ k ↦ ?_⟩
  filter_upwards [hv k γ] with m hm hy
  exact and_congr_right' (hm (by simpa only [X, ite_eq_left hγ] using hy))

/-- On the trace of a request, one test for that side eventually succeeds and
all tests up to that index for the opposite side eventually fail. -/
private theorem succeeds (hA : IsIncreasingOmega1Tower A) {ξ t : OmegaOne → OmegaOne}
    {E F : Set OmegaOne} {P N : ℕ → Set ℕ} (hc : IsClub D) (hz : ⊥ ∈ D)
    (hs : D ⊆ insert ⊥ C) (ht : ∀ γ ∈ D, t γ ∈ D ∧ γ < t γ)
    (hw : ∀ γ ∈ D, ∀ a b, γ ≤ a → a < b → b ≤ t γ → ∃ k, SelectsInterval A γ (t γ) a b (U k))
    (hp : ∀ γ ∈ D, ∀ k, ∀ᶠ m in atTop, m ∈ A (t γ) \ A γ →
      (m ∈ P k ↔ m ∈ U k ∧ Active A ξ t U E k γ))
    (hn : ∀ γ ∈ D, ∀ k, ∀ᶠ m in atTop, m ∈ A (t γ) \ A γ →
      (m ∈ N k ↔ m ∈ U k ∧ Active A ξ t U F k γ))
    (he : ∀ i ∈ E, ξ i < i ∧ Ioc (ξ i) i ⊆ Cᶜ)
    (hf : ∀ i ∈ F, ξ i < i ∧ Ioc (ξ i) i ⊆ Cᶜ)
    (hd : ∀ i ∈ E, ∀ j ∈ F, Disjoint (Ioc (ξ i) i) (Ioc (ξ j) j)) (i) (hi : i ∈ E) :
    ∃ k, ∀ᶠ m in atTop, m ∈ A i \ A (ξ i) → m ∈ P k ∧ ∀ l ≤ k, m ∉ N l := by
  obtain ⟨hi', hc'⟩ := he i hi
  obtain ⟨γ, hγ, ha, hb⟩ := enclose hc hz hs t ht hc'
  obtain ⟨k, hk⟩ := hw γ hγ _ _ ha hi' hb
  have hgap := trace_le hA ha hb
  have neg (l) : ∀ᶠ m in atTop, m ∈ A i \ A (ξ i) → m ∉ N l := by
    by_cases h : Active A ξ t U F l γ
    · obtain ⟨j, hj, -, -, hj'⟩ := h
      filter_upwards [hgap, hn γ hγ l, misses hA ha hi' hb (hf j hj).1 (hd i hi j hj) hj']
        with m hm hg hl hm'
      exact fun h ↦ hl hm' ((hg (hm hm')).mp h).1
    filter_upwards [hgap, hn γ hγ l] with m hm hg hm'
    exact fun hl ↦ h ((hg (hm hm')).mp hl).2
  refine ⟨k, ?_⟩
  filter_upwards [hgap, hp γ hγ k, hk.1,
    (eventually_all_finite (finite_Iic k)).mpr fun l _ ↦ neg l] with m hm hg hn' hl hm'
  exact ⟨(hg (hm hm')).mpr ⟨hn' hm', i, hi, ha, hb, hk⟩, fun l h ↦ hl l h hm'⟩

/-- Separate any two families of intervals avoiding the club, provided intervals
of opposite signs are disjoint. -/
theorem separate (hA : IsIncreasingOmega1Tower A) (hx : IsQSubset (range x))
    (hb : ℵ₁ < boundingNumber) (hc : IsClub D) (hz : ⊥ ∈ D) (hs : D ⊆ insert ⊥ C)
    (hu : ∀ γ ∈ D, ∀ δ ∈ D, γ < δ → (∀ ξ ∈ D, γ < ξ → ¬ξ < δ) →
      (∀ n, ∀ᶠ m in atTop, m ∈ A δ \ A γ → (m ∈ H n ↔ x γ n = true)) ∧
      ∀ a b, γ ≤ a → a < b → b ≤ δ → ∃ k, SelectsInterval A γ δ a b (U k))
    {ξ : OmegaOne → OmegaOne} {E F : Set OmegaOne}
    (he : ∀ i ∈ E, ξ i < i ∧ Ioc (ξ i) i ⊆ Cᶜ)
    (hf : ∀ i ∈ F, ξ i < i ∧ Ioc (ξ i) i ⊆ Cᶜ)
    (hd : ∀ i ∈ E, ∀ j ∈ F, Disjoint (Ioc (ξ i) i) (Ioc (ξ j) j)) :
    ∃ Z : Set ℕ, (∀ i ∈ E, ∀ᶠ m in atTop, m ∈ A i \ A (ξ i) → m ∈ Z) ∧
      ∀ i ∈ F, ∀ᶠ m in atTop, m ∈ A i \ A (ξ i) → m ∉ Z := by
  have next (γ : OmegaOne) : ∃ δ ∈ D, γ < δ ∧ ∀ ξ ∈ D, γ < ξ → ¬ξ < δ := by
    obtain ⟨β, hβ⟩ := exists_gt γ
    obtain ⟨i, hi, hi'⟩ := hc.isCofinal β
    have hn : {ξ | ξ ∈ D ∧ γ < ξ}.Nonempty := ⟨i, hi, hβ.trans_le hi'⟩
    obtain ⟨hd, hl⟩ := WellFounded.min_mem wellFounded_lt _ hn
    exact ⟨_, hd, hl, fun ξ hξ h ↦ WellFounded.not_lt_min wellFounded_lt _
      (show ξ ∈ {ξ | ξ ∈ D ∧ γ < ξ} from ⟨hξ, h⟩)⟩
  choose t ht hl hu' using next
  have hgap (γ) (_ : γ ∈ D) := And.intro (ht γ) (hl γ)
  have htest (γ) (hγ : γ ∈ D) := hu γ hγ _ (ht γ) (hl γ) (hu' γ)
  obtain ⟨P, hp⟩ := activate hx hb ξ t U E fun γ hγ ↦ (htest γ hγ).1
  obtain ⟨N, hn⟩ := activate hx hb ξ t U F fun γ hγ ↦ (htest γ hγ).1
  let Z := {m | ∃ k, m ∈ P k ∧ ∀ l ≤ k, m ∉ N l}
  refine ⟨Z, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨k, hk⟩ := succeeds hA hc hz hs hgap (fun γ hγ ↦ (htest γ hγ).2)
      hp hn he hf hd i hi
    exact hk.mono fun _ h hm ↦ ⟨k, h hm⟩
  · obtain ⟨k, hk⟩ := succeeds hA hc hz hs hgap (fun γ hγ ↦ (htest γ hγ).2)
      hn hp hf he (fun i hi j hj ↦ (hd j hj i hi).symm) i hi
    filter_upwards [hk] with m hm h
    rintro ⟨l, hl, hkl⟩
    rcases le_total l k with h' | h'
    · exact (hm h).2 l h' hl
    · exact hkl k h' (hm h).1

end TopologyByExample.LabelledTowers
