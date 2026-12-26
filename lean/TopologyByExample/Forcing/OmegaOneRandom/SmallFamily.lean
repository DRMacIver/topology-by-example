/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Defs
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.RandomGuess.Uniformity
import TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.RandomGuess.Uniformity
import all TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Small families of sets of natural numbers in transitive models

A family of sets of natural numbers is small in a transitive model `V` of set theory if it is given
by a set in `V` which `V` injects into `ℵ₁`. A function from `ℕ` to `ℕ` is identified with a set of
natural numbers through its graph.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OmegaOneRandom

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable Filter

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {𝒜 : Set (Set ℕ)}

/-- The family is given by a set in the model which the model injects into `ℵ₁`. -/
def SmallIn (V : Set ZFSet.{u}) [TransitiveModel V] (𝒜 : Set (Set ℕ)) : Prop :=
  ∃ D ∈ V, HasInjectionIn V D (aleph1In V) ∧ D ⊆ powersetIn V ZFSet.omega ∧
    ∀ S : Set ℕ, natSet S ∈ D ↔ S ∈ 𝒜

/-- The graph of a function as a set of natural numbers. -/
@[expose] def gr (f : ℕ → ℕ) : Set ℕ := {k | f k.unpair.1 = k.unpair.2}

@[simp] theorem pair_mem_gr {f : ℕ → ℕ} {n i : ℕ} : Nat.pair n i ∈ gr f ↔ f n = i := by simp [gr]

theorem gr_injective : Function.Injective gr := fun f g h ↦ funext fun n ↦ by
  have := pair_mem_gr.mp (h ▸ pair_mem_gr.mpr rfl : Nat.pair n (f n) ∈ gr g)
  exact this.symm

/-- Arithmetical functions are given by their graphs. -/
theorem ar_gr {𝒱 : Set (Set ℕ)} (h𝒱 : ArithClosed 𝒱) {f : ℕ → ℕ} :
    (Ar 𝒱 fun p : ℕ × ℕ ↦ f p.1 = p.2) ↔ gr f ∈ 𝒱 := by
  constructor
  · intro h
    have := h.comp h𝒱 Primrec.unpair
    unfold Ar at this
    simpa [gr] using this
  · intro h
    have h1 : Ar 𝒱 fun k : ℕ ↦ k ∈ gr f := by unfold Ar; simpa using h
    exact (h1.comp h𝒱 (Primrec₂.natPair)).of_iff fun p ↦ pair_mem_gr

namespace SmallIn

/-- The members of a small family belong to the model. -/
theorem mem (h : SmallIn V 𝒜) {S : Set ℕ} (hS : S ∈ 𝒜) : S ∈ reals V := by
  obtain ⟨D, -, -, hD, hA⟩ := h
  exact ((mem_powersetIn omega_mem).mp (hD ((hA S).mpr hS))).1

/-- Small families remain small in larger models with the same `ℵ₁`. -/
theorem mono (h : SmallIn V 𝒜) (hVW : V ⊆ W) (h1 : aleph1In V = aleph1In W) : SmallIn W 𝒜 := by
  obtain ⟨D, hD, ⟨i, hi, hii⟩, hDω, hA⟩ := h
  exact ⟨D, hVW hD, ⟨i, hVW hi, h1 ▸ hii⟩, fun x hx ↦
    have h := (mem_powersetIn omega_mem).mp (hDω hx)
    (mem_powersetIn omega_mem).mpr ⟨hVW h.1, h.2⟩, hA⟩

end SmallIn

private theorem code_mem {f : ℕ → ℕ} : BorelIn.code.{u} f ∈ V ↔ gr f ∈ reals V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  constructor
  · intro h
    refine mem_reals (P := fun k ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ ZFSet.pair i j ∈ BorelIn.code f) (by zfdef) fun k ↦ ?_
    simp only [exists_mem_omega, hp, BorelIn.pair_code]
    exact ⟨by rintro ⟨i, j, rfl, h⟩; exact pair_mem_gr.mpr h,
      fun h ↦ ⟨_, _, (Nat.pair_unpair k).symm, h⟩⟩
  · intro h
    have hG : natSet.{u} (gr f) ∈ V := h
    have he : BorelIn.code.{u} f = ZFSet.pairSep (fun i j ↦ ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ k ∈ natSet (gr f)) ZFSet.omega ZFSet.omega := by
      ext z
      constructor
      · intro hz
        obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ((BorelIn.isFunc_code f).1 hz)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        exact RandomGuess.pair_mem_pairSep.mpr ⟨hi, hj, _, zfNat_mem_omega _, (hp _ _ _).mpr rfl,
          zfNat_mem_natSet.mpr (pair_mem_gr.mpr (BorelIn.pair_code.mp hz))⟩
      · intro hz
        obtain ⟨i, hi, j, hj, rfl, k, hk, h1, h2⟩ := ZFSet.mem_pairSep.mp hz
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        rw [hp] at h1
        exact BorelIn.pair_code.mpr (pair_mem_gr.mp (h1 ▸ zfNat_mem_natSet.mp h2))
    rw [he]
    exact pairSep_mem (by zfdef) hω hω

end TopologyByExample.Forcing.OmegaOneRandom
