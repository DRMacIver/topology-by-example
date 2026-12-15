/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses

/-!
# Profiles from the independent family in a cube

The refined cube with an apex and a Katětov summand gives a witness at
every infinite density. A Fort summand allows a choice of cellularity.
In six cases this eliminates the GCH hypothesis in the earlier recipes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.IndependentCube

/-- Index the chosen cellularity and density in a chain with continuum at index p. -/
def rank (p : ℕ) (kj : ℕ × ℕ) : Rank8 :=
  let k := kj.1
  denseRankNat8 ![0, p, kj.2, k, k + 3, k + 1, k + 3, k + 2]

theorem rank_realised {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₀ : f 0 = ℵ₀)
    {p : ℕ} (hp : f p = 𝔠) (hpow : ∀ i, p ≤ i → f (i + 1) = 2 ^ f i)
    {k j : ℕ} (hk : p ≤ k) (hj : j ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p (k, j) := by
  have hμ := h₀.ge.trans (hf.monotone (Nat.zero_le j))
  have hle := hf.monotone hj
  have hκ := hμ.trans hle
  let X := IndepTailApex (BernsteinSigCant hκ)
    (BernsteinSigCant.discreteWitness (hκ := hκ)) ⊕ KatetovDenseSub (f k) (2 ^ f k)
  have : Infinite (KatetovDenseSub (f k) (2 ^ f k)) :=
    KatetovDenseSub.infinite hκ (cantor _).le le_rfl
  have hv : classicSixVec X =
      ![ℵ₀, f k, f (k + 3), f (k + 1), f (k + 3), f (k + 2)] := by
    rw [hpow (k + 2) (by omega), hpow (k + 1) (by omega), hpow k hk]
    exact classicSixVec_bernsteinSigCant_apex_sum_katetov hκ
  have hm : classicSixVec (FortCard (f j)) = ![f j, f j, f j, ℵ₀, f j, f j] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hμ, FortCard.density_eq hμ,
      FortCard.weight_eq hμ, FortCard.lindelofDegree_eq, FortCard.character_eq hμ,
      FortCard.card_eq hμ]
  have hs : classicSixVec (X ⊕ FortCard (f j)) =
      ![f j, f k, f (k + 3), f (k + 1), f (k + 3), f (k + 2)] := by
    funext i
    rw [classicSixVec_sum, hv, hm]
    fin_cases i <;> simp [hμ, hle, hf.monotone (show j ≤ k + 3 by omega),
      hf.monotone (show j ≤ k + 2 by omega), h₀.ge.trans (hf.monotone (Nat.zero_le (k + 1)))]
  refine ⟨X ⊕ FortCard (f j), inferInstance, inferInstance, inferInstance, ?_⟩
  unfold rank
  rw [← denseRank8_comp_strictMono hf]
  congr 1
  funext i
  fin_cases i
  · exact h₀.symm
  · exact hp.symm
  · exact congrFun hs 0
  · exact congrFun hs 1
  · exact congrFun hs 2
  · exact congrFun hs 3
  · exact congrFun hs 4
  · exact congrFun hs 5

/-- Six unconditional profiles. -/
def ranks : List Rank8 := [(1, 0), (2, 0), (1, 1), (2, 1), (2, 2), (3, 2)].map (rank 1)

theorem ranks_realised {r : Rank8} (hr : r ∈ ranks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨⟨k, j⟩, h, rfl⟩ := List.mem_map.mp hr
  simp at h
  apply rank_realised bethChain_strictMono bethChain_zero bethChain_one
    (fun i _ ↦ bethChain_succ i) <;> omega

/-- Two conditional profiles using a Fort space of size ℵ₁ strictly below the continuum. -/
def gaps : List Rank8 := [(7, 1), (8, 1)].map (rank 7)

theorem gaps_realised (h : aleph Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hp : ∀ i, 7 ≤ i → condChain (i + 1) = 2 ^ condChain i := by
    intro i hi
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [Nat.add_comm 7]
    exact bethChain_succ (n + 1)
  obtain ⟨⟨k, j⟩, hk, rfl⟩ := List.mem_map.mp hr
  simp at hk
  apply rank_realised (condChain_strictMono h) condChain_zero condChain_seven hp <;> omega

assert_standard_axioms ranks_realised
assert_standard_axioms gaps_realised

end TopologyByExample.Cardinals.IndependentCube
