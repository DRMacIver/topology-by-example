/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DoubleLimit.Grid
import Mathlib.Tactic

/-!
# Binary tests exclude nontrivial convergent sequences

Singleton tests let us extract pairwise disjoint supports from any
putative nontrivial null sequence. Mark one entry in each. There is
a set of marks meeting infinitely many supports which is either on one
row or finite on each row. Its indicator is an allowed test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubleLimit

private theorem thin (p : ℕ → Grid) : ∃ A ⊆ range p, (∀ᶠ q in rows, q ∉ A) ∧
    ∃ᶠ n in atTop, p n ∈ A := by
  by_cases h : ∃ i, ∃ᶠ n in atTop, (p n).1 = i
  · obtain ⟨i, hi⟩ := h
    refine ⟨{q | q.1 = i} ∩ range p, inter_subset_right, ?_,
      hi.mono (fun n hn ↦ ⟨hn, mem_range_self n⟩)⟩
    rw [rows, eventually_curry_iff]
    filter_upwards [eventually_gt_atTop i] with j hj
    exact Eventually.of_forall fun k hk ↦ hj.ne hk.1.symm
  refine ⟨range p, Subset.rfl, ?_, (Eventually.of_forall fun n ↦ mem_range_self n).frequently⟩
  rw [rows, eventually_curry_iff]
  refine Eventually.of_forall fun i ↦ ?_
  obtain ⟨N, hn⟩ := eventually_atTop.mp (not_frequently.mp (fun h' ↦ h ⟨i, h'⟩))
  obtain ⟨b, hb⟩ := ((finite_Iio N).image (fun n ↦ (p n).2)).bddAbove
  filter_upwards [eventually_gt_atTop b] with j hj
  rintro ⟨n, e⟩
  have hn' : n < N := lt_of_not_ge fun hge ↦ hn n hge (congrArg Prod.fst e)
  exact hj.not_ge (hb ⟨n, hn', congrArg Prod.snd e⟩)

private theorem eventually_eq_nhds (x : ZMod 2) : ∀ᶠ z in 𝓝 x, z = x :=
  (isOpen_discrete {x}).mem_nhds rfl

private theorem disjoint_subsequence (v : ℕ → G) (h : Tendsto v atTop (𝓝 1))
    (hn : ∃ᶠ n in atTop, v n ≠ 1) :
    ∃ u : ℕ → ℕ, StrictMono u ∧ (∀ n, v (u n) ≠ 1) ∧
      ∀ i j, i ≠ j → Disjoint (v (u i)).toAdd.support (v (u j)).toAdd.support := by
  have hs (p : Grid) : ∀ᶠ n in atTop, p ∉ (v n).toAdd.support := by
    have ht := tendsto_pi_nhds.mp ((embedding.continuous.tendsto _).comp h) (singleton p)
    filter_upwards [ht.eventually (eventually_eq_nhds _)] with n he
    simpa only [Function.comp_apply, embed, eval_singleton, toAdd_one, Finsupp.zero_apply,
      Finsupp.mem_support_iff, not_not] using he
  have hd (i : ℕ) : ∀ᶠ j in atTop,
      i < j ∧ Disjoint (v i).toAdd.support (v j).toAdd.support := by
    filter_upwards [eventually_gt_atTop i, (eventually_all_finset (v i).toAdd.support).mpr
      (fun p _ ↦ hs p)] with j hij he
    exact ⟨hij, Finset.disjoint_left.mpr he⟩
  have hs' (t : Set ℕ) (ht : t.Finite) : ∃ j, v j ≠ 1 ∧
      ∀ i ∈ t, i < j ∧ Disjoint (v i).toAdd.support (v j).toAdd.support :=
    (hn.and_eventually ((eventually_all_finite ht).mpr fun i _ ↦ hd i)).exists
  obtain ⟨u, hu⟩ := seq_of_forall_finite_exists hs'
  have he {i j : ℕ} (hij : i < j) := (hu j).2 (u i) ⟨i, hij, rfl⟩
  refine ⟨u, fun _ _ hij ↦ (he hij).1, fun n ↦ (hu n).1, fun i j hij ↦ ?_⟩
  exact hij.lt_or_gt.elim (fun h' ↦ (he h').2) (fun h' ↦ (he h').2.symm)

theorem null_eventually (v : ℕ → G) (h : Tendsto v atTop (𝓝 1)) :
    ∀ᶠ n in atTop, v n = 1 := by
  classical
  by_contra hn
  obtain ⟨u, hu, hv, hd⟩ := disjoint_subsequence v h (fun he ↦ hn (he.mono fun _ ↦ not_not.mp))
  let w (i : ℕ) := (v (u i)).toAdd
  have hw (i) : (w i).support.Nonempty :=
    Finsupp.support_nonempty_iff.mpr (show w i ≠ 0 from hv i)
  choose p hp using hw
  obtain ⟨A, ha, ht, hf⟩ := thin p
  let t : Test := ⟨fun q ↦ if q ∈ A then 1 else 0, 0,
    ht.mono fun _ hq ↦ ite_eq_right hq⟩
  have he (i) (hi : p i ∈ A) : eval (w i) t ≠ 0 := by
    rw [eval_sum, Finset.sum_eq_single_of_mem (p i) (hp i)]
    · simpa [t, hi] using (Finsupp.mem_support_iff.mp (hp i))
    intro q hq hne
    have hqa : q ∉ A := by
      intro hq'
      obtain ⟨j, rfl⟩ := ha hq'
      exact Finset.disjoint_left.mp (hd i j (fun e ↦ hne (congrArg p e.symm))) hq (hp j)
    simp [t, hqa]
  have ht' := tendsto_pi_nhds.mp
    ((embedding.continuous.tendsto _).comp (h.comp hu.tendsto_atTop)) t
  obtain ⟨i, hi, e⟩ := (hf.and_eventually (ht'.eventually (eventually_eq_nhds _))).exists
  apply he i hi
  simpa only [Function.comp_apply, embed, toAdd_one, map_zero, Pi.zero_apply] using e

end TopologyByExample.OpenProblems.Resolved.DoubleLimit
