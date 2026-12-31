/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Uniform
public import TopologyByExample.Forcing.ContinuumPartition.Unions

/-!
# Diagonal overlap tables

If the same ordered pair of labels occurs on every edge of a triangle,
the labels must be equal. Four increasing indices supply such a triangle
for each of the two overlap tables. The uniformity of letters now gives
agreement of conditions with one index fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct.Uniform

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U e f E : ZFSet.{u}} {hk : κ ∈ M}
  {i j k l n m p q r x : ZFSet.{u}}

theorem triangle (h : Uniform hk U e f E) (hp : p ∈ (poset hk).P)
    (hr : r ∈ (poset hk).P) (hpq : Overlap e p q n m) (hpr : Overlap e p r n m)
    (hqr : Overlap e q r n m) : n = m := by
  obtain ⟨x, hx, -, hnx, hmx⟩ := hpq
  obtain ⟨y, hy, hy', hny, hmy⟩ := hpr
  obtain ⟨z, -, hz, hnz, hmz⟩ := hqr
  obtain rfl := (h.inj hp).apply_inj hx hy (hnx.symm.trans hny)
  obtain rfl := (h.inj hr).apply_inj hy' hz (hmy.symm.trans hmz)
  exact hnz.trans hmx.symm

theorem row_diagonal (h : Uniform hk U e f E) (g : IncreasingTriple U i j k)
    (h₁ : x ∈ dom (entry f i j)) (h₂ : x ∈ dom (entry f i k)) :
    label e (entry f i j) x = label e (entry f i k) x := by
  obtain ⟨l, hl⟩ := h.later g.third
  have gi : IncreasingTriple U i j l :=
    ⟨g.first, g.second, hl.second, g.left, h.lt_trans hl.second hl.lt g.right⟩
  have gj : IncreasingTriple U i k l :=
    ⟨g.first, g.third, hl.second, (h.outer g).lt, hl.lt⟩
  have hn := h.label_mem (h.cond g.first g.second) h₁
  have hm := h.label_mem (h.cond g.first g.third) h₂
  exact h.triangle (h.cond g.first g.second) (h.cond g.first hl.second)
    ⟨x, h₁, h₂, rfl, rfl⟩
    ((h.row g gi hn hm).mp ⟨x, h₁, h₂, rfl, rfl⟩)
    ((h.row g gj hn hm).mp ⟨x, h₁, h₂, rfl, rfl⟩)

theorem column_diagonal (h : Uniform hk U e f E) (g : IncreasingTriple U i j k)
    (h₁ : x ∈ dom (entry f i k)) (h₂ : x ∈ dom (entry f j k)) :
    label e (entry f i k) x = label e (entry f j k) x := by
  obtain ⟨l, hl⟩ := h.later g.third
  have gi : IncreasingTriple U i j l :=
    ⟨g.first, g.second, hl.second, g.left, h.lt_trans hl.second hl.lt g.right⟩
  have gj : IncreasingTriple U i k l :=
    ⟨g.first, g.third, hl.second, (h.outer g).lt, hl.lt⟩
  have gk : IncreasingTriple U j k l := ⟨g.second, g.third, hl.second, g.right, hl.lt⟩
  have hn := h.label_mem (h.cond g.first g.third) h₁
  have hm := h.label_mem (h.cond g.second g.third) h₂
  exact h.triangle (h.cond g.first hl.second) (h.cond g.third hl.second)
    ((h.column g gi hn hm).mp ⟨x, h₁, h₂, rfl, rfl⟩)
    ((h.column g gj hn hm).mp ⟨x, h₁, h₂, rfl, rfl⟩)
    ((h.column g gk hn hm).mp ⟨x, h₁, h₂, rfl, rfl⟩)

theorem trichotomy (h : Uniform hk U e f E) (hi : i ∈ U) (hj : j ∈ U) :
    i ∈ j ∨ i = j ∨ j ∈ i :=
  IsOrdinal.mem_trichotomous (h.ord.mem (h.cof.1 hi)) (h.ord.mem (h.cof.1 hj))

