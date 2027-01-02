/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Combinatorics.Often
public import TopologyByExample.Forcing.Sequence.Binary
public import TopologyByExample.Forcing.Model.Elements

/-!
# Bounded codes of finite initial segments

Fix an injection of the finite subsets of ω into ω. At a bound k,
use the longest initial segment of length at most k whose subsets
are all assigned codes at most k.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C x m k i j : ZFSet.{u}}

/-- A natural number coding a finite subset records its members. -/
def Bit (C i j : ZFSet.{u}) : Prop :=
  ∃ a ∈ dom C, apply C a = i ∧ j ∈ a

/-- The code and the set agree up to a prescribed precision. -/
def Close (C i x m : ZFSet.{u}) : Prop :=
  ∀ j ∈ m, Bit C i j ↔ j ∈ x

/-- All codes at precision m are available at bound k. -/
def Room (C m k : ZFSet.{u}) : Prop :=
  m ⊆ k ∧ ∀ a ∈ dom C, a ⊆ m → apply C a ⊆ k

/-- A code at bound k records as much of x as permitted by the coding. -/
def Records (C x k i : ZFSet.{u}) : Prop :=
  i ⊆ k ∧ ∀ m ∈ ZFSet.omega, Room C m k → Close C i x m

theorem Room.mono (h : Room C m k) (hkj : k ⊆ j) : Room C m j :=
  ⟨fun _ hx ↦ hkj (h.1 hx), fun a ha hm _ hx ↦ hkj (h.2 a ha hm hx)⟩

theorem Close.mono (h : Close C i x m) (hkm : k ⊆ m) : Close C i x k :=
  fun j hj ↦ h j (hkm hj)

/-- Every fixed finite precision is eventually available. -/
theorem exists_room (hc : IsInjection (finSubsetsIn V ZFSet.omega) ZFSet.omega C)
    (hm : m ∈ ZFSet.omega) : ∃ k ∈ ZFSet.omega, Room C m k := by
  have hf : {a ∈ dom C | a ⊆ m}.Finite :=
    (BinarySequence.finite_subsets (finite_of_mem_omega hm)).subset fun _ h ↦ h.2
  obtain ⟨b, hb, ht⟩ := exists_omega_bound_finite (hf.image (apply C)) (by
    rintro _ ⟨a, ⟨ha, -⟩, rfl⟩
    exact apply_mem_codomain hc.1 ((dom_eq_of_isFunc hc.1) ▸ ha))
  refine ⟨_, union_mem_omega hm hb, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun a ha hs j hj ↦ ?_⟩
  exact ZFSet.mem_union.mpr (.inr ((isOrdinal_omega.mem hb).isTransitive _
    (ht (apply C a) ⟨a, ⟨ha, hs⟩, rfl⟩) hj))

private theorem exists_largest (hk : k ∈ ZFSet.omega) (P : ZFSet.{u} → Prop) :
    (∃ m ∈ ZFSet.omega, m ⊆ k ∧ P m ∧ ∀ n ∈ ZFSet.omega, n ⊆ k → P n → n ⊆ m) ∨
      ∀ m ∈ ZFSet.omega, m ⊆ k → ¬ P m := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  induction n with
  | zero =>
    by_cases h : P (zfNat 0)
    · exact .inl ⟨_, zfNat_mem_omega _, fun _ h ↦ h, h, fun _ _ he _ ↦ he⟩
    exact .inr fun m _ h0 he ↦ h ((show m = zfNat 0 from
      ZFSet.ext fun _ ↦ ⟨fun hi ↦ h0 hi, fun hi ↦ (ZFSet.notMem_empty _ hi).elim⟩) ▸ he)
  | succ n ih =>
    by_cases h : P (zfNat (n + 1))
    · exact .inl ⟨_, zfNat_mem_omega _, fun _ h ↦ h, h, fun _ _ he _ ↦ he⟩
    have hs (m) (hm : m ∈ ZFSet.omega) (hle : m ⊆ zfNat (n + 1)) (he : P m) :
        m ⊆ zfNat n := by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
      exact zfNat_subset_iff.mpr (Nat.le_of_lt_succ (lt_of_le_of_ne
        (zfNat_subset_iff.mp hle) fun hj ↦ h (by subst j; exact he)))
    rcases ih (zfNat_mem_omega _) with ⟨m, hm, hle, he, ht⟩ | ht
    · exact .inl ⟨m, hm, fun _ hx ↦ ZFSet.mem_insert_of_mem _ (hle hx), he,
        fun i hi hi' hp ↦ ht i hi (hs i hi hi' hp) hp⟩
    exact .inr fun i hi hi' hp ↦ ht i hi (hs i hi hi' hp) hp

/-- There is a code at every bound, including bounds below the first
available precision. -/
theorem exists_records (hc : IsInjection (finSubsetsIn V ZFSet.omega) ZFSet.omega C)
    (x : ZFSet.{u}) (hk : k ∈ ZFSet.omega) :
    ∃ i ∈ ZFSet.omega, Records C x k i := by
  rcases exists_largest hk (fun m ↦ Room C m k) with ⟨m, hm, -, hr, ht⟩ | ht
  · let a := x ∩ m
    have hs : a ⊆ m := fun _ h ↦ (ZFSet.mem_inter.mp h).2
    have ha : a ∈ finSubsetsIn V ZFSet.omega :=
      mem_finSubsetsIn_of_finite omega_mem
        ((finite_of_mem_omega hm).subset fun _ h ↦ hs h)
        fun _ h ↦ isOrdinal_omega.isTransitive _ hm (hs h)
    have hd : a ∈ dom C := (dom_eq_of_isFunc hc.1).symm ▸ ha
    refine ⟨_, apply_mem_codomain hc.1 ha, hr.2 a hd hs, fun n hn hh j hj ↦ ?_⟩
    constructor
    · rintro ⟨b, hb, he, hjb⟩
      have he' := hc.apply_inj ((dom_eq_of_isFunc hc.1) ▸ hb) ha he
      exact (ZFSet.mem_inter.mp (show j ∈ a from he' ▸ hjb)).1
    exact fun hx ↦ ⟨a, hd, rfl, ZFSet.mem_inter.mpr ⟨hx, ht _ hn hh.1 hh hj⟩⟩
  exact ⟨_, ZFSet.omega_zero, ZFSet.empty_subset _, fun n hn hh ↦ (ht n hn hh.1 hh).elim⟩

end LaverMasks

end TopologyByExample.Forcing
