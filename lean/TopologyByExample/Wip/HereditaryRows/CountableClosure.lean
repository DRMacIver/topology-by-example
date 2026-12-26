/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.DependentChoice
import all TopologyByExample.Forcing.RandomEscape.Support

/-!
# Countable sets closed under an operation

Let `R` be a definable relation in a model such that every countable subset of a set `X` is related
to another one. Then each countable subset of `X` is contained in one which is the union of an
increasing sequence of sets, each of which is related to the next.

* `Requirement`: monotone relations of this kind. They are closed under conjunctions.
* `Requirement.exists_closed`: the statement above.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X s₀ : ZFSet.{u}}

/-- A definable relation between countable subsets of `X` which is monotone in the second argument
and total. -/
structure Requirement (M : Set ZFSet.{u}) [TransitiveModel M] (X : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  definable : Definable2 M R
  mono : ∀ s t t', t ⊆ t' → R s t → R s t'
  total : ∀ s ∈ cntSubsetsIn M X, ∃ t ∈ cntSubsetsIn M X, R s t

namespace Requirement

variable {R R' : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The union of two countable subsets. -/
theorem union_mem_cnt (hX : X ∈ M) {s t : ZFSet.{u}} (hs : s ∈ cntSubsetsIn M X)
    (ht : t ∈ cntSubsetsIn M X) : s ∪ t ∈ cntSubsetsIn M X := by
  obtain ⟨h1, h2, h3⟩ := (mem_cntSubsetsIn hX).mp hs
  obtain ⟨h4, h5, h6⟩ := (mem_cntSubsetsIn hX).mp ht
  exact (mem_cntSubsetsIn hX).mpr ⟨union_mem h1 h4, fun x hx ↦
    (ZFSet.mem_union.mp hx).elim (fun h ↦ h2 h) fun h ↦ h5 h, isCountableIn_union h1 h4 h3 h6⟩

/-- Two requirements can be met together. -/
theorem and (hX : X ∈ M) (h : Requirement M X R) (h' : Requirement M X R') :
    Requirement M X fun s t ↦ R s t ∧ R' s t where
  definable := h.definable.and h'.definable
  mono s t t' ht hR := ⟨h.mono s t t' ht hR.1, h'.mono s t t' ht hR.2⟩
  total s hs := by
    obtain ⟨t, ht, h1⟩ := h.total s hs
    obtain ⟨t', ht', h2⟩ := h'.total s hs
    exact ⟨t ∪ t', union_mem_cnt hX ht ht',
      h.mono _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h1,
      h'.mono _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h2⟩

/-- A countable family of monotone conditions which can be met one at a time. -/
theorem common {D I : ZFSet.{u}} (hd : D ∈ M) (hi : I ∈ M) (hc : IsCountableIn M I)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M P)
    (hm : ∀ i W Y, W ⊆ Y → P i W → P i Y) (hex : ∀ i ∈ I, ∃ W ∈ cntSubsetsIn M D, P i W) :
    ∃ Y ∈ cntSubsetsIn M D, ∀ i ∈ I, P i Y :=
  RandomEscape.common_bound hd hi hc hr hm hex

/-- **Closed sets.** Each countable set is contained in the union of an increasing sequence of sets
which are related to the next set. -/
theorem exists_closed (h : Requirement M X R) (hX : X ∈ M) (hs : s₀ ∈ cntSubsetsIn M X) :
    ∃ Y ∈ cntSubsetsIn M X, ∃ y : ℕ → ZFSet.{u}, s₀ ⊆ y 0 ∧ Monotone y ∧
      (∀ n, y n ∈ cntSubsetsIn M X ∧ R (y n) (y (n + 1))) ∧ ∀ x, x ∈ Y ↔ ∃ n, x ∈ y n := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hR := h.definable
  obtain ⟨f, hf, hff, hf0, hfs⟩ := exists_sequence_of_definable (R := fun _ s t ↦ s ⊆ t ∧ R s t)
    (cntSubsetsIn_mem hX) hs
    (((PureDelta0.subset 1 2).toDefinablePred.and
      (hR.reindex (fun | 0 => 1 | _ => 2))).of_iff fun _ _ ↦ Iff.rfl) fun _ _ s hs ↦ by
        obtain ⟨t, ht, h1⟩ := h.total s hs
        exact ⟨s ∪ t, union_mem_cnt hX hs ht, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
          h.mono _ _ _ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h1⟩
  have hy (n : ℕ) : apply f (zfNat n) ∈ cntSubsetsIn M X :=
    apply_mem_codomain hff (zfNat_mem_omega n)
  refine ⟨_, RandomEscape.union_values hX hw isCountableIn_omega hf hff,
    fun n ↦ apply f (zfNat n), ?_, monotone_nat_of_le_succ fun n ↦ (hfs _ (zfNat_mem_omega n)).1,
    fun n ↦ ⟨hy n, (hfs _ (zfNat_mem_omega n)).2⟩, fun x ↦ ?_⟩
  · change s₀ ⊆ apply f ∅
    rw [hf0]
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨t, ht, hx⟩
    obtain ⟨n, hn⟩ := mem_ran.mp ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hn)).1
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hn
    exact ⟨k, hx⟩
  · rintro ⟨n, hx⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)⟩, hx⟩

end Requirement

end TopologyByExample.Forcing
