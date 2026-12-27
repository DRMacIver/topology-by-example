/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.ChartValues

/-!
# Borel vertex-valued variables

In addition to the projections we allow constants and any Borel map from
the power to the vertex set. A finite tuple of these maps induces a Borel
substitution between powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m i t x : ZFSet.{u}}

/-- An internal vertex-valued map with Borel coordinate functions. -/
structure Variable (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) where
  /-- Internal code for the vertex-valued map. -/
  code : ZFSet.{u}
  mem : code ∈ V
  func : ZFSet.IsFunc (tuples V X m) X code
  coord : ∀ j ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
    Test V X m fun t ↦ apply (apply code t) j = k

namespace Variable

/-- Read the variable on an input. -/
def get (v : Variable V X m) (t : ZFSet.{u}) : ZFSet.{u} := apply v.code t

/-- The reflected value is a vertex. -/
theorem vertex (v : Variable V X m) (ht : t ∈ tuples V X m) : v.get t ∈ X :=
  apply_mem_codomain v.func ht

/-- A definable vertex-valued function with Borel coordinates gives a variable. -/
theorem of_def (hx : X ∈ V) (hm : m ∈ V) {g : ZFSet.{u} → ZFSet.{u}}
    (hd : Definable2 V fun t y ↦ y = g t) (hg : ∀ t ∈ tuples V X m, g t ∈ X)
    (hc : ∀ j ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      Test V X m fun t ↦ apply (g t) j = k) :
    ∃ v : Variable V X m, ∀ t ∈ tuples V X m, v.get t = g t := by
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (tuples_mem _ hx _ hm) hx hd
    fun t ht ↦ ⟨_, hg _ ht, rfl⟩
  exact ⟨⟨f, hf, hff, fun j hj k hk ↦ (hc _ hj _ hk).of_iff fun _ ht ↦ by rw [he _ ht]⟩, he⟩

/-- Coordinate projection. -/
theorem projection (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (i : m) :
    ∃ v : Variable V X m, ∀ t ∈ tuples V X m, v.get t = entry m t i := by
  have hv := trans (omega_mem (M := V)) hm
  have hi := trans hv i.property
  exact of_def hx hv (by unfold entry; zfdef [def_app, app_mem])
    (fun _ ht ↦ apply_mem_codomain ((mem_tuples hx hm).mp ht) i.property)
    fun _ hj _ hk ↦ coordinate hx hv i.property hj hk

/-- A fixed vertex is a variable with constant value. -/
theorem const (hx : X ∈ V) (hm : m ∈ V) (hy : x ∈ X) :
    ∃ v : Variable V X m, ∀ t ∈ tuples V X m, v.get t = x := by
  have hv := trans hx hy
  exact of_def hx hm (by zfdef) (fun _ _ ↦ hy) fun j _ k _ ↦
    Test.const hx hm (apply x j = k)

/-- Equality of two vertex-valued variables is Borel. -/
theorem eq (v w : Variable V X m) (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ V) :
    Test V X m fun t ↦ v.get t = w.get t := by
  have hv := v.mem
  have hw := w.mem
  have hd : Definable2 V fun j t ↦ apply (v.get t) j = apply (w.get t) j := by
    unfold get
    zfdef [def_app, app_mem]
  have hf (v : Variable V X m) {t} (ht : t ∈ tuples V X m) :=
    (mem_omegaFunsIn.mp (hr (v.vertex ht))).2
  have he (j) (hj : j ∈ ZFSet.omega.{u}) :
      Test V X m fun t ↦ apply (v.get t) j = apply (w.get t) j := by
    have hjv := trans (omega_mem (M := V)) hj
    have hd : Definable2 V fun k t ↦ apply (v.get t) j = k ∧ apply (w.get t) j = k := by
      unfold get
      zfdef [def_app, app_mem]
    refine (Test.ex hx hm omega_mem isCountableIn_omega hd fun k hk ↦
      (v.coord j hj k hk).and (w.coord j hj k hk) hx hm).of_iff fun _ ht ↦ ?_
    exact ⟨fun ⟨_, _, h₁, h₂⟩ ↦ h₁.trans h₂.symm, fun h ↦
      ⟨_, apply_mem_codomain (hf w ht) hj, h, rfl⟩⟩
  refine (Test.all hx hm omega_mem isCountableIn_omega hd he).of_iff fun _ ht ↦ ?_
  exact ⟨func_ext (hf v ht) (hf w ht), fun e _ _ ↦ by rw [e]⟩

/-- A finite tuple of vertex-valued variables gives a Borel map between powers. -/
theorem tuple (hx : X ∈ V) (hm : m ∈ V) {n : ℕ} (g : Fin n → Variable V X m) :
    ∃ f ∈ V, ZFSet.IsFunc (tuples V X m) (tuples V X (zfNat n)) f ∧
      Readable V X (zfNat n) m f ∧
      ∀ t ∈ tuples V X m, ∀ i : Fin n, apply (apply f t) (zfNat i.val) = (g i).get t := by
  let G := zfFinSeq n fun i ↦ (g i).code
  have hg : G ∈ V := tuple_mem fun i ↦ (g i).mem
  have hn := zfNat_mem_omega.{u} n
  have hv := trans (omega_mem (M := V)) hn
  let R t u := ∀ j ∈ zfNat.{u} n, apply u j = apply (apply G j) t
  have hr : Definable2 V R := by unfold R; zfdef [def_app, app_mem]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (tuples_mem _ hx _ hm)
    (tuples_mem _ hx _ hv) hr fun t ht ↦ by
      refine ⟨_, (mem_tuples hx hn).mpr (tuple_func fun i ↦ (g i).vertex ht), fun j hj ↦ ?_⟩
      obtain ⟨i, rfl⟩ := index_cases hj
      simp only [G, tuple_apply, get]
  have hh (t) (ht : t ∈ tuples V X m) (i : Fin n) :
      apply (apply f t) (zfNat i.val) = (g i).get t := by
    simpa only [G, tuple_apply, get] using he _ ht _ (index_mem i)
  refine ⟨_, hf, hff, ?_, hh⟩
  intro i hi j hj k hk
  obtain ⟨i, rfl⟩ := index_cases hi
  exact ((g i).coord _ hj _ hk).of_iff fun _ ht ↦ by rw [hh _ ht]; rfl

end Variable

end TopologyByExample.Forcing.CaptureFrame
