/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer017
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# The infinite book has the fixed-point property

The product of the unit interval with a wedge of countably many intervals is a CW-complex:
countably many pages are glued along a common edge. It is not a Fréchet–Urysohn space. A
continuous self-map takes the common edge into finitely many pages. The union of these pages is a
retract of a cube, and the whole space has a retraction onto it that maps every other page to the
common edge. By Brouwer's theorem the map followed by the retraction has a fixed point, which is a
fixed point of the map itself.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.InfiniteBook

open CWStar

/-- The retraction onto the first `N` spokes. -/
def trunc (N : ℕ) : CountableStar → CountableStar
  | .center => .center
  | pt i r => if i < N then pt i r else .center

/-- The excess of a coordinate over the sum of the others. -/
def excess {N : ℕ} (i : Fin N) (v : Fin N → I) : I :=
  projIcc 0 1 zero_le_one (2 * (v i : ℝ) - ∑ j, (v j : ℝ))

theorem continuous_excess {N : ℕ} (i : Fin N) : Continuous (excess i) := by
  unfold excess
  exact continuous_projIcc.comp (by fun_prop)

open Classical in
/-- The retraction of a cube onto a finite star. -/
def ret {N : ℕ} (v : Fin N → I) : CountableStar :=
  if h : ∃ i : Fin N, ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ) then
    spoke (h.choose : ℕ) (excess h.choose v) else .center

theorem excess_eq_zero {N : ℕ} {i : Fin N} {v : Fin N → I}
    (h : 2 * (v i : ℝ) ≤ ∑ j, (v j : ℝ)) : excess i v = 0 :=
  projIcc_of_le_left _ (by linarith)

theorem other {N : ℕ} {i k : Fin N} {v : Fin N → I} (h : ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ))
    (hk : k ≠ i) : 2 * (v k : ℝ) ≤ ∑ j, (v j : ℝ) := by
  have h1 : (v k : ℝ) + v i ≤ ∑ j, (v j : ℝ) := by
    rw [← Finset.sum_pair hk (f := fun j ↦ (v j : ℝ))]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      fun j _ _ ↦ (v j).property.1
  linarith

