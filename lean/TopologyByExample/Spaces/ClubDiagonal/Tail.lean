/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClubDiagonal.Levels

/-!
# Final segments and separable parameters

After one fixed countable ordinal, every slice of a continuous
map with a separable parameter agrees with every later slice if
the target is Hausdorff with a Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ClubDiagonal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

open TopologicalSpace

variable {Y T : Type*} [TopologicalSpace Y] [TopologicalSpace T]

/-- Maps into spaces with Gδ diagonal are constant on a final segment. -/
theorem final_segment (f : Space G S.level → Y) (hf : Continuous f)
    (hd : IsGδ (diagonal Y)) :
    ∃ b : Index, ∀ x y : Space G S.level, b ≤ (x : Index) → b ≤ (y : Index) → f x = f y := by
  obtain ⟨y,hy⟩ := constant G S f hf hd
  obtain ⟨b,hb⟩ := exists_bound_of_countable (show
    ({x : Space G S.level | f x ≠ y} : Set Index).Countable from hy)
  have he (x : Space G S.level) (hx : b ≤ (x : Index)) : f x = y :=
    by_contra fun hn ↦ (show (x : Index) < b from hb hn).not_ge hx
  exact ⟨b,fun x z hx hz ↦ (he x hx).trans (he z hz).symm⟩

/-- With separable parameters and a Hausdorff target one fixed tail
works for all the parameters at once. -/
theorem stable_prod [SeparableSpace T] [T2Space Y]
    (f : Space G S.level × T → Y) (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ b : Index, ∀ x y : Space G S.level, b ≤ (x : Index) → b ≤ (y : Index) →
      ∀ t, f (x,t) = f (y,t) := by
  obtain ⟨D,hc,hD⟩ := exists_countable_dense T
  choose r hr using fun t : D ↦ final_segment G S _
    (hf.comp (continuous_id.prodMk (continuous_const (y := t.val)))) hd
  have := hc.to_subtype
  obtain ⟨b,hb⟩ := exists_bound_of_countable (countable_range r)
  refine ⟨b,fun x y hx hy t ↦ ?_⟩
  have he : IsClosed {t | f (x,t) = f (y,t)} :=
    isClosed_eq (hf.comp (continuous_const.prodMk continuous_id))
      (hf.comp (continuous_const.prodMk continuous_id))
  refine closure_minimal ?_ he (hD t)
  exact fun z hz ↦ hr ⟨z,hz⟩ x y ((hb (mem_range_self _)).le.trans hx)
    ((hb (mem_range_self _)).le.trans hy)

end TopologyByExample.ClubDiagonal
