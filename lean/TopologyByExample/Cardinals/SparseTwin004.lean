/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerChain

/-!
# `TopologyByExample.Cardinals.SparseTwin004`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerMixed
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerMixedRecipes
section _Consolidated_002

/-!
# Mixed Classic Six profiles

The lower and upper gaps supply intermediate levels on opposite sides
of the continuum. Each profile below requires both kinds of intermediate
values in the displayed witnesses. CH rules out every listed rank.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace LargePower.Mixed

/-- The first part of the sorted list of mixed sums. -/
def firstRecipes : List SumRecipe := [
  ((.part 0, []), [.niem 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.niem 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.niem 0]),
  ((.apex 0, [.part 1]), [.niem 0]),
  ((.part 0, []), [.sig 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 0]),
  ((.part 0, []), [.pr 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.pr 0]),
  ((.beth .niem1, [.part 0]), [.sig 0]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 0]),
  ((.apex 0, [.part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.pr 0]),
  ((.apex 0, [.part 1]), [.pr 0]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.sig 0]),
  ((.beth .niem1, [.apex 0, .part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0]), [.sig 0]),
  ((.dense 0, [.part 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.sig 0]),
  ((.dense 0, [.apex 0, .part 1]), [.sig 0]),
  ((.beth (.starFanNext 0), [.dense 0]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.sig 0]),
  ((.apex 0, [.dense 1]), [.sig 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.sig 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.sig 0]),
  ((.dense 0, [.apex 1, .part 2]), [.sig 0]),
  ((.beth .bernBetaN, [.dense 0]), [.sig 0]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.sig 0]),
  ((.apex 0, [.dense 1, .part 2]), [.sig 0]),
  ((.beth (.sig0 1), [.part 0]), [.niem 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.niem 0]),
  ((.sig 0, [.part 1]), [.niem 0]),
  ((.sig 0, [.apex 1, .part 2]), [.niem 0]),
  ((.part 0, []), [.fort 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.fort 0]),
  ((.part 0, []), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0]),
  ((.beth .niem1, [.part 0]), [.disc 0]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.fort 0]),
  ((.apex 0, [.part 1]), [.fort 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0]),
  ((.apex 0, [.part 1]), [.disc 0]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.disc 0]),
  ((.beth .niem1, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0]), [.disc 0]),
  ((.dense 0, [.part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.disc 0]),
  ((.dense 0, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.starFanNext 0), [.dense 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.disc 0]),
  ((.apex 0, [.dense 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.disc 0]),
  ((.dense 0, [.apex 1, .part 2]), [.disc 0]),
  ((.beth .bernBetaN, [.dense 0]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.disc 0]),
  ((.apex 0, [.dense 1, .part 2]), [.disc 0]),
  ((.beth (.sig0 1), [.part 0]), [.fort 0]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0]),
  ((.beth (.katDenseSubEq 1), [.part 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 0]), [.disc 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.fort 0]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.katDenseSubEq 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 0]), [.disc 0]),
  ((.kat 0, [.part 1]), [.disc 0]),
  ((.kat 0, [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.sig0CantNext 1), [.kat 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.apex 0, .kat 1]), [.disc 0]),
  ((.beth (.punctNext 1), [.kat 0]), [.disc 0]),
  ((.kat 0, [.apex 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.apex 0, .kat 1]), [.disc 0]),
  ((.apex 0, [.kat 1, .part 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 0]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 1, .wide 1]), [.disc 0]),
  ((.sig 0, [.part 1]), [.fort 0]),
  ((.sig 0, [.part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 0]), [.disc 0]),
  ((.tail 0, [.part 1]), [.disc 0]),
  ((.beth .niem1, [.sig 0, .part 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 1, .wide 1]), [.disc 0]),
  ((.kat 1, [.wide 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 0, .part 1]), [.disc 0]),
  ((.tail 0, [.kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 0, .kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.apex 1, .part 2]), [.fort 0]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0]),
  ((.tail 0, [.apex 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 0, .apex 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 0, .kat 1]), [.disc 0]),
  ((.tail 0, [.kat 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.kat 1, .part 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .apex 1, .part 2]), [.disc 0]),
  ((.beth (.sig0CantNext 1), [.sig 0, .kat 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .apex 1, .kat 2]), [.disc 0]),
  ((.beth (.punctNext 1), [.sig 0, .kat 1]), [.disc 0]),
  ((.sig 0, [.kat 1, .apex 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .apex 1, .kat 2]), [.disc 0])
]

