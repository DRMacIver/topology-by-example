/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Bits
public import TopologyByExample.Forcing.CountableTests.Statement
public import TopologyByExample.Forcing.CohenSymmetry.Matrix
public import TopologyByExample.Forcing.CohenSymmetry.Density

/-!
# The array of Cohen reals

Take the set of pairs marked one by a condition of the generic filter.
A fresh bit can always be set at an arbitrarily large position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open TransitiveModel CohenSymmetry PsiCohen

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
  {X i n : ZFSet.{u}}

/-- The matrix X records the bits set to one by the filter G. -/
def Records (I X : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ i ∈ I, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ X ↔ ∃ q ∈ G, Bit q i n (zfNat 1)

/-- The generic extension contains the matrix of Cohen reals. -/
theorem records_exist (N : CTM.{u}) (hG : IsGeneric (Add N.carrier) G) :
    ∃ X ∈ (N.extend (Add N.carrier) hG).carrier, Records (aleph2In N.carrier) X G := by
  let E := (N.extend (Add N.carrier) hG).carrier
  let H := genericSet (Add N.carrier) G
  have hh : H ∈ E := genericSet_mem_genericExtension _ hG.toIsFilter
  have hk : aleph2In N.carrier ∈ E :=
    subset_genericExtension (Add N.carrier) hG.one_mem aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ E := omega_mem
  let P (z : ZFSet.{u}) := ZFSet.pair z (zfNat 1) ∈ ZFSet.sUnion H
  have hd : Definable1 E P :=
    ((Delta0Pred.pair_mem_const trans nonempty (sUnion_mem hh) 1 0).spec
      (trans hw (zfNat_mem_omega 1))).toDefinable
  refine ⟨_, sep_mem_of_definable hd (prod_mem hk hw), fun i hi n hn ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)]
  unfold P
  rw [ZFSet.mem_sUnion]
  exact ⟨fun ⟨p, hp, hb⟩ ↦ ⟨_, (mem_genericSet hG.subset).mp hp, hb⟩,
    fun ⟨p, hp, hb⟩ ↦ ⟨_, (mem_genericSet hG.subset).mpr hp, hb⟩⟩

/-- Every row in the array is infinite. -/
theorem Records.many (h : Records (aleph2In M) X G) (hG : IsGeneric (Add M) G)
    (hi : i ∈ aleph2In M) : Many ZFSet.omega X ZFSet.omega i := by
  intro k hkw
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : Definable1 M (fun p ↦ ∃ n ∈ ZFSet.omega, k ∈ n ∧ Bit p i n (zfNat 1)) :=
    DefinablePred.bex_const trans hw ((DefinablePred.const_mem (trans hw hkw) 0).and
      (((bit_def 3 1 2 0).spec (trans hw (zfNat_mem_omega 1))).spec (trans hk hi)))
  obtain ⟨p, hp, ⟨n, hn, hkn, hb⟩, _⟩ := hG.meets_definable_denseBelow hG.one_mem hd (by
    intro q hq _
    obtain ⟨l, hl, hb⟩ := bound hk hq
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hkw
    let t := max a c + 1
    have ht : a < t := Nat.lt_succ_of_le (le_max_left _ _)
    have h1 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by decide)
    obtain ⟨r, hr, hrq, hh⟩ := assign hk hq hi h1 (Set.finite_singleton (zfNat t))
      (by rintro _ rfl; exact zfNat_mem_omega t)
      (by rintro _ rfl b h'; exact ht.not_gt (zfNat_mem_iff.mp (hb _ _ _ h')))
    exact ⟨r, hr, hrq, _, zfNat_mem_omega t,
      zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right _ _)),
      (hh _ _ _).mpr (.inr ⟨rfl, rfl, rfl⟩)⟩)
  exact ⟨n, hn, hkn, hn, (h _ hi _ hn).mpr ⟨p, hp, hb⟩⟩

/-- A block of zeros in one condition gives a gap in the generic row. -/
theorem Records.gap (h : Records (aleph2In M) X G) (hG : IsGeneric (Add M) G)
    (hi : i ∈ aleph2In M) (hn : n ∈ ZFSet.omega) {p k : ZFSet.{u}} (hp : p ∈ G)
    (hz : ∀ m ∈ n, m ∉ k → Bit p i m (zfNat 0)) : Gap X i k n := by
  intro m hm hmk hm'
  obtain ⟨q, hq, hq'⟩ := (h i hi m (isOrdinal_omega.isTransitive.mem_trans hm hn)).mp hm'
  have he := compatible_bits aleph2In_mem (hG.toIsFilter.compat hp hq) (hz _ hm hmk) hq'
  exact Nat.zero_ne_one (zfNat_injective he)

end TopologyByExample.Forcing.PropertyDCohen
