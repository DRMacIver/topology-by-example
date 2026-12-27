/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.Demand
public import TopologyByExample.Forcing.Capture.Signs.Tests.Parameters
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The two kinds of requests and their codes

Both kinds have countably many possible inputs at any stage, with
a common scheme across the parameters for each input. A submitted
family need only include one answer for each input admitting one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D δ i j k f g h z E Q r w c s t : ZFSet.{u}}

open Diagram

variable {C q e d n : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v : ZFSet.{u}}

variable {p b J H : ZFSet.{u}}

/-- The range and injectivity conditions on an array giving a basis. -/
def Spread (S W v : ZFSet.{u}) :=
  ∀ t ∈ S, (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    atLetter v t i = atLetter v t j → i = j) ∧ ∀ i ∈ ZFSet.omega, atLetter v t i ∈ W

theorem spread_iff (hv : Array S B v) : Spread S W v ↔ Basis S B W v := by
  rw [← Check.basis_iff, Check.BasisAt, and_iff_right (mem_arrays.mpr hv)]
  rfl

/-- An earlier pool of permitted variables. -/
def Permitted (r δ Y W : ZFSet.{u}) :=
  apply r W ∈ δ ∧ ZFSet.omega ⊆ W ∧ W ⊆ Y

/-- An answer to a request for one variable sign. -/
def NameTask (S B A r s w δ k Y Z E Q c z p : ZFSet.{u}) :=
  ∃ i ∈ A, apply s i ∈ δ ∧ ∃ W ∈ B, Permitted r δ Y W ∧ z = ZFSet.pair i W ∧
    ∃ g ∈ B, p = ZFSet.pair (height i) g ∧ Describes S g (Literal S A E Q s w c k Z W i)

/-- The finite data naming a request to bound a numerical field. -/
def entry (i W e d n : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair i W) (ZFSet.pair e (ZFSet.pair d n))

/-- An answer to a request to bound one numerical field. -/
def FieldTask (N : Device.{u}) (S B A r s q δ Y Z D z p : ZFSet.{u}) :=
  ∃ i ∈ A, apply s i ∈ δ ∧ ∃ W ∈ B, Permitted r δ Y W ∧
    Spread S W (array i) ∧ ∃ e ∈ B, apply r e ∈ δ ∧ ∃ d ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
    z = entry i W e d n ∧ ∃ g ∈ B, p = ZFSet.pair (height i) g ∧
      Describes S g (Numeric N q (apply D (height i)) Z (array i) e d n)

/-- One answer for every input with an answer in the model. -/
def Submits (V : Set ZFSet.{u}) (H : ZFSet.{u}) (T : ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ z ∈ V, ∀ p ∈ V, T z p → ∃ b ∈ H, T z b

/-- All requests at the indicated stage have answers among the additions. -/
def Responses (V : Set ZFSet.{u}) (N : Device.{u}) (S B A r s w q δ k Y Z D E Q c H : ZFSet.{u}) :=
  Submits V H (NameTask S B A r s w δ k Y Z E Q c) ∧
    Submits V H (FieldTask N S B A r s q δ Y Z D)

/-- The stage data are the tag, pool, and row of signs. -/
def mark (k Y Z : ZFSet.{u}) := ZFSet.pair k (ZFSet.pair Y Z)

/-- The supplementary request to be tried before the ordinary requests. -/
def Supplement (V : Set ZFSet.{u}) (N : Device.{u}) (S B Ω π A r s w q J δ C H : ZFSet.{u}) :=
  ∃ k ∈ V, ∃ Y ∈ V, ∃ Z ∈ V, apply J δ = mark k Y Z ∧
    ∃ D ∈ V, ∃ E ∈ V, ∃ Q ∈ V, ∃ c ∈ V, Witness S B Ω π r A C D E Q c ∧
      Responses V N S B A r s w q δ k Y Z D E Q c H

omit [TransitiveModel V] in
theorem Submits.mono {H' : ZFSet.{u}} {T : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Submits V H T) (he : H ⊆ H') : Submits V H' T :=
  fun _ hz _ hp ht ↦ let ⟨b, hb, hh⟩ := h _ hz _ hp ht
    ⟨b, he hb, hh⟩

omit [TransitiveModel V] in
theorem Submits.congr {T T' : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Submits V H T) (he : ∀ z p, T z p ↔ T' z p) : Submits V H T' :=
  fun z hz p hp ht ↦ let ⟨b, hb, hh⟩ := h _ hz _ hp ((he z p).mpr ht)
    ⟨b, hb, (he z b).mp hh⟩

/-- Select countably many representative answers. -/
theorem submit {T : ZFSet.{u} → ZFSet.{u} → Prop}
    (ht : Definable2 V T) (ha : A ∈ V) (hc : IsCountableIn V A) (hb : B ∈ V)
    (hx : ∀ z p, T z p → z ∈ A ∧ p ∈ B) :
    ∃ H ∈ V, IsCountableIn V H ∧ Submits V H T ∧ ∀ p ∈ H, ∃ z, T z p := by
  let U := ZFSet.sep (fun z ↦ ∃ p ∈ B, T z p) A
  have hu : U ∈ V := sep_mem_of_definable (by zfdef [ht]) ha
  obtain ⟨f, hf, hf', he⟩ := exists_selector_of_definable hu hb ht
    (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  refine ⟨_, ran_mem hf, isCountableIn_ran hu
    (isCountableIn_of_subset hu ha ZFSet.sep_subset hc) hf hf', ?_, ?_⟩
  · intro z _ p _ h
    have hz : z ∈ U := ZFSet.mem_sep.mpr ⟨(hx _ _ h).1, _, (hx _ _ h).2, h⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hf' hz⟩, he _ hz⟩
  intro p hp
  obtain ⟨z, hz⟩ := mem_ran.mp hp
  exact ⟨z, apply_eq_of_mem (isFunction_of_isFunc hf') hz ▸
    he z (ZFSet.pair_mem_prod.mp (hf'.1 hz)).1⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
