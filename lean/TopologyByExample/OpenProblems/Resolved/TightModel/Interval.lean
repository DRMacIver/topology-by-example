/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Combine

/-!
# Inserting a block of lower labels

Two lists have matching initial segments. Above the matching part
one lies strictly below a distinguished height on the other. A
single family of neighbourhood implications gives a common extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Deck

variable (D : Deck V) {x y z l a b e f i j k p q r w u v α β δ γ : ZFSet.{u}}

/-- The entries of p up to the cut are retained in q. -/
def Initial (p q α : ZFSet.{u}) :=
  ∀ x ∈ p, D.ht x ⊆ α → ∃ y ∈ q, D.label y = D.label x

/-- Every test inherited by an insertion between the cut and the
distinguished entry in the old list. -/
def Accepts (q d i : ZFSet.{u}) :=
  ∀ a ∈ q, ∀ e ∈ q, D.ht e ⊆ D.ht a → D.ht d ⊆ D.ht e → D.Pass a e d → D.Pass a e i

/-- Heights are ordinals. -/
theorem ordinal (hx : x ∈ D.X) : (D.ht x).IsOrdinal :=
  isOrdinal_aleph1In.mem (D.countable _ hx)

/-- Heights strictly below a given one are bounded by it. -/
theorem ht_sub (hy : y ∈ D.X) (h : D.ht x ∈ D.ht y) : D.ht x ⊆ D.ht y :=
  (D.ordinal hy).subset_of_mem h

/-- An entry outside an initial segment of q must be at least as high as d. -/
def Gap (q d α : ZFSet.{u}) := ∀ x ∈ q, D.ht x ⊆ α ∨ D.ht d ⊆ D.ht x

/-- Insertions affect just one interval of the old list. -/
theorem tracks_gap (hq : q ∈ D.lists) (hd : x ∈ q)
    (hg : D.Gap q x α) (hk : D.Initial p q α)
    (hl : ∀ i ∈ p, D.ht i ∈ D.ht x)
    (ha : ∀ i ∈ p, ¬ D.ht i ⊆ α → D.Accepts q x i) : D.Tracks (p ∪ q) q := by
  intro a ha' e he hea i hi hie hn
  rcases ZFSet.mem_union.mp hi with hi | hi
  · by_cases h : D.ht i ⊆ α
    · obtain ⟨j, hj, hji⟩ := hk i hi h
      exact D.copy hji hj hie hn
    rcases hg e he with h' | h'
    · exact (h (fun _ hz ↦ h' (hie hz))).elim
    exact ⟨x, hd, D.ht_sub (D.entry hq hd) (hl i hi), h',
      fun hh ↦ hn (ha i hi h a ha' e he hea h' hh)⟩
  exact D.copy rfl hi hie hn

/-- In the other direction, all extra heights are above the lower list. -/
theorem tracks_end (hg : D.Gap q x α) (hk : D.Initial q p α)
    (hl : ∀ i ∈ p, D.ht i ∈ D.ht x) : D.Tracks (p ∪ q) p := by
  intro a _ e he _ i hi hie hn
  rcases ZFSet.mem_union.mp hi with hi | hi
  · exact D.copy rfl hi hie hn
  rcases hg _ hi with h | h
  · obtain ⟨j, hj, hji⟩ := hk i hi h
    exact D.copy hji hj hie hn
  exact (ZFSet.mem_irrefl _ (hie (h (hl e he)))).elim

/-- A common strengthening from a block inside the gap. -/
theorem amalgamate (hp : p ∈ D.lists) (hq : q ∈ D.lists) (hd : x ∈ q)
    (hg : D.Gap q x α) (hk : D.Initial p q α) (hk' : D.Initial q p α)
    (hl : ∀ i ∈ p, D.ht i ∈ D.ht x) (hf : ∀ i ∈ p, D.Fits i q)
    (ha : ∀ i ∈ p, ¬ D.ht i ⊆ α → D.Accepts q x i) :
    D.poset.Le (p ∪ q) p ∧ D.poset.Le (p ∪ q) q := by
  have hu := D.union_list hp hq hf
  exact ⟨D.le_of_sub hu hp (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (D.tracks_end hg hk' hl),
    D.le_of_sub hu hq (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (D.tracks_gap hq hd hg hk hl ha)⟩

end Deck

end TopologyByExample.Forcing.LevelSelection
