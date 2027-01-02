/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPairedFour
public import TopologyByExample.Theorems.AlphaPairColor
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# A non-Ramsey colouring at every point in the fourth gap

Index a disjoint obstruction to α₃ by pairs of naturals. Every infinite
set contains a divergent paired diagonal. At an α₄ point every infinite
set also contains a convergent one. In particular the colour class of
convergent diagonals lacks the Baire property in the Ellentuck topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- Failure of α₃ produces a matrix with distinct entries, convergent
rows and no convergent triangle. -/
theorem no_triangle_of_not_three (hn : ¬ Selects .three x) :
    ∃ s : ℕ → ℕ → X, Injective (uncurry s) ∧ (∀ i, Tendsto (s i) atTop (𝓝 x)) ∧
      ∀ M : Set ℕ, M.Infinite → ¬ Triangle x s M := by
  rw [selects_iff_disjoint] at hn
  push Not at hn
  obtain ⟨S, hs, hd, hb⟩ := hn
  choose s hi hm ht using fun i ↦ tendsto_of_infinite (hs i).2.2 (hs i).2.1
  refine ⟨s, ?_, ht, fun M hM he ↦ ?_⟩
  · rintro ⟨i, j⟩ ⟨k, l⟩ (h : s i j = s k l)
    have hik : i = k := by
      by_contra hn
      exact disjoint_left.mp (hd hn) (hm i j) (h.symm ▸ hm k l)
    subst k
    exact Prod.ext rfl (hi i h)
  let A := ⋃ i ∈ M, s i '' (M \ Iic i)
  refine hb A ?_ (hM.mono ?_)
  · intro V hV
    obtain ⟨k, hk⟩ := he V hV
    refine ((finite_Iic k).biUnion fun i _ ↦ (hs i).2.2 V hV).subset ?_
    rintro v ⟨hv, hn⟩
    obtain ⟨i, ha, j, hj, rfl⟩ := mem_iUnion₂.mp hv
    exact mem_iUnion₂.mpr ⟨i, le_of_not_gt fun h ↦ hn (hk i ha j hj.1 h
      (lt_of_not_ge hj.2)), hm i j, hn⟩
  intro i h
  refine ((hM.sdiff (finite_Iic i)).image (hi i).injOn).mono ?_
  rintro _ ⟨j, hj, rfl⟩
  exact ⟨hm i j, mem_iUnion₂.mpr ⟨i, h, j, hj, rfl⟩⟩

/-- The fourth gap gives a natural colouring with both colours on every
infinite restriction. Even Baire measurability for the finer Ellentuck
topology fails. -/
theorem Selects.fourth_gap (h : Selects .four x) (hn : ¬ Selects .three x) :
    ∃ s : ℕ → ℕ → X, Injective (uncurry s) ∧ (∀ i, Tendsto (s i) atTop (𝓝 x)) ∧
      ¬ BaireMeasurableSet (pairColor x s) ∧ ∀ M : Set ℕ, M.Infinite →
        (∃ t, StrictMono t ∧ range t ⊆ M ∧ Tendsto (paired s t) atTop (𝓝 x)) ∧
        ∃ t, StrictMono t ∧ range t ⊆ M ∧ ¬ Tendsto (paired s t) atTop (𝓝 x) := by
  obtain ⟨s, hi, hs, hb⟩ := no_triangle_of_not_three hn
  refine ⟨s, hi, hs, fun hc ↦ ?_, fun M hm ↦ ⟨h.exists_paired hs M hm, bad_pairs (hb M hm)⟩⟩
  obtain ⟨M, -, hm, ht⟩ := triangle_of_baireMeasurableSet hc (h.exists_paired hs)
    (A := univ) infinite_univ
  exact hb M hm ht

/-- Regularity need only be checked on matrices of distinct points. -/
theorem Selects.three_of_pairColor (h : Selects .four x)
    (hb : ∀ s : ℕ → ℕ → X, Injective (uncurry s) → (∀ i, Tendsto (s i) atTop (𝓝 x)) →
      BaireMeasurableSet (pairColor x s)) : Selects .three x := by
  by_contra hn
  obtain ⟨s, hi, hs, hc, -⟩ := h.fourth_gap hn
  exact hc (hb s hi hs)

end TopologyByExample.Alpha
