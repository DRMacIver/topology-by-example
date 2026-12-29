/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Scale
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Internal comparisons of densities

At scale k and level n compare the size of the full level n to the
product of the level k and the part of level n under consideration.
All these sets are finite, so the injection test is absolute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}

private theorem level_size (n : ℕ) : Fintype.card (Fin n → Bool) = 2 ^ n := by simp

theorem test_iff (ht : T ∈ V) (k n : ℕ) :
    ¬ HasInjectionIn V (rndLevel (zfNat n))
      (ZFSet.prod (rndLevel (zfNat k)) (T ∩ rndLevel (zfNat n))) ↔
      rndDensity T n < dyad k := by
  have hn := rndLevel_mem (M := V) (zfNat_mem_omega n)
  have hk := rndLevel_mem (M := V) (zfNat_mem_omega k)
  let L := (Fintype.equivFin (Fin n → Bool)).symm
  let S := {v : Fin n → Bool // v ∈ rndLevelSet T n}
  let R := (Fintype.equivFin ((Fin k → Bool) × S)).symm
  have he := rnd_hasInjectionIn_of_fin_card hn (prod_mem hk (inter_mem ht hn))
    (fun i ↦ rndOfFinBool (L i)) (rndOfFinBool_injective.comp L.injective) (by
      intro x
      rw [mem_rndLevel (zfNat_mem_omega n)]
      constructor
      · intro hx
        obtain ⟨v, rfl⟩ := exists_rndOfFinBool hx
        exact ⟨L.symm v, by rw [L.apply_symm_apply]⟩
      · rintro ⟨i, rfl⟩
        exact rndOfFinBool_isFunc _)
    (fun j ↦ ZFSet.pair (rndOfFinBool (R j).1) (rndOfFinBool (R j).2.val))
    (fun _ _ h ↦ R.injective (Prod.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp h).1)
      (Subtype.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp h).2)))) (by
      intro y
      constructor
      · intro hy
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hy
        obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega k)).mp hp)
        obtain ⟨ht', hr⟩ := ZFSet.mem_inter.mp hq
        obtain ⟨w, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hr)
        exact ⟨R.symm (v, ⟨w, mem_rndLevelSet.mpr ht'⟩), by rw [R.apply_symm_apply]⟩
      · rintro ⟨j, rfl⟩
        exact ZFSet.pair_mem_prod.mpr ⟨rndOfFinBool_mem_rndLevel _, ZFSet.mem_inter.mpr
          ⟨mem_rndLevelSet.mp (R j).2.property, rndOfFinBool_mem_rndLevel _⟩⟩)
  rw [he, not_le, Fintype.card_prod, level_size, level_size, show Fintype.card S =
    (rndLevelSet T n).card from Fintype.card_coe _, rndDensity, dyad, inv_pow, ← one_div,
    div_lt_div_iff₀ (by positivity) (by positivity), one_mul, mul_comm]
  norm_cast

/-- A single level satisfies the bound. -/
def Light (k T n : ZFSet.{u}) : Prop :=
  ∃ i j : ℕ, k = zfNat i ∧ n = zfNat j ∧ rndDensity T j < dyad i

theorem light_iff {k n : ℕ} :
    Light (zfNat k) T (zfNat n) ↔ rndDensity T n < dyad k := by
  refine ⟨?_, fun h ↦ ⟨k, n, rfl, rfl, h⟩⟩
  rintro ⟨i, j, hk, hn, h⟩
  rw [zfNat_injective hk, zfNat_injective hn]
  exact h

theorem def_light : Definable3 V Light := by
  have hB : rndBinSeqs ∈ V := rndBinSeqs_mem
  have hd : Definable3 V fun k T n ↦ k ∈ ZFSet.omega ∧ n ∈ ZFSet.omega ∧
      ¬ HasInjectionIn V (rndLevel n) (ZFSet.prod (rndLevel k) (T ∩ rndLevel n)) := by
    unfold rndLevel
    zfdef [definable_hasInjectionIn]
  refine hd.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨hk, hn, h⟩
    obtain ⟨i, hi⟩ := mem_omega_iff.mp hk
    obtain ⟨j, hj⟩ := mem_omega_iff.mp hn
    rw [hi, hj] at h
    exact ⟨i, j, hi, hj, (test_iff (hρ 1) i j).mp h⟩
  · rintro ⟨i, j, hi, hj, h⟩
    rw [hi, hj]
    exact ⟨zfNat_mem_omega i, zfNat_mem_omega j, (test_iff (hρ 1) i j).mpr h⟩

theorem def_tiny : Definable2 V Tiny := by
  have hd : Definable2 V fun k T ↦ ∃ b ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      n ∉ b → Light k T n := by zfdef [def_light]
  refine hd.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨b, hb, h⟩
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨m, -, hk, -⟩ := h _ (zfNat_mem_omega N) (fun hs ↦ (lt_irrefl N) (zfNat_mem_iff.mp hs))
    refine ⟨m, hk, N, fun n hn ↦ ?_⟩
    rw [hk] at h
    exact light_iff.mp (h _ (zfNat_mem_omega n) fun hs ↦ hn.not_gt (zfNat_mem_iff.mp hs))
  · rintro ⟨m, hk, N, hN⟩
    refine ⟨_, zfNat_mem_omega N, fun n hn hs ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    rw [hk]
    exact light_iff.mpr (hN i (le_of_not_gt fun h ↦ hs (zfNat_mem_iff.mpr h)))

theorem def_null : Definable1 V Null := by
  unfold Null
  zfdef [def_tiny]

end TopologyByExample.Forcing.LabelCovers.Build
