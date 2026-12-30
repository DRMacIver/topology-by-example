/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Boolean
public import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Two open maps for the shifted graph

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch)
open PiNat

/-- The left shift on sequences. -/
def drop (x : Branch) : Branch := fun n ↦ x (n + 1)

/-- The difference from the left shift, using Boolean addition. -/
def delta (x : Branch) := x ⊕ₙ drop x

theorem continuous_drop : Continuous drop := continuous_pi fun _ ↦ continuous_apply _

theorem continuous_delta : Continuous delta := by
  apply continuous_pi
  intro n
  have h : Continuous (fun x : Branch ↦ (x n, x (n + 1))) :=
    (continuous_apply _).prodMk (continuous_apply _)
  exact (continuous_of_discreteTopology (f := fun p : ℕ × ℕ ↦ p.1 ^^^ p.2)).comp h

/-- Solve either recurrence forward from the initial value. -/
def solve (g : ℕ → ℕ → ℕ) (x : ℕ) (y : Branch) : Branch
  | 0 => x
  | n + 1 => g (solve g x y n) (y n)

theorem open_of_recurrence (f : Branch → Branch) (g : ℕ → ℕ → ℕ)
    (left : ∀ (x : Branch) n, g (x n) (f x n) = x (n + 1))
    (right : ∀ x y, f (solve g x y) = y) : IsOpenMap f := by
  intro U hu
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨k, hk⟩ := RigidTraces.cyl_basis (hu.mem_nhds hx)
  refine mem_of_superset ((RigidTraces.clopen_cyl (f x) k).2.mem_nhds
    (RigidTraces.self_mem_cyl _ _)) fun y hy ↦ ⟨solve g (x 0) y, hk ?_, right _ _⟩
  refine mem_cylinder_iff.mpr fun i hi ↦ ?_
  induction i with
  | zero => rfl
  | succ i ih =>
    have hl : i < k := Nat.lt_of_succ_lt hi
    rw [solve, ih hl, mem_cylinder_iff.mp hy i hl, left]

theorem open_drop : IsOpenMap drop :=
  open_of_recurrence drop (fun _ y ↦ y) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)

theorem open_delta : IsOpenMap delta := by
  apply open_of_recurrence delta (fun x y ↦ x ^^^ y)
  · intro x n
    change x n ^^^ (x n ^^^ x (n + 1)) = _
    rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
  intro x y
  funext n
  unfold delta plus drop
  rw [solve, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

/-- Outside an arbitrary meagre set we can find a whole pair on
the shifted graph, together with its sum. -/
theorem shift_pair {M : Set Branch} (hm : IsMeagre M) :
    ∃ x : Branch, x ∉ M ∧ drop x ∉ M ∧ x ⊕ₙ drop x ∉ M := by
  have h := (hm.union (hm.preimage_of_isOpenMap continuous_drop open_drop)).union
    (hm.preimage_of_isOpenMap continuous_delta open_delta)
  obtain ⟨x, hx⟩ := (dense_of_mem_residual h).nonempty
  exact ⟨x, fun h ↦ hx (.inl (.inl h)), fun h ↦ hx (.inl (.inr h)), fun h ↦ hx (.inr h)⟩

end TopologyByExample.NodecOrbit
