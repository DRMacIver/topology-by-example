/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Basic

/-!
# Generic filters at the coordinates of the product

Replacing one entry of a condition by a stronger one produces a stronger condition.
This lifts the dense subsets of each coordinate to the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e A i d a F : ZFSet.{u}}

/-- The image of a filter on the product under coordinate projection. -/
@[expose] def proj (W e d F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ j ∈ F, apply (apply e j) d = i) W

theorem proj_mem {W : ZFSet.{u}} (hw : W ∈ V) (he : e ∈ V) (hd : d ∈ V) (hf : F ∈ V) :
    proj W e d F ∈ V :=
  sep_mem_of_definable (by zfdef) hw

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

namespace Codes

variable (he : Codes V e)
include he

private theorem update (hi : i ∈ W) (hd : d ∈ Γ) (ha : a ∈ W) :
    ∃ j ∈ W, apply (apply e j) d = a ∧ ∀ t, t ≠ d → apply (apply e j) t = apply (apply e i) t := by
  classical
  let f := fun t ↦ if t = d then a else apply (apply e i) t
  obtain ⟨j, hj, hjf⟩ := he.exists_values ((he.finite hi).insert d)
    (fun t ht ↦ (Set.mem_insert_iff.mp ht).elim (fun h ↦ h.symm ▸ hd) (fun h ↦ he.dom_sub hi h))
    f (fun t _ ↦ by unfold f; split <;> first | exact ha | exact he.value hi t) fun t ht ↦ by
      simp only [Set.mem_insert_iff, Set.mem_ofPred_eq, not_or] at ht
      simp only [f, ite_eq_right ht.1, apply_eq_empty_of_notMem_dom ht.2]
  exact ⟨j, hj, by simp only [hjf, f, ite_eq_left rfl],
    fun t ht ↦ by simp only [hjf, f, ite_eq_right ht]⟩

/-- The projection of a generic filter is generic. -/
theorem generic (hp : ∀ d ∈ Γ, IsPre W (apply A d)) (hd : d ∈ Γ)
    (hf : IsGenericSet V W (order W Γ e A) F) :
    IsGenericSet V W (apply A d) (proj W e d F) := by
  have hw := aleph1In_mem (M := V)
  have hm {i} (hi : i ∈ F) : apply (apply e i) d ∈ proj W e d F :=
    ZFSet.mem_sep.mpr ⟨he.value (hf.sub hi) _, _, hi, rfl⟩
  refine ⟨ZFSet.sep_subset, ?_, ?_, ?_, ?_⟩
  · have h := hm hf.zero
    rwa [he.zero, apply_eq_empty_of_notMem_dom (f := ∅) (a := d) (by simp)] at h
  · intro x hx y hy
    obtain ⟨_, i, hi, rfl⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨j, hj, hje, hjt⟩ := he.update (hf.sub hi) hd ((hp d hd).right hy)
    have h : j ∈ F := hf.up i hi j <| (pair_mem_order (hf.sub hi) hj).mpr fun t ht ↦ by
      by_cases htd : t = d
      · rwa [htd, hje]
      rw [hjt _ htd]
      exact (hp t ht).refl _ (he.value (hf.sub hi) _)
    exact hje ▸ hm h
  · intro x hx y hy
    obtain ⟨-, i, hi, rfl⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, j, hj, rfl⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨k, hk, hki, hkj⟩ := hf.dir i hi j hj
    exact ⟨_, hm hk, (pair_mem_order (hf.sub hk) (hf.sub hi)).mp hki d hd,
      (pair_mem_order (hf.sub hk) (hf.sub hj)).mp hkj d hd⟩
  intro D hD hden
  have hv := he.mem
  have hdv := trans (finSubsetsIn_mem hw) hd
  have hL : ZFSet.sep (fun j ↦ apply (apply e j) d ∈ D) W ∈ V :=
    sep_mem_of_definable (by zfdef) hw
  obtain ⟨i, hi, h⟩ := hf.meets _ hL fun i hi ↦ by
    obtain ⟨a, ha, hai⟩ := hden _ (he.value hi d)
    obtain ⟨j, hj, hje, hjt⟩ := he.update hi hd ((hp d hd).left hai)
    refine ⟨j, ZFSet.mem_sep.mpr ⟨hj, hje.symm ▸ ha⟩, (pair_mem_order hj hi).mpr fun t ht ↦ ?_⟩
    by_cases htd : t = d
    · rwa [htd, hje]
    rw [hjt _ htd]
    exact (hp t ht).refl _ (he.value hi t)
  exact ⟨_, hm hi, (ZFSet.mem_sep.mp h).2⟩

end Codes

end TopologyByExample.Forcing.OrbitProduct
