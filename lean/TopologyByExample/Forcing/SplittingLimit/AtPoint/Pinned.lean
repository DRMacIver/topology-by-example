/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Within
public import TopologyByExample.Forcing.SplittingLimit.Frame.ManyPoints

/-!
# The case of rows deciding a branch

Unless fresh rows are attainable arbitrarily close to the point of the forcing
family, the large finite lists give a sequence of distinct pinned branches. A
plate in its set of accumulation points witnesses the point tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PartitionTight PointProduct PointProduct.Single
open SplittingLimit.Frame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p q y t m n : ZFSet.{u}}

/-- A fresh row from the model can be forced into the cylinder arbitrarily
close to the specified point. -/
def FreshRows (A : Diagram Q) (H J R K B p t : ZFSet.{u}) :=
  ∀ m ∈ ZFSet.omega, ∃ q ∈ K, Close A t m p q ∧ ∃ i ∈ aleph1In V, i ∈ K ∧
    Valid Q H J R q i ∧ Fixes Q R q i B ∧ Fresh Q R q i

/-- Every cylinder meeting the plate has a valid hit attainable near the point. -/
def PointPlate (A : Diagram Q) (H J R B p y : ZFSet.{u}) :=
  ∃ j ∈ J, Meets V H j B ∧
    ∀ U ∈ basic V (aleph1In V), Meets V H j U → Near A p y (Hit Q H J R U)

private theorem distinct_sequence {D : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : D ∈ V) (hp : Definable2 V P)
    (h : ∀ m ∈ ZFSet.omega, ∀ S : Set ZFSet.{u}, S.Finite →
      ∃ x ∈ D, x ∉ S ∧ P m x) :
    ∃ f ∈ V, IsInjection ZFSet.omega D f ∧ ∀ n ∈ ZFSet.omega, P n (apply f n) := by
  let R (m f x : ZFSet.{u}) := P m x ∧ ∀ i ∈ m, apply f i ≠ x
  have hr : Definable3 V R := by unfold R; zfdef [hp]
  obtain ⟨a, ha, -⟩ := h _ ZFSet.omega_zero ∅ Set.finite_empty
  obtain ⟨f, hf, hh⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hd ha hr
    fun m hm g _ _ _ ↦ by
      obtain ⟨x, hx, hn, hp⟩ := h m hm _ ((finite_of_mem_omega hm).image (apply g))
      exact ⟨x, hx, hp, fun i hi he ↦ hn ⟨i, hi, he⟩⟩
  obtain ⟨hf, hff⟩ := (mem_funsIn omega_mem hd).mp hf
  have hne (i) (hi : i ∈ ZFSet.omega) (j) (hj : j ∈ ZFSet.omega) (hij : i ∈ j) :
      apply f i ≠ apply f j := by
    have hn := (hh j hj).2 i hij
    rwa [apply_restrict (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi) hij] at hn
  refine ⟨f, hf, isInjection_of_apply_inj hff ?_, fun n hn ↦ (hh n hn).1⟩
  intro i hi j hj he
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj) with h | h | h
  exacts [(hne i hi j hj h he).elim, h, (hne j hj i hi h he.symm).elim]

namespace RowModel

variable (h : RowModel A H J R θ K B p y t)
include h

theorem pinned_only (hn : ¬ FreshRows A H J R K B p t) :
    ∃ m ∈ ZFSet.omega, ∀ q ∈ K, Close A t m p q →
      ∀ i ∈ aleph1In V, Valid Q H J R q i → Fixes Q R q i B → ¬ Fresh Q R q i := by
  by_contra! hno
  refine hn fun m hm ↦ ?_
  obtain ⟨q, hq, hc, i, hi, hv, hf, hr⟩ := hno m hm
  let P (i : ZFSet.{u}) := Valid Q H J R q i ∧ Fixes Q R q i B ∧ Fresh Q R q i
  have h₀ := BTerm.var h.toFrame.nonempty 0
  have hp : ZFSet.sep P (aleph1In V) ∈ K := sep_mem_model h.model h.toFrame.ordinals
    ((h.toFrame.valid (.const hq) h₀).and ((h.toFrame.fixes (.const hq) h₀
      (.const h.cylinder_mem)).and (h.toFrame.fresh (.const hq) h₀)))
  obtain ⟨j, hj, hj'⟩ := h.model.pick hp ⟨i, ZFSet.mem_sep.mpr ⟨hi, hv, hf, hr⟩⟩
  exact ⟨q, hq, hc, j, (ZFSet.mem_sep.mp hj').1, hj, (ZFSet.mem_sep.mp hj').2⟩

theorem local_pinned (hr : Rich V H J)
    (ha : ∀ n ∈ ZFSet.omega, (window A p).Available (Large Q H J R B n))
    (hn : ¬ FreshRows A H J R K B p t) : PointPlate A H J R B p y := by
  let P (m x : ZFSet.{u}) := Hits x B ∧ ∃ q ∈ Q.P, Close A t m p q ∧
    ∃ i ∈ aleph1In V, Valid Q H J R q i ∧ Pinned Q R q i ∧ Matches Q R q i x
  have hd : Definable2 V P := by
    have hc := close_definable A h.point_mem
    have hp := h.model.trans h.condition_mem
    have hB := h.model.trans h.cylinder_mem
    have hQ := Q.P_mem
    have hn := h.toFrame.definable_on
    have ho := h.toFrame.definable_off
    have hv := h.toFrame.definable_valid
    have hpi := h.toFrame.definable_pinned
    unfold P Matches
    zfdef [definable_hits, hc, hv, hpi, hn, ho]
  obtain ⟨k, hk, hh⟩ := h.pinned_only hn
  obtain ⟨f, hf, hfi, hv⟩ := distinct_sequence (branches_mem h.system.mem) hd fun m hm S hs ↦ by
    obtain ⟨r, hr, hkr, hmr⟩ := Fams.max_omega hk hm
    have hn := zfNat_mem_omega.{u} (S.ncard + 1)
    have hnK := h.model.countable_subset h.toFrame.omega isCountableIn_omega hn
    obtain ⟨q, hq, hc, hl⟩ := h.enter h.condition h.condition_mem
      (h.toFrame.large_model h.cylinder_mem hnK) (ha _ hn) hr
    obtain ⟨_, -, x, hx, hx', hh⟩ := hl.outside hs (Nat.lt_succ_self _)
      (F := fun _ x ↦ x ∈ branches V H ∧ P m x) fun i hi hvi hu hf ↦ by
        have hf := hf.resolve_right (hh q hq (hc.mono h.point hr hkr) i hi hvi hu)
        obtain ⟨x, hx, he⟩ := h.toFrame.pinned_point hc.1.mem_left hi hvi hf
        exact ⟨x, he, hx, he.hits h.cylinder hu, q, hc.1.mem_left,
          hc.mono h.point hr hmr, i, hi, hvi, hf, he⟩
    exact ⟨x, hx', hx, hh⟩
  obtain ⟨j, hj, hbj, hh⟩ := plate_of_sequence hr h.system h.cylinder hf hfi
    fun n hn ↦ (hv n hn).1
  refine ⟨j, hj, hbj, fun U hu hm ↦ h.near fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hnm, hh'⟩ := hh U hu hm n hn
  obtain ⟨-, q, -, hc, i, hi, hvi, hp, hma⟩ := hv m hm
  exact ⟨q, hc.mono h.point hm (.inr hnm), i, hi, hvi, hp.fixes hma hu hh'⟩

end RowModel

end TopologyByExample.Forcing.SplittingLimit.AtPoint
