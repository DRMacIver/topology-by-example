/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinPins
public import Mathlib.Algebra.Module.Rat
public import Mathlib.Data.Rat.Encodable

/-!
# Choosing a pair independent of an earlier rational span

To add a new generator x while ruling out y, avoid the previous
span both at x and at y - qx for all rational q.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open Cardinal BernsteinRecursion

/-- Simultaneous avoidance of fewer than continuum many marked values
under countably many injections. -/
theorem avoid {I V W : Type} [Countable I] {T : Set V} (ht : #T = 𝔠) (f : I → V → W)
    (hf : ∀ i, Injective (f i)) {A : Set W} (ha : #A < 𝔠) :
    ∃ x ∈ T, ∀ i, f i x ∉ A := by
  have : Nonempty V := by
    obtain ⟨x⟩ := mk_ne_zero_iff.mp (ht.trans_ne continuum_ne_zero)
    exact ⟨x.val⟩
  let bad (p : I × A) : V := invFun (f p.1) p.2.val
  have hc : #(range bad) < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le
      ((mk_le_aleph0_iff.mpr inferInstance).trans_lt aleph0_lt_continuum) ha
  obtain ⟨x, hx, ho⟩ := exists_outside ht hc
  exact ⟨x, hx, fun i hi ↦ ho ⟨(i, ⟨_, hi⟩), leftInverse_invFun (hf i) x⟩⟩

variable {V : Type} [AddCommGroup V] [Module ℚ V]

/-- A relation from which a pair can be chosen independently of a
small forbidden set, including all rational adjustments to the output. -/
def Splittable (R : Set (V × V)) : Prop :=
  ∀ A : Set V, #A < 𝔠 → ∃ p ∈ R, p.1 ∉ A ∧ ∀ q : ℚ, p.2 - q • p.1 ∉ A

theorem splittable_square {F : Set V} (h : #F = 𝔠) : Splittable (F ×ˢ F) := by
  intro A ha
  obtain ⟨x, hx, he⟩ := exists_outside h ha
  obtain ⟨y, hy, ho⟩ :=
    avoid h (fun q : ℚ ↦ fun y ↦ y - q • x) (fun _ ↦ sub_left_injective) ha
  exact ⟨(x, y), ⟨hx, hy⟩, he, ho⟩

theorem splittable_univ (h : #V = 𝔠) : Splittable (univ : Set (V × V)) := by
  simpa only [univ_prod_univ] using splittable_square (show #(univ : Set V) = 𝔠 by
    rw [mk_univ, h])

end TopologyByExample.BernsteinGroup
