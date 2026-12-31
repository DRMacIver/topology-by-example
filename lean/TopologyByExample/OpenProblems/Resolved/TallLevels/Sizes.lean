/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Derivatives
import Mathlib.Tactic

/-!
# The width and the isolated points

At a successor cardinal, each bounded set of positions has
size at most the preceding cardinal. Take that many disjoint
copies to obtain exactly the required number of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallLevels

open Set Filter Topology
open Cardinal hiding univ

namespace System.Pt

variable {W : Cardinal.{0}} (R : System (Order.succ W).ord)

/-- The set of points of rank α. -/
def level (α : Ordinal.{0}) : Set (R.Pt W.out) :=
  iteratedDerivedSet univ α \ iteratedDerivedSet univ (α + 1)

theorem bounded_size (hW : ℵ₀ ≤ W) {S : Set (R.Pt W.out)}
    {a : (Order.succ W).ord.ToType} (hs : ∀ x ∈ S, x.pos < a) : #S ≤ W := by
  have ha : #(Iio a) ≤ W := by
    have hh := Cardinal.mk_Iio_lt a (by simp [Ordinal.type_toType])
    rw [mk_ord_toType] at hh
    exact Order.le_of_lt_succ hh
  let e (x : S) : W.out × Iio a := ⟨x.val.label, x.val.pos, hs _ x.property⟩
  have he : Function.Injective e := by
    intro x y h
    have hl := congrArg Prod.fst h
    have hp := congrArg Prod.snd h
    exact Subtype.ext (Pt.ext hl (congrArg Subtype.val hp))
  refine (mk_le_of_injective he).trans ?_
  rw [mk_prod, mk_out, lift_id, lift_id]
  exact (show W * #(Iio a) ≤ W * W by gcongr).trans_eq (mul_eq_self hW)

theorem size_level (hW : ℵ₀ ≤ W) (α : Ordinal.{0}) : #(level R α) ≤ W := by
  rcases lt_or_ge α (Order.succ W).ord with hα | hα
  · have h := (isSuccLimit_ord (hW.trans (Order.le_succ W))).succ_lt hα
    obtain ⟨a, ha⟩ := survive R W.out (isRegular_succ hW) h
    exact bounded_size R hW (a := a) fun x hx ↦ lt_of_not_ge fun h ↦ hx.2 (ha _ h)
  have hsub := iteratedDerivedSet_antitone (univ : Set (R.Pt W.out)) hα
  rw [empty_at_length] at hsub
  have h : level R α = ∅ := eq_empty_of_forall_notMem fun _ hx ↦ hsub hx.1
  rw [h, mk_eq_zero]
  exact zero_le

theorem size_isolated (hW : ℵ₀ ≤ W) :
    #((univ \ iteratedDerivedSet (univ : Set (R.Pt W.out)) 1 : Set (R.Pt W.out))) = W := by
  let S := (univ \ iteratedDerivedSet (univ : Set (R.Pt W.out)) 1 : Set (R.Pt W.out))
  have hu : #S ≤ W := by
    simpa only [S, level, iteratedDerivedSet_zero, zero_add] using size_level R hW 0
  have hp := ord_pos.mpr (aleph0_pos.trans_le (hW.trans (Order.le_succ W)))
  let a : (Order.succ W).ord.ToType := Ordinal.ToType.mk ⟨0, hp⟩
  let x (i : W.out) : R.Pt W.out := ⟨i, a⟩
  have hx (i) : x i ∈ S := by
    have hn := vanishes (x i)
    have hz : (x i).index = 0 := by simp [index, x, a]
    rw [hz, zero_add] at hn
    exact ⟨mem_univ _, hn⟩
  have h : #W.out ≤ #S := mk_le_of_injective (f := fun i ↦ ⟨x i, hx i⟩)
    fun _ _ e ↦ congrArg (fun y : S ↦ y.val.label) e
  rw [mk_out] at h
  exact hu.antisymm h

theorem nonempty_derivative (hW : ℵ₀ ≤ W) {β : Ordinal.{0}} (hb : β < (Order.succ W).ord) :
    (iteratedDerivedSet (univ : Set (R.Pt W.out)) β).Nonempty := by
  have : Infinite W.out := aleph0_le_mk_iff.mp (by rwa [mk_out])
  obtain ⟨i⟩ : Nonempty W.out := inferInstance
  obtain ⟨a, ha⟩ := survive R W.out (isRegular_succ hW) hb
  exact ⟨⟨i, a⟩, ha _ le_rfl⟩

end System.Pt

end TopologyByExample.OpenProblems.Resolved.TallLevels
