/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.Arithmetic.Choice
public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.MillerModels.SparseHitting
public import TopologyByExample.Forcing.PartitionTight.Uniform
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.CantorSpace.Luzin
import TopologyByExample.Forcing.CantorSpace.NullCodes
import TopologyByExample.Forcing.CantorSpace.Rothberger
import TopologyByExample.Forcing.CantorSpace.Sierpinski
import TopologyByExample.Forcing.Cohen.Covering
import TopologyByExample.Forcing.Cohen.Luzin
import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.StringMeasure.Weight

/-!
# Functions which are eventually different from `ℵ₁` given ones

We consider the models in which, for any `ℵ₁` sets each selecting at most one number below
`2 ^ (n + 2)` for each `n`, some function with values below `2 ^ (n + 2)` differs from almost all
the selected numbers of each of these sets. This follows if `ℵ₁` real numbers always belong to a
submodel over which some real is random. In such a model there is an `ω`-hitting family without
small `ω`-hitting subfamilies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionTight Filter
open RandomGuess (ar_mem primrec_two_pow)

/-- The set selects at most one number below `2 ^ (n + 2)` for each `n`. -/
@[expose] def Selects (S : Set ℕ) : Prop := ∀ n, ∀ v < 2 ^ (n + 2), ∀ w < 2 ^ (n + 2),
  Nat.pair n v ∈ S → Nat.pair n w ∈ S → v = w

/-- For any `ℵ₁` sets each selecting at most one number below `2 ^ (n + 2)` for each `n`, some
function with values below `2 ^ (n + 2)` is eventually different from them. -/
@[expose] def EventuallyDifferentIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ D ∈ M, D ⊆ powersetIn M ZFSet.omega → HasInjectionIn M D (aleph1In M) →
    ∃ z : ℕ → ℕ, {k | z k.unpair.1 = k.unpair.2} ∈ reals M ∧ (∀ n, z n < 2 ^ (n + 2)) ∧
      ∀ S : Set ℕ, natSet S ∈ D → Selects S → ∀ᶠ n in atTop, Nat.pair n (z n) ∉ S

