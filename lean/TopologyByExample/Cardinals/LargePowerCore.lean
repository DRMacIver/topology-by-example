/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargePowerMarkedVec
public import TopologyByExample.Cardinals.LargePowerColorSpace

/-!
# Five orders from marked sets and walks on ordinals

The four profiles previously obtained using higher Souslin trees all have
examples in ZFC, using marked finite subsets of binary cubes. A colouring
on the successor of the continuum removes another consistency hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Adjust the Lindelöf degree without changing the other five values. -/
theorem MarkedCube.exists_sum {κ μ ν : Cardinal.{0}} (hν : ℵ₀ ≤ ν) (hle : ν ≤ κ)
    (hk : κ ≤ μ) (hμ : μ ≤ 2 ^ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, μ, μ, ν, κ, 2 ^ κ] := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_vec_of_le (hν.trans hle) hk hμ
  have : Infinite (DiscreteCard ν) := DiscreteCard.infinite hν
  have hd : classicSixVec (DiscreteCard ν) = ![ν, ν, ν, ν, ℵ₀, ν] := by
    funext i
    fin_cases i <;> simp [classicSixVec, DiscreteCard.cellularity_eq hν,
      DiscreteCard.density_eq hν, DiscreteCard.weight_eq hν, DiscreteCard.lindelofDegree_eq hν,
      DiscreteCard.character_eq, DiscreteCard.card_eq hν]
  refine ⟨X ⊕ DiscreteCard ν, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, hv, hd]
  fin_cases i <;> simp [hle, hν, hν.trans hle, hle.trans hk, (hle.trans hk).trans hμ]

private theorem marked_rank (i j : ℕ) (hle : j ≤ i) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = denseRankNat8 ![0, 1, i, i+1, i+1, j, i, i+1] := by
  obtain ⟨X, t, hi, ht, hv⟩ := MarkedCube.exists_sum (aleph0_le_bethChain j)
    (bethChain_strictMono.monotone hle) (cantor _).le le_rfl
  refine ⟨X, t, hi, ht, ?_⟩
  rw [← denseRank8_comp_strictMono bethChain_strictMono]
  congr 1
  funext a
  fin_cases a
  · exact bethChain_zero.symm
  · exact bethChain_one.symm
  · exact congrFun hv 0
  · exact congrFun hv 1
  · exact congrFun hv 2
  · exact congrFun hv 3
  · exact congrFun hv 4
  · exact congrFun hv 5

/-- All four orders have examples without the tree hypothesis. -/
theorem markedRanks_realised {r : Rank8} (hr : r ∈ bucketBRanksLit) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  simp only [bucketBRanksLit, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl
  · exact marked_rank 1 0 (by decide)
  · exact marked_rank 2 0 (by decide)
  · exact marked_rank 2 1 (by decide)
  · exact marked_rank 3 2 (by decide)

/-- The larger Lindelöf degree of the two first-countable orders. -/
def walkRank : Rank8 := ⟨0, 1, 1, 2, 2, 2, 0, 2⟩

theorem walkRank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = walkRank := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_walk_space aleph0_le_continuum
  refine ⟨X, t, hi, ht, ?_⟩
  have he : classicEightVec X = fun i ↦
      succChain ((![0, 1, 1, 2, 2, 2, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono succChain_strictMono]
  rfl

assert_standard_axioms MarkedCube.exists_sum
assert_standard_axioms markedRanks_realised
assert_standard_axioms walkRank_realised

end TopologyByExample.Cardinals
