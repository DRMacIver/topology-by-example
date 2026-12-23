/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Chains which decide countably many properties

Let `P` be a set of a transitive model with a definable preorder, and let countably many definable
properties of elements of `P` be given. Then the model contains a decreasing sequence in `P`, with
any given first term, such that for each of the properties some term has the property or no element
below this term has it.

* `exists_deciding_sequence`: one family of properties indexed by a countable set of the model;
* `exists_deciding_chain`: finitely many such families, and only the set of the terms.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P I p x y : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A definable property is decided along some decreasing sequence, for each index in a countable
set. Here `L x y` says that `x` is below `y`. -/
theorem exists_deciding_sequence (hP : P ∈ V) (hL : Definable2 V L) (hr : ∀ x ∈ P, L x x)
    (ht : ∀ x ∈ P, ∀ y ∈ P, ∀ z ∈ P, L x y → L y z → L x z) (hI : I ∈ V)
    (hc : IsCountableIn V I) {S : ZFSet.{u} → ZFSet.{u} → Prop} (hS : Definable2 V S)
    (hp : p ∈ P) : ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega P f ∧ apply f (zfNat 0) = p ∧
      (∀ m n, m ≤ n → L (apply f (zfNat n)) (apply f (zfNat m))) ∧
      ∀ i ∈ I, ∃ k, S i (apply f (zfNat k)) ∨ ∀ y ∈ P, L y (apply f (zfNat k)) → ¬ S i y := by
  obtain ⟨e, he, hef, hi⟩ := hc
  have hfe := isFunction_of_isFunc hef
  let R (k x y : ZFSet.{u}) := L y x ∧ ∀ i ∈ I, ZFSet.pair i k ∈ e →
    S i y ∨ ∀ z ∈ P, L z y → ¬ S i z
  have hR : Definable3 V R := by tvdef [hL, hS]
  obtain ⟨f, hf, hff, h0, hs⟩ := exists_sequence_of_definable hP hp hR fun k hk x hx ↦ by
    by_cases h : ∃ i ∈ I, ZFSet.pair i k ∈ e ∧ ∃ y ∈ P, L y x ∧ S i y
    · obtain ⟨i, hiI, hik, y, hy, hyx, hiy⟩ := h
      exact ⟨y, hy, hyx, fun j hj hjk ↦ .inl (hi j hj i hiI k hk hjk hik ▸ hiy)⟩
    · push Not at h
      exact ⟨x, hx, hr x hx, fun i hi hik ↦ .inr fun z hz hzx ↦ h i hi hik z hz hzx⟩
  have hfP (n : ℕ) : apply f (zfNat n) ∈ P := apply_mem_codomain hff (zfNat_mem_omega n)
  refine ⟨f, hf, hff, h0, fun m n hmn ↦ ?_, fun i hiI ↦ ?_⟩
  · induction n, hmn using Nat.le_induction with
    | base => exact hr _ (hfP m)
    | succ n _ ih => exact ht _ (hfP _) _ (hfP _) _ (hfP _) (hs _ (zfNat_mem_omega n)).1 ih
  · have hid : i ∈ dom e := (dom_eq_of_isFunc hef).symm ▸ hiI
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (apply_mem_codomain hef hiI)
    exact ⟨k + 1, (hs _ (zfNat_mem_omega k)).2 i hiI (hk ▸ pair_apply_mem hfe hid)⟩

