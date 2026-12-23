/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.PartitionTight.Row
import TopologyByExample.Forcing.MeasuredQSet.Codes
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Interval.Finset.Nat

/-!
# Sparse sets form an `ω`-hitting family

Let `E` be an arithmetical relation between natural numbers for which every number is related to
finitely many numbers. The infinite sets of pairwise unrelated numbers form an `ω`-hitting family.
So there are `ω`-hitting families without small hitting subfamilies in a model in which, for any
`ℵ₁` sets of pairwise unrelated numbers, some infinite set meets each of them in a finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Different members of the set are not related, the smaller one coming first. -/
@[expose] def Unrelated (E : ℕ → ℕ → Prop) (S : Set ℕ) : Prop :=
  ∀ i ∈ S, ∀ j ∈ S, i < j → ¬ E i j

/-- A subset of `ω` is given by the set of its members. -/
theorem natSet_setOf_mem {B : ZFSet.{u}} (hB : B ⊆ ZFSet.omega) :
    natSet {n | zfNat n ∈ B} = B := by
  ext x
  constructor
  · intro hx
    obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp hx
    exact hn
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hB hx)
    exact zfNat_mem_natSet.mpr hx

private theorem infinite_iff {B : ZFSet.{u}} :
    (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ i ∈ B) ↔ {n : ℕ | zfNat n ∈ B}.Infinite := by
  constructor
  · refine fun h ↦ Set.infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨_, hi, hmi, hiB⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨i, hiB, zfNat_mem_iff.mp hmi⟩
  · intro h _ hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i, hi, hmi⟩ := h.exists_gt m
    exact ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hmi, hi⟩

/-- Countably many infinite sets of the model are met in infinite sets by one infinite set of
pairwise unrelated numbers. -/
theorem exists_unrelated {E : ℕ → ℕ → Prop} (hE : Ar (reals M) fun p : ℕ × ℕ ↦ E p.1 p.2)
    (hfin : ∀ i, {j | E i j}.Finite) {A : ℕ → ℕ → Prop}
    (hA : Ar (reals M) fun p : ℕ × ℕ ↦ A p.1 p.2) (hi : ∀ n, {i | A n i}.Infinite) :
    ∃ S ∈ reals M, Unrelated E S ∧ ∀ n, {i | A n i ∧ i ∈ S}.Infinite := by
  have h𝒩 := arithClosed_reals (V := M)
  obtain ⟨f, -, hf, hfA⟩ := Ar.exists_seq h𝒩 (R := fun j v v' ↦ v < v' ∧ A j.unpair.1 v' ∧
    ∀ i, i ≤ v → ¬ E i v') (by
    have h1 := hA.comp h𝒩 (f := fun p : ℕ × ℕ × ℕ ↦ (p.1.unpair.1, p.2.2))
      (by arith h𝒩 [Primrec.unpair])
    have h2 := hE.comp h𝒩 (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ (p.2, p.1.2.2)) (by arith h𝒩)
    arith h𝒩 [h1, h2]) fun j v ↦ by
      have h1 : (⋃ i ∈ Set.Iic v, {j | E i j}).Finite := (Set.finite_Iic v).biUnion fun i _ ↦ hfin i
      obtain ⟨x, hx, hvx⟩ := ((hi j.unpair.1).sdiff h1).exists_gt v
      exact ⟨x, hvx, hx.1, fun i hiv h ↦ hx.2 (Set.mem_iUnion₂.mpr ⟨i, hiv, h⟩)⟩
  have hmono : StrictMono f := strictMono_nat_of_lt_succ fun j ↦ (hf j).1
  have hS : Ar (reals M) fun x : ℕ ↦ ∃ j : ℕ, f (j + 1) = x := by
    have h1 := hfA.comp h𝒩 (f := fun p : ℕ × ℕ ↦ (p.2 + 1, p.1)) (by arith h𝒩)
    arith h𝒩 [h1]
  refine ⟨{x | ∃ j, f (j + 1) = x}, by simpa [Ar] using hS, ?_, fun n ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact (hf b).2.2 _ (hmono.monotone (Nat.succ_le_of_lt
      (Nat.lt_of_succ_lt_succ (hmono.lt_iff_lt.mp hab))))
  · refine (Set.infinite_range_of_injective (f := fun k ↦ f (Nat.pair n k + 1))
      fun k l h ↦ ?_).mono ?_
    · exact (Nat.pair_eq_pair.mp (Nat.succ_injective (hmono.injective h))).2
    · rintro _ ⟨k, rfl⟩
      exact ⟨by simpa using (hf (Nat.pair n k)).2.1, _, rfl⟩

