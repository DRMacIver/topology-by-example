/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# The compact subgroup of ordered tail products

A finite ordered product can be followed by any product of sufficiently
late entries. The common part of all the tail closures is therefore a
semigroup. Inside a compact set this gives a subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Absorber

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

section Algebra

variable {H : Type u} [Group H] {R : ℕ → Set H}

/-- Products of terms from distinct rows with strictly increasing indices. -/
inductive Word (R : ℕ → Set H) : ℕ → H → Prop
  | empty (m : ℕ) : Word R m 1
  | cons {m n : ℕ} {x y : H} : m ≤ n → x ∈ R n → Word R (n + 1) y → Word R m (x * y)

/-- Given a word, all sufficiently late products may be appended. -/
theorem Word.cut {m : ℕ} {x : H} (h : Word R m x) :
    ∃ r, ∀ y, Word R r y → Word R m (x * y) := by
  induction h with
  | empty m => exact ⟨m, fun y hy ↦ by rwa [one_mul]⟩
  | cons h hx _ ih =>
    obtain ⟨r, hr⟩ := ih
    exact ⟨r, fun y hy ↦ by rw [mul_assoc]; exact .cons h hx (hr y hy)⟩

theorem Word.single {m n : ℕ} (h : m ≤ n) {x : H} (hx : x ∈ R n) : Word R m x := by
  simpa only [mul_one] using Word.cons h hx (Word.empty (n + 1))

theorem Word.product {P : ℕ → Set H} {C : Set H} (hp : ∀ n, P n ⊆ C)
    (hm : Monotone P) (hstep : ∀ n, ∀ x ∈ P n, ∀ y ∈ R n, x * y ∈ P (n + 1))
    {m : ℕ} {x : H} (hx : Word R m x) : ∀ z ∈ P m, z * x ∈ C := by
  induction hx with
  | empty m =>
    intro z hz
    rw [mul_one]
    exact hp _ hz
  | @cons m n x y h hx _ ih =>
    intro z hz
    rw [← mul_assoc]
    exact ih _ (hstep n z (hm h hz) x hx)

end Algebra

variable {R : ℕ → Set G}

/-- Closure under multiplication follows from the ability to append tail products. -/
private theorem mul {x y : G} (hx : ∀ n, x ∈ closure {z | Word R n z})
    (hy : ∀ n, y ∈ closure {z | Word R n z}) (n : ℕ) :
    x * y ∈ closure {z | Word R n z} := by
  let T (n) := {z | Word R n z}
  have he (a) (ha : a ∈ T n) : a * y ∈ closure (T n) := by
    obtain ⟨r, hr⟩ := Word.cut ha
    have ht : T r ⊆ (fun b ↦ a * b) ⁻¹' closure (T n) :=
      fun b hb ↦ subset_closure (hr b hb)
    exact closure_minimal ht (isClosed_closure.preimage (continuous_const.mul continuous_id))
      (hy r)
  have ht : T n ⊆ (fun a ↦ a * y) ⁻¹' closure (T n) := he
  exact closure_minimal ht (isClosed_closure.preimage (continuous_id.mul continuous_const)) (hx n)

variable [T2Space G]

private theorem inverse {K : Set G} (hk : IsCompact K) (h1 : 1 ∈ K)
    (hm : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K) {x : G} (hx : x ∈ K) : x⁻¹ ∈ K := by
  have hc : IsCompact ((fun y ↦ x * y) '' K) := hk.image (continuous_const.mul continuous_id)
  obtain ⟨e, ⟨y, hy, he⟩, hid⟩ := exists_idempotent_in_compact_subsemigroup
    (fun r ↦ continuous_id.mul continuous_const) ((fun y ↦ x * y) '' K)
    ⟨_, 1, h1, rfl⟩ hc (by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      exact ⟨a * (x * b), hm _ ha _ (hm _ hx _ hb), (mul_assoc _ _ _).symm⟩)
  have he1 : e = 1 := mul_left_cancel (hid.trans (mul_one _).symm)
  have hy' : x⁻¹ = y := inv_eq_of_mul_eq_one_right (he.trans he1)
  exact hy'.symm ▸ hy

/-- A compact subgroup containing all limits of arbitrarily late products. -/
theorem kernel {C : Set G} (hc : IsCompact C)
    (hr : ∀ n, {z | Word R n z} ⊆ C) :
    ∃ K : Subgroup G, IsCompact (K : Set G) ∧
      ∀ x, x ∈ K ↔ ∀ n, x ∈ closure {z | Word R n z} := by
  let K := ⋂ n, closure {z | Word R n z}
  have hk : IsCompact K := hc.of_isClosed_subset (isClosed_iInter fun _ ↦ isClosed_closure)
    ((iInter_subset _ 0).trans (closure_minimal (hr 0) hc.isClosed))
  have h1 : 1 ∈ K := mem_iInter.mpr fun n ↦ subset_closure (Word.empty n)
  have hm : ∀ x ∈ K, ∀ y ∈ K, x * y ∈ K := fun _ hx _ hy ↦
    mem_iInter.mpr (mul (mem_iInter.mp hx) (mem_iInter.mp hy))
  let H : Subgroup G :=
    { carrier := K
      one_mem' := h1
      mul_mem' := fun hx hy ↦ hm _ hx _ hy
      inv_mem' := fun hx ↦ inverse hk h1 hm hx }
  exact ⟨H, hk, fun _ ↦ mem_iInter⟩

end TopologyByExample.Alpha.Absorber
