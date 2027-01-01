/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Model.Naturals

/-!
# A uniform term for pairing natural numbers

On finite ordinals the two branches of the pairing function are sizes of disjoint sums
of products. Injections in both directions recognise each size in any transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel PartitionForcing TreePoset CaptureFormula

/-- Mathlib's pairing function on finite ordinals, extended by zero off the square of `ω`. -/
@[expose] public def numPair (x y : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if x ∈ ZFSet.omega ∧ y ∈ ZFSet.omega then
    zfNat (Nat.pair (Function.invFun zfNat x) (Function.invFun zfNat y)) else ∅

/-- Pairing the codes of two numbers gives the code of their pair. -/
public theorem numPair_zfNat (m n : ℕ) :
    numPair (zfNat.{u} m) (zfNat n) = zfNat (Nat.pair m n) := by
  rw [numPair, ite_eq_left ⟨zfNat_mem_omega m, zfNat_mem_omega n⟩,
    Function.leftInverse_invFun zfNat_injective, Function.leftInverse_invFun zfNat_injective]

/-- Disjoint sum, with the summands tagged by zero and one. -/
private def tagged (x y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod {zfNat 0} x ∪ ZFSet.prod {zfNat 1} y

/-- The disjoint sum represents addition of sizes. -/
private theorem size_tagged (x y : ZFSet.{u}) : size (tagged x y) = size x + size y := by
  have h (i : ℕ) : size ({zfNat.{u} i} : ZFSet) = 1 := by
    rw [size, ← Set.encard_singleton (zfNat.{u} i)]
    exact congrArg Set.encard (Set.ext fun _ ↦ ZFSet.mem_singleton)
  have e : {z | z ∈ tagged x y} = {z | z ∈ ZFSet.prod {zfNat 0} x} ∪
      {z | z ∈ ZFSet.prod {zfNat 1} y} := Set.ext fun _ ↦ ZFSet.mem_union
  rw [size, e, Set.encard_union_eq]
  · change size _ + size _ = _
    rw [size_prod, size_prod, h, h, one_mul, one_mul]
  · refine Set.disjoint_left.mpr fun z hx hy ↦ ?_
    obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp hx
    have ha' := (ZFSet.pair_mem_prod.mp hy).1
    exact Nat.zero_ne_one (zfNat_injective ((ZFSet.mem_singleton.mp ha).symm.trans
      (ZFSet.mem_singleton.mp ha')))

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The disjoint sum belongs to every model containing the summands. -/
private theorem tagged_mem {x y : ZFSet.{u}} (hx : x ∈ V) (hy : y ∈ V) : tagged x y ∈ V :=
  union_mem (prod_mem (singleton_mem (zfNat_mem 0)) hx)
    (prod_mem (singleton_mem (zfNat_mem 1)) hy)

/-- A finite ordinal of the same cardinality as the given set. -/
private def Counts (V : Set ZFSet.{u}) (E c : ZFSet.{u}) : Prop :=
  c ∈ ZFSet.omega ∧ HasInjectionIn V E c ∧ HasInjectionIn V c E

/-- Counting the members of a finite set is absolute. -/
private theorem counts_iff {E c : ZFSet.{u}} (hE : E ∈ V) {e : ℕ} (h : size E = e) :
    Counts V E c ↔ c = zfNat e := by
  have key (n : ℕ) : Counts V E (zfNat n) ↔ zfNat n = zfNat.{u} e := by
    rw [Counts, and_iff_right (zfNat_mem_omega n),
      hasInjectionIn_iff_size hE (zfNat_mem n) (size_zfNat n ▸ ENat.natCast_ne_top n),
      hasInjectionIn_iff_size (zfNat_mem n) hE (h ▸ ENat.natCast_ne_top _),
      size_zfNat, h, ← le_antisymm_iff, Nat.cast_inj, zfNat_injective.eq_iff, eq_comm]
  refine ⟨fun hc ↦ ?_, fun he ↦ he ▸ (key e).mpr rfl⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hc.1
  exact (key n).mp hc

/-- The two cases in the definition of `Nat.pair` are `n² + m` and `m² + m + n`. -/
private theorem pair_eq (c : ZFSet.{u}) (m n : ℕ) :
    ((zfNat m ∈ zfNat n ∧ Counts V (tagged (ZFSet.prod (zfNat n) (zfNat n)) (zfNat m)) c) ∨
     (zfNat n ⊆ zfNat m ∧ Counts V (tagged (tagged (ZFSet.prod (zfNat m) (zfNat m))
       (zfNat m)) (zfNat n)) c)) ↔ c = numPair (zfNat m) (zfNat n) := by
  have hm := zfNat_mem (M := V) m
  have hn := zfNat_mem (M := V) n
  rw [numPair_zfNat, zfNat_mem_iff, zfNat_subset_iff,
    counts_iff (tagged_mem (prod_mem hn hn) hm) (e := n * n + m) (by
      rw [size_tagged, size_prod, size_zfNat, size_zfNat, Nat.cast_add, Nat.cast_mul]),
    counts_iff (tagged_mem (tagged_mem (prod_mem hm hm) hm) hn) (e := m * m + m + n) (by
      rw [size_tagged, size_tagged, size_prod, size_zfNat, size_zfNat,
        Nat.cast_add, Nat.cast_add, Nat.cast_mul]), Nat.pair]
  split_ifs with h
  · simp only [h, true_and, h.not_ge, false_and, or_false]
  · simp only [h, false_and, not_lt.mp h, true_and, false_or]

/-- The graph of the pairing operation has a uniform formula. -/
private theorem uniform_numPair : Uniform.{u} fun _ _ ρ ↦ ρ 0 = numPair (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ((ρ 1 ∈ ZFSet.omega ∧ ρ 2 ∈ ZFSet.omega) ∧
        ((ρ 1 ∈ ρ 2 ∧ Counts V (tagged (ZFSet.prod (ρ 2) (ρ 2)) (ρ 1)) (ρ 0)) ∨
         (ρ 2 ⊆ ρ 1 ∧ Counts V (tagged (tagged (ZFSet.prod (ρ 1) (ρ 1)) (ρ 1)) (ρ 2)) (ρ 0)))) ∨
      (¬(ρ 1 ∈ ZFSet.omega ∧ ρ 2 ∈ ZFSet.omega) ∧ ρ 0 = ∅) := by
    unfold Counts tagged
    uform_auto
  refine h.of_iff fun V _ ρ _ ↦ ?_
  by_cases hp : ρ 1 ∈ ZFSet.omega ∧ ρ 2 ∈ ZFSet.omega
  · obtain ⟨m, hm⟩ := mem_omega_iff.mp hp.1
    obtain ⟨n, hn⟩ := mem_omega_iff.mp hp.2
    simp only [hp, true_and, not_true_eq_false, false_and, or_false]
    rw [hm, hn, pair_eq]
  · simp only [hp, false_and, not_false_eq_true, true_and, false_or, numPair, ↓reduceIte]

/-- Natural number pairing preserves uniform definability. -/
public theorem term_numPair
    {a b : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : Term a) (hb : Term b) : Term fun V _ ρ ↦ numPair (a V ρ) (b V ρ) := by
  refine ⟨fun V _ ρ _ ↦ ?_, app₃ (R := fun _ _ c x y ↦ c = numPair x y)
    uniform_numPair (.var 0) ha.shift hb.shift⟩
  unfold numPair
  split
  · exact zfNat_mem _
  · exact empty_mem V

end TopologyByExample.Forcing.OldReals