/-- The second part of the sorted list of mixed sums. -/
def lastRecipes : List SumRecipe := [
  ((.sig 0, [.apex 1, .kat 2, .part 3]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .wide 1]), [.disc 0]),
  ((.kat 0, [.wide 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.kat 0, .wide 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1, .kat 1]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .wide 1]), [.disc 0]),
  ((.sig 0, [.wide 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.kat 0, .wide 1]), [.disc 0]),
  ((.kat 0, [.wide 1, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1]), [.disc 0]),
  ((.tail 1, [.part 2]), [.disc 0]),
  ((.sig 1, [.kat 0, .part 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1, .kat 1]), [.disc 0]),
  ((.tail 1, [.kat 1, .part 2]), [.disc 0]),
  ((.tail 1, [.kat 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.tail 1, .kat 2]), [.disc 0]),
  ((.tail 1, [.apex 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.tail 1, .kat 2]), [.disc 0]),
  ((.tail 1, [.kat 2, .part 3]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 1, .kat 0, .wide 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .wide 2]), [.disc 0]),
  ((.beth (.fortCantNext 0), [.sig 0, .kat 1, .wide 2]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 1, .kat 0, .wide 2]), [.disc 0]),
  ((.sig 1, [.kat 0, .wide 2, .part 3]), [.disc 0]),
  ((.beth (.punctNext 0), [.sig 0, .kat 1, .wide 2]), [.disc 0]),
  ((.sig 0, [.kat 1, .wide 2, .part 3]), [.disc 0]),
  ((.beth (.fort 1), [.part 0]), [.disc 0]),
  ((.beth (.fort 1), [.apex 0, .part 1]), [.disc 0]),
  ((.beth (.fort 1), [.sig 0, .part 1]), [.disc 0]),
  ((.beth (.fort 1), [.sig 0, .apex 1, .part 2]), [.disc 0]),
  ((.fort 0, [.part 1]), [.disc 0]),
  ((.fort 0, [.apex 1, .part 2]), [.disc 0]),
  ((.sig 1, [.fort 0, .part 2]), [.disc 0]),
  ((.sig 1, [.fort 0, .apex 2, .part 3]), [.disc 0]),
  ((.part 0, []), [.sig 0, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 0, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 0, .niem 1]),
  ((.apex 0, [.part 1]), [.sig 0, .niem 1]),
  ((.part 0, []), [.sig 1, .niem 0]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.sig 1, .niem 0]),
  ((.beth (.punctNext 0), [.apex 0]), [.sig 1, .niem 0]),
  ((.apex 0, [.part 1]), [.sig 1, .niem 0]),
  ((.part 0, []), [.disc 0, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .niem 1]),
  ((.apex 0, [.part 1]), [.disc 0, .niem 1]),
  ((.part 0, []), [.fort 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.fort 0, .sig 1]),
  ((.part 0, []), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 1]),
  ((.part 0, []), [.disc 0, .pr 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .pr 1]),
  ((.beth .niem1, [.part 0]), [.disc 0, .sig 1]),
  ((.beth .niem1, [.beth (.fortCantNext 0), .apex 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 0]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.fort 0, .sig 1]),
  ((.apex 0, [.part 1]), [.fort 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 1]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .pr 1]),
  ((.apex 0, [.part 1]), [.disc 0, .pr 1]),
  ((.beth .niem1, [.beth (.punctNext 0), .apex 0]), [.disc 0, .sig 1]),
  ((.beth .niem1, [.apex 0, .part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.dense 0, [.part 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0, .apex 0]), [.disc 0, .sig 1]),
  ((.dense 0, [.apex 0, .part 1]), [.disc 0, .sig 1]),
  ((.beth (.starFanNext 0), [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.dense 0, .apex 1]), [.disc 0, .sig 1]),
  ((.apex 0, [.dense 1]), [.disc 0, .sig 1]),
  ((.beth (.fortCantNext 0), [.apex 0, .dense 1]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.dense 0, .apex 1]), [.disc 0, .sig 1]),
  ((.dense 0, [.apex 1, .part 2]), [.disc 0, .sig 1]),
  ((.beth .bernBetaN, [.dense 0]), [.disc 0, .sig 1]),
  ((.beth (.punctNext 0), [.apex 0, .dense 1]), [.disc 0, .sig 1]),
  ((.apex 0, [.dense 1, .part 2]), [.disc 0, .sig 1]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0, .niem 1]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0, .niem 1]),
  ((.sig 0, [.part 1]), [.disc 0, .niem 1]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0, .niem 1]),
  ((.part 0, []), [.disc 0, .fort 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .fort 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .fort 1]),
  ((.apex 0, [.part 1]), [.disc 0, .fort 1]),
  ((.beth (.sig0 1), [.part 0]), [.disc 0, .fort 1]),
  ((.beth (.sig0 1), [.apex 0, .part 1]), [.disc 0, .fort 1]),
  ((.sig 0, [.part 1]), [.disc 0, .fort 1]),
  ((.sig 0, [.apex 1, .part 2]), [.disc 0, .fort 1]),
  ((.part 0, []), [.disc 0, .sig 1, .niem 2]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 1, .niem 2]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 1, .niem 2]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 1, .niem 2]),
  ((.part 0, []), [.disc 0, .sig 2, .niem 1]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .sig 2, .niem 1]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .sig 2, .niem 1]),
  ((.apex 0, [.part 1]), [.disc 0, .sig 2, .niem 1]),
  ((.part 0, []), [.disc 0, .fort 1, .sig 2]),
  ((.beth (.fortCantNext 0), [.apex 0]), [.disc 0, .fort 1, .sig 2]),
  ((.beth (.punctNext 0), [.apex 0]), [.disc 0, .fort 1, .sig 2]),
  ((.apex 0, [.part 1]), [.disc 0, .fort 1, .sig 2])
]

