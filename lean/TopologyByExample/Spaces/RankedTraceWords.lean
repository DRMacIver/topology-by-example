/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Topology.Constructions

/-!
# Finite binary words as clopen coordinates

Record the indicator of every initial word. Cylinders for
long words decide any prescribed finite initial part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

open Cardinal

/-- A branch through the binary tree. -/
abbrev Branch := ℕ → Bool

/-- A finite binary word. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- An enumeration without repetitions of the finite binary words. -/
noncomputable def word : ℕ ≃ Word := by
  have : Infinite Word := Infinite.of_injective
    (fun n : ℕ ↦ (⟨n, fun _ ↦ false⟩ : Word)) (fun _ _ h ↦ congrArg Sigma.fst h)
  exact Classical.choice (Cardinal.eq.mp ((mk_eq_aleph0 ℕ).trans (mk_eq_aleph0 Word).symm))

/-- The first bits of a branch. -/
def initial (b : Branch) (n : ℕ) : Fin n → Bool := fun i ↦ b i.val

/-- Does the branch pass through the given word? -/
noncomputable def bits (b : Branch) (n : ℕ) : Bool :=
  decide (initial b (word n).1 = (word n).2)

theorem bits_iff (b : Branch) (n : ℕ) :
    bits b n = true ↔ initial b (word n).1 = (word n).2 := by simp [bits]

theorem bits_injective : Injective bits := by
  intro b c h
  funext k
  obtain ⟨n, hn⟩ := word.surjective ⟨k + 1, initial b (k + 1)⟩
  have hb : bits b n = true := (bits_iff b n).mpr (by rw [hn])
  rw [h, bits_iff, hn] at hb
  exact congrFun hb.symm ⟨k, Nat.lt_succ_self _⟩

theorem continuous_bits : Continuous bits := by
  apply continuous_pi
  intro n
  have hi : Continuous (fun b : Branch ↦ initial b (word n).1) :=
    continuous_pi fun i ↦ continuous_apply i.val
  exact (continuous_of_discreteTopology (f := fun t : Fin (word n).1 → Bool ↦
    decide (t = (word n).2))).comp hi

theorem long_words : Tendsto (fun n ↦ (word n).1) atTop atTop := by
  refine tendsto_atTop.mpr fun k ↦ ?_
  let S : Set Word := ⋃ i ∈ Iio k, range (fun v : Fin i → Bool ↦ (⟨i, v⟩ : Word))
  have hs : S.Finite := (finite_Iio k).biUnion fun _ _ ↦ finite_range _
  have h : (word ⁻¹' S).Finite := hs.preimage word.injective.injOn
  obtain ⟨a, ha⟩ := h.bddAbove
  filter_upwards [eventually_gt_atTop a] with n hn
  by_contra! hu
  exact hn.not_ge (ha (show n ∈ word ⁻¹' S from
    mem_iUnion₂.mpr ⟨(word n).1, hu, (word n).2, rfl⟩))

theorem hit_bit {a b : Branch} {n : ℕ} (hne : bits a n ≠ bits b n) :
    bits a n = true ∨ bits b n = true := by
  cases h : bits a n <;> cases h' : bits b n <;> simp_all

theorem agree {a b : Branch} {k n : ℕ} (hk : k < (word n).1)
    (ha : bits a n = true) (hb : bits b n = true) : a k = b k :=
  congrFun (((bits_iff _ _).mp ha).trans ((bits_iff _ _).mp hb).symm) ⟨k, hk⟩

end TopologyByExample.RankedTrace
