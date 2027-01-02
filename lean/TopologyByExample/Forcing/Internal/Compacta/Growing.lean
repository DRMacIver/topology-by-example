/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Tail
public import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Increasing sequences of internal natural numbers

An increasing sequence starting at zero eventually exceeds every natural bound.
The elementary consequences below stay in the set-coded presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {c i j : ZFSet.{u}}

/-- The cut points of a partition into consecutive finite intervals. -/
structure CutPoints (c : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega ZFSet.omega c
  zero : apply c ∅ = ∅
  step : ∀ i ∈ ZFSet.omega, apply c i ∈ apply c (insert i i)

theorem CutPoints.mem (h : CutPoints c) (hi : i ∈ ZFSet.omega) : apply c i ∈ ZFSet.omega :=
  apply_mem_codomain h.func hi

/-- The cut at index `i` is at least `i`. -/
theorem CutPoints.le (h : CutPoints c) (hi : i ∈ ZFSet.omega) : i ⊆ apply c i := by
  obtain ⟨v, hv, he⟩ := exists_strictMono_of_step (fun _ hi ↦ h.mem hi) h.step
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  rw [he]
  exact zfNat_subset_iff.mpr (hv.id_le i)

/-- A cut following `i` is at most any later cut. -/
theorem CutPoints.succ_le (h : CutPoints c) (hj : j ∈ ZFSet.omega) (hij : i ∈ j) :
    apply c (insert i i) ⊆ apply c j := by
  obtain ⟨v, hv, he⟩ := exists_strictMono_of_step (fun _ hi ↦ h.mem hi) h.step
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.mem_trans hij hj)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  change apply c (zfNat (i + 1)) ⊆ apply c (zfNat j)
  rw [he, he]
  exact zfNat_subset_iff.mpr (hv.monotone (Nat.succ_le_of_lt (zfNat_mem_iff.mp hij)))

/-- Pull a tail condition back to an increasing sequence. -/
theorem CutPoints.onTail (h : CutPoints c) {P : ZFSet.{u} → Prop} (hp : OnTail ZFSet.omega P) :
    OnTail ZFSet.omega fun i ↦ P (apply c i) := by
  obtain ⟨k, hk, ht⟩ := hp
  exact ⟨k, hk, fun i hi hki ↦ ht _ (h.mem hi) (h.le hi hki)⟩

/-- Between an initial truth and a later failure there is an adjacent change. -/
theorem exists_falling_step {P : ZFSet.{u} → Prop} (h₀ : P ∅)
    (hn : ∃ i ∈ ZFSet.omega, ¬ P i) :
    ∃ i ∈ ZFSet.omega, P i ∧ ¬ P (insert i i) := by
  by_contra! h
  obtain ⟨i, hi, hi'⟩ := hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  apply hi'
  clear hi hi'
  induction j with
  | zero => exact h₀
  | succ j ih => exact h _ (zfNat_mem_omega j) ih

end TopologyByExample.Forcing.Internal
