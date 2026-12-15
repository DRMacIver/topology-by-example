/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargePowerApex
public import TopologyByExample.Cardinals.LargePowerDense
public import TopologyByExample.Cardinals.LargePowerTail
public import TopologyByExample.Cardinals.LargePowerPuncture

/-!
# Disjoint sums when the power set of the continuum is large

Insert five successor levels between the continuum and its power set.
The remaining levels are the original Beth chain. A nonempty finite list
of spaces gives an exact profile by taking maxima in this common order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.LargePower

/-- Enough room for five successive cardinals strictly between the
continuum and its power set. -/
abbrev Hyp : Prop :=
  (Order.succ^[5]) (𝔠 : Cardinal.{0}) < 2 ^ (𝔠 : Cardinal.{0})

/-- CH with a power set of the continuum at least ℵ_ω supplies the gap. -/
theorem of_ch_and_large_power (h : (𝔠 : Cardinal.{0}) = aleph 1 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})) : Hyp := by
  refine lt_of_lt_of_le ?_ h.2
  rw [h.1]
  have he (n : ℕ) : (Order.succ^[n]) (aleph.{0} 1) = aleph (n + 1 : ℕ) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Cardinal.succ_aleph]
      simp
  rw [he]
  exact aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)

/-- Level zero is countable, followed by the continuum and its first
five successors, then the Beth chain from `ℶ₂` onwards. -/
noncomputable def chain : Nat → Cardinal.{0}
  | 0 => ℵ₀
  | n + 1 => if n < 6 then (Order.succ^[n]) 𝔠 else bethChain (n - 4)

theorem chain_zero : chain 0 = ℵ₀ := rfl

theorem chain_one : chain 1 = 𝔠 := rfl

theorem chain_seven : chain 7 = 2 ^ (𝔠 : Cardinal.{0}) := by
  change bethChain 2 = _
  rw [bethChain_succ, bethChain_one]

