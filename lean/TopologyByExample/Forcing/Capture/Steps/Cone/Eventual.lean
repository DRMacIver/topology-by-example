/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Filter

/-!
# Transferring eventual statements through a generic cone

A ground sequence of Borel tests commutes with eventual truth on
the natural numbers. Both quantifiers in the tail assertion are over
the same countable ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n : ZFSet.{u}}
  {G : Set ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem eventually_nat_iff {P : ZFSet.{u} → Prop} :
    (∀ᶠ i in atTop, P (zfNat i)) ↔ ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ⊆ i → P i := by
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨_, zfNat_mem_omega k, fun i hi h ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact hk _ (zfNat_subset_iff.mp h)
  rintro ⟨k, hk, h⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨k, fun i hi ↦ h _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr hi)⟩

/-- Pointwise eventual truth in a generic condition is equivalent to
eventual truth in the extension, with a condition allowed to depend on the index. -/
theorem eventually_atTop_iff (C : PositiveCone V X n) (hg : IsGeneric C.poset G)
    (hd : Definable2 V R) (hb : ∀ i ∈ ZFSet.omega, Test V X n (R i)) :
    (∀ᶠ z in C.filter hg, ∀ᶠ i in atTop, R (zfNat i) z) ↔
      ∀ᶠ i in atTop, ∀ᶠ z in C.filter hg, R (zfNat i) z := by
  let S k i z := k ⊆ i → R i z
  let T k z := ∀ i ∈ ZFSet.omega, S k i z
  have hw := omega_mem (M := V)
  have ht : Definable2 V T := by unfold T S; zfdef [hd]
  have hs (k) (hk : k ∈ ZFSet.omega.{u}) : Definable2 V (S k) := by
    have hv := trans hw hk
    unfold S
    zfdef [hd]
  have htest (k) (i) (hi : i ∈ ZFSet.omega.{u}) : Test V X n (S k i) :=
    (Test.const C.ground C.arity_mem _).imp (hb i hi) C.ground C.arity_mem
  have hb' (k) (hk : k ∈ ZFSet.omega.{u}) : Test V X n (T k) :=
    Test.all C.ground C.arity_mem hw isCountableIn_omega (hs k hk) (htest k)
  refine (Filter.eventually_congr (Eventually.of_forall fun z ↦
    eventually_nat_iff (P := fun i ↦ R i z))).trans ?_
  rw [eventually_nat_iff (P := fun i ↦ ∀ᶠ z in C.filter hg, R i z)]
  refine (C.eventually_ex hg hw isCountableIn_omega ht hb').trans ?_
  refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
  refine (C.eventually_all hg hw isCountableIn_omega (hs k hk) (htest k)).trans ?_
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  by_cases h : k ⊆ i
  · simp only [S, h, true_implies]
  simp [S, h]

end TopologyByExample.Forcing.PositiveCone
