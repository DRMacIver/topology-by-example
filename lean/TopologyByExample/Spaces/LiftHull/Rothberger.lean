/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Examples
import TopologyByExample.Spaces.LiftHull.Small
import TopologyByExample.Operators.CocountableExtensionGames
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.CoverGames

/-!
# The lift space is neither σ-compact nor Rothberger

Compact subsets of the lift space are countable, but the space is uncountable. Index an infinite
set of leaves at one height by the finite binary strings. Its hull is closed, and testing the hulls
of the sets of strings with a given entry maps it continuously onto the Cantor space. As the Cantor
space is not Rothberger, the lift space is not Rothberger.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.LiftHull

/-- The lift space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Point := fun _ ↦ not_countable <|
  countable_univ_iff.mp <| iUnion_compactCovering Point ▸
    countable_iUnion fun n ↦ compact_countable (isCompact_compactCovering Point n)

/-- The height of the leaves. -/
private def low : Height := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The height of the lifts. -/
private def high : Height := ⟨3 / 4, by norm_num, by norm_num⟩

/-- Leaves indexed by finite binary strings. -/
private def tip (l : List Bool) : Point := .leaf low (Encodable.encode l)

private theorem tip_injective : Function.Injective tip := fun a b h ↦ by
  have := (Point.leaf.inj h).2
  exact Encodable.encode_injective (by exact_mod_cast this)

/-- The generator consisting of all these leaves. -/
private def tips : Gen where
  carrier := range tip
  level := low.val
  down := false
  infinite := infinite_range_of_injective tip_injective
  countable := countable_range tip
  limit V hV := by
    refine finite_empty.subset ?_
    rintro _ ⟨⟨l, rfl⟩, h⟩
    exact h (mem_of_mem_nhds hV)
  side := by
    rintro _ ⟨l, rfl⟩
    exact le_rfl

/-- The strings whose entry at `k` is true. -/
private def part (k : ℕ) : Set Point := tip '' {l | l[k]? = some true}

private theorem tips_mem : tips ∈ maximalFamily.member := maximalFamily.ok.up _ rfl

private theorem part_subset (k : ℕ) : part k ⊆ tips.carrier := image_subset_range _ _

private theorem disjoint_part (k : ℕ) : Disjoint (hull (part k)) (hull (tips.carrier \ part k)) :=
  disjoint_hull_of_disjoint (maximalFamily.ok.self _ tips_mem) (part_subset k) sdiff_subset
    disjoint_sdiff_right

private theorem mem_or (k : ℕ) {x : Point} (hx : x ∈ hull tips.carrier) :
    x ∈ hull (part k) ∨ x ∈ hull (tips.carrier \ part k) := by
  rwa [← mem_union, ← hull_union, union_sdiff_cancel (part_subset k)]

open scoped Classical in
/-- Record which parts carry a point of the hull. -/
private def test (x : hull tips.carrier) (k : ℕ) : Bool := decide (x.val ∈ hull (part k))

private theorem continuous_test : Continuous test := by
  refine continuous_pi fun k ↦ (continuous_bool_rng true).mpr ?_
  have he : (fun x ↦ test x k) ⁻¹' {true} = Subtype.val ⁻¹' hull (part k) := by
    ext x
    simp [test]
  rw [he]
  refine ⟨(closed_hull_subset tips_mem (part_subset k)).preimage continuous_subtypeVal, ?_⟩
  have hc : (Subtype.val ⁻¹' hull (part k) : Set (hull tips.carrier)) =
      (Subtype.val ⁻¹' hull (tips.carrier \ part k))ᶜ := by
    ext x
    exact ⟨fun h h' ↦ disjoint_left.mp (disjoint_part k) h h', (mem_or k x.property).resolve_right⟩
  rw [hc]
  exact ((closed_hull_subset tips_mem sdiff_subset).preimage continuous_subtypeVal).isOpen_compl

/-- The lift along the initial segments of a branch. -/
private def limit (s : ℕ → Bool) : Point :=
  .node high 0 (fun n ↦ tip (List.ofFn fun i : Fin n ↦ s i)) (hyperfilter ℕ)

private theorem limit_mem {s : ℕ → Bool} {S : Set Point}
    (h : ∀ᶠ n in atTop, tip (List.ofFn fun i : Fin n ↦ s i) ∈ S) : limit s ∈ hull S := by
  refine mem_hull.mpr (.inr ⟨⟨fun m n h ↦ ?_, hyperfilter_le_cofinite, 5 / 8, ?_, ?_⟩, ?_⟩)
  · simpa using congrArg List.length (tip_injective h)
  · norm_num [high]
  · refine univ_mem' fun n ↦ ?_
    change ((low.val : ℚ) : ℝ) < 5 / 8
    norm_num [low]
  · exact hyperfilter_le_cofinite (Nat.cofinite_eq_atTop ▸ h.mono fun n hn ↦ subset_hull _ hn)

open scoped Classical in
private theorem surjective_test : Function.Surjective test := by
  refine fun s ↦ ⟨⟨limit s, limit_mem (.of_forall fun n ↦ mem_range_self _)⟩, funext fun k ↦ ?_⟩
  have hk (n : ℕ) (hn : k < n) : (List.ofFn fun i : Fin n ↦ s i)[k]? = some (s k) := by
    simp [hn]
  cases hs : s k with
  | true =>
    exact decide_eq_true (limit_mem <| (eventually_gt_atTop k).mono fun n hn ↦
      mem_image_of_mem tip ((hk n hn).trans (congrArg some hs)))
  | false =>
    refine decide_eq_false fun h ↦ disjoint_left.mp (disjoint_part k) h ?_
    refine limit_mem <| (eventually_gt_atTop k).mono fun n hn ↦ ⟨mem_range_self _, ?_⟩
    rintro ⟨l, hl, he⟩
    obtain rfl := tip_injective he
    simpa [hs] using (hk n hn).symm.trans hl

/-- The lift space is not Rothberger. -/
theorem not_rothberger : ¬CoverGames.Wins .point .one .sequence Point := fun h ↦
  cantor_not_rothberger <| SatX3.wins_of_surjective continuous_test surjective_test
    (h.of_isClosedEmbedding (closed_hull tips_mem).isClosedEmbedding_subtypeVal)

end TopologyByExample.LiftHull
