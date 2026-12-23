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

Fix a label. Every countable list of open sets has fixed membership on some set of
a proper filter escaping all bounded ranks within the fibre of that label. Apply this to the
rational cuts of a continuous real-valued function. Realcompactness would then give a
limit, although every point has a neighbourhood of bounded rank. The same argument applies to
every space receiving a continuous map from the scattered rank space through which the label
factors, as long as near points of the chosen label the map has bounded rank.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.Scatter

private def high (t : ℝ) : Filter Space where
  sets := {A | ∃ (M : Set Tag) (b : Rank), M.Countable ∧ ∀ x : Space, b < r x → h x = t →
    (∀ i ∈ M, Valid i → test i x = prediction t i) → x ∈ A}
  univ_sets := ⟨∅, Classical.arbitrary Rank, countable_empty, fun _ _ _ _ ↦ trivial⟩
  sets_of_superset := by
    rintro _ _ ⟨M, b, hM, h⟩ hsub
    exact ⟨M, b, hM, fun x hx hl ht ↦ hsub (h x hx hl ht)⟩
  inter_sets := by
    rintro _ _ ⟨M, b, hM, h⟩ ⟨N, c, hN, k⟩
    refine ⟨M ∪ N, max b c, hM.union hN, fun x hx hl ht ↦ ?_⟩
    exact ⟨h x (max_lt_iff.mp hx).1 hl fun i hi ↦ ht i (.inl hi),
      k x (max_lt_iff.mp hx).2 hl fun i hi ↦ ht i (.inr hi)⟩

private instance (t : ℝ) : NeBot (high t) := by
  refine ⟨fun he ↦ ?_⟩
  obtain ⟨M, b, hm, h⟩ := show (∅ : Set Space) ∈ high t by rw [he]; exact mem_bot
  obtain ⟨x, hx, hl, hh⟩ := realise_predictions t M hm b
  exact h x hx hl hh

private theorem predicts_open (U : Set Space) (hu : IsOpen U) :
    ∃ i : Tag, Valid i ∧ ∀ x : Space, x ∈ U ↔ test i x ≠ 0 := by
  classical
  obtain ⟨ξ, hξ⟩ := hu
  refine ⟨⟨ξ, U, none⟩, hξ, fun x ↦ ?_⟩
  change x ∈ U ↔ (if x ∈ U then _ else (0 : ℝ)) ≠ 0
  split_ifs <;> simp_all

private theorem high_real (t : ℝ) : RealConvergent (high t) := by
  intro f
  choose i hi he using fun q : ℚ ↦
    predicts_open _ (isOpen_lt f.continuous (continuous_const (y := (q : ℝ))))
  let S := {x : Space | ∀ q : ℚ, f x < (q : ℝ) ↔ prediction t (i q) ≠ 0}
  have hs : S ∈ high t := by
    refine ⟨range i, Classical.arbitrary Rank, countable_range _, fun x _ _ h q ↦ ?_⟩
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

/-- Every point has an open neighbourhood containing no point of larger rank. -/
public theorem isOpen_rank_le (a : Rank) : IsOpen {x : Space | r x ≤ a} := by
  classical
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨ξ, hξ⟩ := finalOpen_univ
  let i : Tag := ⟨ξ, univ, some x⟩
  have ht : test i x = 1 := ite_eq_left ⟨mem_univ x, .inl rfl⟩
  have hn : (0 : ℝ) < test i x := ht ▸ one_pos
  filter_upwards [(continuous_test i hξ).continuousAt.eventually_const_lt hn] with y hy
  by_contra hy'
  have hlt : r x < r y := hx.trans_lt (not_le.mp hy')
  have hne : (y : X) ≠ x := fun e ↦ hlt.ne (congrArg r e.symm)
  exact hy.ne' (ite_eq_right fun h ↦ h.2.elim hne fun h ↦ hlt.not_gt h.1)

/-- A space is not realcompact if it receives a continuous map from the scattered rank space
through which the label factors, and every point over some fixed label has a neighbourhood whose
preimage has bounded rank. -/
public theorem not_realcompact_of_label {Y : Type*} [TopologicalSpace Y] {q : Space → Y}
    (hq : Continuous q) {f : Y → ℝ} (hf : Continuous f) (hfq : ∀ x, f (q x) = h x) (t : ℝ)
    (hb : ∀ y, f y = t → ∃ a : Rank, ∀ᶠ z in 𝓝 y, ∀ x, q x = z → r x ≤ a) :
    ¬ RealcompactSpace Y := by
  intro hY
  obtain ⟨y, hy⟩ := (high_real t).exists_tendsto_of_realcompactSpace hq
  have hl : ∀ᶠ x : Space in high t, h x = t :=
    ⟨∅, Classical.arbitrary Rank, countable_empty, fun _ _ hx _ ↦ hx⟩
  have hy' : f y = t := tendsto_nhds_unique ((hf.tendsto y).comp hy)
    (tendsto_nhds_of_eventually_eq (hl.mono fun x hx ↦ (hfq x).trans hx))
  obtain ⟨a, ha⟩ := hb y hy'
  have hs : ∀ᶠ x : Space in high t, a < r x :=
    ⟨∅, a, countable_empty, fun _ hx _ _ ↦ hx⟩
  obtain ⟨x, hx, hx'⟩ := ((hy.eventually ha).and hs).exists
  exact hx'.not_ge (hx x rfl)

/-- The scattered rank space is not realcompact. -/
public theorem not_realcompact : ¬ RealcompactSpace Space :=
  not_realcompact_of_label (q := id) continuous_id continuous_h (fun _ ↦ rfl) 0 fun y _ ↦
    ⟨r y, Filter.mem_of_superset ((isOpen_rank_le (r y)).mem_nhds (le_refl (r y)))
      fun _ hz _ he ↦ (congrArg r he).trans_le hz⟩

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
