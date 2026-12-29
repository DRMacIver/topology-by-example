/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Basic
public import TopologyByExample.Forcing.Orbit.Flips
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Translation of the coordinates of a product

Translation acts on the entire domain of each labelled condition, including any zero
entries. Thus the group law holds on the labels themselves.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel TreePoset CaptureFormula Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {g h e A A' i j d a : ZFSet.{u}}

/-- The permutation of labels induced by translation by `g`. -/
@[expose] def shift (W Γ e g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ W, ∃ j ∈ W, z = ZFSet.pair i j ∧ ∀ d ∈ Γ, ∀ a ∈ W,
    ZFSet.pair d a ∈ apply e j ↔ ZFSet.pair (add d g) a ∈ apply e i) (ZFSet.prod W W)

theorem shift_mem {W Γ : ZFSet.{u}} (hw : W ∈ V) (hΓ : Γ ∈ V) (he : e ∈ V) (hg : g ∈ V) :
    shift W Γ e g ∈ V := by
  unfold shift add
  exact sep_mem_of_definable (by zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff])
    (prod_mem hw hw)

/-- Translation is given by a uniform term. -/
theorem term_shift : Term.{u} fun _ _ ρ ↦ shift (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine Term.of_mem (fun _ _ _ h ↦ shift_mem (h 0) (h 1) (h 2) (h 3)) ?_
  simp only [shift, ZFSet.mem_sep, add]
  uform_auto

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

namespace Codes

variable (he : Codes V e)
include he

private theorem label_eq (hi : i ∈ W) (hj : j ∈ W)
    (h : ∀ d ∈ Γ, ∀ a ∈ W, ZFSet.pair d a ∈ apply e i ↔ ZFSet.pair d a ∈ apply e j) :
    i = j := by
  refine he.bij.1.apply_inj hi hj (ZFSet.ext fun z ↦ ?_)
  by_cases hz : z ∈ ZFSet.prod Γ W
  · obtain ⟨d, hd, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
    exact h d hd a ha
  exact iff_of_false (fun h ↦ hz (he.sub hi h)) fun h ↦ hz (he.sub hj h)

omit he in
private theorem of_pair (h : ZFSet.pair i j ∈ shift W Γ e g) :
    j ∈ W ∧ ∀ d ∈ Γ, ∀ a ∈ W, ZFSet.pair d a ∈ apply e j ↔
      ZFSet.pair (add d g) a ∈ apply e i := by
  obtain ⟨-, _, -, _, hj, heq, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨hj, h⟩

/-- Translation is defined on all labels. -/
theorem func (hg : g ∈ Γ) : ZFSet.IsFunc W W (shift W Γ e g) := by
  refine ⟨ZFSet.sep_subset, fun i hi ↦ ?_⟩
  let s := (fun x ↦ add x g) '' {x | x ∈ dom (apply e i)}
  have hs : ∀ d, d ∈ s ↔ add d g ∈ dom (apply e i) := by
    intro d
    exact ⟨fun ⟨x, hx, heq⟩ ↦ by rw [← heq, add_right_cancel]; exact hx,
      fun h ↦ ⟨_, h, add_right_cancel d g⟩⟩
  have hw := aleph1In_mem (M := V)
  obtain ⟨j, hj, hval⟩ := he.realize ((he.finite hi).image fun x ↦ add x g)
    (fun _ h ↦ by
      obtain ⟨x, hx, rfl⟩ := h
      exact add_fin hw (he.dom_sub hi hx) hg)
    (fun d ↦ apply (apply e i) (add d g)) (fun d _ ↦ he.value hi _)
  have key : ∀ d ∈ Γ, ∀ a ∈ W, ZFSet.pair d a ∈ apply e j ↔
      ZFSet.pair (add d g) a ∈ apply e i := by
    intro d _ a _
    rw [hval, hs]
    exact ⟨fun ⟨hd, hv⟩ ↦ hv ▸ pair_apply_mem (he.fn hi) hd,
      fun h ↦ ⟨mem_dom.mpr ⟨_, h⟩, apply_eq_of_mem (he.fn hi) h⟩⟩
  refine ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, i, hi, j, hj, rfl, key⟩,
    fun k hk ↦ he.label_eq (of_pair hk).1 hj fun d hd a ha ↦ ?_⟩
  exact ((of_pair hk).2 d hd a ha).trans (key d hd a ha).symm

private theorem shift_pair (hg : g ∈ Γ) (hi : i ∈ W) (hd : d ∈ Γ) (ha : a ∈ W) :
    ZFSet.pair d a ∈ apply e (apply (shift W Γ e g) i) ↔ ZFSet.pair (add d g) a ∈ apply e i :=
  (of_pair (pair_apply_mem_of_isFunc (he.func hg) hi)).2 d hd a ha

theorem top (hg : g ∈ Γ) : apply (shift W Γ e g) ∅ = ∅ := by
  have h0 : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  refine he.label_eq (apply_mem_codomain (he.func hg) h0) h0 fun d hd a ha ↦ ?_
  rw [he.shift_pair hg h0 hd ha, he.zero]
  simp

theorem id (hi : i ∈ W) : apply (shift W Γ e ∅) i = i := by
  have h0 := empty_mem_finSubsetsIn (aleph1In_mem (M := V))
  refine he.label_eq (apply_mem_codomain (he.func h0) hi) hi fun d hd a ha ↦ ?_
  rw [he.shift_pair h0 hi hd ha, add_empty]

theorem mul (hg : g ∈ Γ) (hh : h ∈ Γ) (hi : i ∈ W) :
    apply (shift W Γ e g) (apply (shift W Γ e h) i) = apply (shift W Γ e (add g h)) i := by
  have hgh := add_fin aleph1In_mem hg hh
  have hj := apply_mem_codomain (he.func hh) hi
  refine he.label_eq (apply_mem_codomain (he.func hg) hj)
    (apply_mem_codomain (he.func hgh) hi) fun d hd a ha ↦ ?_
  rw [he.shift_pair hg hj hd ha, he.shift_pair hh hi (add_fin aleph1In_mem hd hg) ha,
    he.shift_pair hgh hi hd ha, add_assoc]

/-- A corresponding pair of coordinates has the same value, also when absent. -/
theorem shift_value (hg : g ∈ Γ) (hi : i ∈ W) (hd : d ∈ Γ) :
    apply (apply e (apply (shift W Γ e g) i)) d = apply (apply e i) (add d g) := by
  have hj := apply_mem_codomain (he.func hg) hi
  by_cases h : d ∈ dom (apply e (apply (shift W Γ e g) i))
  · exact (apply_eq_of_mem (he.fn hi) ((he.shift_pair hg hi hd (he.value hj d)).mp
      (pair_apply_mem (he.fn hj) h))).symm
  rw [apply_eq_empty_of_notMem_dom h]
  refine (apply_eq_empty_of_notMem_dom fun h' ↦ h ?_).symm
  exact mem_dom.mpr ⟨_, (he.shift_pair hg hi hd (he.value hi _)).mpr
    (pair_apply_mem (he.fn hi) h')⟩

/-- Reindexing both the factors and the labels preserves the order. -/
theorem order_iff (hg : g ∈ Γ) (hi : i ∈ W) (hj : j ∈ W)
    (h : ∀ d ∈ Γ, apply A' (add d g) = apply A d) :
    ZFSet.pair (apply (shift W Γ e g) i) (apply (shift W Γ e g) j) ∈ order W Γ e A' ↔
      ZFSet.pair i j ∈ order W Γ e A := by
  rw [pair_mem_order (apply_mem_codomain (he.func hg) hi) (apply_mem_codomain (he.func hg) hj),
    pair_mem_order hi hj]
  constructor
  · intro hl d hd
    have hdg := add_fin aleph1In_mem hd hg
    have h' := hl _ hdg
    rwa [he.shift_value hg hi hdg, he.shift_value hg hj hdg, h d hd, add_right_cancel] at h'
  intro hl d hd
  rw [he.shift_value hg hi hd, he.shift_value hg hj hd]
  have hdg := add_fin aleph1In_mem hd hg
  have h' := h _ hdg
  rw [add_right_cancel] at h'
  rw [h']
  exact hl _ hdg

end Codes

end TopologyByExample.Forcing.OrbitProduct
