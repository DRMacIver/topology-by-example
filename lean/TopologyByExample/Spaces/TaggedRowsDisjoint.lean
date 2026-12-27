/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsSupport
public import TopologyByExample.Spaces.TaggedRowsClip

/-!
# Separating the tails of an uncountable family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


variable [Nonempty I]

theorem apart {x y : A.Space} (h : Disjoint (A.tags x) (A.tags y)) :
    ∃ b, ∀ i, b ≤ i → Sum.inl i ∈ x.val → Sum.inl i ∉ y.val := by
  obtain ⟨c, hc⟩ := A.tail x
  obtain ⟨b, hb⟩ := eventually_atTop.1
    ((A.tags_finite x).eventually_all.mpr fun d _ ↦ A.along y d)
  refine ⟨max b c, fun i hi hx hy ↦ ?_⟩
  obtain ⟨d, hd, he⟩ := hc _ ((le_max_right _ _).trans hi) hx
  exact Set.disjoint_left.mp h hd
    ((hb _ ((le_max_left _ _).trans hi) _ hd he).mp hy)

theorem simultaneous (hl : OrdinalTail.Long I) (x : OmegaOne → A.Space)
    (h : Pairwise (fun i j ↦ Disjoint (A.tags (x i)) (A.tags (x j)))) (b : I) :
    ∃ c, b ≤ c ∧ Pairwise (fun i j ↦ Disjoint
      ((x i).val \ mask D c) ((x j).val \ mask D c)) := by
  have aux (i j : OmegaOne) : ∃ a, i ≠ j → ∀ t, a ≤ t →
      Sum.inl t ∈ (x i).val → Sum.inl t ∉ (x j).val := by
    by_cases he : i = j
    · exact ⟨b, fun hn ↦ (hn he).elim⟩
    obtain ⟨a, ha⟩ := A.apart (h he)
    exact ⟨a, fun _ ↦ ha⟩
  choose a ha using aux
  choose p hp using fun i ↦ hl.bound (a i)
  obtain ⟨q, hq⟩ := hl.bound p
  refine ⟨max b q, le_max_left _ _, fun i j hij ↦ Set.disjoint_left.mpr ?_⟩
  rintro (t | d) hx hy
  · have ht := le_of_not_gt (mt mask_inl.mpr hx.2)
    exact ha i j hij t (((hp i j).trans (hq i)).le.trans
      ((le_max_right b q).trans ht)) hx.1 hy.1
  exact Set.disjoint_left.mp (h hij) hx.1 hy.1

end Data

end TopologyByExample.TaggedRows
