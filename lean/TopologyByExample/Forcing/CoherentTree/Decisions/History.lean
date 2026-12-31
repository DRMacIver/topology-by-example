/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Split

/-!
# The binary decisions of a tree order

At each countable ordinal choose one splitter for each class of points with the same
previous decisions. A point answers one above the splitter, zero when incomparable,
and drops out otherwise. The decisions of points which drop out later still count on
the earlier levels. The construction uses one recursion in the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree.SouslinOrder

open TransitiveModel SouslinPair

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X D r B i x y z b c t : ZFSet.{u}}

/-- Answer of the point x to the splitter z. -/
def Answer (D z x b : ZFSet.{u}) :=
  b = ∅ ∧ Apart D z x ∨ b = zfNat 1 ∧ ZFSet.pair z x ∈ D

theorem Answer.unique (hb : Answer D z x b) (hc : Answer D z x c) : b = c := by
  rcases hb with ⟨rfl, h⟩ | ⟨rfl, h⟩ <;> rcases hc with ⟨rfl, h'⟩ | ⟨rfl, h'⟩
  exacts [rfl, (h.2.1 h').elim, (h'.2.1 h).elim, rfl]

/-- The splitter assigned to x at step i. -/
def test (B i x : ZFSet.{u}) := apply (apply B i) x

/-- All answers of x up to the length of t are given by t. -/
def Follows (D B t x : ZFSet.{u}) :=
  ∀ i ∈ dom t, Answer D (test B i x) x (apply t i)

/-- The class of points giving the indicated answers. -/
def fibre (X D B t : ZFSet.{u}) := ZFSet.sep (Follows D B t) X

/-- A fixed selector r and its sequence B of assignments. -/
structure History (V : Set ZFSet.{u}) [TransitiveModel V] (X D r B : ZFSet.{u}) : Prop
    extends SouslinOrder V X D where
  selector_mem : r ∈ V
  selector_func : ZFSet.IsFunc (powersetIn V X) X r
  assignments : B ∈ V
  split : ∀ Y ∈ powersetIn V X, ¬ IsCountableIn V Y → Splits V D Y (apply r Y)
  same : ∀ i ∈ aleph1In V, ∀ t, Bin i t → ∀ x ∈ fibre X D B t,
    test B i x = apply r (fibre X D B t)

private def Match (D B i x y : ZFSet.{u}) :=
  ∀ j ∈ i, ∃ b ∈ zfNat 2, Answer D (test B j x) x b ∧ Answer D (test B j y) y b

private def Picks (V : Set ZFSet.{u}) [TransitiveModel V] (X D r i B x z : ZFSet.{u}) :=
  ∃ Y ∈ powersetIn V X, (∀ y ∈ X, y ∈ Y ↔ Match D B i x y) ∧ z = apply r Y

/-- There is an internal choice of splitters which depends only on the preceding answers. -/
theorem exists_history (h : SouslinOrder V X D) : ∃ r B, History V X D r B := by
  obtain ⟨r, hr, hf, hs⟩ := h.selector
  have hX := h.points
  have hD := h.order
  have h2 := zfNat_mem (M := V) 2
  have hw := aleph1In_mem (M := V)
  have hu := funsIn_mem hX hX
  have hp := powersetIn_mem hX
  let step (i B f : ZFSet.{u}) := ∀ x ∈ X, Picks V X D r i B x (apply f x)
  have hd : Definable3 V step := by
    unfold step Picks Match Answer Apart test
    zfdef
  have hex (i B) (hi : i ∈ V) (hb : B ∈ V) : ∃ f ∈ funsIn V X X, step i B f := by
    have he : Definable2 V (Picks V X D r i B) := by
      unfold Picks Match Answer Apart test
      zfdef
    have hm : Definable2 V (Match D B i) := by
      unfold Match Answer Apart test
      zfdef
    obtain ⟨f, hv, hf', h'⟩ := exists_selector_of_definable hX hX he fun x hx ↦ by
      have hxv := trans hX hx
      let Y := ZFSet.sep (Match D B i x) X
      have hy : Y ∈ powersetIn V X := (mem_powersetIn hX).mpr
        ⟨sep_mem_of_definable (by zfdef [hm]) hX, ZFSet.sep_subset⟩
      exact ⟨_, apply_mem_codomain hf hy, _, hy, fun y hy ↦ by simp [Y, hy], rfl⟩
    exact ⟨_, (mem_funsIn hX hX).mpr ⟨hv, hf'⟩, h'⟩
  obtain ⟨_, he, -⟩ := hex _ _ (empty_mem V) (empty_mem V)
  obtain ⟨B, hb, hh⟩ := exists_ord_seq_of_step hw isOrdinal_aleph1In hu he hd
    fun _ hi _ hb _ _ ↦ hex _ _ (trans hw hi) hb
  obtain ⟨hv, hb⟩ := (mem_funsIn hw hu).mp hb
  refine ⟨_, _, h, hr, hf, hv, hs, fun i hi t ht x hx ↦ ?_⟩
  obtain ⟨hx, ha⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨Y, hy, hm, he⟩ := hh i hi x hx
  have eq : Y = fibre X D B t := by
    ext y
    rw [fibre, ZFSet.mem_sep]
    by_cases hyx : y ∈ X
    swap
    · exact iff_of_false (fun hh ↦ hyx (((mem_powersetIn hX).mp hy).2 hh))
        (fun hh ↦ hyx hh.1)
    rw [hm y hyx, and_iff_right hyx, Follows, ht.dom_eq]
    refine forall_congr' fun j ↦ imp_congr_right fun hj ↦ ?_
    have htd := ht.dom_eq.symm ▸ hj
    have hjw : j ∈ dom B := (dom_eq_of_isFunc hb).symm ▸ isOrdinal_aleph1In.mem_trans hj hi
    unfold test
    rw [apply_restrict (isFunction_of_isFunc hb) hjw hj]
    refine ⟨fun ⟨b, _, hxb, hyb⟩ ↦ ?_, fun h ↦ ⟨_, apply_mem_codomain ht hj, ha _ htd, h⟩⟩
    rwa [← hxb.unique (ha _ htd)]
  exact he.trans (congrArg (apply r) eq)

namespace History

variable (H : History V X D r B)
include H

theorem def_follows : Definable2 V (Follows D B) := by
  have hD := H.order
  have hb := H.assignments
  unfold Follows Answer Apart test
  zfdef

theorem fibre_mem (ht : t ∈ V) : fibre X D B t ∈ V :=
  sep_mem_of_definable (by zfdef [H.def_follows]) H.points

theorem fibre_pow (ht : t ∈ V) : fibre X D B t ∈ powersetIn V X :=
  (mem_powersetIn H.points).mpr ⟨H.fibre_mem ht, ZFSet.sep_subset⟩

end History

end TopologyByExample.Forcing.CoherentTree.SouslinOrder