/-- One of finitely many definable predicates holds: this is definable. -/
theorem definable_exists_lt {R : ℕ → (ℕ → ZFSet.{u}) → Prop} (N : ℕ)
    (hR : ∀ j, DefinablePred V (R j)) : DefinablePred V fun ρ ↦ ∃ j < N, R j ρ := by
  induction N with
  | zero => exact (DefinablePred.prop' False).of_iff fun _ _ ↦ by simp
  | succ N ih =>
    refine (ih.or (hR N)).of_iff fun ρ _ ↦ ?_
    simp only [Nat.lt_succ_iff_lt_or_eq, or_and_right, exists_or, exists_eq_left]

/-- Finitely many families of definable properties are decided along some chain. -/
theorem exists_deciding_chain (hP : P ∈ V) (hL : Definable2 V L) (hr : ∀ x ∈ P, L x x)
    (ht : ∀ x ∈ P, ∀ y ∈ P, ∀ z ∈ P, L x y → L y z → L x z) (hI : I ∈ V)
    (hc : IsCountableIn V I) {S : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} (N : ℕ)
    (hS : ∀ j, Definable2 V (S j)) (hp : p ∈ P) :
    ∃ C ∈ V, C ⊆ P ∧ IsCountableIn V C ∧ p ∈ C ∧ (∀ x ∈ C, L x p) ∧
      (∀ x ∈ C, ∀ y ∈ C, L x y ∨ L y x) ∧
      ∀ j < N, ∀ i ∈ I, ∃ x ∈ C, S j i x ∨ ∀ y ∈ P, L y x → ¬ S j i y := by
  have hN : zfNat.{u} N ∈ V := trans omega_mem (zfNat_mem_omega N)
  let S' (t x : ZFSet.{u}) := ∃ j < N, ∃ i ∈ V, t = ZFSet.pair (zfNat j) i ∧ S j i x
  have hS' : Definable2 V S' := definable_exists_lt N fun j ↦ by
    have hj : zfNat.{u} j ∈ V := trans omega_mem (zfNat_mem_omega j)
    have h : Definable2 V fun t x ↦ ∃ i ∈ V, t = ZFSet.pair (zfNat j) i ∧ S j i x := by
      tvdef [hS j]
    exact h
  have hSi {j : ℕ} (hj : j < N) {i x : ZFSet.{u}} (hi : i ∈ V) :
      S' (ZFSet.pair (zfNat j) i) x ↔ S j i x := by
    refine ⟨?_, fun h ↦ ⟨j, hj, i, hi, rfl, h⟩⟩
    rintro ⟨j', -, i', -, he, h⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := zfNat_injective h1
    exact h
  obtain ⟨f, hf, hff, h0, hd, hs⟩ := exists_deciding_sequence hP hL hr ht (prod_mem hN hI)
    (isCountableIn_prod hN hI (isCountableIn_of_subset hN omega_mem
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega N)) isCountableIn_omega) hc) hS' hp
  have hfn := isFunction_of_isFunc hff
  have hfp (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hfP (n : ℕ) : apply f (zfNat n) ∈ P := apply_mem_codomain hff (zfNat_mem_omega n)
  let C := ZFSet.sep (fun x ↦ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair k x ∈ f) P
  have hC (x) : x ∈ C ↔ ∃ n, x = apply f (zfNat n) := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, k, hk, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, (apply_eq_of_mem hfn h).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨hfP n, _, zfNat_mem_omega n, hfp n⟩
  have hCV : C ∈ V := sep_mem_of_definable (by tvdef) hP
  have hCc : IsCountableIn V C := isCountableIn_of_injective
    (R := fun k x ↦ ZFSet.pair k x ∈ f) hCV omega_mem isCountableIn_omega (by tvdef)
      (fun x hx ↦ (ZFSet.mem_sep.mp hx).2) fun k _ x _ y _ h h' ↦ hfn.2 k x y h h'
  refine ⟨C, hCV, ZFSet.sep_subset, hCc, (hC p).mpr ⟨0, h0.symm⟩, fun x hx ↦ ?_,
    fun x hx y hy ↦ ?_, fun j hj i hi ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := (hC x).mp hx
    exact h0 ▸ hd 0 n (Nat.zero_le n)
  · obtain ⟨n, rfl⟩ := (hC x).mp hx
    obtain ⟨m, rfl⟩ := (hC y).mp hy
    exact (le_total m n).imp (hd m n) (hd n m)
  · have hiV := trans hI hi
    obtain ⟨k, h⟩ := hs _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hj, hi⟩)
    refine ⟨_, (hC _).mpr ⟨k, rfl⟩, h.imp (hSi hj hiV).mp fun h y hy hyx hs ↦
      h y hy hyx ((hSi hj hiV).mpr hs)⟩

end TopologyByExample.Forcing.SealingTree