theorem chain_strictMono (h : Hyp) : StrictMono chain := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  cases n with
  | zero => exact aleph0_lt_continuum
  | succ n =>
    rcases lt_trichotomy n 5 with hn | rfl | hn
    · rw [chain, chain, ite_eq_left (by omega), ite_eq_left (by omega),
        Function.iterate_succ_apply']
      exact Order.lt_succ _
    · rw [show 5 + 1 + 1 = 7 by rfl, chain_seven]
      exact h
    · rw [chain, chain, ite_eq_right (by omega), ite_eq_right (by omega)]
      exact bethChain_strictMono (by omega)

theorem chain_succ (i : Fin 5) :
    Order.succ (chain (i.val + 1)) = chain (i.val + 2) := by
  rw [chain, chain, ite_eq_left (by omega), ite_eq_left (by omega),
    Function.iterate_succ_apply']

theorem chain_above (h : Hyp) (i : Fin 5) : (𝔠 : Cardinal.{0}) < chain (i.val + 2) :=
  chain_strictMono h (show 1 < i.val + 2 by omega)

theorem chain_below (h : Hyp) (i : Fin 5) : chain (i.val + 2) < 2 ^ (𝔠 : Cardinal.{0}) := by
  rw [← chain_seven]
  exact chain_strictMono h (by omega)

/-- Index of a Beth level after the five insertions. -/
def bethIdx : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => n + 7

theorem chain_bethIdx (n : Nat) : chain (bethIdx n) = bethChain n := by
  match n with
  | 0 => exact chain_zero
  | 1 => exact (chain_one).trans bethChain_one.symm
  | n + 2 => rw [bethIdx, chain, ite_eq_right (by omega), show n + 6 - 4 = n + 2 by omega]

/-- Basic summands at the new levels and all existing Beth summands.
The index `i : Fin 5` selects the level `i + 2`. -/
inductive Atom where
  | beth (a : ZfcAtom)
  | disc (i : Fin 5)
  | fort (i : Fin 5)
  | sig (i : Fin 5)
  | tail (i : Fin 5)
  | kat (i : Fin 5)
  | wide (i : Fin 5)
  | ad (i : Fin 5)
  | part (i : Fin 5)
  | dense (i : Fin 5)
  | apex (i : Fin 5)

/-- Exact levels of the six cardinal functions. -/
def Atom.vec : Atom → Fin 6 → Nat
  | .beth a => fun j ↦ bethIdx (a.vec j)
  | .disc i => let k := i.val + 2; ![k, k, k, k, 0, k]
  | .fort i => let k := i.val + 2; ![k, k, k, 0, k, k]
  | .sig i => let k := i.val + 2; ![0, k, k, 0, k, k]
  | .tail i => let k := i.val + 2; ![0, k, k, i.val + 1, i.val + 1, k]
  | .kat i => let k := i.val + 2; ![0, 1, k, k, 1, k]
  | .wide i => let k := i.val + 2; ![0, k, k, 1, 1, k]
  | .ad i => let k := i.val + 2; ![k, k, k, 1, 1, k]
  | .part i => ![0, 0, i.val + 2, 0, 1, 7]
  | .dense i => let k := i.val + 2; ![0, 0, k, k, 1, k]
  | .apex i => let k := i.val + 2; ![0, 0, k, 0, k, 1]

/-- Every atomic vector comes from an infinite Hausdorff space. -/
theorem Atom.realised (h : Hyp) (a : Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (a.vec j) := by
  have lo (n : Nat) : ℵ₀ ≤ chain n := by
    rw [← chain_zero]
    exact (chain_strictMono h).monotone (Nat.zero_le n)
  cases a with
  | beth b =>
    refine ⟨b.space, b.instTop, b.instInf, b.instT2, ?_⟩
    rw [b.sound]
    exact funext fun j ↦ (chain_bethIdx (b.vec j)).symm
  | disc i =>
    have hk := lo (i.val + 2)
    refine ⟨DiscreteCard (chain (i.val + 2)), inferInstance, DiscreteCard.infinite hk,
      inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, DiscreteCard.cellularity_eq hk,
      DiscreteCard.density_eq hk, DiscreteCard.weight_eq hk, DiscreteCard.lindelofDegree_eq hk,
      DiscreteCard.character_eq, DiscreteCard.card_eq hk]
  | fort i =>
    have hk := lo (i.val + 2)
    refine ⟨FortCard (chain (i.val + 2)), inferInstance, FortCard.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, FortCard.cellularity_eq hk,
      FortCard.density_eq hk, FortCard.weight_eq hk, FortCard.lindelofDegree_eq,
      FortCard.character_eq hk, FortCard.card_eq hk]
  | sig i =>
    have hk := lo (i.val + 2)
    refine ⟨SigmaZero (chain (i.val + 2)), inferInstance, SigmaZero.infinite hk, inferInstance, ?_⟩
    funext j
    fin_cases j <;> simp [Atom.vec, classicSixVec, chain_zero, SigmaZero.cellularity_eq,
      SigmaZero.density_eq hk, SigmaZero.weight_eq hk, SigmaZero.lindelofDegree_eq,
      SigmaZero.character_eq hk, SigmaZero.card_eq hk]
  | tail i =>
    have hk := lo (i.val + 1)
    refine ⟨FinalSegCantor _ hk, inferInstance, FinalSegTop.infinite hk,
      FinalSegCantor.t2Space hk, ?_⟩
    rw [classicSixVec_finalSegCantor hk, chain_succ i]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero]
  | kat i =>
    have hk := (chain_above h i).le
    have hs := (chain_below h i).le
    refine ⟨KatetovDenseSub 𝔠 (chain (i.val + 2)), inferInstance,
      KatetovDenseSub.infinite aleph0_le_continuum hk hs, inferInstance, ?_⟩
    rw [classicSixVec_katetovDenseSub aleph0_le_continuum hk hs]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | wide i =>
    have hk : 𝔠 ≤ chain (i.val + 1) := by
      rw [← chain_one]
      exact (chain_strictMono h).monotone (by omega)
    have hs : Order.succ (chain (i.val + 1)) ≤ 2 ^ (𝔠 : Cardinal.{0}) := by
      rw [chain_succ i]
      exact (chain_below h i).le
    obtain ⟨X, t, hX, ht, hv⟩ := exists_wideTail hk hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, chain_succ i]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | ad i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_wideDuplicate (chain_above h i).le (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_one]
  | part i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_partialPuncture (chain_above h i) (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one, chain_seven]
  | dense i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_wideDense (chain_above h i) (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]
  | apex i =>
    obtain ⟨X, t, hX, ht, hv⟩ :=
      exists_partialApex (chain_above h i).le (chain_below h i).le
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv]
    funext j
    fin_cases j <;> simp [Atom.vec, chain_zero, chain_one]

/-- One initial summand and any finite number of further summands. -/
abbrev Recipe := Atom × List Atom

/-- Take maxima over all summands. -/
def levels (a : Atom) : List Atom → Fin 6 → Nat
  | [] => a.vec
  | b :: bs => fun j ↦ max (b.vec j) (levels a bs j)

theorem levels_realised (h : Hyp) (a : Atom) (l : List Atom) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ chain (levels a l j) := by
  induction l with
  | nil => exact a.realised h
  | cons b bs ih =>
    obtain ⟨X, t, hX, ht, hv⟩ := b.realised h
    obtain ⟨Y, s, hY, hs, hw⟩ := ih
    refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
    funext j
    rw [classicSixVec_sum, congrFun hv j, congrFun hw j]
    exact ((chain_strictMono h).monotone.map_max).symm

/-- Compress the cardinal levels of a sum to a dense rank. -/
def rank (p : Recipe) : Rank8 :=
  let v := levels p.1 p.2
  denseRankNat8 ![0, 1, v 0, v 1, v 2, v 3, v 4, v 5]

/-- Rank evaluation of the disjoint sums is sound. -/
theorem rank_realised (h : Hyp) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := levels_realised h p.1 p.2
  refine ⟨X, t, hX, ht, ?_⟩
  let v := levels p.1 p.2
  have he : classicEightVec X = fun i ↦ chain
      ((![0, 1, v 0, v 1, v 2, v 3, v 4, v 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact chain_zero.symm
    · exact (chain_one).symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [he, denseRank8_comp_strictMono (chain_strictMono h)]
  rfl

end TopologyByExample.Cardinals.LargePower
