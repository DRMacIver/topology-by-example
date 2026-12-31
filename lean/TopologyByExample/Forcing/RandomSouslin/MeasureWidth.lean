/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.MeasureRep

/-!
# A bound for almost disjoint events

If the events all have relative measure at least `1/k` and the pairwise intersections have
relative measure at most `1/(2k)²`, then there are at most `2k` of them. Trim each event by all the
others in a prospective family of size `2k+1` and use disjointness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.MeasureRep

open MeasureTheory

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

/-- A family of events below `p₀` with a positive common lower bound on relative measure and
small pairwise intersections has bounded size. -/
theorem card_le_of_inter (m : MeasureRep.{u, v} M P) {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ P.P)
    {ι : Type*} (F : Finset ι) (p : ι → ZFSet.{u}) {k : ℕ} (hk : 0 < k)
    (hp : ∀ i ∈ F, P.Le (p i) p₀)
    (hl : ∀ i ∈ F, m.μ.real (m.c p₀) ≤ k * m.μ.real (m.c (p i)))
    (hs : ∀ i ∈ F, ∀ j ∈ F, i ≠ j →
      (2 * k : ℝ) ^ 2 * m.μ.real (m.c (p i) ∩ m.c (p j)) ≤ m.μ.real (m.c p₀)) :
    F.card ≤ 2 * k := by
  classical
  by_contra! hlt
  obtain ⟨I, hI, hIc⟩ := Finset.exists_subset_card_eq (show 2 * k + 1 ≤ F.card from hlt)
  let D i := m.c (p i) \ (⋃ j ∈ I.erase i, m.c (p j))
  have hdisj : Set.PairwiseDisjoint (I : Set ι) D := by
    intro i _ j hj hij
    exact Set.disjoint_left.mpr fun x hx hy ↦ hx.2 (Set.mem_iUnion₂.mpr
      ⟨j, Finset.mem_erase.mpr ⟨Ne.symm hij, hj⟩, hy.1⟩)
  have hm i (hi : i ∈ I) := m.meas _ (hp i (hI hi)).mem_left
  have hU i := Finset.measurableSet_biUnion (I.erase i)
    (fun j hj ↦ hm j (Finset.mem_of_mem_erase hj))
  have hsum : ∑ i ∈ I, m.μ.real (D i) ≤ m.μ.real (m.c p₀) := by
    have hD i (hi : i ∈ I) : MeasurableSet (D i) := (hm i hi).diff (hU i)
    rw [← measureReal_biUnion_finset hdisj hD]
    exact measureReal_mono (Set.iUnion₂_subset fun i hi x hx ↦ m.mono _ _ (hp _ (hI hi)) hx.1)
  have hD i (hi : i ∈ I) : m.μ.real (m.c p₀) ≤ (2 * k : ℝ) * m.μ.real (D i) := by
    have hle : (2 * k : ℝ) ^ 2 *
        m.μ.real (m.c (p i) ∩ ⋃ j ∈ I.erase i, m.c (p j)) ≤
        (2 * k : ℝ) * m.μ.real (m.c p₀) := by
      rw [Set.inter_iUnion₂]
      refine (mul_le_mul_of_nonneg_left (measureReal_biUnion_finset_le _ _)
        (sq_nonneg _)).trans ?_
      rw [Finset.mul_sum]
      refine (Finset.sum_le_card_nsmul _ _ _ (fun j hj ↦ hs _ (hI hi) _
        (hI (Finset.mem_of_mem_erase hj)) (Finset.ne_of_mem_erase hj).symm)).trans ?_
      rw [nsmul_eq_mul, Finset.card_erase_of_mem hi, hIc, Nat.add_sub_cancel]
      norm_cast
    have hk' : 0 < (2 * k : ℝ) := by positivity
    have hi' := hl _ (hI hi)
    rw [← measureReal_inter_add_sdiff (μ := m.μ) (s := m.c (p i)) (hU i)] at hi'
    unfold D
    apply le_of_mul_le_mul_left _ hk'
    linarith [mul_le_mul_of_nonneg_left hi' hk'.le]
  have htot := Finset.sum_le_sum hD
  rw [← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, hIc] at htot
  push_cast at htot
  replace htot := htot.trans (mul_le_mul_of_nonneg_left hsum (by positivity))
  linarith [m.pos _ hp₀]

end TopologyByExample.Forcing.MeasureRep
