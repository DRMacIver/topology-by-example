/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LimitOrigin
import all TopologyByExample.Theorems.ConnectedCuts.Conj5PolishCutSubgroup

/-!
# Repetition of finite Boolean patterns

Color a nonzero vector by the values of finitely many null limits on
finitely many translates. Hindman's finite-sums theorem makes all these
values constant on the nonzero part of an infinite subspace. The origin
lemma then identifies every constant with its value at the omitted point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

theorem monochromatic_flat {α : Type*} [Finite α] (g : V → α) :
    ∃ W : Flat, (W : Set V).Infinite ∧ ∃ c, ∀ x ∈ W, x ≠ 0 → g x = c := by
  classical
  let C (c : α) : Set V := {x | x ≠ 0 ∧ g x = c}
  have hcover : ∀ x, Hindman.FS basisStream x → x ∈ ⋃₀ range C :=
    fun x h ↦ mem_sUnion.mpr ⟨C (g x), mem_range_self _, basisStream_FS_ne_zero h, rfl⟩
  obtain ⟨_, ⟨c, rfl⟩, a, ha⟩ :=
    Hindman.FS_partition_regular basisStream (range C) (finite_range _) hcover
  have hn : Injective a := injective_of_FS_ne_zero a fun _ h ↦ (ha _ h).1
  exact ⟨Submodule.span Scalar (range a),
    (infinite_range_of_injective hn).mono Submodule.subset_span, c,
    fun _ hx hx' ↦ (ha _ (FS_of_mem_span_range a hx hx')).2⟩

/-- An entire finite table of values repeats on an infinite subspace avoiding
the nonzero shifts from the table. -/
theorem repeat_table {A : Set Full} (hf : A.Finite) (ha : ∀ u ∈ A, NullLimit u)
    {S : Set V} (hs : S.Finite) :
    ∃ W : Flat, (W : Set V).Infinite ∧ Disjoint (W : Set V) (S \ {0}) ∧
      ∀ u ∈ A, ∀ s ∈ S, ∀ x ∈ W, u (s + x) = u s := by
  classical
  have : Finite A := hf
  have : Finite S := hs
  let g : V → Bool × (↥A → ↥S → Scalar) :=
    fun x ↦ (decide (x ∈ S), fun u s ↦ u.val (s.val + x))
  obtain ⟨W, hw, c, hc⟩ := monochromatic_flat g
  have hz : c.1 = false := by
    obtain ⟨x, hx, hn⟩ := hw.exists_notMem_finite (hs.insert 0)
    have h := congrArg Prod.fst (hc x hx (fun h ↦ hn (.inl h)))
    exact h.symm.trans (decide_eq_false (fun h ↦ hn (.inr h)))
  refine ⟨W, hw, disjoint_left.mpr ?_, fun u hu s hm x hx ↦ ?_⟩
  · rintro x hx ⟨hm, hn⟩
    have he := (congrArg Prod.fst (hc x hx hn)).trans hz
    simp [g, hm] at he
  · have h (y : V) (hy : y ∈ W) (hn : y ≠ 0) :
        u (s + y) = c.2 ⟨u, hu⟩ ⟨s, hm⟩ :=
      congrArg (fun p ↦ p.2 ⟨u, hu⟩ ⟨s, hm⟩) (hc y hy hn)
    by_cases hn : x = 0
    · rw [hn, add_zero]
    exact (h x hx hn).trans ((ha u hu).origin hw h).symm

/-- The same Boolean pattern occurs on an infinite affine subspace through
the given point. -/
theorem repeat_at {A : Set Full} (hf : A.Finite) (ha : ∀ u ∈ A, NullLimit u)
    (a : V) : ∃ W : Flat, (W : Set V).Infinite ∧
      ∀ x ∈ W, ∀ u ∈ A, u (a + x) = u a := by
  obtain ⟨W, hw, _, h⟩ := repeat_table hf ha (finite_singleton a)
  exact ⟨W, hw, fun x hx u hu ↦ h u hu a rfl x hx⟩

/-- No nonempty set defined by a finite Boolean pattern on null limits
can be finite. -/
theorem infinite_pattern {A : Set Full} (hf : A.Finite) (ha : ∀ u ∈ A, NullLimit u)
    {P : Set V} (hp : P.Nonempty)
    (hs : ∀ a ∈ P, ∀ x, (∀ u ∈ A, u x = u a) → x ∈ P) : P.Infinite := by
  obtain ⟨a, hp⟩ := hp
  obtain ⟨W, hw, he⟩ := repeat_at hf ha a
  exact (hw.image (add_right_injective a).injOn).mono (image_subset_iff.mpr
    fun x hx ↦ hs a hp (a + x) (he x hx))

end TopologyByExample.ConnectedCuts.Boolean
