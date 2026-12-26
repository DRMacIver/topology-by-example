/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableCoreProfile
import all TopologyByExample.Spaces.SparseTwin023
import TopologyByExample.Theorems.InjectiveChoice
import Mathlib.Topology.Sequences

/-!
# Selections from different branches of the countable branch space

The labels on a branch encode successively longer initial segments of its index.
A convergent subsequence of the indices in the binary cube allows one to select
tails whose labels eventually miss all the labels of each fixed branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableCoreExample

private theorem code_separation {k : ℕ → Index} (hi : Function.Injective k) :
    ∃ (f : ℕ → ℕ) (p : ℕ → ℕ), StrictMono f ∧
      ∀ l : Index, ∀ᶠ i in atTop, ∀ m ≥ p i, ∀ n, code (k (f i)) m ≠ code l n := by
  classical
  let c (l : Index) (x : Point) := decide (x ∈ l.carrier)
  have hinj : Function.Injective c := by
    intro l l' h
    have hcar : l.carrier = l'.carrier := by
      ext x
      simpa [c] using congrFun h x
    cases l
    cases l'
    congr
  obtain ⟨z, f, hf, hz⟩ := CompactSpace.tendsto_subseq fun i ↦ c (k i)
  have hcoord (x : Point) : ∀ᶠ i in atTop, c (k (f i)) x = z x :=
    (tendsto_pi_nhds.mp hz x).eventually (isOpen_discrete {z x} |>.mem_nhds rfl)
  have hdiff : ∀ᶠ i in atTop, c (k (f i)) ≠ z := by
    by_cases he : ∃ j, c (k (f j)) = z
    · obtain ⟨j, rfl⟩ := he
      filter_upwards [eventually_gt_atTop j] with i hi'
      exact fun e ↦ hi'.ne' (hf.injective (hi (hinj e)))
    · exact Eventually.of_forall fun i e ↦ he ⟨i, e⟩
  choose! x hx using fun i (h : c (k (f i)) ≠ z) ↦ Function.ne_iff.mp h
  refine ⟨f, fun i ↦ max i (idx (x i) + 1), hf, fun l ↦ ?_⟩
  have agree {i m n} (he : code (k (f i)) m = code l n) (y : Point) (hy : idx y < m) :
      c (k (f i)) y = c l y := by
    obtain ⟨rfl, hs⟩ := code_eq he
    simp only [c, ← prefix_mem _ _ hy, hs]
  by_cases he : c l = z
  · filter_upwards [hdiff] with i hi'
    intro m hm n hmn
    exact hx i hi' ((agree hmn (x i) ((le_max_right _ _).trans hm)).trans (congrFun he _))
  obtain ⟨y, hy⟩ := Function.ne_iff.mp he
  filter_upwards [hcoord y, eventually_gt_atTop (idx y)] with i hi' hy'
  intro m hm n hmn
  exact hy ((agree hmn y (hy'.trans_le ((le_max_left _ _).trans hm))).symm.trans hi')

/-- Given infinitely many available branches below each cutoff above `t`, one can
choose branches and tails so that their cuts eventually lie below each such cutoff.
The lower tails eventually miss each fixed lower range, and likewise for upper tails. -/
theorem escaping_branches {S : Set Index} {t : ℝ}
    (h : ∀ a > t, {k ∈ S | cut k < a}.Infinite) :
    ∃ (k : ℕ → Index) (p : ℕ → ℕ), (∀ i, k i ∈ S) ∧
      (∀ a > t, ∀ᶠ i in atTop, cut (k i) < a) ∧
      ∀ l : Index, ∀ᶠ i in atTop, ∀ m ≥ p i,
        lower (k i) m ∉ range (lower l) ∧ upper (k i) m ∉ range (upper l) := by
  let b (i : ℕ) := t + 1 / (i + 1 : ℝ)
  have hb : Tendsto b atTop (𝓝 t) := by
    simpa [b] using (tendsto_const_nhds (x := t)).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  obtain ⟨k, hi, hk⟩ := exists_injective_choice_of_countable (fun i ↦ {k ∈ S | cut k < b i})
    fun i ↦ h (b i) (lt_add_of_pos_right _ (by positivity))
  obtain ⟨f, p, hf, hp⟩ := code_separation hi
  refine ⟨k ∘ f, p, fun i ↦ (hk (f i)).1, fun a ha ↦ ?_, fun l ↦ ?_⟩
  · filter_upwards [(hb.comp hf.tendsto_atTop).eventually (gt_mem_nhds ha)] with i hi'
    exact (hk (f i)).2.trans hi'
  filter_upwards [hp l] with i hi'
  intro m hm
  constructor
  · rintro ⟨n, he⟩
    exact hi' m hm n (by rw [← lower_i, ← lower_i, he]; rfl)
  · rintro ⟨n, he⟩
    have h' : upper l n = upper (k (f i)) m := he
    have hj := congrArg Point.j h'
    rw [upper_j, upper_j] at hj
    exact hi' m hm n (by omega)

end TopologyByExample.CountableCoreExample
