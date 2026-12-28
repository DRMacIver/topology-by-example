/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductKernelBounds
public import Mathlib.Data.Nat.Pairing

/-!
# Scheduling countably many initial and generated requests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Kernel

open Patrakeev
open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] {U : X → Set X} {Y : Set X} [T1Space X]

theorem countable (M : Network U) (ho : ∀ x, IsOpen (U x)) : CanSolve U ℵ₀ := by
  intro Y hy R hr
  obtain ⟨T, ht⟩ := table X ℕ
  let work : Tasks ℕ X := fun n d ↦
    {T (R ∪ collect M.net (⋃ j : Iio n.unpair.1,
      d ⟨j.val, lt_of_lt_of_le j.property (Nat.unpair_left_le _)⟩)) n.unpair.2}
  obtain ⟨D, hd, hs⟩ := build (U := U) (Y := Y) (K := fun _ ↦ 1) work
    (fun i d _ ↦ one_request U _ _)
  have hd' (i) : #(D i) ≤ ℵ₀ := (hd.small i).trans one_le_aleph0
  have served (i) : solves U Y (R ∪ collect M.net (segment D (Iio i))) (⋃ j, D j) := by
    intro P hp x hx hm hu
    have ha : #(segment D (Iio i)) ≤ ℵ₀ :=
      total le_rfl ((mk_set_le _).trans_eq mk_nat) (fun j ↦ hd' j)
    obtain ⟨k, hk⟩ := ht _ ((request_bound M le_rfl hr ha).trans_eq mk_nat.symm) hp
    have hs' (n : ℕ) : solves U Y
        {T (R ∪ collect M.net (segment D (Iio n.unpair.1))) n.unpair.2} (⋃ j, D j) :=
      solve_all (hs n)
    have h := hs' (Nat.pair i k)
    rw [Nat.unpair_pair] at h
    exact h P hk.symm x hx hm hu
  have hl : Limits U D := by
    apply limits M hy hd
    intro S hl he hm
    rw [lower_nat S hl he hm, segment_univ]
    exact fun i _ P hp ↦ served i P (Or.inr hp)
  refine ⟨⋃ i, D i, iUnion_subset fun i x hx ↦ (hd.fresh i hx).1,
    total le_rfl mk_nat.le hd', discrete hd ho hl, ?_⟩
  exact fun P hp ↦ served 0 P (Or.inl hp)

end Kernel

end TopologyByExample.WeakProduct