/-- If any `ℵ₁` sets of pairwise unrelated numbers are almost disjoint from one infinite set, not
every `ω`-hitting family has a hitting subfamily of size `ℵ₁`. -/
theorem not_smallHittingSubfamiliesIn_of_unrelated {E : ℕ → ℕ → Prop}
    (hE : Ar (reals M) fun p : ℕ × ℕ ↦ E p.1 p.2) (hfin : ∀ i, {j | E i j}.Finite)
    (h : ∀ D ∈ M, D ⊆ powersetIn M ZFSet.omega → HasInjectionIn M D (aleph1In M) →
      ∃ A ∈ reals M, A.Infinite ∧ ∀ S : Set ℕ, natSet S ∈ D → Unrelated E S → (A ∩ S).Finite) :
    ¬ SmallHittingSubfamiliesIn M := by
  intro hSH
  have hω := omega_mem (M := M)
  have h𝒩 := arithClosed_reals (V := M)
  obtain ⟨O, hO, hOE⟩ := MeasuredQSet.exists_rel (M := M) (R := fun i j _ ↦ E i j)
    (by
      have h1 := hE.comp h𝒩 (f := fun p : ℕ × ℕ × ℕ ↦ (p.1, p.2.1)) (by arith h𝒩)
      arith h𝒩 [h1])
  let H := ZFSet.sep (fun B ↦ (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ i ∈ B) ∧
    ∀ i ∈ B, ∀ j ∈ B, i ∈ j → ZFSet.pair i (ZFSet.pair j i) ∉ O) (powersetIn M ZFSet.omega)
  have hH : H ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem hω)
  have hHs (S : Set ℕ) : natSet S ∈ H ↔ S ∈ reals M ∧ S.Infinite ∧ Unrelated E S := by
    rw [ZFSet.mem_sep, mem_powersetIn hω, infinite_iff]
    simp only [zfNat_mem_natSet]
    refine ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨h1.1, h2, fun i hi j hj hij hE ↦ ?_⟩, fun ⟨h1, h2, h3⟩ ↦
      ⟨⟨h1, ZFSet.sep_subset⟩, h2, fun i hi j hj hij hE ↦ ?_⟩⟩
    · exact h3 _ (zfNat_mem_natSet.mpr hi) _ (zfNat_mem_natSet.mpr hj) (zfNat_mem_iff.mpr hij)
        ((hOE _ _ _).mpr hE)
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp (natSet_subset S hi)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (natSet_subset S hj)
      exact h3 i (zfNat_mem_natSet.mp hi) j (zfNat_mem_natSet.mp hj) (zfNat_mem_iff.mp hij)
        ((hOE _ _ _).mp hE)
  obtain ⟨K, hK, hKH, hK1, hKh⟩ := hSH H hH (fun B hB ↦ by
      obtain ⟨hB, hi, -⟩ := ZFSet.mem_sep.mp hB
      refine ⟨((mem_powersetIn hω).mp hB).2, fun m hm ↦ ?_⟩
      obtain ⟨i, -, hmi, hiB⟩ := hi m hm
      exact ⟨i, hiB, hmi⟩) fun D hD hDi ↦ by
    have hA : Ar (reals M) fun p : ℕ × ℕ ↦ ZFSet.pair (zfNat.{u} p.1) (zfNat p.2) ∈ D := by
      obtain ⟨ρ, hρ, hρi⟩ := MeasuredQSet.exists_rel (M := M)
        (R := fun q n i ↦ Encodable.encode (n, i) = q) (by arith h𝒩)
      have h1 : {q : ℕ | ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
          ZFSet.pair (zfNat q) (ZFSet.pair n i) ∈ ρ ∧ ZFSet.pair n i ∈ D} ∈ reals M :=
        mem_reals (P := fun q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
          ZFSet.pair q (ZFSet.pair n i) ∈ ρ ∧ ZFSet.pair n i ∈ D) (by zfdef) fun n ↦ Iff.rfl
      refine ((MeasuredQSet.ar_mem h1).comp h𝒩 Primrec.encode).of_iff fun ⟨n, i⟩ ↦ ?_
      constructor
      · rintro ⟨_, hn, _, hi, hq, hD⟩
        obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Encodable.encode_injective ((hρi _ _ _).mp hq))
        exact hD
      · exact fun h ↦ ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega i, (hρi _ _ _).mpr rfl, h⟩
    obtain ⟨S, hS, hSE, hSi⟩ := exists_unrelated hE hfin hA fun n ↦ by
      refine Set.infinite_of_forall_exists_gt fun m ↦ ?_
      obtain ⟨_, hi, hmi, h⟩ := hDi _ (zfNat_mem_omega n) _ (zfNat_mem_omega m)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨i, h, zfNat_mem_iff.mp hmi⟩
    have hS0 : S.Infinite := (hSi 0).mono (by rintro x ⟨-, h⟩; exact h)
    refine ⟨natSet S, (hHs S).mpr ⟨hS, hS0, hSE⟩, fun n hn m hm ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i, ⟨hi, hiS⟩, hmi⟩ := (hSi n).exists_gt m
    exact ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hmi, hi, zfNat_mem_natSet.mpr hiS⟩
  obtain ⟨A, hA, hAi, hAK⟩ := h K hK (hKH.trans ZFSet.sep_subset) hK1
  obtain ⟨B, hB, hBA⟩ := hKh (natSet A) hA ⟨natSet_subset A, fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨i, hi, hmi⟩ := hAi.exists_gt m
    exact ⟨_, zfNat_mem_natSet.mpr hi, zfNat_mem_iff.mpr hmi⟩⟩
  have hBω := ((mem_powersetIn hω).mp (ZFSet.sep_subset (hKH hB))).2
  have hBe := natSet_setOf_mem hBω
  obtain ⟨-, -, hBE⟩ := (hHs {n | zfNat n ∈ B}).mp (hBe.symm ▸ hKH hB)
  obtain ⟨m, hm⟩ := (hAK _ (hBe.symm ▸ hB) hBE).bddAbove
  obtain ⟨_, hi, hmi, hiA, hiB⟩ := hBA _ (zfNat_mem_omega m)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact (hm ⟨zfNat_mem_natSet.mp hiA, hiB⟩).not_gt (zfNat_mem_iff.mp hmi)

