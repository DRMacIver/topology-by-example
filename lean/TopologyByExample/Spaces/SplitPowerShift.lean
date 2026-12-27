/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerCopies

/-!
# Shifting disjoint copies

A disjoint sequence of copies of a fixed space admits a shift.
Extend the shift by the identity on points outside the copies.
The image misses exactly the first copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

/-- A sequence of disjoint open copies of a common space. -/
structure Copies (X S : Type) [TopologicalSpace X] [TopologicalSpace S] where
  /-- The individual embeddings. -/
  f : ℕ → S → X
  embed : ∀ n, IsOpenEmbedding (f n)
  separate : ∀ {i j a b}, f i a = f j b → i = j

namespace Copies

variable {X S : Type} [TopologicalSpace X] [TopologicalSpace S] (D : Copies X S)

/-- All the copies together, indexed by a pair. -/
def index (z : ℕ × S) := D.f z.1 z.2

theorem unique : Injective D.index := by
  rintro ⟨i, a⟩ ⟨j, b⟩ h
  change D.f i a = D.f j b at h
  obtain rfl := D.separate h
  exact Prod.ext rfl ((D.embed i).injective h)

/-- Shift one copy forward while leaving points outside the copies alone. -/
noncomputable def shift : X → X :=
  extend D.index (fun z ↦ D.f (z.1 + 1) z.2) id

theorem shift_apply (n : ℕ) (a : S) : D.shift (D.f n a) = D.f (n + 1) a :=
  D.unique.extend_apply _ _ (n, a)

theorem shift_fixed {x : X} (hx : x ∉ range D.index) : D.shift x = x :=
  extend_apply' _ _ _ hx

theorem shift_injective : Injective D.shift := by
  intro x y h
  by_cases hx : x ∈ range D.index
  · obtain ⟨⟨i, a⟩, rfl⟩ := hx
    change D.shift (D.f i a) = D.shift y at h
    rw [shift_apply] at h
    by_cases hy : y ∈ range D.index
    · obtain ⟨⟨j, b⟩, rfl⟩ := hy
      change D.f (i + 1) a = D.shift (D.f j b) at h
      rw [shift_apply] at h
      obtain rfl := Nat.succ.inj (D.separate h)
      obtain rfl := (D.embed _).injective h
      rfl
    rw [D.shift_fixed hy] at h
    exact (hy ⟨(i + 1, a), h⟩).elim
  rw [D.shift_fixed hx] at h
  by_cases hy : y ∈ range D.index
  · obtain ⟨⟨j, b⟩, rfl⟩ := hy
    change x = D.shift (D.f j b) at h
    rw [shift_apply] at h
    exact (hx ⟨(j + 1, b), h.symm⟩).elim
  exact h.trans (D.shift_fixed hy)

theorem shift_range : range D.shift = (range (D.f 0))ᶜ := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ ⟨a, ha⟩
    by_cases hy : y ∈ range D.index
    · obtain ⟨⟨n, b⟩, rfl⟩ := hy
      change D.f 0 a = D.shift (D.f n b) at ha
      rw [shift_apply] at ha
      exact Nat.succ_ne_zero _ (D.separate ha).symm
    rw [D.shift_fixed hy] at ha
    exact hy ⟨(0, a), ha⟩
  intro hx
  by_cases hy : x ∈ range D.index
  · obtain ⟨⟨n, b⟩, rfl⟩ := hy
    cases n with
    | zero => exact (hx (mem_range_self _)).elim
    | succ n => exact ⟨_, D.shift_apply n b⟩
  exact ⟨_, D.shift_fixed hy⟩

end Copies

end TopologyByExample.SplitPower
