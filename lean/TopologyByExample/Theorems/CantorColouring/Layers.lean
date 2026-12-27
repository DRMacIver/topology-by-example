/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Trace

/-!
# Assembling a colouring on the successive differences

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

variable {X L : Type} [TopologicalSpace X] [LinearOrder L] [WellFoundedLT L]

/-- It suffices that some cut contains uncountably many points of each copy, that
at each cut we can close a dense sequence inside the cut, and that at an earlier
union a dense sequence can be closed already at an earlier cut. -/
theorem of_layers (P : L → Set X) (hc : Captures univ (range P))
    (hs : ∀ i, Captures (P i) {P i})
    (he : ∀ i, Captures (⋃ j < i, P j) (P '' Iio i)) (hP : ∀ i, Splittable (P i)) :
    Splittable (univ : Set X) := by
  classical
  choose c h using hP
  let Q (x : X) := {i | x ∈ P i}
  let d (x : X) := if h : (Q x).Nonempty then c (wellFounded_lt.min (Q x) h) x else false
  have hd (i) (x : X) (hp : x ∈ P i) (hn : x ∉ ⋃ j < i, P j) : d x = c i x := by
    have hq : (Q x).Nonempty := ⟨i, hp⟩
    let j := wellFounded_lt.min (Q x) hq
    have hj : x ∈ P j := wellFounded_lt.min_mem _ hq
    have hij : i ≤ j := le_of_not_gt fun h ↦ hn (mem_iUnion₂.mpr ⟨j, h, hj⟩)
    have hji : j ≤ i := le_of_not_gt (wellFounded_lt.not_lt_min (Q x) hp)
    rw [show d x = c j x from dite_eq_left hq, hij.antisymm hji]
  refine ⟨d, fun f hf _ ↦ ?_⟩
  let T := {i | ¬ (f ⁻¹' P i).Countable}
  have hn : T.Nonempty := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hc.has_uncountable hf uncountable_cantor
    exact ⟨i, hi⟩
  let i := wellFounded_lt.min T hn
  have he' : (f ⁻¹' ⋃ j < i, P j).Countable := by
    by_contra he'
    obtain ⟨_, ⟨j, hj, rfl⟩, hu⟩ := (he i).has_uncountable hf he'
    exact wellFounded_lt.not_lt_min T hu hj
  obtain ⟨_, rfl, K, hk, hu, ht⟩ := (hs i).trace hf (wellFounded_lt.min_mem T hn)
  obtain ⟨g, hg, ha⟩ := avoid hk hu he'
  have hp (x) : f (g x) ∈ P i := ht (ha x).1
  obtain ⟨x, y, hxy⟩ := h i _ (hf.comp hg) (range_subset_iff.mpr hp)
  exact ⟨g x, g y, by rwa [hd i _ (hp x) (ha x).2, hd i _ (hp y) (ha y).2]⟩

end TopologyByExample.CantorColouring