section Hitting

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Functions eventually different from `ℵ₁` given ones refute the small hitting principle.** -/
theorem EventuallyDifferentIn.not_smallHittingIn (h : EventuallyDifferentIn M) :
    ¬ SmallHittingIn M := by
  have h𝒩 := arithClosed_reals (V := M)
  have hpow := primrec_two_pow
  refine not_smallHittingIn_of_unrelated (E := fun i j ↦ i.unpair.1 = j.unpair.1 ∧
    i.unpair.2 < 2 ^ (i.unpair.1 + 2) ∧ j.unpair.2 < 2 ^ (i.unpair.1 + 2))
    (by arith h𝒩 [Primrec.unpair, hpow]) (fun i ↦ ?_) fun D hD hDω hD1 ↦ ?_
  · refine ((Set.finite_Iio (2 ^ (i.unpair.1 + 2))).image (Nat.pair i.unpair.1)).subset ?_
    rintro j ⟨h1, -, h2⟩
    exact ⟨_, h2, by rw [h1, Nat.pair_unpair]⟩
  · obtain ⟨z, hz, hzl, hzS⟩ := h D hD hDω hD1
    have hz' : Ar (reals M) fun k : ℕ ↦ z k.unpair.1 = k.unpair.2 := ar_mem hz
    have hinj : Function.Injective fun n ↦ Nat.pair n (z n) := fun m n h ↦
      (Nat.pair_eq_pair.mp h).1
    refine ⟨Set.range fun n ↦ Nat.pair n (z n), ?_, Set.infinite_range_of_injective hinj,
      fun S hS hSE ↦ ?_⟩
    · convert hz using 1
      ext k
      exact ⟨by rintro ⟨n, rfl⟩; simp, fun h ↦ ⟨k.unpair.1, by
        rw [Set.mem_ofPred_eq] at h
        simp only [h, Nat.pair_unpair]⟩⟩
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (hzS S hS fun n v hv w hw h1 h2 ↦ by
        rcases lt_trichotomy v w with h | h | h
        · exact (hSE _ h1 _ h2 (Nat.pair_lt_pair_right n h) (by simp [hv, hw])).elim
        · exact h
        · exact (hSE _ h2 _ h1 (Nat.pair_lt_pair_right n h) (by simp [hv, hw])).elim)
      refine ((Set.finite_Iio N).image fun n ↦ Nat.pair n (z n)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, lt_of_not_ge fun hNn ↦ hN n hNn hn, rfl⟩

end Hitting

/-! ### Random reals -/

section Random

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A real which is random over the model differs from a binary sequence of the model in almost all
blocks. -/
private theorem exists_differs {r : ZFSet.{u}} (hr : ZFSet.IsFunc ZFSet.omega (zfNat 2) r)
    (hR : ∀ c ∈ M, IsNullCodeIn M c → ¬ InNullCode r c) {Y : Set ℕ} (hY : Y ∈ reals M) :
    ∃ k : ℕ, ∀ m ≥ k, ∃ j < m + 2,
      ¬ (Nat.pair m j ∈ Y ↔ ZFSet.pair (zfNat (Nat.pair m j)) (zfNat 1) ∈ r) := by
  have hω := omega_mem (M := M)
  have hY' : natSet.{u} Y ∈ M := hY
  have h0 : zfNat.{u} 0 ∈ M := trans hω (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ M := trans hω (zfNat_mem_omega 1)
  obtain ⟨φ, hφ, hφi⟩ := CreatureQSet.exists_graph_of_primrec (V := M) Primrec₂.natPair
  let π := ZFSet.sep (fun z ↦ z ∈ φ) (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega)
  have hπ : π ∈ M := sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hω hω) hω)
  have hπm (a b c : ℕ) : ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ π ↔
      c = Nat.pair a b := by
    rw [ZFSet.mem_sep, hφi, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, zfNat_mem_omega c⟩)]
  have hπi : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun x hx x' hx' y hy h h' ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      refine ⟨_, (hπm a b _).mpr rfl, fun y hy ↦ ?_⟩
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hy)).2
      rw [(hπm a b y).mp hy]
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨a', ha', b', hb', rfl⟩ := ZFSet.mem_prod.mp hx'
      obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha'
      obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb'
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (((hπm _ _ _).mp h).symm.trans ((hπm _ _ _).mp h'))
      rfl
  -- The characteristic function of `Y`.
  let y := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, (p = ZFSet.pair n (zfNat 1) ∧ n ∈ natSet Y) ∨
    (p = ZFSet.pair n (zfNat 0) ∧ n ∉ natSet Y)) (ZFSet.prod ZFSet.omega (zfNat 2))
  have hy : y ∈ M := sep_mem_of_definable (by zfdef)
    (prod_mem hω (trans hω (zfNat_mem_omega 2)))
  have h02 : zfNat.{u} 0 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  have hy1 (n : ℕ) : ZFSet.pair (zfNat n) (zfNat 1) ∈ y ↔ n ∈ Y := by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, h12⟩)]
    constructor
    · rintro ⟨_, -, ⟨h, h'⟩ | ⟨h, -⟩⟩
      · exact zfNat_mem_natSet.mp ((ZFSet.pair_inj.mp h).1 ▸ h')
      · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp h).2.symm).elim
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, .inl ⟨rfl, zfNat_mem_natSet.mpr h⟩⟩
  have hy0 (n : ℕ) : ZFSet.pair (zfNat n) (zfNat 0) ∈ y ↔ n ∉ Y := by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, h02⟩)]
    constructor
    · rintro ⟨_, -, ⟨h, -⟩ | ⟨h, h'⟩⟩
      · exact (zfNat_zero_ne_zfNat_one (ZFSet.pair_inj.mp h).2).elim
      · exact fun hn ↦ h' ((ZFSet.pair_inj.mp h).1 ▸ zfNat_mem_natSet.mpr hn)
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, .inr ⟨rfl, fun h' ↦ h (zfNat_mem_natSet.mp h')⟩⟩
  have hyF : ZFSet.IsFunc ZFSet.omega (zfNat 2) y := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    by_cases hnY : n ∈ Y
    · refine ⟨_, (hy1 n).mpr hnY, fun b hb ↦ ?_⟩
      rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hb)).2 with
        rfl | rfl
      · exact ((hy0 n).mp hb hnY).elim
      · rfl
    · refine ⟨_, (hy0 n).mpr hnY, fun b hb ↦ ?_⟩
      rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hb)).2 with
        rfl | rfl
      · rfl
      · exact (hnY ((hy1 n).mp hb)).elim
  obtain ⟨c, hc, -, hcn, hcy⟩ := exists_xorRothCode hπ hπi hy hyF
  have h2 := hR c hc hcn
  unfold InNullCode at h2
  push Not at h2
  obtain ⟨k, hk⟩ := h2
  rw [hcy, inTreeBody_iff_restrict hr] at hk
  refine ⟨k, fun m hm ↦ ?_⟩
  let n := (Finset.range (m + 2)).sup (Nat.pair m) + 1
  have hlt (j : ℕ) (hj : j < m + 2) : Nat.pair m j < n :=
    Nat.lt_succ_of_le (Finset.le_sup (f := Nat.pair m) (Finset.mem_range.mpr hj))
  have hsucc : insert (insert (zfNat.{u} m) (zfNat.{u} m)) (insert (zfNat.{u} m) (zfNat.{u} m)) =
      zfNat.{u} (m + 2) := rfl
  obtain ⟨j, hj, a, -, hja, hdiff⟩ := (ZFSet.mem_sep.mp (hk n)).2 _ (zfNat_mem_omega m)
    (zfNat_subset_iff.mpr hm) (by
      intro j hj
      rw [hsucc] at hj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hj)
      obtain ⟨b, hb, -⟩ := hr.2 _ (zfNat_mem_omega (Nat.pair m j))
      exact ⟨_, mem_dom.mpr ⟨b, mem_restrict.mpr ⟨hb, _,
        zfNat_mem_iff.mpr (hlt j (zfNat_mem_iff.mp hj)), b, rfl⟩⟩, (hπm _ _ _).mpr rfl⟩)
  rw [hsucc] at hj
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 2)) hj)
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hja)).2
  obtain rfl := (hπm _ _ _).mp hja
  refine ⟨j, zfNat_mem_iff.mp hj, fun h ↦ ?_⟩
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := zfNat_zero_ne_zfNat_one
  rcases hdiff with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · have h5 := h.mpr (mem_restrict.mp h3).1
    exact (hy0 _).mp h4 h5
  · have h5 := h.mp ((hy1 _).mp h4)
    exact h01 ((isFunction_of_isFunc hr).2 _ _ _ (mem_restrict.mp h3).1 h5)

