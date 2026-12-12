/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
public import Mathlib.Analysis.Real.Cardinality

/-!
# Real cuts on the rational right order interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

open WithUpper

private abbrev Q := Icc (0 : ℚ) 1
private abbrev X := WithUpper Q

private local instance : Bot X := ⟨toUpper (⊥ : Q)⟩
private local instance : Top X := ⟨toUpper (⊤ : Q)⟩
private local instance : OrderBot X where bot_le x := (ofUpper x).property.1
private local instance : OrderTop X where le_top x := (ofUpper x).property.2

private theorem between {s t : ℝ} (hs : 0 ≤ s) (ht : t ≤ 1) (h : s < t) :
    ∃ x : X, s < ((ofUpper x).val : ℝ) ∧ ((ofUpper x).val : ℝ) < t := by
  obtain ⟨q, hl, hr⟩ := exists_rat_btwn h
  have h0 : (0 : ℝ) ≤ q := hs.trans hl.le
  have h1 : (q : ℝ) ≤ 1 := hr.le.trans ht
  exact ⟨toUpper (⟨q, by exact_mod_cast h0, by exact_mod_cast h1⟩ : Q), hl, hr⟩

private def cut (t : Ioo (0 : ℝ) 1) : C(X, X) where
  toFun x := if t.val < ((ofUpper x).val : ℝ) then ⊤ else ⊥
  continuous_toFun := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    change (if t.val < ((ofUpper x).val : ℝ) then (⊤ : X) else ⊥) ∈ U at hx
    split at hx
    next h =>
      have h1 : ((ofUpper x).val : ℝ) ≤ 1 := by exact_mod_cast (ofUpper x).property.2
      obtain ⟨y, hy, hyx⟩ := between t.property.1.le h1 h
      have hyx' : y < x := by
        change (ofUpper y).val < (ofUpper x).val
        exact_mod_cast hyx
      refine mem_of_superset (isOpen_Ioi.mem_nhds hyx') ?_
      intro z hz
      change (ofUpper y).val < (ofUpper z).val at hz
      rw [mem_preimage, ite_eq_left (hy.trans (by exact_mod_cast hz))]
      exact hx
    exact Eventually.of_forall fun z ↦ IsUpper.isUpperSet_of_isOpen hu bot_le hx


theorem right_interval : ¬CountableEndomorphisms (WithUpper (Icc (0 : ℚ) 1)) := by
  intro h
  have := h.out
  have aux {s t : Ioo (0 : ℝ) 1} (hst : s < t) : cut s ≠ cut t := by
    obtain ⟨x, hl, hr⟩ := between s.property.1.le t.property.2.le hst
    intro he
    have hh := DFunLike.congr_fun he x
    have hne : (⊤ : X) ≠ ⊥ := fun e ↦ one_ne_zero (α := ℚ)
      (congrArg (fun a : X ↦ (ofUpper a).val) e)
    exact hne (by simpa only [cut, ContinuousMap.coe_mk, ite_eq_left hl,
      ite_eq_right hr.not_gt] using hh)
  have hinj : Function.Injective cut := by
    intro s t h
    exact le_antisymm (le_of_not_gt (fun h' ↦ aux h' h.symm)) (le_of_not_gt (fun h' ↦ aux h' h))
  have := hinj.countable
  have hle : Cardinal.mk (Ioo (0 : ℝ) 1) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

end TopologyByExample.MoreEndomorphisms
