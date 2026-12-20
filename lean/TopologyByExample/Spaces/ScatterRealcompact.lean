/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterSpace
public import TopologyByExample.Theorems.ParacompactRealcompactness
public import TopologyByExample.Theorems.LeafBundle024
import TopologyByExample.Spaces.ScatterRealisation

/-!
# Failure of realcompactness in the scattered rank space

Every countable list of open sets has fixed membership on some set of
a proper filter escaping all bounded ranks. Apply this to the rational cuts
of a continuous real-valued function. Realcompactness would then give a
limit, although every point has a neighbourhood of bounded rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.Scatter

private def high : Filter Space where
  sets := {A | ∃ (M : Set Tag) (b : Rank), M.Countable ∧
    ∀ x : Space, b < r x → (∀ i ∈ M, Valid i → test i x = prediction i) → x ∈ A}
  univ_sets := ⟨∅, Classical.arbitrary Rank, countable_empty, fun _ _ _ ↦ trivial⟩
  sets_of_superset := by
    rintro _ _ ⟨M, b, hM, h⟩ hsub
    exact ⟨M, b, hM, fun x hx ht ↦ hsub (h x hx ht)⟩
  inter_sets := by
    rintro _ _ ⟨M, b, hM, h⟩ ⟨N, c, hN, k⟩
    refine ⟨M ∪ N, max b c, hM.union hN, fun x hx ht ↦ ?_⟩
    exact ⟨h x (max_lt_iff.mp hx).1 fun i hi ↦ ht i (.inl hi),
      k x (max_lt_iff.mp hx).2 fun i hi ↦ ht i (.inr hi)⟩

private instance : NeBot high := by
  refine ⟨fun he ↦ ?_⟩
  obtain ⟨M, b, hm, h⟩ := show (∅ : Set Space) ∈ high by rw [he]; exact mem_bot
  obtain ⟨x, hx, _, hh⟩ := realise_predictions M hm b
  exact h x hx hh

private theorem predicts_open (U : Set Space) (hu : IsOpen U) :
    ∃ i : Tag, Valid i ∧ ∀ x : Space, x ∈ U ↔ test i x ≠ 0 := by
  classical
  obtain ⟨ξ, hξ⟩ := hu
  refine ⟨⟨ξ, U, none⟩, hξ, fun x ↦ ?_⟩
  change x ∈ U ↔ (if x ∈ U then _ else (0 : ℝ)) ≠ 0
  split_ifs <;> simp_all

private theorem high_real : RealConvergent high := by
  intro f
  choose i hi he using fun q : ℚ ↦
    predicts_open _ (isOpen_lt f.continuous (continuous_const (y := (q : ℝ))))
  let S := {x : Space | ∀ q : ℚ, f x < (q : ℝ) ↔ prediction (i q) ≠ 0}
  have hs : S ∈ high := by
    refine ⟨range i, Classical.arbitrary Rank, countable_range _, fun x _ h q ↦ ?_⟩
    rw [← h (i q) (mem_range_self q) (hi q)]
    exact he q x
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
  refine ⟨f x, tendsto_nhds_of_eventually_eq ?_⟩
  filter_upwards [hs] with y hy
  apply le_antisymm <;> by_contra! h
  · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    exact hq'.not_ge ((hy q).mpr ((hx q).mp hq)).le
  · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
    exact hq'.not_ge ((hx q).mpr ((hy q).mp hq)).le

/-- The scattered rank space is not realcompact. -/
public theorem not_realcompact : ¬ RealcompactSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := high_real.exists_tendsto_of_realcompactSpace continuous_id
  obtain ⟨ξ, hξ⟩ := finalOpen_univ
  let i : Tag := ⟨ξ, univ, some x⟩
  have ht := ((continuous_test i hξ).tendsto x).comp hx
  have hs : ∀ᶠ y : Space in high, r x < r y :=
    ⟨∅, r x, countable_empty, fun _ hy _ ↦ hy⟩
  have hz : Tendsto (fun y : Space ↦ test i y) high (𝓝 0) := by
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [hs] with y hy
    have hne : (y : X) ≠ x := fun e ↦ hy.ne (congrArg r e.symm)
    simp only [test, i]
    split
    · rename_i hh
      exact (hy.not_gt ((hh.2.resolve_left hne).1)).elim
    · rfl
  have heq : test i x = 0 := tendsto_nhds_unique ht hz
  simp only [test, i] at heq
  split at heq
  · exact one_ne_zero heq
  · rename_i hn
    exact hn ⟨mem_univ _, Or.inl rfl⟩

/-- The same space also fails Dieudonné completeness, since its size is at most continuum. -/
public theorem not_dieudonne : ¬ DieudonneCompleteSpace Space := by
  have : BelowMeasurable Space := BelowMeasurable.two_continuum (mk_X_le.trans (cantor _).le)
  exact fun _ ↦ not_realcompact PiReal4.real_of_complete

/-- The real labels give the lower bound matching the cardinality of all triples. -/
public theorem cardinality : #Space = 𝔠 := by
  refine le_antisymm mk_X_le ?_
  rw [← mk_real]
  exact mk_le_of_injective (f := fun t : ℝ ↦
    (⟨Classical.arbitrary Rank, t, 0⟩ : X)) fun _ _ h ↦ congrArg Scatter.h h

/-- Distinct labels give distinct points. -/
public theorem nontrivial : Nontrivial Space :=
  ⟨⟨(Classical.arbitrary Rank, 0, 0), (Classical.arbitrary Rank, 1, 0),
    fun he ↦ zero_ne_one (congrArg h he)⟩⟩

end TopologyByExample.Scatter
