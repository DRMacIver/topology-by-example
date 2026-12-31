/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Columns
public import TopologyByExample.Forcing.ContinuumPartition.Good

/-!
# Density of the two alternatives

Starting with an arbitrary condition, put at each ordered pair a stronger
condition forcing the corresponding edge whenever possible. Thin to a
uniform matrix. Possibility of the edge is constant on its increasing
pairs. In the positive case the common root of the rows gives a witness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U A r e f E p : ZFSet.{u}} {hk : κ ∈ M}
  {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

theorem exists_matrix (h : Definable3 M F) (hp : p ∈ (poset hk).P) :
    ∃ f ∈ M, IsFunc (prod κ κ) (poset hk).P f ∧
      ∀ i ∈ κ, ∀ j ∈ κ, (poset hk).Le (entry f i j) p ∧
        (Possible hk F p i j → F (entry f i j) i j) := by
  have hpM := cond_mem hp
  have hl := (poset hk).le_mem
  let R (t q : ZFSet.{u}) := (poset hk).Le q p ∧
    ∃ i ∈ κ, ∃ j ∈ κ, t = pair i j ∧ (Possible hk F p i j → F q i j)
  have hd : Definable2 M R := by
    unfold R ForcingPoset.Le
    zfdef [h, possible_definable hk h]
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable (prod_mem hk hk)
    (poset hk).P_mem hd fun t ht ↦ by
      obtain ⟨i, hi, j, hj, rfl⟩ := mem_prod.mp ht
      by_cases he : Possible hk F p i j
      · obtain ⟨q, hq, hle, hq'⟩ := he
        exact ⟨q, hq, hle, i, hi, j, hj, rfl, fun _ ↦ hq'⟩
      exact ⟨p, hp, .refl hp, i, hi, j, hj, rfl, fun h ↦ (he h).elim⟩
  refine ⟨f, hf, hff, fun i hi j hj ↦ ?_⟩
  obtain ⟨hle, _, _, _, _, he, hq⟩ := hsel _ (pair_mem_prod.mpr ⟨hi, hj⟩)
  obtain ⟨rfl, rfl⟩ := pair_inj.mp he
  exact ⟨hle, hq⟩

theorem Root.positive (w : IsWeaklyCompactIn M κ) (h : Root w.mem U e f E A r)
    (hm : ∀ ⦃q s i j⦄, (poset w.mem).Le s q → F q i j → F s i j)
    (hedge : ∀ i ∈ U, ∀ j ∈ U, i ∈ j → F (entry f i j) i j) : Good w.mem F r := by
  refine ⟨U, h.indices, h.cof, .inr ⟨A, h.mem, fun _ hb _ _ hp ↦ row_dense w h hb hp,
    fun D hd hs hc p hp ↦ ?_⟩⟩
  obtain ⟨q, hq, hqp, j, hj, hj'⟩ := Rows.column_dense w h.toRows hd hs hc hp
  refine ⟨q, hq, hqp, j, hj, fun i hi ↦ ⟨(hj' i hi).1, fun t _ ht ht' ↦ ?_⟩⟩
  exact hm (le_pieces (h.cond (hs hi) hj) ht ht' (hj' i hi).2)
    (hedge i (hs hi) j hj (hj' i hi).1)

/-- For a definable downward closed relation on conditions and pairs of indices,
good conditions are dense. -/
theorem good_dense (w : IsWeaklyCompactIn M κ) (h : Definable3 M F)
    (hm : ∀ ⦃q s i j⦄, (poset w.mem).Le s q → F q i j → F s i j)
    (hp : p ∈ (poset w.mem).P) :
    ∃ r ∈ (poset w.mem).P, (poset w.mem).Le r p ∧ Good w.mem F r := by
  have hpM := cond_mem hp
  let E := pairSep (Possible w.mem F p) κ κ
  have he : E ∈ M := pairSep_mem (by zfdef [possible_definable w.mem h]) w.mem w.mem
  obtain ⟨f, hf, hff, hspec⟩ := exists_matrix h hp
  obtain ⟨U, e, hu⟩ := exists_uniform w hf hff he
  have hbit {i j} (g : Inc U i j) : pair i j ∈ E ↔ Possible w.mem F p i j := by
    rw [show E = _ from rfl, pair_mem_pairSep]
    simp [hu.cof.1 g.first, hu.cof.1 g.second]
  obtain ⟨a, ha⟩ := hu.inhabited
  obtain ⟨b, hab⟩ := hu.later ha
  by_cases hy : pair a b ∈ E
  · obtain ⟨A, hA⟩ := hu.exists_rows
    obtain ⟨r, hr⟩ := hA.exists_root
    refine ⟨r, hr.root_cond, hr.le (fun i hi j hj _ ↦
      (hspec i (hu.cof.1 hi) j (hu.cof.1 hj)).1), Root.positive w hr hm fun i hi j hj hij ↦ ?_⟩
    have g : Inc U i j := ⟨hi, hj, hij⟩
    exact (hspec i (hu.cof.1 hi) j (hu.cof.1 hj)).2 ((hbit g).mp ((hu.bit hab g).mp hy))
  refine ⟨p, hp, .refl hp, U, hu.indices, hu.cof, .inl fun i hi j hj hij he ↦ ?_⟩
  have g : Inc U i j := ⟨hi, hj, hij⟩
  exact hy ((hu.bit hab g).mpr ((hbit g).mpr he))

end TopologyByExample.Forcing.CohenPseudoProduct
