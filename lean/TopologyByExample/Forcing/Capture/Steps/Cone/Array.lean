/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Word

/-!
# Reading the letters of a name simultaneously

A single ternary relation, valid in every extension, supplies the
input to the discrepancy estimate for a guide. Its columns never
disagree, even on tuples outside the cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n E A : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}

open CaptureLists
open Capture.Trace (Alphabet)

variable {U : Set ZFSet.{u}} [TransitiveModel U] {H Y : ZFSet.{u}}

/-- One internal array reads all the letter names, with unique answers
before taking the generic filter. -/
theorem read_array (C : PositiveCone M.carrier X n) (hu : U ⊆ M.carrier)
    (hc : TraceCCC M.carrier X) (hm : m ∈ ZFSet.omega)
    (ha : Alphabet U Y H) (he : Names C.poset X m H E) :
    ∃ T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 M.carrier T ∧
      (∀ a ∈ H, C.Reading m (apply E a) fun x z ↦ T z a x) ∧
      ∀ z x j y y', T z (ZFSet.pair j y) x → T z (ZFSet.pair j y') x → y = y' := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp C.arity
  obtain ⟨s⟩ := exists_tupleSplit C.ground k l
  obtain ⟨W, hw, h⟩ := C.read_word s hu hc ha he
  let T z a x := s.onProduct (fun v ↦ a ∈ apply W v) x z
  refine ⟨T, ?_, h, ?_⟩
  · have h₁ := s.left.mem
    have h₂ := s.right.mem
    have ht := tuples_mem _ C.ground _ (trans omega_mem (zfNat_mem_omega (k + l)))
    have hv := hw.mem
    unfold T TupleSplit.onProduct
    zfdef [def_app, app_mem]
  rintro z x j y y' ⟨v, hv, rfl, rfl, hy⟩ ⟨u, hu', hf, hg, hy'⟩
  obtain rfl := s.ext C.ground hu' hv hf hg
  exact (isFunction_of_isFunc (hw.value (hu ha.values) hu')).2 _ _ _ hy hy'

end TopologyByExample.Forcing.PositiveCone
