/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OstaszewskiCardinals
public import TopologyByExample.Spaces.OstaszewskiUltranormal
public import TopologyByExample.Theorems.ChartOrdinal.Images
public import TopologyByExample.Theorems.ChartOrdinal.Roots

/-!
# Continuous real functions and the diagonal of Ostaszewski's space

The closed-set dichotomy forces uncountable closed sets to
intersect. This controls the images of continuous real functions
and prevents the conjunction of a small diagonal and strong
collectionwise normality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem original_uncountable : ¬ Countable (OstaszewskiSpace h) :=
  fun _ ↦ Ostaszewski.not_lindelof h inferInstance

theorem original_intersection : ChartOrdinal.ClosedIntersection (OstaszewskiSpace h) := by
  intro A B ha hb hA hB
  have hc := (closed_dichotomy h ha).resolve_left fun h ↦ hA h.1
  have hd := (closed_dichotomy h hb).resolve_left fun h ↦ hB h.1
  by_contra hn
  apply original_uncountable h
  refine countable_univ_iff.mp ((hc.union hd).mono fun x _ ↦ ?_)
  exact or_iff_not_imp_left.mpr fun hx hxb ↦ hn ⟨x, not_not.mp hx, hxb⟩

theorem original_countable : FunctionallyCountable (OstaszewskiSpace h) := by
  have : Uncountable (OstaszewskiSpace h) := not_countable_iff.mp (original_uncountable h)
  exact (original_intersection h).functionally_countable

theorem original_diagonal : ¬ (SmallDiagonal (OstaszewskiSpace h) ∧
    StronglyCollectionwiseNormalSpace (OstaszewskiSpace h)) := by
  rintro ⟨hd, _⟩
  exact original_uncountable h ((original_intersection h).countable_of_roots hd)

end Example

end TopologyByExample.HalfLineBridges
