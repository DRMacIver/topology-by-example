/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Localization
public import TopologyByExample.Forcing.Capture.Frame.Traces.Action
public import TopologyByExample.Forcing.Capture.Frame.Traces.Resolved
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Words parametrized by finite tuples

At each position, the word has one letter from a prescribed alphabet. For fixed
position and letter, the set of parameters giving that letter must be Borel. We
formulate localization for these words, including in later models. When only
countably many letters are allowed at each position, every rectangle can be
refined to decide a given letter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

open PartitionForcing
open Filter (atTop)

/-- A Borel map into the product of the alphabets. -/
structure Words (V : Set ZFSet.{u}) [TransitiveModel V] (X m Y H F : ZFSet.{u}) : Prop where
  mem : F ∈ V
  func : ZFSet.IsFunc (tuples V X m) (funsIn V ZFSet.omega Y) F
  allowed : ∀ t ∈ tuples V X m, apply F t ⊆ H
  fibres : ∀ j ∈ ZFSet.omega.{u}, ∀ y ∈ Y,
    Test V X m fun t ↦ apply (apply F t) j = y

/-- A slalom catches each of the words eventually, with the starting
position allowed to depend on the parameter. -/
def Tracks (P F L : ZFSet.{u}) : Prop :=
  ∀ t ∈ P, ∀ᶠ n in atTop, apply (apply F t) (zfNat n) ∈ slice L n

