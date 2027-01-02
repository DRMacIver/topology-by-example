/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Definability.Choice

/-!
# Reserving fresh coordinates

An injection of the natural numbers into the first uncountable ordinal
can be put on the even positions of another such injection. The construction
takes place in the transitive model, so the interleaved sequence is also
an old support for random forcing.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e g : ZFSet.{u}}

/-- If every row met the given sequence, choosing one witnessing index
per row would inject the first uncountable ordinal into the naturals. -/
private theorem exists_unused_row (he : e ∈ V) (hg : g ∈ V)
    (hi : IsInjection (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V) g) :
    ∃ a ∈ aleph1In V, ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      apply e k ≠ apply g (ZFSet.pair a i) := by
  by_contra! h
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨f, hf, hfun, hs⟩ := exists_selector_of_definable aleph1In_mem hw
    (P := fun a k ↦ ∃ i ∈ ZFSet.omega, apply e k = apply g (ZFSet.pair a i)) (by zfdef) h
  refine not_isCountableIn_aleph1In (M := V) ⟨f, hf, isInjection_of_apply_inj hfun ?_⟩
  intro a ha b hb heq
  obtain ⟨i, hi', hai⟩ := hs a ha
  obtain ⟨j, hj, hbj⟩ := hs b hb
  rw [heq] at hai
  exact (ZFSet.pair_inj.mp (hi.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hi'⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hb, hj⟩) (hai.symm.trans hbj))).1

/-- Extend the support of a reading, keeping its original coordinates
on all even positions of the new support. -/
theorem exists_interleaving (he : e ∈ V) (hei : IsInjection ZFSet.omega (aleph1In V) e) :
    ∃ d ∈ V, IsInjection ZFSet.omega (aleph1In V) d ∧
      ∀ n : ℕ, apply d (zfNat (2 * n)) = apply e (zfNat n) := by
  have hk := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨g, hg, hi⟩ :=
    hasInjectionIn_infinite_ord_prod_omega hk isOrdinal_aleph1In omega_subset_aleph1In
  obtain ⟨a, ha, hdis⟩ := exists_unused_row he hg hi
  have haV := trans hk ha
  obtain ⟨δ, hδ⟩ := exists_width_of_primrec (V := V) (f := fun i ↦ 2 * i)
    (Primrec.nat_iff.mp (Primrec.nat_mul.comp (.const 2) .id))
  have hm := hδ.mem
  have hdouble (i : ℕ) : apply δ (zfNat i) = zfNat (2 * i) :=
    apply_eq_of_mem (isFunction_of_isFunc hδ.func) (hδ.val i)
  let R (n b : ZFSet.{u}) := ∃ i ∈ ZFSet.omega,
    n = apply δ i ∧ b = apply e i ∨
      n = insert (apply δ i) (apply δ i) ∧ b = apply g (ZFSet.pair a i)
  have hr (n : ℕ) (b : ZFSet.{u}) : R (zfNat n) b ↔ ∃ i : ℕ,
      n = 2 * i ∧ b = apply e (zfNat i) ∨
        n = 2 * i + 1 ∧ b = apply g (ZFSet.pair a (zfNat i)) := by
    have hs (k : ℕ) : insert (zfNat.{u} k) (zfNat k) = zfNat (k + 1) := rfl
    simp only [R, exists_mem_omega, hdouble, hs, zfNat_injective.eq_iff]
  obtain ⟨d, hd, hf, hs⟩ := exists_selector_of_definable hw hk
    (P := R) (by unfold R; zfdef) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨i, h | h⟩ : ∃ i, n = 2 * i ∨ n = 2 * i + 1 := ⟨n / 2, by omega⟩
      · exact ⟨_, apply_mem_codomain hei.1 (zfNat_mem_omega i),
          (hr n _).mpr ⟨i, Or.inl ⟨h, rfl⟩⟩⟩
      · exact ⟨_, apply_mem_codomain hi.1 (ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega i⟩),
          (hr n _).mpr ⟨i, Or.inr ⟨h, rfl⟩⟩⟩
  have hval (n : ℕ) := (hr n _).mp (hs _ (zfNat_mem_omega n))
  refine ⟨d, hd, isInjection_of_apply_inj hf ?_, fun n ↦ ?_⟩
  · intro n hn m hM heq
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hM
    obtain ⟨i, ⟨rfl, hni⟩ | ⟨rfl, hni⟩⟩ := hval n <;>
      obtain ⟨j, ⟨rfl, hmj⟩ | ⟨rfl, hmj⟩⟩ := hval m <;>
      have hij := hni.symm.trans (heq.trans hmj)
    · obtain rfl := zfNat_injective (hei.apply_inj (zfNat_mem_omega i) (zfNat_mem_omega j) hij)
      rfl
    · exact (hdis _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) hij).elim
    · exact (hdis _ (zfNat_mem_omega j) _ (zfNat_mem_omega i) hij.symm).elim
    · have hi' := hi.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega i⟩)
        (ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega j⟩) hij
      obtain rfl := zfNat_injective (ZFSet.pair_inj.mp hi').2
      rfl
  · obtain ⟨i, ⟨h, hv⟩ | ⟨h, -⟩⟩ := hval (2 * n)
    · rwa [show i = n by omega] at hv
    · omega

end TopologyByExample.Forcing.OldReals