/-- Disjoint sums using the two intermediate ranges. -/
def recipes : List SumRecipe := firstRecipes ++ lastRecipes

end LargePower.Mixed

/-- Profiles realised with both gaps present. -/
def mixedPowerRanks : List Rank8 := LargePower.Mixed.recipes.map LargePower.Mixed.rank

/-- The 207 profiles are strictly ordered by key and all contradict the CH rule. -/
theorem mixedPowerRanks_summary :
    mixedPowerRanks.length = 207 ∧ isStrictlySorted (mixedPowerRanks.map Rank8.key) = true ∧
      mixedPowerRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem mixedPowerRanks_length : mixedPowerRanks.length = 207 :=
  mixedPowerRanks_summary.1

theorem mixedPowerRanks_nodup : mixedPowerRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key mixedPowerRanks mixedPowerRanks_summary.2.1

theorem mixedPowerRanks_not_ch {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp mixedPowerRanks_summary.2.2 r hr

/-- The same hypotheses suffice for every listed rank. -/
theorem mixedPowerRanks_realised (h : LargePower.MixedHyp) {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, -, rfl⟩ := List.mem_map.mp hr
  exact LargePower.Mixed.rank_realised h p

/-- Every listed profile has opposite outcomes under the two hypotheses. -/
theorem strict_independence_mixedPowerRanks {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    (LargePower.MixedHyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ mixedPowerRanks_realised h hr,
    fun h X _ _ _ ↦ gapProfile_not_realised_of_ch h (mixedPowerRanks_not_ch hr) X⟩

assert_standard_axioms mixedPowerRanks_realised
assert_standard_axioms strict_independence_mixedPowerRanks

end TopologyByExample.Cardinals

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerRecipes
section _Consolidated_003

/-!
# Classic Six profiles with gaps above the continuum

With five intermediate cardinals between the continuum and its power set,
these 319 distinct profiles occur simultaneously. GCH rules each of them out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- First half of the power gap recipes. -/
def LargePower.firstRecipes : List LargePower.Recipe := [
  (.part 0, []),
  (.beth (.fortCantNext 0), [.apex 0]),
  (.beth .niem1, [.part 0]),
  (.beth .niem1, [.beth (.fortCantNext 0), .apex 0]),
  (.beth (.fortCantNext 0), [.dense 0]),
  (.beth (.fortCantNext 0), [.dense 0, .apex 0]),
  (.beth (.punctNext 0), [.apex 0]),
  (.apex 0, [.part 1]),
  (.beth .niem1, [.beth (.punctNext 0), .apex 0]),
  (.beth .niem1, [.apex 0, .part 1]),
  (.beth (.punctNext 0), [.dense 0]),
  (.dense 0, [.part 1]),
  (.beth (.punctNext 0), [.dense 0, .apex 0]),
  (.dense 0, [.apex 0, .part 1]),
  (.beth (.starFanNext 0), [.dense 0]),
  (.beth (.fortCantNext 0), [.dense 0, .apex 1]),
  (.apex 0, [.dense 1]),
  (.beth (.fortCantNext 0), [.apex 0, .dense 1]),
  (.beth (.punctNext 0), [.dense 0, .apex 1]),
  (.dense 0, [.apex 1, .part 2]),
  (.beth .bernBetaN, [.dense 0]),
  (.beth (.punctNext 0), [.apex 0, .dense 1]),
  (.apex 0, [.dense 1, .part 2]),
  (.beth (.sig0 1), [.part 0]),
  (.beth .prSub1, [.part 0]),
  (.beth (.fortCantNext 0), [.kat 0]),
  (.beth (.sig0 1), [.apex 0, .part 1]),
  (.beth .prSub1, [.apex 0, .part 1]),
  (.beth (.punctNext 0), [.kat 0]),
  (.kat 0, [.part 1]),
  (.kat 0, [.apex 0, .part 1]),
  (.beth (.sig0CantNext 1), [.kat 0]),
  (.beth (.fortCantNext 0), [.apex 0, .kat 1]),
  (.beth (.punctNext 1), [.kat 0]),
  (.kat 0, [.apex 1, .part 2]),
  (.beth (.punctNext 0), [.apex 0, .kat 1]),
  (.apex 0, [.kat 1, .part 2]),
  (.beth (.fortCantNext 0), [.tail 0]),
  (.beth (.fortCantNext 0), [.kat 1, .wide 1]),
  (.sig 0, [.part 1]),
  (.beth (.punctNext 0), [.tail 0]),
  (.tail 0, [.part 1]),
  (.sig 0, [.beth .niem1, .part 1]),
  (.beth (.punctNext 0), [.kat 1, .wide 1]),
  (.kat 1, [.wide 1, .part 2]),
  (.sig 0, [.kat 0, .part 1]),
  (.beth (.katFilter 0), [.tail 0]),
  (.beth (.fortCantNext 0), [.tail 0, .kat 1]),
  (.sig 0, [.beth (.fortCantNext 0), .kat 1]),
  (.sig 0, [.apex 1, .part 2]),
  (.tail 0, [.apex 1, .part 2]),
  (.sig 0, [.kat 0, .apex 1, .part 2]),
  (.beth (.punctNext 0), [.tail 0, .kat 1]),
  (.tail 0, [.kat 1, .part 2]),
  (.sig 0, [.beth (.punctNext 0), .kat 1]),
  (.sig 0, [.kat 1, .part 2]),
  (.sig 0, [.kat 1, .apex 1, .part 2]),
  (.sig 0, [.beth (.sig0CantNext 1), .kat 1]),
  (.sig 0, [.beth (.fortCantNext 0), .apex 1, .kat 2]),
  (.sig 0, [.beth (.punctNext 1), .kat 1]),
  (.sig 0, [.kat 1, .apex 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .apex 1, .kat 2]),
  (.sig 0, [.apex 1, .kat 2, .part 3]),
  (.sig 0, [.beth (.fortCantNext 0), .wide 1]),
  (.kat 0, [.wide 1]),
  (.beth (.fortCantNext 0), [.kat 0, .wide 1]),
  (.beth (.fortCantNext 0), [.tail 1]),
  (.beth (.fortCantNext 0), [.tail 1, .kat 1]),
  (.sig 0, [.beth (.punctNext 0), .wide 1]),
  (.sig 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.kat 0, .wide 1]),
  (.kat 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.tail 1]),
  (.tail 1, [.part 2]),
  (.sig 1, [.kat 0, .part 2]),
  (.beth (.punctNext 0), [.tail 1, .kat 1]),
  (.tail 1, [.kat 1, .part 2]),
  (.beth (.katFilter 0), [.tail 1]),
  (.beth (.fortCantNext 0), [.tail 1, .kat 2]),
  (.tail 1, [.apex 2, .part 3]),
  (.beth (.punctNext 0), [.tail 1, .kat 2]),
  (.tail 1, [.kat 2, .part 3]),
  (.sig 1, [.beth (.fortCantNext 0), .kat 0, .wide 2]),
  (.sig 0, [.kat 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .kat 1, .wide 2]),
  (.sig 1, [.beth (.punctNext 0), .kat 0, .wide 2]),
  (.sig 1, [.kat 0, .wide 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .kat 1, .wide 2]),
  (.sig 0, [.kat 1, .wide 2, .part 3]),
  (.beth (.fort 1), [.part 0]),
  (.beth (.disc 1), [.part 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .kat 0]),
  (.beth (.fort 1), [.apex 0, .part 1]),
  (.beth (.disc 1), [.apex 0, .part 1]),
  (.beth (.disc 1), [.beth (.punctNext 0), .kat 0]),
  (.beth (.disc 1), [.kat 0, .part 1]),
  (.beth (.disc 1), [.kat 0, .apex 0, .part 1]),
  (.beth (.fortCantNext 1), [.kat 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .apex 0, .kat 1]),
  (.beth (.disc 1), [.beth (.punctNext 1), .kat 0]),
  (.beth (.disc 1), [.kat 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .apex 0, .kat 1]),
  (.beth (.disc 1), [.apex 0, .kat 1, .part 2]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .kat 1, .wide 1]),
  (.beth (.fort 1), [.sig 0, .part 1]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 0]),
  (.beth (.disc 1), [.tail 0, .part 1]),
  (.beth (.disc 1), [.sig 0, .part 1]),
  (.beth (.disc 1), [.beth (.punctNext 0), .kat 1, .wide 1]),
  (.beth (.disc 1), [.kat 1, .wide 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .kat 0, .part 1]),
  (.beth (.disc 1), [.beth (.katFilter 0), .tail 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 0, .kat 1]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .kat 1]),
  (.beth (.fort 1), [.sig 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .kat 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 0, .kat 1]),
  (.beth (.disc 1), [.tail 0, .kat 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .kat 1]),
  (.beth (.disc 1), [.sig 0, .kat 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .kat 1, .apex 1, .part 2]),
  (.sig 0, [.beth (.fortCantNext 1), .kat 1]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .apex 1, .kat 2]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 1), .kat 1]),
  (.beth (.disc 1), [.sig 0, .kat 1, .apex 2, .part 3]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .apex 1, .kat 2]),
  (.beth (.disc 1), [.sig 0, .apex 1, .kat 2, .part 3]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .wide 1]),
  (.beth (.disc 1), [.kat 0, .wide 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .kat 0, .wide 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 1, .kat 1]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .wide 1]),
  (.beth (.disc 1), [.sig 0, .wide 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .kat 0, .wide 1]),
  (.beth (.disc 1), [.kat 0, .wide 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 1]),
  (.beth (.disc 1), [.tail 1, .part 2]),
  (.beth (.disc 1), [.sig 1, .kat 0, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 1, .kat 1]),
  (.beth (.disc 1), [.tail 1, .kat 1, .part 2]),
  (.beth (.disc 1), [.beth (.katFilter 0), .tail 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 1, .kat 2]),
  (.beth (.disc 1), [.tail 1, .apex 2, .part 3]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 1, .kat 2]),
  (.beth (.disc 1), [.tail 1, .kat 2, .part 3]),
  (.beth (.disc 1), [.sig 1, .beth (.fortCantNext 0), .kat 0, .wide 2]),
  (.beth (.disc 1), [.sig 0, .kat 1, .wide 2]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .kat 1, .wide 2]),
  (.beth (.disc 1), [.sig 1, .beth (.punctNext 0), .kat 0, .wide 2]),
  (.beth (.disc 1), [.sig 1, .kat 0, .wide 2, .part 3]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .kat 1, .wide 2]),
  (.beth (.disc 1), [.sig 0, .kat 1, .wide 2, .part 3]),
  (.beth (.fortCantNext 0), [.ad 0]),
  (.fort 0, [.part 1]),
  (.beth (.punctNext 0), [.ad 0]),
  (.ad 0, [.part 1])
]

