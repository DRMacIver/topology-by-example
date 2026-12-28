/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.MeasurableSpace.Constructions
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Data.Nat.Pairing

/-!
# Measurable choices of natural numbers

A construction in countably many steps which depends on a parameter `ω` is measurable in `ω` if each
choice in it is the choice of the least natural number with a measurable property. We collect the
rules for such constructions, and we show that countably many infinite sets of natural numbers are
split into two halves in this way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

universe u v

namespace TopologyByExample.BorelGuesses

variable {Ω : Type u} [MeasurableSpace Ω]

theorem measurable_eq {α : Type v} [MeasurableSpace α] [MeasurableSingletonClass α] {f : Ω → α}
    (hf : Measurable f) (a : α) : Measurable fun ω ↦ f ω = a :=
  measurableSet_setOfPred.mp (hf (measurableSet_singleton a))

theorem measurable_exists_mem {ι : Type v} {s : Set ι} (hs : s.Countable) {p : ι → Ω → Prop}
    (hp : ∀ i ∈ s, Measurable (p i)) : Measurable fun ω ↦ ∃ i ∈ s, p i ω := by
  have := hs.to_subtype
  simpa using Measurable.exists fun i : s ↦ hp i i.property

theorem measurable_forall_mem {ι : Type v} {s : Set ι} (hs : s.Countable) {p : ι → Ω → Prop}
    (hp : ∀ i ∈ s, Measurable (p i)) : Measurable fun ω ↦ ∀ i ∈ s, p i ω := by
  have := hs.to_subtype
  simpa using Measurable.forall fun i : s ↦ hp i i.property

/-- It is a measurable property of a subset of a countable set to be infinite. -/
theorem measurable_infinite {ι : Type v} {s : Set ι} (hs : s.Countable) {S : Ω → Set ι}
    (hSs : ∀ ω, S ω ⊆ s) (hS : ∀ i, Measurable fun ω ↦ i ∈ S ω) :
    Measurable fun ω ↦ (S ω).Infinite := by
  have := hs.to_subtype
  have he : (fun ω ↦ (S ω).Infinite) = fun ω ↦ ∀ t : Finset s, ∃ i : s, i ∉ t ∧ i.val ∈ S ω := by
    funext ω
    refine propext ⟨fun h t ↦ ?_, fun h hf ↦ ?_⟩
    · obtain ⟨i, hi, hit⟩ := h.exists_notMem_finite (t.finite_toSet.image Subtype.val)
      exact ⟨⟨i, hSs ω hi⟩, fun h ↦ hit (mem_image_of_mem _ h), hi⟩
    · obtain ⟨i, hi, hiS⟩ := h (hf.preimage Subtype.val_injective.injOn).toFinset
      exact hi (by simpa using hiS)
  rw [he]
  exact .forall fun t ↦ .exists fun i ↦ measurable_const.and (hS i)

