/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Basic
public import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Tails of sequences and finite initial lists

An injection into the natural numbers gives an increasing exhaustion by finite lists.
The tail quantifier is written with bounded set quantifiers so it can also occur in
the conditions of choice recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

open PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B F e x y k n m : ZFSet.{u}}

/-- A property of all sufficiently large indices. -/
def Late (P : ZFSet.{u} → Prop) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ⊆ n → P n

variable {P Q : ZFSet.{u} → Prop}

theorem Late.of_all (h : ∀ n ∈ ZFSet.omega, P n) : Late P :=
  ⟨∅, zfNat_mem_omega 0, fun n hn _ ↦ h n hn⟩

theorem Late.mono (h : Late P) (hp : ∀ n ∈ ZFSet.omega, P n → Q n) : Late Q := by
  obtain ⟨k, hk, he⟩ := h
  exact ⟨k, hk, fun n hn hkn ↦ hp n hn (he n hn hkn)⟩

theorem Late.exists (h : Late P) : ∃ n ∈ ZFSet.omega, P n := by
  obtain ⟨k, hk, he⟩ := h
  exact ⟨k, hk, he k hk (fun _ h ↦ h)⟩

theorem Late.and (hp : Late P) (hq : Late Q) : Late (fun n ↦ P n ∧ Q n) := by
  obtain ⟨k, hk, he⟩ := hp
  obtain ⟨m, hm, hf⟩ := hq
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨_, zfNat_mem_omega (max k m), fun n hn h ↦ ⟨he n hn ?_, hf n hn ?_⟩⟩
  · exact fun _ hx ↦ h (zfNat_subset_iff.mpr (le_max_left k m) hx)
  · exact fun _ hx ↦ h (zfNat_subset_iff.mpr (le_max_right k m) hx)

theorem late_mem (hk : k ∈ ZFSet.omega) : Late (fun n ↦ k ∈ n) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨_, zfNat_mem_omega (k + 1), fun _ _ h ↦ h (zfNat_mem_iff.mpr k.lt_succ_self)⟩

theorem late_subset (hk : k ∈ ZFSet.omega) : Late (fun n ↦ k ⊆ n) :=
  ⟨_, hk, fun _ _ h ↦ h⟩

theorem late_ne (k : ZFSet.{u}) : Late (fun n ↦ n ≠ k) := by
  by_cases hk : k ∈ ZFSet.omega
  · exact (late_mem hk).mono fun n _ h he ↦ ZFSet.mem_irrefl k (he ▸ h)
  exact .of_all fun n hn he ↦ hk (he ▸ hn)

theorem late_all {α : Type*} {S : Set α} (hS : S.Finite)
    {p : α → ZFSet.{u} → Prop} (h : ∀ i ∈ S, Late (p i)) :
    Late (fun n ↦ ∀ i ∈ S, p i n) := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact .of_all fun _ _ _ hi ↦ hi.elim
  | @insert i S _ _ ih =>
    have ht := ih fun j hj ↦ h j (.inr hj)
    refine ((h i (.inl rfl)).and ht).mono fun _ _ he j hj ↦ ?_
    rcases hj with rfl | hj
    · exact he.1
    exact he.2 j hj

theorem late_fin {p : ZFSet.{u} → ZFSet.{u} → Prop} (hF : {x | x ∈ F}.Finite)
    (h : ∀ i ∈ F, Late (p i)) : Late (fun n ↦ ∀ i ∈ F, p i n) :=
  late_all hF h

theorem late_outside {S : Set ZFSet.{u}} (h : S.Finite) : Late (fun n ↦ n ∉ S) :=
  (late_all h (p := fun i n ↦ n ≠ i) fun i _ ↦ late_ne i).mono fun n _ hf hn ↦ hf n hn rfl

/-- The members enumerated before a given index. -/
def window (A e n : ZFSet.{u}) := ZFSet.sep (fun x ↦ apply e x ∈ n) A

theorem mem_window : x ∈ window A e n ↔ x ∈ A ∧ apply e x ∈ n := ZFSet.mem_sep

theorem window_mem (hA : A ∈ V) (he : e ∈ V) (hn : n ∈ ZFSet.omega) : window A e n ∈ V :=
  have hm := trans omega_mem (M := V) hn
  sep_mem_of_definable (by zfdef) hA

theorem window_mono (h : n ⊆ m) : window A e n ⊆ window A e m := by
  intro x hx
  obtain ⟨hx, hi⟩ := mem_window.mp hx
  exact mem_window.mpr ⟨hx, h hi⟩

theorem index_inj (he : IsInjection A ZFSet.omega e) (hx : x ∈ A) (hy : y ∈ A)
    (h : apply e x = apply e y) : x = y := by
  have hpair {z} (hz : z ∈ A) : ZFSet.pair z (apply e z) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc he.1) ((dom_eq_of_isFunc he.1).symm ▸ hz)
  exact he.2 x hx y hy _ (apply_mem_codomain he.1 hx) (hpair hx) (h.symm ▸ hpair hy)

theorem window_size (he : IsInjection A ZFSet.omega e) : size (window A e n) ≤ size n :=
  Set.encard_le_encard_of_injOn (f := apply e) (fun _ h ↦ (mem_window.mp h).2)
    fun _ hx _ hy h ↦ index_inj he (mem_window.mp hx).1 (mem_window.mp hy).1 h

theorem window_finite (he : IsInjection A ZFSet.omega e) (hn : n ∈ ZFSet.omega) :
    {i | i ∈ window A e n}.Finite := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact Set.finite_of_encard_le_coe ((window_size he).trans_eq (size_zfNat n))

theorem late_window (he : IsInjection A ZFSet.omega e) (hx : x ∈ A) :
    Late (fun n ↦ x ∈ window A e n) :=
  (late_mem (apply_mem_codomain he.1 hx)).mono fun _ _ h ↦ mem_window.mpr ⟨hx, h⟩

end TopologyByExample.Forcing.SplittingLimit.Build
