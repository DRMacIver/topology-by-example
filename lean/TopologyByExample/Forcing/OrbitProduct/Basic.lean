/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Coding
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# A finite support product of preorders

Order the labels coordinatewise. Neither the enumeration nor the individual coordinate
orders need to be chosen again when a model is extended.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e A i j d : ZFSet.{u}}

/-- The finite support product on the labels. The coordinates are indexed by `Γ`. -/
@[expose] def order (W Γ e A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ W, ∃ j ∈ W, z = ZFSet.pair i j ∧ ∀ d ∈ Γ,
    ZFSet.pair (apply (apply e i) d) (apply (apply e j) d) ∈ apply A d) (ZFSet.prod W W)

theorem order_mem {W Γ : ZFSet.{u}} (hw : W ∈ V) (hΓ : Γ ∈ V) (he : e ∈ V) (ha : A ∈ V) :
    order W Γ e A ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem hw hw)

/-- The order is definable uniformly in the labels and the family of preorders. -/
theorem term_order : Term.{u} fun _ _ ρ ↦ order (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ order_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [order, ZFSet.mem_sep]
  uform_auto

theorem order_sub (W Γ e A : ZFSet.{u}) : order W Γ e A ⊆ ZFSet.prod W W := ZFSet.sep_subset

theorem pair_mem_order {W Γ : ZFSet.{u}} (hi : i ∈ W) (hj : j ∈ W) :
    ZFSet.pair i j ∈ order W Γ e A ↔ ∀ d ∈ Γ,
      ZFSet.pair (apply (apply e i) d) (apply (apply e j) d) ∈ apply A d := by
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩,
    i, hi, j, hj, rfl, h⟩⟩
  obtain ⟨-, _, -, _, -, h', h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact h

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

theorem Codes.pre (he : Codes V e) (hp : ∀ d ∈ Γ, Hechler.IsPre W (apply A d)) :
    Hechler.IsPre W (order W Γ e A) := by
  have h0 : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨order_sub .., h0, fun i hi ↦ (pair_mem_order hi hi).mpr fun d hd ↦
    (hp d hd).refl _ (he.value hi d), fun i hi ↦ (pair_mem_order hi h0).mpr fun d hd ↦ ?_,
    fun i j k h₁ h₂ ↦ ?_⟩
  · rw [he.zero, apply_eq_empty_of_notMem_dom (f := ∅) (a := d) (by simp)]
    exact (hp d hd).top _ (he.value hi d)
  obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (order_sub W Γ e A h₁)
  have hk := (ZFSet.pair_mem_prod.mp (order_sub W Γ e A h₂)).2
  exact (pair_mem_order hi hk).mpr fun d hd ↦ (hp d hd).trans _ _ _
    ((pair_mem_order hi hj).mp h₁ d hd) ((pair_mem_order hj hk).mp h₂ d hd)

/-- A finite set of coordinates supports a condition with the prescribed values. -/
theorem Codes.exists_values (he : Codes V e) {s : Set ZFSet.{u}} (hs : s.Finite)
    (hsg : ∀ d ∈ s, d ∈ Γ) (f : ZFSet.{u} → ZFSet.{u}) (hf : ∀ d ∈ s, f d ∈ W)
    (hz : ∀ d ∉ s, f d = ∅) : ∃ i ∈ W, ∀ d, apply (apply e i) d = f d := by
  obtain ⟨i, hi, h⟩ := he.realize hs hsg f hf
  refine ⟨i, hi, fun d ↦ ?_⟩
  by_cases hd : d ∈ s
  · exact apply_eq_of_mem (he.fn hi) ((h d _).mpr ⟨hd, rfl⟩)
  rw [hz d hd]
  exact apply_eq_empty_of_notMem_dom fun hd' ↦ by
    obtain ⟨_, h'⟩ := mem_dom.mp hd'
    exact hd ((h d _).mp h').1

end TopologyByExample.Forcing.OrbitProduct
