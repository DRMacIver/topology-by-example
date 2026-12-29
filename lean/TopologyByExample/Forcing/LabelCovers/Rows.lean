/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Piece
public import TopologyByExample.Forcing.LabelCovers.Stable
import TopologyByExample.Forcing.Model.Elements

/-!
# Finite arrays of label tuples

View one tuple as a finite array by reindexing its coordinates. If a set of rows is closed
under approximation, then so is the set of arrays with at least one such row. Indeed some
fixed row works on a piece still giving the required approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B H n m l e b x y d : ZFSet.{u}} {K : ZFSet.{u} → Prop}

/-- Reading row `d` of length `n` in an array with coordinate map `e`. -/
def Row (n e d b x : ZFSet.{u}) : Prop :=
  ∀ j ∈ n, apply x j = apply b (apply e (ZFSet.pair d j))

/-- Some row satisfies the predicate. -/
def SomeRow (V : Set ZFSet.{u}) [TransitiveModel V] (B n l e : ZFSet.{u})
    (K : ZFSet.{u} → Prop) (b : ZFSet.{u}) : Prop :=
  ∃ d ∈ l, ∃ x ∈ funsIn V n B, Row n e d b x ∧ K x

theorem def_row (hn : n ∈ V) (he : e ∈ V) : Definable3 V (Row n e) := by
  unfold Row
  zfdef

theorem Row.unique (h : Row n e d b x) (h' : Row n e d b y)
    (hB : B ∈ V) (hn : n ∈ ZFSet.omega) (hx : x ∈ funsIn V n B) (hy : y ∈ funsIn V n B) :
    x = y :=
  isFunc_ext ((mem_tuples hB hn).mp hx) ((mem_tuples hB hn).mp hy)
    fun j hj ↦ (h j hj).trans (h' j hj).symm

private theorem exists_row (hB : B ∈ V) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (he : e ∈ V) (hef : ZFSet.IsFunc (ZFSet.prod l n) m e)
    (hb : b ∈ funsIn V m B) (hl : l ∈ V) (hd : d ∈ l) :
    ∃ x ∈ funsIn V n B, Row n e d b x := by
  have hbV := trans (funsIn_mem (trans omega_mem hm) hB) hb
  have hdV := trans hl hd
  obtain ⟨x, hx, hxf, h⟩ := exists_selector_of_definable (trans omega_mem hn) hB
    (P := fun j a ↦ a = apply b (apply e (ZFSet.pair d j))) (by zfdef) fun j hj ↦
      ⟨_, apply_mem_codomain ((mem_tuples hB hm).mp hb)
        (apply_mem_codomain hef (ZFSet.pair_mem_prod.mpr ⟨hd, hj⟩)), rfl⟩
  exact ⟨x, (mem_funsIn (trans omega_mem hn) hB).mpr ⟨hx, hxf⟩, h⟩

/-- Closure of a finite union of inverse images under row projections. -/
theorem Closed.someRow (h : Closed V B H n K) (hK : Definable1 V K)
    (hB : B ∈ V) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (he : e ∈ V) (hef : ZFSet.IsFunc (ZFSet.prod l n) m e) :
    Closed V B H m (SomeRow V B n l e K) := by
  intro I hI hs f hf _ b hb ha hw
  let T (d i : ZFSet.{u}) := ∃ x ∈ funsIn V n B, Row n e d (apply f i) x ∧ K x
  have hX := funsIn_mem (trans omega_mem hn) hB
  have hr := def_row (trans omega_mem hn) he
  have hT : Definable2 V T := by zfdef [hr, hK]
  obtain ⟨d, hd, hdw⟩ := hw.exists_piece (finite_of_mem_omega hl) (T := T) ha
  have hdV := trans (trans (omega_mem (M := V)) hl) hd
  have hJ : ZFSet.sep (T d) I ∈ V := sep_mem_of_definable (by zfdef [hT]) hI
  obtain ⟨g, hg, hgf, hgr⟩ := exists_selector_of_definable hJ hX
    (P := fun i x ↦ Row n e d (apply f i) x ∧ K x) (by zfdef [hr, hK])
    fun i hi ↦ (ZFSet.mem_sep.mp hi).2
  obtain ⟨x, hx, hxr⟩ := exists_row hB hn hm he hef hb (trans omega_mem hl) hd
  refine ⟨d, hd, x, hx, hxr, h _ hJ (fun _ hi ↦ hs (ZFSet.mem_sep.mp hi).1)
    g hg (fun _ hi ↦ apply_mem_codomain hgf hi) x hx (fun i hi ↦ (hgr i hi).2) ?_⟩
  obtain ⟨ξ, hξ, hh⟩ := hdw
  refine ⟨ξ, hξ, fun D hD he ↦ ?_⟩
  obtain ⟨i, hi, hiξ, hmatch⟩ := hh D hD he
  refine ⟨i, hi, hiξ, fun a ha j hj ↦ ?_⟩
  rw [hxr j hj, (hgr i hi).1 j hj]
  exact hmatch a ha _ (apply_mem_codomain hef (ZFSet.pair_mem_prod.mpr ⟨hd, hj⟩))

end TopologyByExample.Forcing.LabelCovers
