/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Blocks
public import TopologyByExample.Forcing.RandomAutomorphisms.Lifts
public import TopologyByExample.Forcing.RandomSouslin.Bits
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Testing clopen names in a generic extension

The graph of the generic point is recognized by a bounded formula with the generic
filter and a ground-model table of coin conditions as parameters. A second bounded
formula recognizes the set of natural numbers read by a clopen code.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns Forcing.RandomPartition

/-- A table of the conditions for a head at each coordinate. -/
def coinTable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hω : ZFSet.omega ⊆ κ) : ZFSet.{u} :=
  ZFSet.pairSep (IsCoin M.carrier) κ (randomPoset M.carrier κ hκ hω).P

/-- The graph of the sequence of coins, using the generic filter and the table. -/
def Coins (κ z one two C G g : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ two g ∧ ∀ ξ ∈ κ,
    (ZFSet.pair ξ one ∈ g ↔ ∃ p ∈ G, ZFSet.pair ξ p ∈ C) ∧
    (ZFSet.pair ξ z ∈ g ↔ ¬ ∃ p ∈ G, ZFSet.pair ξ p ∈ C)

theorem coins_def (κ z one two C G g : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Coins (ρ κ) (ρ z) (ρ one) (ρ two) (ρ C) (ρ G) (ρ g) :=
  .and (.isFunc κ two g) (.ball κ (.and
    (.iff (.pair_mem 0 (one + 1) (g + 1)) (.bex (G + 1) (.pair_mem 1 0 (C + 2))))
    (.iff (.pair_mem 0 (z + 1) (g + 1)) (.not (.bex (G + 1) (.pair_mem 1 0 (C + 2)))))))

/-- A set obtained by evaluating the clopen code `c` along `e`. -/
def Evaluates (w W g e c A : ZFSet.{u}) : Prop :=
  A ⊆ w ∧ ∀ n ∈ w, n ∈ A ↔ ∃ t ∈ W, ZFSet.pair n t ∈ c ∧ Follows g e t

theorem evaluates_def (w W g e c A : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Evaluates (ρ w) (ρ W) (ρ g) (ρ e) (ρ c) (ρ A) :=
  .and (.subset A w) (.ball w (.iff (.mem 0 (A + 1)) (.bex (W + 1)
    (.and (.pair_mem 1 0 (c + 2)) (pureDelta0_follows (g + 2) (e + 2) 0)))))

variable {M : CTM.{u}} {κ e c g A : ZFSet.{u}} {x : ZFSet.{u} → Bool}
  (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)

theorem coinTable_mem : coinTable hκ hω ∈ M.carrier :=
  pairSep_mem definable2_isCoin hκ (randomPoset _ κ hκ hω).P_mem

private theorem bit_true {b : Bool} : zfNat.{u} 1 = bit b ↔ b = true := by
  change bit.{u} true = bit b ↔ _
  rw [bit_injective.eq_iff, eq_comm]

private theorem bit_false {b : Bool} : zfNat.{u} 0 = bit b ↔ ¬ b = true := by
  change bit.{u} false = bit b ↔ _
  rw [bit_injective.eq_iff]
  cases b <;> simp

theorem coins_iff (hx : Gen hκ hω x) :
    Coins κ (zfNat 0) (zfNat 1) (zfNat 2) (coinTable hκ hω)
      (genericSet (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x)) g ↔
        g = graph x κ := by
  let P := randomPoset M.carrier κ hκ hω
  have h (ξ) (hξ : ξ ∈ κ) : (∃ p ∈ genericSet P (pointFilter M hκ hω x),
      ZFSet.pair ξ p ∈ coinTable hκ hω) ↔ x ξ = true := by
    constructor
    · rintro ⟨p, hp, hc⟩
      obtain ⟨hpP, hxp⟩ := (mem_genericSet hx.subset).mp hp
      have hxp : x ∈ randomSet p := hxp
      rw [coinTable, pair_mem_pairSep] at hc
      rwa [hc.2.2.randomSet hκ hω hpP] at hxp
    · intro hh
      obtain ⟨p, hp, hc⟩ := exists_isCoin hκ hω hξ
      refine ⟨p, (mem_genericSet hx.subset).mpr ⟨hp, ?_⟩,
        pair_mem_pairSep.mpr ⟨hξ, hp, hc⟩⟩
      rwa [hc.randomSet hκ hω hp]
  constructor
  · rintro ⟨hg, ht⟩
    refine isFunc_ext hg (graph_isFunc x κ) fun ξ hξ ↦ ?_
    have hbit : ZFSet.pair ξ (bit (x ξ)) ∈ g := by
      cases he : x ξ
      · exact (ht ξ hξ).2.mpr (mt (h ξ hξ).mp (by simp [he]))
      · exact (ht ξ hξ).1.mpr ((h ξ hξ).mpr he)
    exact (apply_eq_of_mem (isFunction_of_isFunc hg) hbit).trans
      (apply_eq_of_mem (isFunction_of_isFunc (graph_isFunc x κ))
        (pair_mem_graph.mpr ⟨hξ, rfl⟩)).symm
  · rintro rfl
    refine ⟨graph_isFunc x κ, fun ξ hξ ↦ ?_⟩
    rw [pair_mem_graph, pair_mem_graph, and_iff_right hξ, and_iff_right hξ,
      bit_true, bit_false, h ξ hξ]
    simp

theorem eq_st_iff {B : Set ℕ} :
    A = st B ↔ A ⊆ ZFSet.omega ∧ ∀ n : ℕ, zfNat n ∈ A ↔ n ∈ B := by
  constructor
  · rintro rfl
    exact ⟨st_subset B, fun _ ↦ en_mem_st⟩
  · rintro ⟨ha, h⟩
    refine ZFSet.ext fun z ↦ ?_
    by_cases hz : z ∈ ZFSet.omega
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
      exact (h n).trans en_mem_st.symm
    · exact iff_of_false (mt (@ha z) hz) (mt (@st_subset.{u} ℕ _ B z) hz)

theorem eq_st_test {B : Set ℕ} {T : ZFSet.{u} → Prop}
    (h : ∀ n : ℕ, T (zfNat n) ↔ n ∈ B) :
    (A ⊆ ZFSet.omega ∧ ∀ n ∈ ZFSet.omega, n ∈ A ↔ T n) ↔ A = st B := by
  rw [eq_st_iff]
  refine and_congr_right fun _ ↦ ⟨fun ht n ↦ (ht _ (zfNat_mem_omega n)).trans (h n),
    fun ht n hn ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  exact (ht i).trans (h i).symm

theorem evaluates_iff (he : IsInjection ZFSet.omega κ e) :
    Evaluates ZFSet.omega rndBinSeqs (graph x κ) e c A ↔ A = st (value c (along x e)) := by
  refine eq_st_test fun n ↦ ?_
  constructor
  · rintro ⟨t, ht, hc, hf⟩
    obtain ⟨z, l, rfl⟩ := exists_word ht
    have hh : word z l = word (along x e) l := word_eq_iff.mpr fun i hi ↦
      bit_injective (pair_mem_graph.mp (hf.apply (pair_along he i)
        (pair_mem_word.mpr ⟨i, hi, rfl, rfl⟩))).2
    exact ⟨l, hh ▸ hc⟩
  · rintro ⟨l, hl⟩
    exact ⟨_, word_mem _ _, hl, follows_word he x l⟩

end TopologyByExample.RandomAutomorphisms