/-- A family which meets each term of every sequence in an infinite set is hitting. -/
theorem OmegaHittingIn.hittingIn {G : ZFSet.{u}} (h : OmegaHittingIn M G) : HittingIn M G := by
  intro A hA hAi
  obtain ⟨B, hB, hBA⟩ := h (ZFSet.prod ZFSet.omega A) (prod_mem omega_mem hA) fun n hn m hm ↦ by
    obtain ⟨i, hi, hmi⟩ := hAi.2 m hm
    exact ⟨i, hAi.1 hi, hmi, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩
  refine ⟨B, hB, fun m hm ↦ ?_⟩
  obtain ⟨i, hi, hmi, hiA, hiB⟩ := hBA _ (zfNat_mem_omega 0) m hm
  exact ⟨i, hi, hmi, (ZFSet.pair_mem_prod.mp hiA).2, hiB⟩

/-- If any `ℵ₁` sets of pairwise unrelated numbers are almost disjoint from one infinite set, not
every `ω`-hitting family has an `ω`-hitting subfamily of size `ℵ₁`. -/
theorem not_smallHittingIn_of_unrelated {E : ℕ → ℕ → Prop}
    (hE : Ar (reals M) fun p : ℕ × ℕ ↦ E p.1 p.2) (hfin : ∀ i, {j | E i j}.Finite)
    (h : ∀ D ∈ M, D ⊆ powersetIn M ZFSet.omega → HasInjectionIn M D (aleph1In M) →
      ∃ A ∈ reals M, A.Infinite ∧ ∀ S : Set ℕ, natSet S ∈ D → Unrelated E S → (A ∩ S).Finite) :
    ¬ SmallHittingIn M := fun hSH ↦
  not_smallHittingSubfamiliesIn_of_unrelated hE hfin h fun H hH hHi hHh ↦
    let ⟨G, hG, hGH, hG1, hGh⟩ := hSH H hH hHi hHh
    ⟨G, hG, hGH, hG1, hGh.hittingIn⟩

end TopologyByExample.Forcing