/-- If any `ℵ₁` reals belong to a submodel over which some real is random, there are functions
eventually different from any `ℵ₁` given ones. -/
theorem eventuallyDifferentIn_of_random (h : ∀ D ∈ M, D ⊆ powersetIn M ZFSet.omega →
    HasInjectionIn M D (aleph1In M) → ∃ (N : Set ZFSet.{u}) (_ : TransitiveModel N),
      (∀ x ∈ D, x ∈ N) ∧ ∃ r ∈ M, ZFSet.IsFunc ZFSet.omega (zfNat 2) r ∧
        ∀ c ∈ N, IsNullCodeIn N c → ¬ InNullCode r c) : EventuallyDifferentIn M := by
  intro D hD hDω hD1
  obtain ⟨N, _, hDN, r, hr, hrf, hR⟩ := h D hD hDω hD1
  have h𝒩 := arithClosed_reals (V := N)
  have hℳ := arithClosed_reals (V := M)
  have hω := omega_mem (M := M)
  have h1 : zfNat.{u} 1 ∈ M := trans hω (zfNat_mem_omega 1)
  have hpow := primrec_two_pow
  let X : Set ℕ := {n | ZFSet.pair (zfNat n) (zfNat.{u} 1) ∈ r}
  have hX : Ar (reals M) fun n : ℕ ↦ n ∈ X := ar_mem
    (mem_reals (P := fun n ↦ ZFSet.pair n (zfNat 1) ∈ r) (by zfdef) fun n ↦ Iff.rfl)
  -- `z n` has the digits which `r` has in the `n`th block.
  have hz (n : ℕ) : ∃ v < 2 ^ (n + 2), ∀ j < n + 2, v / 2 ^ j % 2 = 1 ↔ Nat.pair n j ∈ X := by
    classical
    refine ⟨Nat.ofBits fun j : Fin (n + 2) ↦ decide (Nat.pair n j ∈ X), Nat.ofBits_lt_two_pow _,
      fun j hj ↦ ?_⟩
    have := Nat.testBit_ofBits_lt (fun j : Fin (n + 2) ↦ decide (Nat.pair n j ∈ X)) j hj
    rw [Nat.testBit_eq_decide_div_mod_eq] at this
    simpa using this
  choose z hzl hzd using hz
  have huniq (n v : ℕ) (hv : v < 2 ^ (n + 2))
      (h : ∀ j < n + 2, v / 2 ^ j % 2 = 1 ↔ Nat.pair n j ∈ X) : z n = v := by
    refine Nat.eq_of_testBit_eq fun j ↦ ?_
    rcases lt_or_ge j (n + 2) with hj | hj
    · rw [Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq]
      exact decide_eq_decide.mpr ((hzd n j hj).trans (h j hj).symm)
    · have h3 := Nat.pow_le_pow_right (n := 2) (by omega) hj
      rw [Nat.testBit_lt_two_pow ((hzl n).trans_le h3), Nat.testBit_lt_two_pow (hv.trans_le h3)]
  have hdiv : Primrec fun p : ℕ × ℕ ↦ p.1 / 2 ^ p.2 % 2 :=
    Primrec.nat_mod.comp (Primrec.nat_div.comp .fst (hpow.comp .snd)) (.const 2)
  refine ⟨z, ?_, hzl, fun S hS hSs ↦ ?_⟩
  · have h2 : Ar (reals M) fun k : ℕ ↦ k.unpair.2 < 2 ^ (k.unpair.1 + 2) ∧ ∀ j : ℕ,
        j < k.unpair.1 + 2 → (k.unpair.2 / 2 ^ j % 2 = 1 ↔ Nat.pair k.unpair.1 j ∈ X) := by
      have h3 := hX.comp hℳ (f := fun p : ℕ × ℕ ↦ Nat.pair p.1.unpair.1 p.2)
        (by arith hℳ [Primrec.unpair, Primrec₂.natPair])
      have h4 : Ar (reals M) fun p : ℕ × ℕ ↦ p.1.unpair.2 / 2 ^ p.2 % 2 = 1 :=
        Ar.eq hℳ (hdiv.comp (g := fun p : ℕ × ℕ ↦ (p.1.unpair.2, p.2))
          (by arith hℳ [Primrec.unpair])) (.const 1)
      simp only [iff_iff_implies_and_implies]
      arith hℳ [h3, h4, Primrec.unpair, hpow]
    have h3 : {k : ℕ | k.unpair.2 < 2 ^ (k.unpair.1 + 2) ∧ ∀ j : ℕ,
        j < k.unpair.1 + 2 → (k.unpair.2 / 2 ^ j % 2 = 1 ↔ Nat.pair k.unpair.1 j ∈ X)} ∈
        reals M := by simpa [Ar] using h2
    convert h3 using 1
    ext k
    exact ⟨fun h ↦ by
      have h4 := hzl k.unpair.1
      have h5 := hzd k.unpair.1
      rw [show z k.unpair.1 = k.unpair.2 from h] at h4 h5
      exact ⟨h4, h5⟩, fun ⟨h4, h5⟩ ↦ huniq _ _ h4 h5⟩
  · have hS' : Ar (reals N) fun n : ℕ ↦ n ∈ S := ar_mem (hDN _ hS)
    have hY : Ar (reals N) fun k : ℕ ↦ ∃ v : ℕ, v < 2 ^ (k.unpair.1 + 2) ∧
        Nat.pair k.unpair.1 v ∈ S ∧ v / 2 ^ k.unpair.2 % 2 = 1 := by
      have h3 := hS'.comp h𝒩 (f := fun p : ℕ × ℕ ↦ Nat.pair p.1.unpair.1 p.2)
        (by arith h𝒩 [Primrec.unpair, Primrec₂.natPair])
      have h4 : Ar (reals N) fun p : ℕ × ℕ ↦ p.2 / 2 ^ p.1.unpair.2 % 2 = 1 :=
        Ar.eq h𝒩 (hdiv.comp (g := fun p : ℕ × ℕ ↦ (p.2, p.1.unpair.2))
          (by arith h𝒩 [Primrec.unpair])) (.const 1)
      arith h𝒩 [h3, h4, Primrec.unpair, hpow]
    obtain ⟨k, hk⟩ := exists_differs hrf hR (Y := {k | ∃ v : ℕ, v < 2 ^ (k.unpair.1 + 2) ∧
      Nat.pair k.unpair.1 v ∈ S ∧ v / 2 ^ k.unpair.2 % 2 = 1}) (by simpa [Ar] using hY)
    refine eventually_atTop.mpr ⟨k, fun n hn hzS ↦ ?_⟩
    obtain ⟨j, hj, h3⟩ := hk n hn
    refine h3 (Iff.trans ?_ (hzd n j hj))
    simp only [Set.mem_ofPred_eq, Nat.unpair_pair]
    exact ⟨fun ⟨v, hv, hvS, h⟩ ↦ hSs n v hv _ (hzl n) hvS hzS ▸ h, fun h ↦ ⟨_, hzl n, hzS, h⟩⟩

end Random

end TopologyByExample.Forcing
