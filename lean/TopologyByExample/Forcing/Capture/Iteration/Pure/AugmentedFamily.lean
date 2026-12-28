/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.ForcingFamily
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Route
public import TopologyByExample.Forcing.Model.Elements

/-!
# The augmented orders as a definable family

The endpoint is included so a single family of names can be evaluated
both at the earlier cuts and at the final cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Iter

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
  {f δ i : ZFSet.{u}} (K : C.Iter f δ)

include K in
/-- The prefix at any cut, including the full order. -/
theorem cutAt (hi : i ∈ insert δ δ) : C.Iter f i := by
  rcases ZFSet.mem_insert_iff.mp hi with rfl | h
  · exact K
  exact K.stage _ h

private theorem le_graph (I : C.Iter f i) (z : ZFSet.{u}) :
    z ∈ I.augmented.le ↔ ∃ p ∈ C.augmentedP i, ∃ q ∈ C.augmentedP i,
      z = ZFSet.pair p q ∧ C.AugLe f i p q := by
  constructor
  · intro hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (I.augmented.le_subset hz)
    exact ⟨p, hp, q, hq, rfl, I.augLe_iff.mpr hz⟩
  rintro ⟨_, -, _, -, rfl, he⟩
  exact I.augLe_iff.mp he

/-- Uniform first-order definition of the augmented orders up to a given cut. -/
theorem augmented_graph : Definable3 V fun i A l ↦ ∃ hi : i ∈ insert δ δ,
    A = (K.cutAt hi).augmented.P ∧ l = (K.cutAt hi).augmented.le := by
  have hd := insert_mem K.mem K.mem
  have h : Definable3 V fun i A l ↦ i ∈ insert δ δ ∧ A = C.augmentedP i ∧
      ∀ z ∈ V, z ∈ l ↔ ∃ p ∈ C.augmentedP i, ∃ q ∈ C.augmentedP i,
        z = ZFSet.pair p q ∧ C.AugLe f i p q := by
    zfdef [C.augmentedP_def, C.augmentedP_internal, C.augLe_def K.book]
  refine h.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨hi, ha, hl⟩
    let I := K.cutAt hi
    exact ⟨hi, ha, (eq_iff_forall_mem (hρ 2) I.augmented.le_mem).mpr
      fun z hz ↦ (hl z hz).trans (I.le_graph z).symm⟩
  rintro ⟨hi, ha, hl⟩
  exact ⟨hi, ha, fun z _ ↦ by rw [hl]; exact (K.cutAt hi).le_graph z⟩

/-- The products with the remaining pattern orders, indexed by all cuts. -/
def augmentedFamily : ForcingFamily V (insert δ δ) where
  poset _ hi := (K.cutAt hi).augmented
  graph := K.augmented_graph
  bound := C.pairs
  bound_mem := C.pairs_mem
  sub _ hi := (K.cutAt hi).sub_pairs
  one := ZFSet.pair ∅ ∅
  one_mem := pair_mem (empty_mem _) (empty_mem _)
  top _ _ := rfl

end TopologyByExample.Forcing.CaptureIteration.Plan.Iter
