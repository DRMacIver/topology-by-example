/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Directions
public import TopologyByExample.Theorems.PL.Motion.Cumulative
public import TopologyByExample.Theorems.OrderRealizationProduct
public import Mathlib.Order.Cover
import Mathlib.Tactic.Linarith

/-!
# Reading the two sides of a cover in the face order

For a cover p < q, the strict lower set of q and strict upper set of p
are disjoint. Together they carry any chain meeting the pair. Conversely,
two such distributions can be added whenever at least one endpoint has
positive weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample TopologyByExample.PL.Directions

namespace TopologyByExample.PL.Edge

variable {P : Type*} [PartialOrder P] [Fintype P] {p q : P}

local notation "R" => McCord.Realization P

/-- Weights strictly below a vertex. -/
def below (x : R) (p : P) : Directions (Iio p) := cut _ x.weight x.chainMass

/-- Weights strictly above a vertex. -/
def above (x : R) (p : P) : Directions (Ioi p) := cut _ x.weight x.chainMass

theorem below_wt (x : R) {i : P} (h : i < p) : (below x p).wt i = x.weight i :=
  cut_wt x.chainMass h

theorem above_wt (x : R) {i : P} (h : p < i) : (above x p).wt i = x.weight i :=
  cut_wt x.chainMass h

theorem continuous_below (p : P) : Continuous (fun x : R ↦ below x p) :=
  continuous_cut _ (fun x : R ↦ x.chainMass) McCord.Realization.continuous_weight

theorem continuous_above (p : P) : Continuous (fun x : R ↦ above x p) :=
  continuous_cut _ (fun x : R ↦ x.chainMass) McCord.Realization.continuous_weight

theorem below_mass (x : R) (p : P) : (below x p).mass = prior x.weight p := by
  classical
  rw [mass, prior, lower, Finset.sum_filter]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  split
  · exact below_wt _ ‹_›
  · exact off _ ‹_›

theorem split_weight (h : p ⋖ q) {x : R} (hx : 0 < x.weight p + x.weight q) (i : P) :
    (below x q).wt i + (above x p).wt i = x.weight i := by
  by_cases hil : i < q
  · rw [below_wt x hil, (above x p).off (fun hi ↦ h.2 hi hil), add_zero]
  by_cases hir : p < i
  · rw [above_wt x hir, (below x q).off hil, zero_add]
  rw [(below x q).off hil, (above x p).off hir, add_zero]
  refine le_antisymm (x.weight_nonneg _) (not_lt.mp fun hi ↦ ?_)
  rcases lt_or_ge 0 (x.weight p) with hp | hp
  · have hip := (x.weight_comparable hi hp).resolve_right fun hpi ↦
      hil ((hpi.eq_or_lt.resolve_right hir).symm.trans_lt h.lt)
    exact hil (hip.trans_lt h.lt)
  · have hq : 0 < x.weight q := by linarith only [hx, hp]
    rcases x.weight_comparable hq hi with hiq | hiq
    · exact hir (h.lt.trans_le hiq)
    · exact hir (h.lt.trans_eq (hiq.eq_or_lt.resolve_right hil).symm)

theorem split_mass (h : p ⋖ q) {x : R} (hx : 0 < x.weight p + x.weight q) :
    (below x q).mass + (above x p).mass = 1 := by
  rw [mass, mass, ← Finset.sum_add_distrib]
  exact (Finset.sum_congr rfl fun i _ ↦ split_weight h hx i).trans x.sum_weight

omit [Fintype P] in
theorem le_of_below (h : p ⋖ q) {v : Directions (Iio q)} (hp : 0 < v.wt p)
    {i : P} (hi : 0 < v.wt i) : i ≤ p := by
  rcases v.chain.comparable hi hp with he | he
  · exact he
  · exact (he.eq_or_lt.resolve_right fun h' ↦ h.2 h' (v.mem hi)).ge

omit [Fintype P] in
theorem ge_of_above (h : p ⋖ q) {w : Directions (Ioi p)} (hq : 0 < w.wt q)
    {i : P} (hi : 0 < w.wt i) : q ≤ i := by
  rcases w.chain.comparable hq hi with he | he
  · exact he
  · exact (he.eq_or_lt.resolve_right fun h' ↦ h.2 (w.mem hi) h').ge

omit [Fintype P] in
private theorem chain_add (h : p ⋖ q) {v : Directions (Iio q)} {w : Directions (Ioi p)}
    (hx : 0 < v.wt p + w.wt q) : McCord.ChainMass (v.wt + w.wt) := by
  have cross (i j) (hi : 0 < v.wt i) (hj : 0 < w.wt j) : i ≤ j := by
    rcases lt_or_ge 0 (v.wt p) with hp | hp
    · exact ((le_of_below h hp hi).trans_lt (w.mem hj)).le
    · have hq : 0 < w.wt q := by linarith only [hx, hp]
      exact (show i < q from v.mem hi).le.trans (ge_of_above h hq hj)
  have hs (i : P) (hi : 0 < (v.wt + w.wt) i) : 0 < v.wt i ∨ 0 < w.wt i := by
    rw [Pi.add_apply] at hi
    exact or_iff_not_imp_left.mpr fun hn ↦ by linarith only [hi, not_lt.mp hn]
  refine ⟨fun i ↦ add_nonneg (v.nonneg i) (w.nonneg i), fun i j hi hj ↦ ?_⟩
  rcases hs i hi with hi' | hi' <;> rcases hs j hj with hj' | hj'
  · exact v.chain.comparable hi' hj'
  · exact Or.inl (cross i j hi' hj')
  · exact Or.inr (cross j i hj' hi')
  · exact w.chain.comparable hi' hj'

theorem exists_parts (h : p ⋖ q) (v : Directions (Iio q)) (w : Directions (Ioi p))
    (hm : v.mass + w.mass = 1) (hx : 0 < v.wt p + w.wt q) :
    ∃ x : R, below x q = v ∧ above x p = w := by
  let f := v.wt + w.wt
  have hf := chain_add h hx
  let x : R := ⟨f, hf.nonneg, by
    change (∑ i, (v.wt i + w.wt i)) = 1
    rw [Finset.sum_add_distrib]
    exact hm, hf.comparable⟩
  have he (i) : x.weight i = v.wt i + w.wt i := rfl
  refine ⟨x, ext fun i ↦ ?_, ext fun i ↦ ?_⟩
  · by_cases hi : i < q
    · rw [below_wt x hi, he, w.off (fun hj ↦ h.2 hj hi), add_zero]
    rw [(below x q).off hi, v.off hi]
  · by_cases hi : p < i
    · rw [above_wt x hi, he, v.off (fun hj ↦ h.2 hi hj), zero_add]
    rw [(above x p).off hi, w.off hi]

end TopologyByExample.PL.Edge
