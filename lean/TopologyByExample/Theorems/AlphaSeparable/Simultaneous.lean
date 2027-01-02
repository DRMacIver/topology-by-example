/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TowerRecursion

/-!
# Choosing transversals that meet all earlier requests

Each request is a subset of the naturals. A transversal must
meet it infinitely often if infinitely many rows permit a hit.
Countably many requests can be met by assigning a fresh row to
each repeated request. Under CH one can choose transversals so
that each request is met for all but countably many parameters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal

/-- For each fixed request there are only countably many exceptional
parameters despite the dependence of the rows on the parameter. -/
def Simultaneous {T : Type} (a : T → ℕ → ℕ → ℕ) (c : T → ℕ → ℕ) : Prop :=
  ∀ S : Set ℕ, {t | {n | ∃ m, a t n m ∈ S}.Infinite ∧
    {n | a t n (c t n) ∈ S}.Finite}.Countable

private theorem meet (a : ℕ → ℕ → ℕ) (e : ℕ → Set ℕ) :
    ∃ c : ℕ → ℕ, ∀ i, {n | ∃ m, a n m ∈ e i}.Infinite →
      {n | a n (c n) ∈ e i}.Infinite := by
  let D i := {n | ∃ m, a n m ∈ e i}
  have aux (i l : ℕ) : ∃ p : ℕ × ℕ,
      l < p.1 ∧ ((D i.unpair.1).Infinite → a p.1 p.2 ∈ e i.unpair.1) := by
    by_cases h : (D i.unpair.1).Infinite
    · obtain ⟨n, ⟨m, hm⟩, hn⟩ := h.exists_gt l
      exact ⟨(n, m), hn, fun _ ↦ hm⟩
    exact ⟨(l + 1, 0), lt_add_one _, fun hh ↦ (h hh).elim⟩
  choose p hp hs using aux
  let u : ℕ → ℕ × ℕ := Nat.rec (p 0 0) fun i v ↦ p (i + 1) v.1
  have hu : StrictMono fun i ↦ (u i).1 := strictMono_nat_of_lt_succ fun i ↦ hp (i + 1) _
  have hw (i) : (D i.unpair.1).Infinite → a (u i).1 (u i).2 ∈ e i.unpair.1 := by
    cases i with
    | zero => exact hs 0 _
    | succ i => exact hs (i + 1) _
  let v (i : ℕ) := (u i).1
  let c (n) := (u (invFun v n)).2
  have hc (i) : c (v i) = (u i).2 := by
    unfold c
    rw [leftInverse_invFun hu.injective i]
  refine ⟨c, fun i hi ↦ ?_⟩
  have hm : Injective (Nat.pair i) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  apply (infinite_range_of_injective (hu.injective.comp hm)).mono
  rintro _ ⟨j, rfl⟩
  change a (v (Nat.pair i j)) (c (v (Nat.pair i j))) ∈ e i
  rw [hc]
  have h := hw (Nat.pair i j)
  rw [Nat.unpair_pair] at h
  exact h hi

/-- Under the continuum hypothesis all requests can be handled with
countably many exceptions per request. -/
theorem simultaneous (hCH : continuum.{0} = aleph 1) {T : Type}
    (ht : #T ≤ continuum) (a : T → ℕ → ℕ → ℕ) : ∃ c, Simultaneous a c := by
  obtain ⟨e, he⟩ := TowerRecursion.exists_enumeration hCH
    (ι := Set ℕ) (by simp only [mk_set, mk_nat, two_power_aleph0, le_refl])
  obtain ⟨i⟩ : Nonempty (T ↪ OmegaOne) := by
    change #T ≤ #OmegaOne
    rw [OmegaOne, mk_toType, Ordinal.card_omega]
    exact ht.trans_eq hCH
  have aux (t : T) : ∃ c : ℕ → ℕ, ∀ j < i t, {n | ∃ m, a t n m ∈ e j}.Infinite →
      {n | a t n (c n) ∈ e j}.Infinite := by
    obtain ⟨d, hd⟩ := (((OmegaOne.countable_Iio (i t)).image e).insert ∅).exists_eq_range
      (insert_nonempty _ _)
    obtain ⟨c, hc⟩ := meet (a t) d
    refine ⟨c, fun j hj ↦ ?_⟩
    obtain ⟨n, hn⟩ := hd.subset (.inr (mem_image_of_mem _ hj))
    rw [← hn]
    exact hc n
  choose c hc using aux
  refine ⟨c, fun S ↦ ?_⟩
  obtain ⟨j, rfl⟩ := he S
  exact ((OmegaOne.countable_Iic j).preimage i.injective).mono fun t h ↦
    le_of_not_gt fun hj ↦ hc t j hj h.1 h.2

end TopologyByExample.Alpha.Transversal