/-- The least number with a measurable property is measurable. -/
theorem measurable_sInf_nat {p : ℕ → Ω → Prop} (hp : ∀ n, Measurable (p n)) :
    Measurable fun ω ↦ sInf {n | p n ω} := by
  classical
  refine measurable_to_countable' fun k ↦ ?_
  have he : (fun ω ↦ sInf {n | p n ω}) ⁻¹' {k} =
      {ω | (p k ω ∧ ∀ i < k, ¬ p i ω) ∨ (k = 0 ∧ ∀ i, ¬ p i ω)} := by
    ext ω
    simp only [mem_preimage, mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl
      by_cases h : ∃ n, p n ω
      · exact Or.inl ⟨Nat.sInf_mem (s := {n | p n ω}) h, fun i hi ↦ Nat.notMem_of_lt_sInf hi⟩
      · push Not at h
        exact Or.inr ⟨by simp [h], h⟩
    · rintro (⟨hk, hlt⟩ | ⟨rfl, h⟩)
      · exact le_antisymm (Nat.sInf_le hk)
          (not_lt.mp fun h ↦ hlt _ h (Nat.sInf_mem (s := {n | p n ω}) ⟨k, hk⟩))
      · simp [h]
  rw [he]
  exact measurableSet_setOfPred.mpr (((hp k).and (.forall fun i ↦ .forall fun _ ↦ (hp i).not)).or
    (measurable_const.and (.forall fun i ↦ (hp i).not)))

/-- A measurable number may be substituted in a measurable property. -/
theorem measurable_subst {n : Ω → ℕ} (hn : Measurable n) {p : ℕ → Ω → Prop}
    (hp : ∀ k, Measurable (p k)) : Measurable fun ω ↦ p (n ω) ω := by
  have he : (fun ω ↦ p (n ω) ω) = fun ω ↦ ∃ k, n ω = k ∧ p k ω := by simp
  rw [he]
  exact .exists fun k ↦ (measurable_eq hn k).and (hp k)

/-- Members of the sets `J k`, in increasing order. The `n`-th of them is a member of the set with
number `(n / 2).unpair.1`. -/
noncomputable def splitIndex (J : ℕ → Set ℕ) : ℕ → ℕ
  | 0 => sInf {j | j ∈ J (Nat.unpair 0).1}
  | n + 1 => sInf {j | splitIndex J n < j ∧ j ∈ J ((n + 1) / 2).unpair.1}

/-- **Countably many infinite sets of natural numbers are split** by the set of the members with
even number. -/
theorem splitIndex_spec {J : ℕ → Set ℕ} (hJ : ∀ k m, ∃ j ∈ J k, m ≤ j) (k m : ℕ) :
    (∃ j, (∃ n, splitIndex J (2 * n) = j) ∧ m ≤ j ∧ j ∈ J k) ∧
      ∃ j, (¬ ∃ n, splitIndex J (2 * n) = j) ∧ m ≤ j ∧ j ∈ J k := by
  have hs (n : ℕ) : splitIndex J n < splitIndex J (n + 1) ∧
      splitIndex J (n + 1) ∈ J ((n + 1) / 2).unpair.1 := by
    obtain ⟨j, hj, hlt⟩ := hJ ((n + 1) / 2).unpair.1 (splitIndex J n + 1)
    exact Nat.sInf_mem (s := {j | splitIndex J n < j ∧ j ∈ J ((n + 1) / 2).unpair.1}) ⟨j, hlt, hj⟩
  have hmono : StrictMono (splitIndex J) := strictMono_nat_of_lt_succ fun n ↦ (hs n).1
  have hmem (n : ℕ) : splitIndex J n ∈ J (n / 2).unpair.1 := by
    cases n with
    | zero =>
      obtain ⟨j, hj, -⟩ := hJ (Nat.unpair 0).1 0
      exact Nat.sInf_mem (s := {j | j ∈ J (Nat.unpair 0).1}) ⟨j, hj⟩
    | succ n => exact (hs n).2
  have hle : m ≤ Nat.pair k m := Nat.right_le_pair k m
  refine ⟨⟨_, ⟨Nat.pair k m, rfl⟩, ?_, ?_⟩, splitIndex J (2 * Nat.pair k m + 1), ?_, ?_, ?_⟩
  · exact (hle.trans (by lia)).trans hmono.le_apply
  · simpa using hmem (2 * Nat.pair k m)
  · rintro ⟨n, hn⟩
    have := hmono.injective hn
    lia
  · exact (hle.trans (by lia)).trans hmono.le_apply
  · have := hmem (2 * Nat.pair k m + 1)
    rwa [show (2 * Nat.pair k m + 1) / 2 = Nat.pair k m by lia, Nat.unpair_pair] at this

theorem measurable_splitIndex {J : Ω → ℕ → Set ℕ}
    (hJ : ∀ k j, Measurable fun ω ↦ j ∈ J ω k) (n : ℕ) :
    Measurable fun ω ↦ splitIndex (J ω) n := by
  induction n with
  | zero => exact measurable_sInf_nat fun j ↦ hJ _ j
  | succ n ih =>
    exact measurable_sInf_nat fun j ↦
      (measurable_subst ih (p := fun k _ ↦ k < j) fun _ ↦ measurable_const).and (hJ _ j)

end TopologyByExample.BorelGuesses