theorem agree_row (h : Uniform hk U e f E) (g : Inc U i j) (g' : Inc U i k) :
    Agree (entry f i j) (entry f i k) := by
  refine fun _ hx hy ↦ h.value_eq_of_label_eq g g' hx hy ?_
  rcases h.trichotomy g.second g'.second with hjk | rfl | hkj
  · exact h.row_diagonal ⟨g.first, g.second, g'.second, g.lt, hjk⟩ hx hy
  · rfl
  exact (h.row_diagonal ⟨g.first, g'.second, g.second, g'.lt, hkj⟩ hy hx).symm

theorem agree_column (h : Uniform hk U e f E) (g : Inc U i k) (g' : Inc U j k) :
    Agree (entry f i k) (entry f j k) := by
  refine fun _ hx hy ↦ h.value_eq_of_label_eq g g' hx hy ?_
  rcases h.trichotomy g.first g'.first with hij | rfl | hji
  · exact h.column_diagonal ⟨g.first, g'.first, g.second, hij, g'.lt⟩ hx hy
  · rfl
  exact (h.column_diagonal ⟨g'.first, g.first, g.second, hji, g.lt⟩ hy hx).symm

theorem mem_right (h : Uniform hk U e f E) (hp : p ∈ (poset hk).P) (hx : x ∈ dom p)
    (ho : Overlap e p q (label e p x) m) : x ∈ dom q := by
  obtain ⟨y, hy, hy', he, -⟩ := ho
  exact (h.inj hp).apply_inj hx hy he ▸ hy'

theorem mem_left (h : Uniform hk U e f E) (hq : q ∈ (poset hk).P) (hx : x ∈ dom q)
    (ho : Overlap e p q n (label e q x)) : x ∈ dom p := by
  obtain ⟨y, hy, hy', -, he⟩ := ho
  exact (h.inj hq).apply_inj hx hy' he ▸ hy

/-- A coordinate occurring twice in a row occurs throughout it. -/
theorem common_row (h : Uniform hk U e f E) (g : IncreasingTriple U i j k)
    (h₁ : x ∈ dom (entry f i j)) (h₂ : x ∈ dom (entry f i k)) (gl : Inc U i l) :
    x ∈ dom (entry f i l) := by
  have hp := h.cond g.first g.second
  have hn := h.label_mem hp h₁
  have ho : Overlap e (entry f i j) (entry f i k) (label e (entry f i j) x)
      (label e (entry f i j) x) := ⟨x, h₁, h₂, rfl, h.row_diagonal g h₁ h₂⟩
  rcases h.trichotomy g.second gl.second with hjl | rfl | hlj
  · exact h.mem_right hp h₁ ((h.row g ⟨g.first, g.second, gl.second, g.left, hjl⟩ hn hn).mp ho)
  · exact h₁
  exact h.mem_left hp h₁ ((h.row g ⟨g.first, gl.second, g.second, gl.lt, hlj⟩ hn hn).mp ho)

/-- A coordinate occurring twice in a column occurs throughout it. -/
theorem common_column (h : Uniform hk U e f E) (g : IncreasingTriple U i j k)
    (h₁ : x ∈ dom (entry f i k)) (h₂ : x ∈ dom (entry f j k)) (gl : Inc U l k) :
    x ∈ dom (entry f l k) := by
  have hp := h.cond g.first g.third
  have hn := h.label_mem hp h₁
  have ho : Overlap e (entry f i k) (entry f j k) (label e (entry f i k) x)
      (label e (entry f i k) x) := ⟨x, h₁, h₂, rfl, h.column_diagonal g h₁ h₂⟩
  rcases h.trichotomy g.first gl.first with hil | rfl | hli
  · exact h.mem_right hp h₁ ((h.column g ⟨g.first, gl.first, g.third, hil, gl.lt⟩ hn hn).mp ho)
  · exact h₁
  exact h.mem_left hp h₁
    ((h.column g ⟨gl.first, g.first, g.third, hli, (h.outer g).lt⟩ hn hn).mp ho)

end TopologyByExample.Forcing.CohenPseudoProduct.Uniform
