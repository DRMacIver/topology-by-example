/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerChain

/-!
# Disjoint sums with gaps on both sides of the continuum

Use small examples to prescribe intermediate values below the continuum
and the large power set construction for values above it. All summands
are evaluated in a single strictly increasing cardinal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.LargePower

/-- Room for three lower and five upper intermediate cardinals. -/
abbrev MixedHyp : Prop := aleph.{0} 3 < (𝔠 : Cardinal.{0}) ∧ Hyp

namespace Mixed

/-- Insert the three lower levels into the upper chain. -/
noncomputable def value (n : Nat) : Cardinal.{0} :=
  if n ≤ 3 then aleph n else chain (n - 3)

theorem value_zero : value 0 = ℵ₀ := by simp [value]

theorem value_four : value 4 = 𝔠 := rfl

theorem value_strictMono (h : MixedHyp) : StrictMono value := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  rcases lt_trichotomy n 3 with hn | rfl | hn
  · rw [value, value, ite_eq_left (by omega), ite_eq_left (by omega)]
    exact aleph_lt_aleph.mpr (by exact_mod_cast Nat.lt_succ_self n)
  · rw [value_four, value, ite_eq_left (by decide)]
    simpa using h.1
  · rw [value, value, ite_eq_right (by omega), ite_eq_right (by omega)]
    exact chain_strictMono h.2 (by omega)

/-- Indices of levels in the upper chain. -/
def idx : Nat → Nat
  | 0 => 0
  | n + 1 => n + 4

theorem value_idx (n : Nat) : value (idx n) = chain n := by
  cases n with
  | zero => exact value_zero
  | succ n => rw [idx, value, ite_eq_right (by omega), show n + 4 - 3 = n + 1 by omega]

/-- Summands whose parameters are smaller than the continuum. -/
inductive Small where
  | disc (i : Fin 3)
  | fort (i : Fin 3)
  | sig (i : Fin 3)
  | niem (i : Fin 3)
  | pr (i : Fin 3)

/-- Six levels of a lower summand. -/
def Small.vec : Small → Fin 6 → Nat
  | .disc i => let k := i.val + 1; ![k, k, k, k, 0, k]
  | .fort i => let k := i.val + 1; ![k, k, k, 0, k, k]
  | .sig i => let k := i.val + 1; ![0, k, k, 0, k, k]
  | .niem i => let k := i.val + 1; ![0, 0, k, k, 0, k]
  | .pr i => let k := i.val + 1; ![0, k, k, k, 0, k]

/-- Each lower summand has its claimed cardinal levels. -/
theorem Small.realised (h : MixedHyp) (a : Small) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ value (a.vec j) := by
  have lo (i : Fin 3) : ℵ₀ ≤ value (i.val + 1) := by
    rw [← value_zero]
    exact (value_strictMono h).monotone (Nat.zero_le _)
  have hi (i : Fin 3) : value (i.val + 1) ≤ 𝔠 := by
    rw [← value_four]
    exact (value_strictMono h).monotone (by omega)
  cases a with
  | disc i =>
    have hk := lo i
    refine ⟨DiscreteCard (value (i.val + 1)), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo i
    refine ⟨FortCard (value (i.val + 1)), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo i
    refine ⟨SigmaZero (value (i.val + 1)), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | niem i =>
    have hk := lo i
    have hs := hi i
    refine ⟨NiemytzkiSub _ hs, inferInstance, NiemytzkiSub.infinite hs, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Small.vec, classicSixVec, value_zero, NiemytzkiSub.cellularity_eq hs,
      NiemytzkiSub.density_eq hs, NiemytzkiSub.weight_eq hk hs,
      NiemytzkiSub.lindelofDegree_eq hk hs, NiemytzkiSub.character_eq hs,
      NiemytzkiSub.card_eq hk hs]
  | pr i =>
    have hk := lo i
    have hs := hi i
    have : Infinite (SubspaceCantor _ hs) := SubspaceCantor.infinite hk hs
    refine ⟨PixleyRoy (SubspaceCantor _ hs), inferInstance, PixleyRoy.infinite, inferInstance, ?_⟩
    rw [classicSixVec_pixleyRoy_subspaceCantor hk hs]
    funext j
    fin_cases j <;> simp [Small.vec, value_zero]

/-- An upper recipe extended by any finite collection of lower summands. -/
abbrev SumRecipe := Recipe × List Small

/-- The maximum in the joint chain for each cardinal function. -/
def vec (p : Recipe) : List Small → Fin 6 → Nat
  | [] => fun j ↦ idx (levels p.1 p.2 j)
  | a :: bs => fun j ↦ max (a.vec j) (vec p bs j)

theorem vec_realised (h : MixedHyp) (p : Recipe) (l : List Small) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ value (vec p l j) := by
  induction l with
  | nil =>
    obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h.2 p.1 p.2
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    exact funext fun j ↦ (value_idx (levels p.1 p.2 j)).symm
  | cons a bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := a.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((value_strictMono h).monotone.map_max).symm

/-- The joint rank includes the continuum at level four. -/
def rank (p : SumRecipe) : Rank8 :=
  let v := vec p.1 p.2
  denseRankNat8 ![0, 4, v 0, v 1, v 2, v 3, v 4, v 5]

theorem rank_realised (h : MixedHyp) (p : SumRecipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := vec_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := vec p.1 p.2
  have he : classicEightVec X = fun i ↦ value
      ((![0, 4, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact value_zero.symm
    · exact value_four.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (value_strictMono h)]
  rfl

end Mixed

end TopologyByExample.Cardinals.LargePower
