/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.GroundFamily
import TopologyByExample.Forcing.BorelConjecture.CodedFunctions
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Model.Naturals

/-!
# The old reals principle in the universe

Here the sets of functions have their ordinary cardinalities. Sections of an internal
slalom give finite sets, since an injection into the successor of a finite ordinal is
exactly the width bound. Reading the graphs by their paired codes then gives the
external statement about families of reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.OldReals

open Set TransitiveModel PartitionTight Cardinal Filter
open UniverseCode (nat)
open MillerBridge (U)

/-- Sets of numbers with their von Neumann codes. -/
private def subsets : UniverseCode (Set ℕ) (powersetIn U ZFSet.omega) where
  enc := natSet
  inj := by
    intro S T he
    ext n
    rw [← zfNat_mem_natSet.{0}, he, zfNat_mem_natSet]
  mem_iff s := mem_powersetIn_univ.trans
    ⟨exists_natSet, fun ⟨S, h⟩ ↦ h ▸ natSet_subset S⟩

/-- Natural number functions with their graphs as codes. -/
private def functions : UniverseCode (ℕ → ℕ) (omegaFunsIn U) where
  enc := BorelIn.code
  inj := BorelIn.code_injective
  mem_iff f := by
    refine ⟨fun h ↦ ?_, ?_⟩
    · obtain ⟨a, rfl, -⟩ := BorelIn.exists_code_in h
      exact ⟨a, rfl⟩
    · rintro ⟨a, rfl⟩
      exact BorelIn.code_mem_iff.mpr (mem_univ _)

variable {D T : ZFSet.{0}} {S : ℕ → Finset ℕ} {A : Set (ℕ → ℕ)}

/-- Read a coded function as an arithmetic graph. -/
private theorem function_iff (hd : ∀ s ∈ D, s ⊆ ZFSet.omega) {f : ℕ → ℕ} :
    CodesGraph D (functions.enc f) ↔ Ar (reals D) (fun p : ℕ × ℕ ↦ f p.1 = p.2) :=
  codesGraph_iff hd fun _ _ ↦ BorelIn.pair_code

/-- Eventual comparison of graphs agrees with comparison along the usual tail filter. -/
private theorem eventuallyLe_iff {f g : ℕ → ℕ} :
    EventuallyLe (functions.enc g) (functions.enc f) ↔ ∀ᶠ n in atTop, g n ≤ f n := by
  rw [eventually_atTop]
  exact BorelIn.eventuallyLe_code

/-- Translate the size condition on one section, including its finiteness. -/
private theorem width_iff (n : ℕ) :
    (∃ s ∈ U, s ⊆ ZFSet.omega ∧ HasInjectionIn U s (insert (zfNat n) (zfNat n)) ∧
      ∀ k ∈ ZFSet.omega, ZFSet.pair (zfNat n) k ∈ T ↔ k ∈ s) ↔
    ∃ s : Finset ℕ, s.card ≤ n + 1 ∧ ∀ k, ZFSet.pair (zfNat n) (zfNat k) ∈ T ↔ k ∈ s := by
  have size (B : Set ℕ) :
      HasInjectionIn U (nat.subsetCode B) (insert (zfNat n) (zfNat n)) ↔ #B ≤ ↑(n + 1 : ℕ) := by
    change HasInjectionIn U (nat.subsetCode B) (zfNat (n + 1)) ↔ _
    rw [hasInjectionIn_univ_iff, nat.card_subsetCode, zfNat_eq_toZFSet, Ordinal.card_toZFSet,
      Ordinal.card_nat]
  rw [nat.ex_sub_iff]
  simp only [size, nat.all_iff, nat.enc_mem]
  constructor
  · rintro ⟨B, hb, h⟩
    have hfin : B.Finite := lt_aleph0_iff_set_finite.mp (hb.trans_lt natCast_lt_aleph0)
    refine ⟨hfin.toFinset, ?_, fun k ↦ (h k).trans hfin.mem_toFinset.symm⟩
    rw [← hfin.coe_toFinset, Finset.coe_sort_coe, mk_coe_finset, Nat.cast_le] at hb
    exact hb
  · rintro ⟨s, hs, h⟩
    refine ⟨s, ?_, h⟩
    rw [Finset.coe_sort_coe, mk_coe_finset, Nat.cast_le]
    exact hs

/-- Read eventual capture in the sections of a relation. -/
private theorem capture_iff (hs : ∀ n k, ZFSet.pair (zfNat n) (zfNat k) ∈ T ↔ k ∈ S n) :
    (∀ f ∈ functions.subsetCode A, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      ZFSet.pair n (apply f n) ∈ T) ↔ ∀ f ∈ A, ∀ᶠ n in atTop, f n ∈ S n := by
  rw [functions.all_subset_iff]
  simp only [functions, exists_mem_omega, forall_mem_omega, BorelIn.apply_code,
    zfNat_subset_iff, hs, eventually_atTop]

/-- Internal localising relations correspond to arithmetic sequences of finite sets. -/
private theorem slalom_iff (hd : ∀ s ∈ D, s ⊆ ZFSet.omega) :
    (∃ T ∈ U, CodesGraph D T ∧ LocalizesIn U (functions.subsetCode A) T) ↔
    ∃ S : ℕ → Finset ℕ, Ar (reals D) (fun p : ℕ × ℕ ↦ p.2 ∈ S p.1) ∧
      (∀ n, (S n).card ≤ n + 1) ∧ ∀ f ∈ A, ∀ᶠ n in atTop, f n ∈ S n := by
  constructor
  · rintro ⟨T, -, hcode, -, hw, hc⟩
    choose S hs hS using fun n ↦ (width_iff (T := T) n).mp (hw _ (zfNat_mem_omega n))
    exact ⟨S, (codesGraph_iff hd hS).mp hcode, hs, (capture_iff hS).mp hc⟩
  · rintro ⟨S, hcode, hw, hc⟩
    let T := (nat.pairs nat).subsetCode {p | p.2 ∈ S p.1}
    have hs (n k : ℕ) : ZFSet.pair (zfNat n) (zfNat k) ∈ T ↔ k ∈ S n :=
      (nat.pairs nat).enc_mem (a := (n, k))
    exact ⟨T, mem_univ _, (codesGraph_iff hd hs).mpr hcode, (nat.pairs nat).subsetCode_subset _,
      forall_mem_omega.mpr fun n ↦ (width_iff n).mpr ⟨S n, hw n, hs n⟩, (capture_iff hs).mpr hc⟩

/-- In the universe the old reals principle asserts exactly the existence of a basis. -/
public theorem OldIn.univ_iff :
    OldIn (Set.univ : Set ZFSet.{0}) ↔ ∃ D, Basis D := by
  unfold OldIn
  rw [subsets.ex_sub_iff]
  refine exists_congr fun D ↦ ?_
  have hd : ∀ s ∈ subsets.subsetCode D, s ⊆ ZFSet.omega :=
    fun _ hs ↦ mem_powersetIn_univ.mp (subsets.subsetCode_subset D hs)
  have he : reals (subsets.subsetCode D) = D := Set.ext fun _ ↦ subsets.enc_mem
  simp only [arithmeticFamily_iff hd, functions.all_iff, functions.ex_iff, functions.all_sub_iff,
    functions.small_iff, functions.all_subset_iff, function_iff hd, eventuallyLe_iff,
    slalom_iff hd, he]
  exact ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, h₃⟩, fun h ↦ ⟨h.closed, h.dominates, h.localizes⟩⟩

end TopologyByExample.Forcing.OldReals