/-- Localization of Borel maps on all finite powers. The bounds come
from the original model and the Borel tests from the current model. -/
def Localizes (M V : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel V]
    (X : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ w, Capture.Trace.Budget M w → ∀ Y H, Capture.Trace.Alphabet M Y H →
    ∀ F, Words V X m Y H F → ∃ L, Slim V Y w L ∧ Tracks (tuples V X m) F L

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {P X m n Y H F f σ D j y t p : ZFSet.{u}}

/-- The word associated to a parameter is a sequence of letters. -/
theorem Words.value (h : Words V X m Y H F) (hy : Y ∈ V) (ht : t ∈ tuples V X m) :
    ZFSet.IsFunc ZFSet.omega Y (apply F t) :=
  ((mem_funsIn omega_mem hy).mp (apply_mem_codomain h.func ht)).2

/-- Substitution of variables and constants preserves Borel maps. -/
theorem Words.pull (h : Words V X m Y H F) (hx : X ∈ V) (hm : m ∈ V) (hn : n ∈ V)
    (hy : Y ∈ V) (hσ : σ ∈ patterns m n D) (hf : f ∈ V) (he : Acts V X m n σ f) :
    ∃ G, Words V X n Y H G ∧ ∀ t ∈ tuples V X n, apply G t = apply F (apply f t) := by
  have hF := h.mem
  have hd : Definable2 V fun t u ↦ u = apply F (apply f t) := by zfdef
  obtain ⟨G, hg, hgf, h'⟩ := exists_selector_of_definable (tuples_mem _ hx _ hn)
    (funsIn_mem omega_mem hy) hd fun _ ht ↦
      ⟨_, apply_mem_codomain h.func (apply_mem_codomain he.1 ht), rfl⟩
  refine ⟨_, ⟨hg, hgf, fun t ht ↦ ?_, fun j hj y hy ↦ ?_⟩, h'⟩
  · rw [h' _ ht]
    exact h.allowed _ (apply_mem_codomain he.1 ht)
  exact (he.pull hx hm hn hσ hf (h.fibres j hj y hy)).of_iff fun t ht ↦ by rw [h' _ ht]

/-- The parameters giving a particular letter at a particular coordinate. -/
def fibre (P F j y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ apply (apply F t) j = y) P

/-- Fibres are internal. -/
theorem fibre_mem (hp : P ∈ V) (hf : F ∈ V) : ∀ j ∈ V, ∀ y ∈ V, fibre P F j y ∈ V := by
  intro j hj y hy
  exact sep_mem_of_definable (by zfdef) hp

/-- Forming a fibre is first-order. -/
theorem def_fibre (hp : P ∈ V) (hf : F ∈ V) :
    Definable3 V fun A j y ↦ A = fibre P F j y := by
  refine definable3_operation _ (fibre_mem hp hf) ?_
  have h : Definable3 V fun t j y ↦ t ∈ P ∧ apply (apply F t) j = y := by
    zfdef
  exact h.of_iff fun _ _ ↦ by simp only [fibre, ZFSet.mem_sep]

/-- At each coordinate the relation `H` allows only countably many letters. -/
def CountablyMany (V : Set ZFSet.{u}) (Y H : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∃ A ∈ V, IsCountableIn V A ∧ A ⊆ Y ∧ ∀ y ∈ Y, ZFSet.pair j y ∈ H → y ∈ A

omit [TransitiveModel V] in
/-- A countable set of letters allows countably many at each coordinate. -/
theorem CountablyMany.of_countable (hy : Y ∈ V) (hc : IsCountableIn V Y) : CountablyMany V Y H :=
  fun _ _ ↦ ⟨Y, hy, hc, fun _ h ↦ h, fun _ h _ ↦ h⟩

/-- An alphabet allows finitely many letters at each coordinate. -/
theorem CountablyMany.of_alphabet (h : Capture.Trace.Alphabet V Y H) : CountablyMany V Y H := by
  intro j hj
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
  have hH := h.mem
  have hj := trans (omega_mem (M := V)) hj
  have hA : ZFSet.sep (fun y ↦ ZFSet.pair (zfNat k) y ∈ H) Y ∈ V :=
    sep_mem_of_definable (by zfdef) h.values
  exact ⟨_, hA, isCountableIn_of_isFiniteIn hA (isFiniteIn_of_finite hA
    ((h.finite k).subset fun _ hy ↦ (ZFSet.mem_sep.mp hy).2)), ZFSet.sep_subset,
    fun _ hy h ↦ ZFSet.mem_sep.mpr ⟨hy, h⟩⟩

/-- Every rectangle admits a refinement deciding a letter. -/
theorem Words.decide (h : Words V c.X m Y H F) (hm : m ∈ ZFSet.omega) (hy : Y ∈ V)
    (hH : CountablyMany V Y H) (hp : ZFSet.IsFunc m c.J p) (hj : j ∈ ZFSet.omega) :
    ∃ q, ZFSet.IsFunc m c.J q ∧ Below m q p ∧
      ∃ y ∈ Y, Ensures c m q (fibre (tuples V c.X m) F j y) := by
  by_contra! hno
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hv
  have hpv := func_mem hm c.forest.mem hp
  have hjv := trans (omega_mem (M := V)) hj
  have hd : Definable2 V fun y ξ ↦ Inside c m p
      (neg (tuples V c.X m) (fibre (tuples V c.X m) F j y)) ξ := by
    zfdef [def_neg, neg_mem, def_inside c hv, def_fibre ht h.mem, fibre_mem ht h.mem]
  obtain ⟨A, hA, hc, hAY, hAH⟩ := hH j hj
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound hA hc hd fun y hye ↦ by
    have ha : fibre (tuples V c.X m) F j y ∈ borel V c.X m := h.fibres _ hj y (hAY hye)
    exact (resolved c hm ha).omit hm hp (trans (borel_mem _ c.mem_X _ hv) ha)
      fun _ hq hle ↦ hno _ hq hle y (hAY hye)
  obtain ⟨t, ht, ho⟩ := late_rectangle c hm hp hβ
  have hf := h.value hy ht.1
  obtain ⟨ξ, hξ, ha⟩ :=
    hb _ (hAH _ (apply_mem_codomain hf hj) (h.allowed _ ht.1 (pair_apply_mem_of_isFunc hf hj)))
  exact (mem_neg.mp (ha.later (sub_stage hβ hξ) _ ht ho)).2 (ZFSet.mem_sep.mpr ⟨ht.1, rfl⟩)

end TopologyByExample.Forcing.CaptureTraces
