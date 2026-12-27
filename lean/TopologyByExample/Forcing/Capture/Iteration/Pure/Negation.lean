/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Cuts
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Read

/-!
# Failure of pure truth as an internal sequence of events

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c x : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- The opposite event in the augmented poset, uniformly over all cuts. -/
def neg (C : Plan V wide) (f i T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ ∀ q ∈ C.augmentedP i, C.AugLe f i q p → ¬ At E q t)
    (C.augmentedP i) T

/-- At a cut of the iteration this is the usual complement code. -/
theorem Iter.neg_eq (I : C.Iter f i) :
    C.neg f i T E = opposite I.augmented T E := by
  unfold neg
  simp only [I.augLe_iff]
  rfl

/-- The opposite event belongs to the model. -/
theorem neg_mem (C : Plan V wide) (hf : f ∈ V) (hi : i ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    C.neg f i T E ∈ V := by
  refine pairSep_mem ?_ (C.augmentedP_internal _ hi) hT
  zfdef [C.augmentedP_def, C.augmentedP_internal, C.augLe_def hf, def_at]

/-- Uniform definability of the opposite event in the augmented poset. -/
theorem neg_def (C : Plan V wide) (hf : f ∈ V) :
    Def4 V (fun A i T E ↦ A = C.neg f i T E) := by
  have h : Def4 V (fun A i T E ↦ ∀ z ∈ V, z ∈ A ↔ ∃ p ∈ C.augmentedP i, ∃ t ∈ T,
      z = ZFSet.pair p t ∧ ∀ q ∈ C.augmentedP i, C.AugLe f i q p → ¬ At E q t) := by
    bookdef [C.augmentedP_def, C.augmentedP_internal, C.augLe_def hf, def_at]
  unfold Def4 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.neg f (ρ 1) (ρ 2) (ρ 3)
  rw [internal_ext (hρ 0) (C.neg_mem hf (hρ 1) (hρ 2) (hρ 3))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

/-- Projection with its upper cut and event held fixed. -/
theorem rho_below_def (C : Plan V wide) (hf : f ∈ V) (hj : j ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    Definable2 V (fun A i ↦ A = C.rho f i j T E) := by
  unfold Definable2
  refine Def5.app (C.rho_def hf) (.var 0) (.var 1) ?_ ?_ ?_ <;> zfdef

/-- Failure of matching truth at one cut for an event at a fixed upper cut. -/
def failure (C : Plan V wide) (f δ T E i : ZFSet.{u}) := C.neg f i T (C.rho f i δ T E)

/-- Failure as an internal term. -/
theorem failure_mem (C : Plan V wide) (hf : f ∈ V) (hδ : δ ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    ∀ i ∈ V, C.failure f δ T E i ∈ V :=
  fun _ hi ↦ C.neg_mem hf hi hT (C.rho_mem hf hi hδ hT hE)

/-- Failure is uniformly definable in the variable cut. -/
theorem failure_def (C : Plan V wide) (hf : f ∈ V) (hδ : δ ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    Definable2 V (fun A i ↦ A = C.failure f δ T E i) := by
  have hr : ∀ i ∈ V, C.rho f i δ T E ∈ V := fun _ hi ↦ C.rho_mem hf hi hδ hT hE
  unfold Definable2 failure
  refine Def4.app (C.neg_def hf) (.var 0) (.var 1) ?_ ?_ <;>
    zfdef [C.rho_below_def hf hδ hT hE, hr]

/-- Failure at one cut is the complement of the projected event. -/
theorem Iter.failure_code (I : C.Iter f i) (K : C.Iter f δ) (hT : T ∈ V) (hE : E ∈ V) :
    Code I.augmented T (C.failure f δ T E i) := by
  rw [failure, I.neg_eq]
  exact opposite_code _ hT (I.rho_code K hT hE).mem

/-- The sequence of failures along an arbitrary sequence of proper cuts. -/
theorem Cuts.failure (H : Cuts V i δ x) (K : C.Iter f δ) (hT : T ∈ V) (hE : E ∈ V) :
    Thread K i x T (fun n ↦ C.failure f δ T E (apply x n)) where
  cuts := H
  event_mem := fun _ hn ↦ C.failure_mem K.book K.mem hT hE _ (apply_mem H.mem hn)
  event_def := by
    have hx := H.mem
    zfdef [C.failure_def K.book K.mem hT hE, C.failure_mem K.book K.mem hT hE,
      apply_def (V := V), apply_internal (V := V)]
  code := fun _ hn ↦ (K.stage _ (H.inside _ hn)).failure_code K hT hE

/-- Seeing a failure is exactly the absence of a matching witness. -/
theorem Iter.seen_failure (I : C.Iter f i) (K : C.Iter f δ) (h : i ⊆ δ)
    (hs : C.Pattern i s) (hc : C.Sound f i)
    (hT : T ∈ V) (ht : t ∈ T) (hE : E ∈ V)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) :
    I.Seen s (C.failure f δ T E i) G t ↔ ¬ K.Witness i G s E t := by
  rw [failure, I.neg_eq, I.seen_opposite hG hs hc hT ht (I.rho_code K hT hE),
    I.seen_rho K h hG hs hc hT ht hE]

end Plan

end TopologyByExample.Forcing.CaptureIteration