/-- Second half of the power gap recipes. -/
def LargePower.lastRecipes : List LargePower.Recipe := [
  (.beth (.disc 1), [.fort 0, .part 1]),
  (.disc 0, [.part 1]),
  (.sig 0, [.disc 0, .part 1]),
  (.beth (.fortCantNext 0), [.disc 0, .kat 1]),
  (.beth (.fortCantNext 0), [.fort 0, .kat 1]),
  (.fort 0, [.apex 1, .part 2]),
  (.ad 0, [.apex 1, .part 2]),
  (.disc 0, [.apex 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .kat 1]),
  (.disc 0, [.kat 1, .part 2]),
  (.beth (.punctNext 0), [.fort 0, .kat 1]),
  (.fort 0, [.kat 1, .part 2]),
  (.disc 0, [.kat 1, .apex 1, .part 2]),
  (.beth (.fortCantNext 1), [.disc 0, .kat 1]),
  (.beth (.fortCantNext 0), [.disc 0, .apex 1, .kat 2]),
  (.beth (.punctNext 1), [.disc 0, .kat 1]),
  (.disc 0, [.kat 1, .apex 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .apex 1, .kat 2]),
  (.disc 0, [.apex 1, .kat 2, .part 3]),
  (.ad 0, [.wide 1]),
  (.beth (.fortCantNext 0), [.ad 0, .wide 1]),
  (.beth (.fortCantNext 0), [.fort 0, .wide 1]),
  (.beth (.fortCantNext 0), [.disc 0, .wide 1]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 1]),
  (.beth (.fortCantNext 0), [.disc 0, .kat 1, .wide 1]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 1, .kat 1]),
  (.sig 1, [.fort 0, .part 2]),
  (.beth (.punctNext 0), [.ad 0, .wide 1]),
  (.ad 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.fort 0, .wide 1]),
  (.fort 0, [.wide 1, .part 2]),
  (.sig 1, [.ad 0, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .wide 1]),
  (.disc 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .tail 1]),
  (.disc 0, [.tail 1, .part 2]),
  (.sig 1, [.disc 0, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .kat 1, .wide 1]),
  (.disc 0, [.kat 1, .wide 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .tail 1, .kat 1]),
  (.disc 0, [.tail 1, .kat 1, .part 2]),
  (.sig 1, [.disc 0, .kat 1, .part 2]),
  (.disc 0, [.wide 1, .kat 2]),
  (.beth (.fortCantNext 0), [.disc 0, .wide 1, .kat 2]),
  (.disc 0, [.tail 1, .kat 2]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 1, .kat 2]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .kat 2]),
  (.sig 1, [.fort 0, .apex 2, .part 3]),
  (.sig 1, [.ad 0, .apex 2, .part 3]),
  (.sig 1, [.disc 0, .apex 2, .part 3]),
  (.sig 1, [.disc 0, .kat 1, .apex 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .wide 1, .kat 2]),
  (.disc 0, [.wide 1, .kat 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .tail 1, .kat 2]),
  (.disc 0, [.tail 1, .kat 2, .part 3]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .kat 2]),
  (.sig 1, [.disc 0, .kat 2, .part 3]),
  (.sig 1, [.disc 0, .kat 2, .apex 2, .part 3]),
  (.sig 1, [.beth (.fortCantNext 1), .disc 0, .kat 2]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .apex 2, .kat 3]),
  (.sig 1, [.beth (.punctNext 1), .disc 0, .kat 2]),
  (.sig 1, [.disc 0, .kat 2, .apex 3, .part 4]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .apex 2, .kat 3]),
  (.sig 1, [.disc 0, .apex 2, .kat 3, .part 4]),
  (.sig 1, [.beth (.fortCantNext 0), .fort 0, .wide 2]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .wide 2]),
  (.disc 0, [.kat 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .kat 1, .wide 2]),
  (.fort 0, [.kat 1, .wide 2]),
  (.beth (.fortCantNext 0), [.fort 0, .kat 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 2]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 2, .kat 2]),
  (.sig 1, [.beth (.punctNext 0), .fort 0, .wide 2]),
  (.sig 1, [.fort 0, .wide 2, .part 3]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .wide 2]),
  (.sig 1, [.disc 0, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .kat 1, .wide 2]),
  (.disc 0, [.kat 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.fort 0, .kat 1, .wide 2]),
  (.fort 0, [.kat 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .tail 2]),
  (.disc 0, [.tail 2, .part 3]),
  (.sig 2, [.disc 0, .kat 1, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .tail 2, .kat 2]),
  (.disc 0, [.tail 2, .kat 2, .part 3]),
  (.disc 0, [.tail 2, .kat 3]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 2, .kat 3]),
  (.disc 0, [.tail 2, .apex 3, .part 4]),
  (.beth (.punctNext 0), [.disc 0, .tail 2, .kat 3]),
  (.disc 0, [.tail 2, .kat 3, .part 4]),
  (.sig 2, [.beth (.fortCantNext 0), .disc 0, .kat 1, .wide 3]),
  (.sig 1, [.disc 0, .kat 2, .wide 3]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .kat 2, .wide 3]),
  (.sig 2, [.beth (.punctNext 0), .disc 0, .kat 1, .wide 3]),
  (.sig 2, [.disc 0, .kat 1, .wide 3, .part 4]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .kat 2, .wide 3]),
  (.sig 1, [.disc 0, .kat 2, .wide 3, .part 4]),
  (.sig 0, [.beth (.fortCantNext 0), .ad 1]),
  (.beth (.fortCantNext 0), [.disc 0, .ad 1]),
  (.beth (.fortCantNext 0), [.tail 1, .ad 1]),
  (.sig 0, [.beth (.punctNext 0), .ad 1]),
  (.sig 0, [.ad 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .ad 1]),
  (.disc 0, [.ad 1, .part 2]),
  (.beth (.punctNext 0), [.tail 1, .ad 1]),
  (.tail 1, [.ad 1, .part 2]),
  (.disc 0, [.fort 1, .part 2]),
  (.sig 0, [.disc 1, .part 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .kat 2]),
  (.disc 0, [.fort 1, .apex 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .kat 2]),
  (.sig 0, [.disc 1, .kat 2, .part 3]),
  (.sig 0, [.ad 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .ad 1, .wide 2]),
  (.disc 0, [.ad 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .ad 1, .wide 2]),
  (.tail 1, [.ad 1, .wide 2]),
  (.beth (.fortCantNext 0), [.tail 1, .ad 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .fort 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .kat 2, .wide 2]),
  (.sig 0, [.beth (.punctNext 0), .ad 1, .wide 2]),
  (.sig 0, [.ad 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .ad 1, .wide 2]),
  (.disc 0, [.ad 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.tail 1, .ad 1, .wide 2]),
  (.tail 1, [.ad 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .fort 1, .wide 2]),
  (.disc 0, [.fort 1, .wide 2, .part 3]),
  (.sig 2, [.disc 0, .fort 1, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .wide 2]),
  (.sig 0, [.disc 1, .wide 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .kat 2, .wide 2]),
  (.sig 0, [.disc 1, .kat 2, .wide 2, .part 3]),
  (.sig 0, [.disc 1, .wide 2, .kat 3]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .wide 2, .kat 3]),
  (.sig 2, [.disc 0, .fort 1, .apex 3, .part 4]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .wide 2, .kat 3]),
  (.sig 0, [.disc 1, .wide 2, .kat 3, .part 4]),
  (.sig 2, [.beth (.fortCantNext 0), .disc 0, .fort 1, .wide 3]),
  (.sig 0, [.disc 1, .kat 2, .wide 3]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .kat 2, .wide 3]),
  (.sig 2, [.beth (.punctNext 0), .disc 0, .fort 1, .wide 3]),
  (.sig 2, [.disc 0, .fort 1, .wide 3, .part 4]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .kat 2, .wide 3]),
  (.sig 0, [.disc 1, .kat 2, .wide 3, .part 4]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .ad 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .ad 2]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .ad 2]),
  (.sig 1, [.disc 0, .ad 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .ad 2]),
  (.sig 0, [.disc 1, .ad 2, .part 3]),
  (.sig 1, [.disc 0, .ad 2, .wide 3]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .ad 2, .wide 3]),
  (.sig 0, [.disc 1, .ad 2, .wide 3]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .ad 2, .wide 3]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .ad 2, .wide 3]),
  (.sig 1, [.disc 0, .ad 2, .wide 3, .part 4]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .ad 2, .wide 3]),
  (.sig 0, [.disc 1, .ad 2, .wide 3, .part 4])
]

