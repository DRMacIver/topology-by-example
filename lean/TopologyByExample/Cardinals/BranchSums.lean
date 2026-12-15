/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCubeWitness

/-!
# Adjusting cellularity and Lindelöf degree for branch cubes with an apex

At any infinite density ρ the branch construction gives cardinality μ above
ρ, weight and character 2^μ, and countable cellularity and Lindelöf degree.
Disjoint sums with Fort and Katětov spaces allow the cellularity to range
up to ρ and the Lindelöf degree to range up to μ independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace BranchCube

/-- Independently prescribe cellularity up to the density and Lindelöf degree
up to the cardinality in the branch construction. -/
theorem exists_sum_vec {ρ κ ν : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkd : κ ≤ ρ)
    (hn : ℵ₀ ≤ ν) (hnm : ν ≤ 2 ^ height ρ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, ρ, 2 ^ ((2 : Cardinal.{0}) ^ height ρ), ν,
        2 ^ ((2 : Cardinal.{0}) ^ height ρ), 2 ^ height ρ] := by
  obtain ⟨X, t, hX, ht, hv⟩ := exists_vec (hk.trans hkd)
  have : Infinite (FortCard κ) := FortCard.infinite hk
  have hf : classicSixVec (FortCard κ) = ![κ, κ, κ, ℵ₀, κ, κ] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hk, FortCard.density_eq hk,
      FortCard.weight_eq hk, FortCard.lindelofDegree_eq, FortCard.character_eq hk,
      FortCard.card_eq hk]
  have hmin := le_min hn (hk.trans hkd)
  have hpow : ν ≤ 2 ^ min ν ρ := by
    rcases le_total ν ρ with h | h
    · rw [min_eq_left h]
      exact (cantor ν).le
    · rw [min_eq_right h]
      exact hnm.trans (power_le_power_left two_ne_zero (height_le ρ))
  have : Infinite (KatetovDenseSub (min ν ρ) ν) :=
    KatetovDenseSub.infinite hmin (min_le_left _ _) hpow
  have hu := classicSixVec_katetovDenseSub hmin (min_le_left _ _) hpow
  have hm := (lt_power_height ρ).le
  have hw := (cantor ((2 : Cardinal.{0}) ^ height ρ)).le
  refine ⟨(X ⊕ FortCard κ) ⊕ KatetovDenseSub (min ν ρ) ν, inferInstance,
    inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hf, hu]
  fin_cases i <;>
    simp [hk, hkd, hn, hnm, hkd.trans hm, (hkd.trans hm).trans hw,
      hnm.trans hw, (min_le_right ν ρ).trans (hm.trans hw)]

private noncomputable def extend (f : ℕ → Cardinal.{0}) (k : ℕ) (μ : Cardinal.{0}) :
    ℕ → Cardinal.{0}
  | 0 => f 0
  | n + 1 => if n < k then f (n + 1) else if n = k then μ else 2 ^ extend f k μ n

private theorem extend_le {f : ℕ → Cardinal.{0}} {k i : ℕ} {μ : Cardinal.{0}} (hi : i ≤ k) :
    extend f k μ i = f i := by
  cases i with
  | zero => rfl
  | succ i => rw [extend, ite_eq_left (by omega)]

