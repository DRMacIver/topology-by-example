/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Diagonal
public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Structure

/-!
# Finite changes of subsets of the naturals

The group consists of all reals of the model, with symmetric difference.
Each basic neighborhood allows finitely many coordinates to change in an
assigned set. The multiplication and basis relations are sets of triples
in the given model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {x y z a b i U : ZFSet.{0}}

/-- Symmetric difference of two sets. -/
def add (x y : ZFSet.{0}) := (x \ y) ∪ (y \ x)

theorem bit {i x y : ZFSet.{0}} : i ∈ add x y ↔ ¬(i ∈ x ↔ i ∈ y) := by
  simp only [add, ZFSet.mem_union, ZFSet.mem_sdiff]
  tauto

theorem add_real (hx : x ∈ reals M) (hy : y ∈ reals M) : add x y ∈ reals M := by
  obtain ⟨hxM, hx'⟩ := real_iff.mp hx
  obtain ⟨hyM, hy'⟩ := real_iff.mp hy
  refine real_iff.mpr ⟨TransitiveModel.union_mem (TransitiveModel.sdiff_mem hxM hyM)
    (TransitiveModel.sdiff_mem hyM hxM), ?_⟩
  exact fun i hi => (ZFSet.mem_union.mp hi).elim
    (fun h => hx' (ZFSet.mem_sdiff.mp h).1) (fun h => hy' (ZFSet.mem_sdiff.mp h).1)

theorem zero_real : (∅ : ZFSet.{0}) ∈ reals M :=
  real_iff.mpr ⟨TransitiveModel.empty_mem M, fun i hi => (ZFSet.notMem_empty i hi).elim⟩

theorem single_real (hi : i ∈ W) : ({i} : ZFSet.{0}) ∈ reals M := by
  refine real_iff.mpr ⟨TransitiveModel.singleton_mem
    (TransitiveModel.trans TransitiveModel.omega_mem hi), fun j hj => ?_⟩
  rwa [ZFSet.mem_singleton.mp hj]

theorem eq_of_bits (hx : x ∈ reals M) (hy : y ∈ reals M)
    (h : ∀ i ∈ W, i ∈ x ↔ i ∈ y) : x = y :=
  ZFSet.ext fun _ => ⟨fun hi => (h _ ((real_iff.mp hx).2 hi)).mp hi,
    fun hi => (h _ ((real_iff.mp hy).2 hi)).mpr hi⟩

theorem add_zero (x : ZFSet.{0}) : add x ∅ = x :=
  ZFSet.ext fun i => by simp [bit]

theorem zero_add (x : ZFSet.{0}) : add ∅ x = x :=
  ZFSet.ext fun i => by simp [bit]

theorem add_eq_zero : add x y = ∅ ↔ x = y := by
  rw [ZFSet.eq_empty]
  simp only [bit, not_not]
  exact ⟨ZFSet.ext, by rintro rfl i; rfl⟩

theorem add_assoc (x y z : ZFSet.{0}) : add (add x y) z = add x (add y z) := by
  refine ZFSet.ext fun i => ?_
  simp only [bit]
  tauto

/-- Support of a difference as an ordinary set of natural numbers. -/
def delta (x y : ZFSet.{0}) := decode (add x y)

theorem delta_bit {n : ℕ} : n ∈ delta x y ↔ ¬(zfNat n ∈ x ↔ zfNat n ∈ y) := bit

theorem delta_empty (hx : x ∈ reals M) (hy : y ∈ reals M)
    (h : delta x y = ∅) : x = y := by
  refine eq_of_bits hx hy fun i hi => ?_
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  exact of_not_not fun he => Set.notMem_empty j (h ▸ delta_bit.mpr he)

theorem delta_tri : delta x z ⊆ delta x y ∪ delta y z := by
  intro n
  simp only [mem_union, delta_bit]
  tauto

theorem delta_add : delta (add x y) (add a b) ⊆ delta x a ∪ delta y b := by
  intro n
  simp only [mem_union, delta_bit, bit]
  tauto

theorem delta_step {n : ℕ} (hn : n ∈ delta x y) :
    delta (add x {zfNat n}) y = delta x y \ {n} := by
  ext i
  simp only [mem_sdiff, mem_singleton_iff, delta_bit, bit, ZFSet.mem_singleton,
    zfNat_injective.eq_iff]
  by_cases hi : i = n
  · subst i
    rw [delta_bit] at hn
    tauto
  tauto

theorem delta_one (x : ZFSet.{0}) (n : ℕ) : delta x (add x {zfNat n}) = {n} := by
  ext i
  simp only [mem_singleton_iff, delta_bit, bit, ZFSet.mem_singleton, zfNat_injective.eq_iff]
  tauto

/-- Allow only a finite number of changes drawn from a. -/
def Tube (a x y : ZFSet.{0}) : Prop :=
  ∃ n ∈ W, ∀ j ∈ W, ¬(j ∈ x ↔ j ∈ y) → j ∈ n ∧ j ∈ a

theorem tube_iff : Tube a x y ↔ (delta x y).Finite ∧ delta x y ⊆ decode a := by
  constructor
  · rintro ⟨n, hn, h⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hh {j : ℕ} (hj : j ∈ delta x y) :=
      h _ (zfNat_mem_omega _) (delta_bit.mp hj)
    exact ⟨(finite_Iio n).subset fun _ hj => zfNat_mem_iff.mp (hh hj).1,
      fun _ hj => (hh hj).2⟩
  · rintro ⟨hf, hs⟩
    obtain ⟨n, hn⟩ := hf.bddAbove
    refine ⟨_, zfNat_mem_omega (n+1), fun j hj h => ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hd : j ∈ delta x y := delta_bit.mpr h
    exact ⟨zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hn hd)), hs hd⟩

theorem tube_self (a x : ZFSet.{0}) : Tube a x x :=
  ⟨_, zfNat_mem_omega 0, fun _ _ h => (h Iff.rfl).elim⟩

theorem tube_union {u v : ZFSet.{0}} (h : Tube a x y) (h' : Tube a u v)
    (hd : delta z b ⊆ delta x y ∪ delta u v) : Tube a z b := by
  obtain ⟨hf, hs⟩ := tube_iff.mp h
  obtain ⟨hf', hs'⟩ := tube_iff.mp h'
  exact tube_iff.mpr ⟨(hf.union hf').subset hd, hd.trans (union_subset hs hs')⟩

theorem tube_one {n : ℕ} (x : ZFSet.{0}) (hn : zfNat n ∈ a) : Tube a x (add x {zfNat n}) := by
  rw [tube_iff, delta_one]
  exact ⟨finite_singleton _, singleton_subset_iff.mpr hn⟩

theorem tube_def (M : Set ZFSet.{0}) [TransitiveModel M] (a x y : ℕ) :
    Delta0Pred M (fun ρ => Tube (ρ a) (ρ x) (ρ y)) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact Delta0Pred.bex_const t TransitiveModel.omega_mem
    (Delta0Pred.ball_const t TransitiveModel.omega_mem
      (((Delta0Pred.mem e 0 (x+2)).iff (Delta0Pred.mem e 0 (y+2))).not.imp
        ((Delta0Pred.mem e 0 1).and (Delta0Pred.mem e 0 (a+2)))))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