/-- Finite sums ordered by the key of their resulting dense rank. -/
def LargePower.recipes : List LargePower.Recipe :=
  LargePower.firstRecipes ++ LargePower.lastRecipes

/-- Additional profiles with no invariant strictly between ℵ₀ and the continuum. -/
def largePowerRanks : List Rank8 := LargePower.recipes.map LargePower.rank

/-- The profiles have strictly increasing keys and satisfy the CH rule
while failing the GCH rule. -/
theorem largePowerRanks_summary :
    largePowerRanks.length = 319 ∧ isStrictlySorted (largePowerRanks.map Rank8.key) = true ∧
      largePowerRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem largePowerRanks_length : largePowerRanks.length = 319 :=
  largePowerRanks_summary.1

theorem largePowerRanks_nodup : largePowerRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key largePowerRanks largePowerRanks_summary.2.1

theorem largePowerRanks_rules {r : Rank8} (hr : r ∈ largePowerRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp largePowerRanks_summary.2.2 r hr

/-- All the listed sums exist in the same model. -/
theorem largePowerRanks_realised (h : LargePower.Hyp) {r : Rank8} (hr : r ∈ largePowerRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, -, rfl⟩ := List.mem_map.mp hr
  exact LargePower.rank_realised h p

/-- Every listed profile has opposite outcomes under the two hypotheses. -/
theorem strict_independence_largePowerRanks {r : Rank8} (hr : r ∈ largePowerRanks) :
    (LargePower.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ largePowerRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (largePowerRanks_rules hr).2 X⟩

assert_standard_axioms largePowerRanks_realised
assert_standard_axioms strict_independence_largePowerRanks

end TopologyByExample.Cardinals

end
end _Consolidated_003
