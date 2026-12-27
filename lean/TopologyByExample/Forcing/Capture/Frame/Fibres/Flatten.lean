/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Conjunction
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Flattening finite families of requests

Write all the parameters of a finite list of requests as one tuple. A list
of selections recovers the parameters of each request, even when tuples
overlap or individual entries repeat. The uniform support for these
selections therefore works for every finite intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureFrame.Conjunction

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n B D z : ZFSet.{u}} {h : ℕ}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- All entries of a finite family of tuples can be read from one longer tuple
using a finite list of coordinate selections. -/
theorem flatten (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    {xs : Fin h → ZFSet.{u}} (hs : ∀ i, xs i ∈ tuples V X m) :
    ∃ p ∈ ZFSet.omega.{u}, ∃ t ∈ tuples V X p, ∃ H ∈ finSeqs (ZFSet.funs m ZFSet.omega),
      Fits m p (ran H) ∧ (∀ i ∈ p, ∃ j : Fin h, ∃ a ∈ m, apply t i = apply (xs j) a) ∧
      ∀ B R z, Meets V X m B R (ran H) t z ↔ z ∈ B ∧ ∀ i, R (xs i) z := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  let e : Fin h × Fin l ≃ Fin (h * l) := finProdFinEquiv
  let I (i : Fin h) := zfFinSeq l fun j ↦ zfNat.{u} (e (i, j)).val
  let H := zfFinSeq h I
  let T (i : Fin (h * l)) := apply (xs (e.symm i).1) (zfNat (e.symm i).2.val)
  let t := zfFinSeq (h * l) T
  have hIf (i) : ZFSet.IsFunc (zfNat l) (zfNat (h * l)) (I i) :=
    tuple_func fun j ↦ index_mem (e (i, j))
  have hHf : ZFSet.IsFunc (zfNat h) (ZFSet.funs (zfNat l) ZFSet.omega) H :=
    tuple_func fun i ↦ ZFSet.mem_funs.mpr (tuple_func fun j ↦ zfNat_mem_omega (e (i, j)).val)
  have hxs (i) := (mem_tuples hx hm).mp (hs i)
  have ht (i) : T i ∈ X :=
    apply_mem_codomain (hxs (e.symm i).1) (index_mem (e.symm i).2)
  have hI {α} : α ∈ ran H ↔ ∃ i, I i = α := by
    rw [CohenSymmetry.range_iff hHf]
    constructor
    · rintro ⟨i, hi, rfl⟩
      obtain ⟨i, rfl⟩ := index_cases hi
      exact ⟨i, (tuple_apply _ _).symm⟩
    rintro ⟨i, rfl⟩
    exact ⟨_, index_mem i, tuple_apply _ _⟩
  have he (i) (j) (hj : j ∈ zfNat.{u} l) : apply (xs i) j = apply t (apply (I i) j) := by
    obtain ⟨j, rfl⟩ := index_cases hj
    simp only [I, t, tuple_apply, T, Equiv.symm_apply_apply]
  have hp := zfNat_mem_omega.{u} (h * l)
  refine ⟨_, hp, t, (mem_tuples hx hp).mpr (tuple_func ht), H,
    mem_finSeqs.mpr ⟨_, zfNat_mem_omega h, hHf⟩, ?_, ?_, ?_⟩
  · intro α hα i hi
    obtain ⟨j, rfl⟩ := hI.mp hα
    exact apply_mem_codomain (hIf j) hi
  · intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    exact ⟨(e.symm i).1, _, index_mem (e.symm i).2, tuple_apply _ _⟩
  intro B R z
  refine and_congr_right fun _ ↦ ⟨fun h i ↦ ?_, fun h α hα ↦ ?_⟩
  · obtain ⟨x, ht, hsel, hr⟩ := h _ (hI.mpr ⟨i, rfl⟩)
    have eq := eq_of_apply_eq ((mem_tuples hx hm).mp ht) (hxs i)
      fun _ hj ↦ (hsel _ hj).trans (he i _ hj).symm
    exact eq ▸ hr
  obtain ⟨i, rfl⟩ := hI.mp hα
  exact ⟨_, hs i, he i, h i⟩

/-- A common witness off the uniform support and the entries of each
parameter tuple gives a positive finite intersection. -/
theorem positive (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hu : ∀ H ∈ finSeqs (ZFSet.funs m ZFSet.omega),
      ∀ p ∈ ZFSet.omega.{u}, Supports V X m n B R p (ran H) D)
    (hz : z ∈ tuples V X n) (hb : z ∈ B) (hd : Distinct n z) (ha : CaptureVertices.Avoids n z D)
    {xs : Fin h → ZFSet.{u}} (ht : ∀ i, xs i ∈ tuples V X m)
    (hr : ∀ i, R (xs i) z ∧ CaptureVertices.Avoids m (xs i) (ran z)) :
    Positive V X n (ZFSet.sep (fun w ↦ ∀ i, R (xs i) w) B) := by
  obtain ⟨p, hp, t, htt, H, hH, hfit, hentries, he⟩ := flatten hx hm ht
  have haz : CaptureVertices.Avoids n z (ran t) := by
    intro i hi e
    obtain ⟨j, hj, hh⟩ := (CohenSymmetry.range_iff ((mem_tuples hx hp).mp htt)).mp e
    obtain ⟨k, a, ha, hk⟩ := hentries _ hj
    exact (hr k).2 a ha ((CohenSymmetry.range_iff ((mem_tuples hx hn).mp hz)).mpr
      ⟨_, hi, hh.symm.trans hk⟩)
  have hu' := hu H hH p hp hfit t htt z hz hd ha haz
    ((he B R z).mpr ⟨hb, fun i ↦ (hr i).1⟩)
  intro E hv hs hc
  obtain ⟨w, hw, dw, aw, h⟩ := hu' _ ((mem_cntSubsetsIn hx).mpr ⟨hv, hs, hc⟩)
  exact ⟨_, hw, dw, aw, ZFSet.mem_sep.mpr ((he _ _ _).mp h)⟩

end TopologyByExample.Forcing.CaptureFrame.Conjunction