private theorem extend_mono {f : ℕ → Cardinal.{0}} {k : ℕ} {μ : Cardinal.{0}}
    (hf : StrictMono f) (hm : f k < μ) : StrictMono (extend f k μ) := by
  apply strictMono_nat_of_lt_succ
  intro n
  rcases lt_trichotomy n k with h | rfl | h
  · rw [extend_le h.le, extend_le (show n + 1 ≤ k from h)]
    exact hf (Nat.lt_succ_self _)
  · rw [extend_le le_rfl, extend, ite_eq_right (lt_irrefl _), ite_eq_left rfl]
    exact hm
  · rw [extend, ite_eq_right h.not_gt, ite_eq_right h.ne']
    exact cantor _

/-- Extend the chain ending at the density by the size of the branch
construction and then its character. -/
theorem sum_realised {f : ℕ → Cardinal.{0}} {p : ℕ} (hf : StrictMono f)
    (h₀ : f 0 = ℵ₀) (hp : f p = 𝔠) {k i j : ℕ} (hk : p ≤ k) (hi : i ≤ k) (hj : j ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) =
        denseRankNat8 ![0, p, i, k, k + 2, j, k + 2, k + 1] := by
  let μ : Cardinal.{0} := 2 ^ height (f k)
  have hm : f k < μ := lt_power_height (f k)
  have h₁ : extend f k μ (k + 1) = μ := by
    rw [extend, ite_eq_right (lt_irrefl _), ite_eq_left rfl]
  have h₂ : extend f k μ (k + 2) = 2 ^ μ := by
    rw [extend, ite_eq_right (by omega), ite_eq_right (by omega), h₁]
  obtain ⟨X, t, hX, ht, hv⟩ := exists_sum_vec
    (h₀.ge.trans (hf.monotone (Nat.zero_le i))) (hf.monotone hi)
    (h₀.ge.trans (hf.monotone (Nat.zero_le j))) ((hf.monotone hj).trans hm.le)
  refine ⟨X, t, hX, ht, ?_⟩
  rw [← denseRank8_comp_strictMono (extend_mono hf hm)]
  congr 1
  funext a
  fin_cases a
  · exact h₀.symm
  · exact hp.symm.trans (extend_le hk).symm
  · exact (congrFun hv 0).trans (extend_le hi).symm
  · exact (congrFun hv 1).trans (extend_le le_rfl).symm
  · exact (congrFun hv 2).trans h₂.symm
  · exact (congrFun hv 3).trans (extend_le hj).symm
  · exact (congrFun hv 4).trans h₂.symm
  · exact (congrFun hv 5).trans h₁.symm

end BranchCube

/-- Cellularity and density both equal to the continuum, with countable Lindelöf degree. -/
def branchFortRank : Rank8 := ⟨0, 1, 1, 1, 3, 0, 3, 2⟩

/-- The Fort sum is unconditional. -/
theorem branchFortRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = branchFortRank := by
  exact BranchCube.sum_realised bethChain_strictMono bethChain_zero bethChain_one
    (k := 1) (i := 1) (j := 0) le_rfl le_rfl (Nat.zero_le _)

/-- Triples of density, cellularity and Lindelöf degree indices in the conditional chain. -/
def branchCodes : List (ℕ × ℕ × ℕ) := [
  (7, 0, 1), (9, 0, 1), (7, 1, 0), (7, 1, 1),
  (9, 1, 0), (9, 1, 1), (9, 1, 7), (9, 1, 8),
  (7, 7, 1), (9, 7, 1), (9, 9, 1), (9, 8, 1),
  (7, 1, 2), (9, 1, 2), (7, 2, 1), (9, 2, 1)
]

/-- Six profiles at density continuum and ten at density ℶ₃. -/
def branchGaps : List Rank8 := branchCodes.map fun ⟨k, i, j⟩ ↦
  denseRankNat8 ![0, 7, i, k, k + 2, j, k + 2, k + 1]

theorem branchGaps_length : branchGaps.length = 16 := by decide

theorem branchGaps_sorted : isStrictlySorted (branchGaps.map Rank8.key) = true := by
  decide +kernel

theorem branchGaps_nodup : branchGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key branchGaps branchGaps_sorted

theorem branchGaps_not_ch {r : Rank8} (hr : r ∈ branchGaps) : r.isChRule = false := by
  have h : branchGaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
  simpa using List.all_eq_true.mp h r hr

/-- Each of the sixteen profiles occurs when the continuum is sufficiently large. -/
theorem branchGaps_realised (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ branchGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have good : ∀ c ∈ branchCodes, 7 ≤ c.1 ∧ c.2.1 ≤ c.1 ∧ c.2.2 ≤ c.1 := by decide
  obtain ⟨⟨k, i, j⟩, hc, rfl⟩ := List.mem_map.mp hr
  obtain ⟨hk, hi, hj⟩ := good _ hc
  exact BranchCube.sum_realised (condChain_strictMono h) condChain_zero condChain_seven hk hi hj

/-- The two consistent hypotheses give opposite answers for each listed profile. -/
theorem strict_independence_branchGaps {r : Rank8} (hr : r ∈ branchGaps) :
    (aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ branchGaps_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (branchGaps_not_ch hr) X⟩

assert_standard_axioms BranchCube.exists_sum_vec
assert_standard_axioms branchFortRank_realised
assert_standard_axioms strict_independence_branchGaps

end TopologyByExample.Cardinals
