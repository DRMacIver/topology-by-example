/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Composition

/-!
# Sequences of cuts for fusion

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

/-- The successor of a set, as a definable term. -/
theorem next_def : Definable2 V (fun y x ↦ y = insert x x) := by
  have h : Definable2 V (fun y x ↦ ∀ z ∈ V, z ∈ y ↔ z = x ∨ z ∈ x) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = insert (ρ 1) (ρ 1)
  rw [internal_ext (hρ 0) (insert_mem (hρ 1) (hρ 1))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_insert_iff.symm

/-- The internality of the successor term. -/
theorem next_mem : ∀ x ∈ V, insert x x ∈ V := fun _ h ↦ insert_mem h h

/-- Successors of natural numbers are natural numbers. -/
theorem next_nat (hn : n ∈ ZFSet.omega) : insert n n ∈ ZFSet.omega := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
  exact zfNat_mem_omega (a + 1)

/-- A nondecreasing internal sequence of proper cuts starting at `i`. -/
structure Cuts (V : Set ZFSet.{u}) (i δ x : ZFSet.{u}) : Prop where
  mem : x ∈ V
  first : apply x ∅ = i
  inside : ∀ n ∈ ZFSet.omega, apply x n ∈ δ
  step : ∀ n ∈ ZFSet.omega, apply x n ⊆ apply x (insert n n)

namespace Cuts

variable (H : Cuts V i δ x)
include H

omit [TransitiveModel V] in
/-- Monotonicity in the natural index. -/
theorem mono {a b : ℕ} (h : a ≤ b) : apply x (zfNat a) ⊆ apply x (zfNat b) := by
  induction b, h using Nat.le_induction with
  | base => exact fun _ h ↦ h
  | succ b _ ih => exact fun _ h ↦ H.step _ (zfNat_mem_omega b) (ih h)

omit [TransitiveModel V] in
/-- Every cut extends the first one. -/
theorem lower (hn : n ∈ ZFSet.omega) : i ⊆ apply x n := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
  have h := H.mono (Nat.zero_le a)
  rw [zfNat, H.first] at h
  exact h

omit [TransitiveModel V] in
/-- Segments arising from different indices are disjoint. -/
theorem apart (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hk : k ∈ apply x (insert n n) \ apply x n)
    (hk' : k ∈ apply x (insert m m) \ apply x m) : n = m := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨h₁, h₂⟩ := ZFSet.mem_sdiff.mp hk
  obtain ⟨h₃, h₄⟩ := ZFSet.mem_sdiff.mp hk'
  rcases lt_trichotomy a b with h | rfl | h
  · exact (h₄ (H.mono (Nat.succ_le_of_lt h) h₁)).elim
  · rfl
  exact (h₂ (H.mono (Nat.succ_le_of_lt h) h₃)).elim

end Cuts

/-- An internal sequence of events on the augmented orders along some cuts. -/
structure Thread (K : C.Iter f δ) (i x T : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u}) : Prop where
  cuts : Cuts V i δ x
  event_mem : ∀ n ∈ V, E n ∈ V
  event_def : Definable2 V (fun e n ↦ e = E n)
  code : ∀ n, ∀ hn : n ∈ ZFSet.omega, Code (K.stage _ (cuts.inside n hn)).augmented T (E n)

namespace Thread

variable {K : C.Iter f δ} {e : ZFSet.{u} → ZFSet.{u}} (H : Thread K i x T e)

include H in
/-- The iteration at each cut. -/
theorem atCut (hn : n ∈ ZFSet.omega) : C.Iter f (apply x n) :=
  K.stage _ (H.cuts.inside n hn)

/-- Each segment in the sequence is assigned the event at its upper endpoint. -/
def route : C.Route f i δ T where
  N := ZFSet.omega
  lo := apply x
  hi := fun n ↦ apply x (insert n n)
  event := fun n ↦ e (insert n n)
  index := omega_mem
  count := isCountableIn_omega
  lo_def := by
    have := H.cuts.mem
    zfdef [apply_def (V := V), apply_internal (V := V)]
  hi_def := by
    have := H.cuts.mem
    zfdef [apply_def (V := V), apply_internal (V := V), next_def (V := V), next_mem (V := V)]
  event_def := by zfdef [H.event_def, H.event_mem, next_def (V := V), next_mem (V := V)]
  lo_mem := fun _ h ↦ apply_mem H.cuts.mem h
  hi_mem := fun _ h ↦ apply_mem H.cuts.mem (insert_mem h h)
  event_mem := fun _ h ↦ H.event_mem _ (insert_mem h h)
  start := fun _ hn ↦ H.atCut hn
  stop := fun _ hn ↦ H.atCut (next_nat hn)
  lower := fun _ hn ↦ H.cuts.lower hn
  segment := H.cuts.step
  upper := fun _ hn ↦ K.ord.isTransitive _ (H.cuts.inside _ (next_nat hn))
  apart := fun _ hn _ hm _ hk hk' ↦ H.cuts.apart hn hm hk hk'
  code := fun _ hn ↦ H.code _ (next_nat hn)

end Thread

end Plan

end TopologyByExample.Forcing.CaptureIteration