theorem ret_eq {N : ℕ} {i : Fin N} {v : Fin N → I} (h : ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ)) :
    ret v = spoke (i : ℕ) (excess i v) := by
  have h' : ∃ i : Fin N, ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ) := ⟨i, h⟩
  rw [ret, dite_eq_left h']
  by_cases hi : h'.choose = i
  · rw [hi]
  · have h1 := other h hi
    have h2 := other h'.choose_spec (Ne.symm hi)
    rw [excess_eq_zero h1, excess_eq_zero h2, spoke_zero, spoke_zero]

theorem ret_center {N : ℕ} {v : Fin N → I} (h : ∀ i, 2 * (v i : ℝ) ≤ ∑ j, (v j : ℝ)) :
    ret v = CWStar.center := by
  by_cases h' : ∃ i : Fin N, ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ)
  · obtain ⟨i, hi⟩ := h'
    rw [ret_eq hi, excess_eq_zero (h i), spoke_zero]
  · rw [ret, dite_eq_right h']

theorem continuous_ret {N : ℕ} : Continuous (ret (N := N)) := by
  let f : Option (Fin N) → Set (Fin N → I)
    | none => {v | ∀ i, 2 * (v i : ℝ) ≤ ∑ j, (v j : ℝ)}
    | some i => {v | ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ)}
  refine (locallyFinite_of_finite f).continuous ?_ ?_ ?_
  · refine eq_univ_of_forall fun v ↦ mem_iUnion.mpr ?_
    by_cases h : ∃ i : Fin N, ∑ j, (v j : ℝ) ≤ 2 * (v i : ℝ)
    · obtain ⟨i, hi⟩ := h
      exact ⟨some i, hi⟩
    · push Not at h
      exact ⟨none, fun i ↦ (h i).le⟩
  · rintro (_ | i)
    · simp only [f, ofPred_forall]
      exact isClosed_iInter fun i ↦ isClosed_le (by fun_prop) (by fun_prop)
    · exact isClosed_le (by fun_prop) (by fun_prop)
  · rintro (_ | i)
    · exact continuousOn_const.congr fun v hv ↦ ret_center hv
    · exact ((continuous_spoke (i : ℕ)).comp (continuous_excess i)).continuousOn.congr
        fun v hv ↦ ret_eq hv

/-- The coordinates of a point of the star. -/
def coord (N : ℕ) (x : CountableStar) (i : Fin N) : I := CWStar.retract (i : ℕ) x

theorem continuous_coord (N : ℕ) : Continuous (coord N) :=
  continuous_pi fun i ↦ continuous_retract (i : ℕ)

theorem ret_coord (N : ℕ) (x : CountableStar) : ret (coord N x) = trunc N x := by
  classical
  cases x with
  | center =>
    exact ret_center fun i ↦ by simp [coord, CWStar.retract]
  | pt i r =>
    have hc (j : Fin N) : (coord N (pt i r) j : ℝ) = if i = (j : ℕ) then (r : ℝ) else 0 := by
      simp only [coord, CWStar.retract]
      split_ifs <;> simp
    by_cases hi : i < N
    · have hs : ∑ j, (coord N (pt i r) j : ℝ) = r := by
        rw [Finset.sum_eq_single (⟨i, hi⟩ : Fin N)]
        · rw [hc]; simp
        · intro j _ hj
          rw [hc, ite_eq_right]
          exact fun h ↦ hj (Fin.ext h.symm)
        · simp
      have hv : (coord N (pt i r) ⟨i, hi⟩ : ℝ) = r := by rw [hc]; simp
      have hr := r.property.1
      rw [ret_eq (i := ⟨i, hi⟩) (by rw [hs, hv]; linarith)]
      have he : excess ⟨i, hi⟩ (coord N (pt i r)) = ⟨r, r.property.1.le, r.property.2⟩ := by
        rw [excess, hs, hv, show 2 * (r : ℝ) - r = r by ring]
        exact projIcc_of_mem _ ⟨r.property.1.le, r.property.2⟩
      rw [he, spoke_of_pos _ r.property.1]
      simp [trunc, hi]
    · rw [ret_center]
      · simp [trunc, hi]
      · intro j
        have h0 (j : Fin N) : (coord N (pt i r) j : ℝ) = 0 := by
          rw [hc, ite_eq_right]
          exact fun h ↦ hi (h ▸ j.isLt)
        simp [h0]

theorem fixedPointProperty : FixedPointProperty (I × CountableStar) := by
  refine ⟨fun f hf ↦ ?_⟩
  have hK : IsCompact (range fun t : I ↦ (f (t, CWStar.center)).2) :=
    isCompact_range (by fun_prop)
  obtain ⟨N₀, hN₀⟩ := (isCompact_finite_spokes hK).bddAbove
  let N := N₀ + 1
  have hN (t : I) : trunc N (f (t, CWStar.center)).2 = (f (t, CWStar.center)).2 := by
    cases h : (f (t, CWStar.center)).2 with
    | center => rfl
    | pt i r =>
      have : i ≤ N₀ := hN₀ ⟨r, t, h⟩
      simp [trunc, N, Nat.lt_succ_iff.mpr this]
  let e (v : Fin (N + 1) → I) : I × CountableStar := (v 0, ret (Fin.tail v))
  let c (x : I × CountableStar) : Fin (N + 1) → I := Fin.cons x.1 (coord N x.2)
  have he : Continuous e :=
    (continuous_apply 0).prodMk
      (continuous_ret.comp (continuous_pi fun i ↦ continuous_apply i.succ))
  have hc : Continuous c := by
    refine continuous_pi fun i ↦ ?_
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · simpa [c] using continuous_fst
    · simpa [c, Function.comp_def] using
        (continuous_apply j).comp ((continuous_coord N).comp continuous_snd)
  have hec (x : I × CountableStar) : e (c x) = (x.1, trunc N x.2) := by
    simp [e, c, ret_coord]
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval (N + 1)).out (c ∘ f ∘ e)
    (hc.comp (hf.comp he))
  have key : e v = ((f (e v)).1, trunc N (f (e v)).2) := by
    rw [← hec]; exact congrArg e hv.symm
  refine ⟨e v, ?_⟩
  by_cases ht : trunc N (f (e v)).2 = (f (e v)).2
  · rw [ht] at key; exact key.symm
  · have hz : trunc N (f (e v)).2 = CWStar.center := by
      cases h : (f (e v)).2 with
      | center => rfl
      | pt i r =>
        rw [h] at ht
        by_contra h'
        by_cases hi : i < N
        · exact ht (by simp [trunc, hi])
        · exact h' (by simp [trunc, hi])
    rw [hz] at key
    exact absurd (by rw [key]; exact hN _) ht

/-- There is a CW-complex with the fixed-point property that is not a Fréchet–Urysohn space. -/
public theorem op10313 : FrontierMined.Curated100Frontier10313 :=
  ⟨I × CountableStar, inferInstance,
    Solutions.IntervalTimesCountableStar.cwComplexSpace, fixedPointProperty,
    Solutions.IntervalTimesCountableStar.not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Resolved.InfiniteBook
