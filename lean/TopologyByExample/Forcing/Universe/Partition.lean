/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.Layer028
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Partitions of Cantor space into `ℵ₁` closed sets

Under CH the singletons form such a partition. Any such partition gives a dominating family of
size `ℵ₁`, so there is none when `𝔡 > ℵ₁`.

For the second result, let `𝒦` be the partition. A finite string is large if uncountably many
members of `𝒦` meet its cylinder. For each large `s` fix a point `p s` through `s` whose initial
segments are all large. For each `k` there is a large `S s k`, properly extending `s` and
agreeing with `p s` below `k`, whose cylinder misses the member of `𝒦` containing `p s`.
A function `f` gives a sequence of strings by `σ 0 = ∅` and `σ (i + 1) = S (σ i) (f i)`, with
union a point `x`. If `K` is the member of `𝒦` containing `x`, it does not contain `p (σ i)`, so
`f i` is below a bound depending on `K` and `σ i` only. Hence `f i` is bounded by a number
depending on `K` and `i` only, and the bounds for the members of `𝒦` form a dominating family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem two_mem : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)

/-! ### Initial segments -/

/-- The initial segment of `x` of length `n`. -/
private noncomputable def str (x : ZFSet.{u}) (n : ℕ) : ZFSet.{u} := restrict x (zfNat n)

section Strings

variable {x y s t : ZFSet.{u}}

private theorem str_mem (hx : x ∈ cantorRealsIn M) (n : ℕ) : str x n ∈ rndBinSeqs :=
  restrict_mem_rndBinSeqs_of_cantor (mem_cantorRealsIn.mp hx).2 n

private theorem str_subset {n : ℕ} : str x n ⊆ x := fun _ h ↦ (mem_restrict.mp h).1

private theorem str_mono {m n : ℕ} (h : m ≤ n) : str x m ⊆ str x n := fun p hp ↦ by
  obtain ⟨hp, a, ha, b, rfl⟩ := mem_restrict.mp hp
  exact mem_restrict.mpr ⟨hp, a, zfNat_subset_iff.mpr h ha, b, rfl⟩

private theorem eq_str (hx : x ∈ cantorRealsIn M) (hs : s ∈ rndBinSeqs) (h : s ⊆ x) :
    ∃ n, s = str x n := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨n, (eq_restrict_of_subset_cantor (mem_cantorRealsIn.mp hx).2 hs h).trans ?_⟩
  rw [dom_eq_of_isFunc hf, str]

private theorem str_ne (hx : x ∈ cantorRealsIn M) {m n : ℕ} (h : m < n) : str x m ≠ str x n := by
  intro he
  obtain ⟨b, hb, -⟩ := (mem_cantorRealsIn.mp hx).2.2 _ (zfNat_mem_omega m)
  have : ZFSet.pair (zfNat m) b ∈ str x n := pair_mem_restrict.mpr ⟨hb, zfNat_mem_iff.mpr h⟩
  rw [← he] at this
  exact lt_irrefl _ (zfNat_mem_iff.mp (pair_mem_restrict.mp this).2)

/-- A strictly increasing sequence of strings has a real as its union. -/
private theorem union_mem_cantorRealsIn {N q : ZFSet.{u}} (hN : N ⊆ rndBinSeqs) (hq : q ∈ M)
    (hf : ZFSet.IsFunc ZFSet.omega N q)
    (h : ∀ k : ℕ, apply q (zfNat k) ⊆ apply q (zfNat (k + 1)) ∧
      apply q (zfNat k) ≠ apply q (zfNat (k + 1))) :
    ∃ x ∈ cantorRealsIn M, ∀ k : ℕ, apply q (zfNat k) ⊆ x := by
  let σ (k : ℕ) := apply q (zfNat k)
  have hσ (k : ℕ) : ∃ n : ℕ, ZFSet.IsFunc (zfNat n) (zfNat 2) (σ k) := by
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp (hN (apply_mem_codomain hf (zfNat_mem_omega k)))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨n, hf⟩
  choose l hl using hσ
  have hmono : Monotone σ := monotone_nat_of_le_succ fun k ↦ (h k).1
  have hlt (k : ℕ) : l k < l (k + 1) := by
    by_contra! hle
    refine (h k).2 (ZFSet.ext fun p ↦ ⟨fun hp ↦ (h k).1 hp, fun hp ↦ ?_⟩)
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp ((hl (k + 1)).1 hp)
    obtain ⟨c, hc, -⟩ := (hl k).2 i (zfNat_subset_iff.mpr hle hi)
    rwa [((hl (k + 1)).2 i hi).unique hp ((h k).1 hc)]
  have hge (k : ℕ) : k ≤ l k := (strictMono_nat_of_lt_succ hlt).le_apply
  have hx {p : ZFSet.{u}} : p ∈ ZFSet.sUnion (ran q) ↔ ∃ k, p ∈ σ k := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨s, hs, hp⟩
      obtain ⟨n, hn⟩ := mem_ran.mp hs
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hn)).1
      exact ⟨k, by simpa only [σ, apply_eq_of_mem (isFunction_of_isFunc hf) hn] using hp⟩
    · rintro ⟨k, hk⟩
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hf)
        ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega k)⟩, hk⟩
  refine ⟨ZFSet.sUnion (ran q), mem_cantorRealsIn.mpr ⟨sUnion_mem (ran_mem hq), ?_, ?_⟩,
    fun k p hp ↦ hx.mpr ⟨k, hp⟩⟩
  · intro p hp
    obtain ⟨k, hk⟩ := hx.mp hp
    obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((hl k).1 hk)
    exact ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hi, hb⟩
  · intro i hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
    have hk : zfNat k ∈ zfNat.{u} (l (k + 1)) := zfNat_mem_iff.mpr (hge (k + 1))
    obtain ⟨b, hb, -⟩ := (hl (k + 1)).2 _ hk
    refine ⟨b, hx.mpr ⟨_, hb⟩, fun c hc ↦ ?_⟩
    obtain ⟨m, hm⟩ := hx.mp hc
    have hk' := (ZFSet.pair_mem_prod.mp ((hl _).1 (hmono (le_max_left m (k + 1)) hm))).1
    exact ((hl _).2 _ hk').unique (hmono (le_max_left m (k + 1)) hm)
      (hmono (le_max_right m (k + 1)) hb)

end Strings

/-! ### The continuum hypothesis -/

private theorem hasInjectionIn_powerset_omega_cantorRealsIn :
    HasInjectionIn M (powersetIn M ZFSet.omega) (cantorRealsIn M) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ M := two_mem
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := fun h ↦ zero_ne_one (zfNat_injective.{u} (a₁ := 0) h)
  let P (A x : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ZFSet.pair n (zfNat 1) ∈ x ↔ n ∈ A
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∀ n ∈ ρ 2, ZFSet.pair n (ρ 3) ∈ ρ 1 ↔ n ∈ ρ 0) :=
      PureDelta0.ball 2 ((PureDelta0.pair_mem 0 4 2).iff (PureDelta0.mem 0 1))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, zfNat 1] (by simp [hw, h1])).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable (powersetIn_mem hw)
    (cantorRealsIn_mem (M := M)) hP fun A hA ↦ by
      have hA := ((mem_powersetIn hw).mp hA).1
      let Q (n b : ZFSet.{u}) := (n ∈ A → b = zfNat 1) ∧ (n ∉ A → b = ∅)
      have hQ : Definable2 M Q := by
        have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
            (ρ 0 ∈ ρ 2 → ρ 1 = ρ 3) ∧ (ρ 0 ∉ ρ 2 → ρ 1 = ∅)) :=
          ((PureDelta0.mem 0 2).imp (PureDelta0.eq 1 3)).and
            ((PureDelta0.mem 0 2).not.imp (PureDelta0.isEmpty 1))
        exact (h.toDefinable2 (M := M) [A, zfNat 1] (by simp [hA, h1])).of_iff
          fun _ _ ↦ Iff.rfl
      obtain ⟨x, hx, hxf, hxs⟩ := exists_selector_of_definable hw h2 hQ fun n _ ↦ by
        by_cases hn : n ∈ A
        · exact ⟨zfNat 1, zfNat_mem_iff.mpr one_lt_two, fun _ ↦ rfl, fun h ↦ (h hn).elim⟩
        · exact ⟨zfNat 0, zfNat_mem_iff.mpr two_pos, fun h ↦ (hn h).elim, fun _ ↦ rfl⟩
      refine ⟨x, mem_cantorRealsIn.mpr ⟨hx, hxf⟩, fun n hn ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
      · by_contra hnA
        exact h01 (((hxs n hn).2 hnA).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hxf) h))
      · rw [← (hxs n hn).1 h]
        exact pair_apply_mem (isFunction_of_isFunc hxf) ((dom_eq_of_isFunc hxf).symm ▸ hn)
  refine ⟨F, hF, isInjection_of_apply_inj hf fun A hA B hB he ↦ ZFSet.ext fun n ↦ ?_⟩
  have hsub {A : ZFSet.{u}} (hA : A ∈ powersetIn M ZFSet.omega) := ((mem_powersetIn hw).mp hA).2
  exact ⟨fun hn ↦ (hs B hB n (hsub hA hn)).mp (he ▸ (hs A hA n (hsub hA hn)).mpr hn),
    fun hn ↦ (hs A hA n (hsub hB hn)).mp (he ▸ (hs B hB n (hsub hB hn)).mpr hn)⟩

/-- Under CH, the singletons partition Cantor space into `ℵ₁` closed sets. -/
theorem closedPartitionIn_of_chIn (hCH : CHIn M) : ClosedPartitionIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hL : cantorRealsIn M ∈ M := cantorRealsIn_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let P (x T : ZFSet.{u}) := ∀ s ∈ rndBinSeqs, s ∈ T ↔ s ⊆ x
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 2, s ∈ ρ 1 ↔ s ⊆ ρ 0) :=
      PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.subset 0 1))
    exact (h.toDefinable2 (M := M) [rndBinSeqs] (by simp [hB])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hL (powersetIn_mem hB) hP fun x hx ↦ by
    have hx := TransitiveModel.trans hL hx
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ 1) := PureDelta0.subset 0 1
    have hd : Definable1 M (fun s ↦ s ⊆ x) :=
      (h.toDefinable1 (M := M) [x] (by simp [hx])).of_iff fun _ _ ↦ Iff.rfl
    exact ⟨ZFSet.sep (fun s ↦ s ⊆ x) rndBinSeqs, (mem_powersetIn hB).mpr
      ⟨sep_mem_of_definable hd hB, ZFSet.sep_subset⟩, fun s hs ↦
      ZFSet.mem_sep.trans (and_iff_right hs)⟩
  have hbody {x y : ZFSet.{u}} (hx : x ∈ cantorRealsIn M) (hy : y ∈ cantorRealsIn M) :
      InTreeBody y (apply F x) ↔ x = y := by
    refine ⟨fun h ↦ ?_, fun h s hs' hsy ↦ (hs x hx s hs').mpr (h ▸ hsy)⟩
    have hxf := (mem_cantorRealsIn.mp hx).2
    have hyf := (mem_cantorRealsIn.mp hy).2
    have hyx : y ⊆ x := fun p hp ↦ by
      obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hp)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      exact (hs x hx _ (str_mem hy (n + 1))).mp (h _ (str_mem hy (n + 1)) str_subset)
        (pair_mem_restrict.mpr ⟨hp, zfNat_mem_iff.mpr n.lt_succ_self⟩)
    refine ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ hyx hp⟩
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hp)
    obtain ⟨c, hc, -⟩ := hyf.2 i hi
    rwa [(hxf.2 i hi).unique hp (hyx hc)]
  have hinj : IsInjection (cantorRealsIn M) (ran F) F := by
    have := isInjection_of_apply_inj hf fun x hx y hy he ↦
      (hbody hx hy).mp (he ▸ (hbody hy hy).mpr rfl)
    exact ⟨⟨fun p hp ↦ by
      obtain ⟨x, hx, T, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩, hf.2⟩,
      fun x hx y hy T _ hT hT' ↦ this.2 x hx y hy T
        (ZFSet.pair_mem_prod.mp (hf.1 hT)).2 hT hT'⟩
  have hran {T : ZFSet.{u}} (hT : T ∈ ran F) : ∃ x ∈ cantorRealsIn M, T = apply F x := by
    obtain ⟨x, hx⟩ := mem_ran.mp hT
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 hx)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hf) hx).symm⟩
  have hP' := powersetIn_mem (M := M) hw
  refine ⟨ran F, ran_mem hF, ?_, fun hc ↦ ?_, fun T hT ↦ ?_, fun x hx ↦ ?_⟩
  · exact hasInjectionIn_trans (ran_mem hF) hL aleph1In_mem (hasInjectionIn_ran_of_func hL hF hf)
      (hasInjectionIn_trans hL hP' aleph1In_mem hasInjectionIn_cantorRealsIn_powerset_omega hCH)
  · exact not_isCountableIn_powersetIn_omega (hasInjectionIn_trans hP' hL hw
      hasInjectionIn_powerset_omega_cantorRealsIn
      (hasInjectionIn_trans hL (ran_mem hF) hw ⟨F, hF, hinj⟩ hc))
  · obtain ⟨x, hx, rfl⟩ := hran hT
    exact ⟨x, hx, (hbody hx hx).mpr rfl⟩
  · refine ⟨apply F x, ⟨mem_ran.mpr ⟨x, pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ hx)⟩, (hbody hx hx).mpr rfl⟩, ?_⟩
    rintro T ⟨hT, hxT⟩
    obtain ⟨y, hy, rfl⟩ := hran hT
    rw [(hbody hy hx).mp hxT]

/-! ### Large strings -/

/-- The members of `𝒦` with a point through `s`. -/
private noncomputable def hits (M : Set ZFSet.{u}) [TransitiveModel M] (𝒦 s : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun T ↦ ∃ x ∈ cantorRealsIn M, s ⊆ x ∧ InTreeBody x T) 𝒦

/-- The strings whose cylinder meets uncountably many members of `𝒦`. -/
private noncomputable def large (M : Set ZFSet.{u}) [TransitiveModel M] (𝒦 : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ¬ IsCountableIn M (hits M 𝒦 s)) rndBinSeqs

section Partition

variable {𝒦 : ZFSet.{u}}

private theorem hits_mem (h𝒦 : 𝒦 ∈ M) {s : ZFSet.{u}} (hs : s ∈ M) : hits M 𝒦 s ∈ M := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ x ∈ ρ 1, ρ 2 ⊆ x ∧ ∀ u ∈ ρ 3, u ⊆ x → u ∈ ρ 0) :=
    PureDelta0.bex 1 ((PureDelta0.subset 3 0).and (PureDelta0.ball 4
      ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))))
  have hd : Definable1 M (fun T ↦ ∃ x ∈ cantorRealsIn M, s ⊆ x ∧ InTreeBody x T) :=
    (h.toDefinable1 (M := M) [cantorRealsIn M, s, rndBinSeqs]
      (by simp [cantorRealsIn_mem, hs, rndBinSeqs_mem])).of_iff fun _ _ ↦ Iff.rfl
  exact sep_mem_of_definable hd h𝒦

private theorem definable2_hits (h𝒦 : 𝒦 ∈ M) :
    Definable2 M (fun s H ↦ ∀ T ∈ 𝒦, T ∈ H ↔ T ∈ hits M 𝒦 s) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ T ∈ ρ 2, T ∈ ρ 1 ↔
      T ∈ ρ 2 ∧ ∃ x ∈ ρ 3, ρ 0 ⊆ x ∧ ∀ u ∈ ρ 4, u ⊆ x → u ∈ T) :=
    PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff ((PureDelta0.mem 0 3).and
      (PureDelta0.bex 4 ((PureDelta0.subset 2 0).and (PureDelta0.ball 6
        ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2)))))))
  refine (h.toDefinable2 (M := M) [𝒦, cantorRealsIn M, rndBinSeqs]
    (by simp [cantorRealsIn_mem, h𝒦, rndBinSeqs_mem])).of_iff fun _ _ ↦ ?_
  simp only [hits, ZFSet.mem_sep]
  exact Iff.rfl

private theorem eq_hits {s H : ZFSet.{u}} (hH : H ⊆ 𝒦) (h : ∀ T ∈ 𝒦, T ∈ H ↔ T ∈ hits M 𝒦 s) :
    H = hits M 𝒦 s :=
  ZFSet.ext fun T ↦ ⟨fun hT ↦ (h T (hH hT)).mp hT, fun hT ↦
    (h T (ZFSet.sep_subset hT)).mpr hT⟩

private theorem large_mem (h𝒦 : 𝒦 ∈ M) : large M 𝒦 ∈ M := by
  have ht := TransitiveModel.trans (M := M)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hd : Definable1 M (fun s ↦ ∃ H ∈ powersetIn M 𝒦,
      (∀ T ∈ 𝒦, T ∈ H ↔ T ∈ hits M 𝒦 s) ∧ ¬ IsCountableIn M H) :=
    DefinablePred.bex_const ht (powersetIn_mem h𝒦)
      (((definable2_hits h𝒦).reindex (fun | 0 => 1 | _ => 0)).and
        ((definable1_isCountableIn (M := M)).reindex (fun _ ↦ 0)).not)
  convert sep_mem_of_definable hd hB using 1
  refine ZFSet.ext fun s ↦ ?_
  simp only [large, ZFSet.mem_sep]
  refine and_congr_right fun hs ↦ ⟨fun h ↦ ⟨_, (mem_powersetIn h𝒦).mpr
    ⟨hits_mem h𝒦 (ht hB hs), ZFSet.sep_subset⟩, fun _ _ ↦ Iff.rfl, h⟩, ?_⟩
  rintro ⟨H, hH, he, hc⟩
  rwa [← eq_hits ((mem_powersetIn h𝒦).mp hH).2 he]

/-- Through each large string and outside each member of the partition there is a point with
only large initial segments. -/
private theorem exists_large_point (h𝒦 : 𝒦 ∈ M)
    (hu : ∀ x ∈ cantorRealsIn M, ∃! T, T ∈ 𝒦 ∧ InTreeBody x T) {s K : ZFSet.{u}}
    (hs : s ∈ large M 𝒦) (hK : K ∈ 𝒦) :
    ∃ y ∈ cantorRealsIn M, s ⊆ y ∧ ¬ InTreeBody y K ∧
      ∀ t ∈ rndBinSeqs, t ⊆ y → t ∈ large M 𝒦 := by
  have ht := TransitiveModel.trans (M := M)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  by_contra! hno
  let D := rndBinSeqs.{u} \ large M 𝒦
  have hD : D ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∉ ρ 1) := (PureDelta0.mem 0 1).not
    have hd : Definable1 M (fun s ↦ s ∉ large M 𝒦) :=
      (h.toDefinable1 (M := M) [large M 𝒦] (by simp [large_mem h𝒦])).of_iff fun _ _ ↦ Iff.rfl
    convert sep_mem_of_definable hd hB using 1
    exact ZFSet.ext fun s ↦ by simp [D]
  have hDB {t : ZFSet.{u}} (h : t ∈ D) : t ∈ rndBinSeqs ∧ t ∉ large M 𝒦 := ZFSet.mem_sdiff.mp h
  obtain ⟨F, hF, hf, hFs⟩ := exists_selector_of_definable hD (powersetIn_mem h𝒦)
    (definable2_hits h𝒦) fun t h ↦ ⟨hits M 𝒦 t, (mem_powersetIn h𝒦).mpr
      ⟨hits_mem h𝒦 (ht hD h), ZFSet.sep_subset⟩, fun _ _ ↦ Iff.rfl⟩
  have hFe (t) (h : t ∈ D) : apply F t = hits M 𝒦 t :=
    eq_hits ((mem_powersetIn h𝒦).mp (apply_mem_codomain hf h)).2 (hFs t h)
  have hUc : IsCountableIn M (ZFSet.sUnion (ran F)) := by
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hF)
      (isCountableIn_of_hasInjectionIn (ran_mem hF) hD (hasInjectionIn_ran_of_func hD hF hf)
        (isCountableIn_of_subset hD hB (fun _ h ↦ (hDB h).1) isCountableIn_rndBinSeqs)) ?_
    intro H hH
    obtain ⟨t, h⟩ := mem_ran.mp hH
    have htD := (ZFSet.pair_mem_prod.mp (hf.1 h)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) h, hFe t htD]
    by_contra hc
    exact (hDB htD).2 (ZFSet.mem_sep.mpr ⟨(hDB htD).1, hc⟩)
  have hUM := sUnion_mem (ran_mem hF)
  obtain ⟨hsB, hsl⟩ := ZFSet.mem_sep.mp hs
  refine hsl (isCountableIn_of_subset (hits_mem h𝒦 (ht hB hsB))
    (insert_mem (ht h𝒦 hK) hUM) ?_ (isCountableIn_insert (ht h𝒦 hK) hUM hUc))
  intro T hT
  obtain ⟨hT, x, hx, hsx, hxT⟩ := ZFSet.mem_sep.mp hT
  rw [ZFSet.mem_insert_iff]
  by_cases h : InTreeBody x K
  · exact .inl ((hu x hx).unique ⟨hT, hxT⟩ ⟨hK, h⟩)
  obtain ⟨t, htB, htx, htl⟩ := hno x hx hsx h
  have htD : t ∈ D := ZFSet.mem_sdiff.mpr ⟨htB, htl⟩
  refine .inr (ZFSet.mem_sUnion.mpr ⟨apply F t, mem_ran.mpr ⟨t, pair_apply_mem
    (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ htD)⟩, ?_⟩)
  rw [hFe t htD]
  exact ZFSet.mem_sep.mpr ⟨hT, x, hx, htx, hxT⟩

/-- The step function `S` of the introduction. -/
private theorem exists_step (h𝒦 : 𝒦 ∈ M)
    (hu : ∀ x ∈ cantorRealsIn M, ∃! T, T ∈ 𝒦 ∧ InTreeBody x T) (hne : ∃ K, K ∈ 𝒦) :
    ∃ S ∈ M, ZFSet.IsFunc (ZFSet.prod (large M 𝒦) ZFSet.omega) (large M 𝒦) S ∧
      ∀ s ∈ large M 𝒦, (∀ k : ℕ, s ⊆ apply S (ZFSet.pair s (zfNat k)) ∧
        s ≠ apply S (ZFSet.pair s (zfNat k))) ∧
      ∀ T ∈ 𝒦, ∃ g : ℕ, ∀ k : ℕ, ∀ x ∈ cantorRealsIn M,
        apply S (ZFSet.pair s (zfNat k)) ⊆ x → InTreeBody x T → k < g := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 : zfNat.{u} 2 ∈ M := two_mem
  have hL : cantorRealsIn M ∈ M := cantorRealsIn_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hN := large_mem h𝒦
  have hNB : large M 𝒦 ⊆ rndBinSeqs := ZFSet.sep_subset
  obtain ⟨p, hp, hpf, hps⟩ := exists_selector_of_definable
    (P := fun s y ↦ s ⊆ y ∧ ∀ t ∈ rndBinSeqs, t ⊆ y → t ∈ large M 𝒦) hN hL (by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
          ρ 0 ⊆ ρ 1 ∧ ∀ t ∈ ρ 2, t ⊆ ρ 1 → t ∈ ρ 3) :=
        (PureDelta0.subset 0 1).and (PureDelta0.ball 2
          ((PureDelta0.subset 0 2).imp (PureDelta0.mem 0 4)))
      exact (h.toDefinable2 (M := M) [rndBinSeqs, large M 𝒦] (by simp [hB, hN])).of_iff
        fun _ _ ↦ Iff.rfl) fun s hs ↦ by
      obtain ⟨K, hK⟩ := hne
      obtain ⟨y, hy, hsy, -, h⟩ := exists_large_point h𝒦 hu hs hK
      exact ⟨y, hy, hsy, h⟩
  let P (z t : ZFSet.{u}) := ∀ s ∈ large M 𝒦, ∀ k ∈ ZFSet.omega, z = ZFSet.pair s k →
    ∀ y ∈ cantorRealsIn M, ZFSet.pair s y ∈ p → s ⊆ t ∧ s ≠ t ∧
      (∀ i ∈ k, ∀ b ∈ zfNat 2, ZFSet.pair i b ∈ y → ZFSet.pair i b ∈ t) ∧
      ∀ T ∈ 𝒦, InTreeBody y T → ∀ x ∈ cantorRealsIn M, t ⊆ x → ¬ InTreeBody x T
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 2, ∀ k ∈ ρ 3, ρ 0 = ZFSet.pair s k →
        ∀ y ∈ ρ 4, ZFSet.pair s y ∈ ρ 5 → s ⊆ ρ 1 ∧ s ≠ ρ 1 ∧
          (∀ i ∈ k, ∀ b ∈ ρ 6, ZFSet.pair i b ∈ y → ZFSet.pair i b ∈ ρ 1) ∧
          ∀ T ∈ ρ 7, (∀ u ∈ ρ 8, u ⊆ y → u ∈ T) → ∀ x ∈ ρ 4, ρ 1 ⊆ x →
            ¬ ∀ u ∈ ρ 8, u ⊆ x → u ∈ T) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.isPair 1 0 2).imp (PureDelta0.ball 6
        ((PureDelta0.pair_mem 2 0 8).imp ((PureDelta0.subset 2 4).and
          ((PureDelta0.eq 2 4).not.and ((PureDelta0.ball 1 (PureDelta0.ball 10
            ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.pair_mem 1 0 6)))).and
            (PureDelta0.ball 10 ((PureDelta0.ball 12
              ((PureDelta0.subset 0 2).imp (PureDelta0.mem 0 1))).imp (PureDelta0.ball 8
                ((PureDelta0.subset 6 0).imp (PureDelta0.ball 13
                  ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))).not)))))))))))
    exact (h.toDefinable2 (M := M) [large M 𝒦, ZFSet.omega, cantorRealsIn M, p, zfNat 2, 𝒦,
      rndBinSeqs] (by simp [hN, hw, hL, hp, h2, h𝒦, hB])).of_iff fun _ _ ↦ Iff.rfl
  have hpe {s y : ZFSet.{u}} (h : ZFSet.pair s y ∈ p) : apply p s = y :=
    apply_eq_of_mem (isFunction_of_isFunc hpf) h
  obtain ⟨S, hS, hSf, hSs⟩ := exists_selector_of_definable (prod_mem hN hw) hN hP fun z hz ↦ by
    obtain ⟨s, hs, k', hk, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have hy := apply_mem_codomain hpf hs
    obtain ⟨hsy, hyl⟩ := hps s hs
    obtain ⟨K, ⟨hK, hyK⟩, hKu⟩ := hu _ hy
    obtain ⟨l, hl⟩ := eq_str hy (hNB hs) hsy
    have h0 := str_mem hy (max l k)
    obtain ⟨x, hx, hsx, hxK, hxl⟩ := exists_large_point h𝒦 hu (hyl _ h0 str_subset) hK
    obtain ⟨m, hm⟩ := eq_str hx h0 hsx
    obtain ⟨u, huB, hux, huK⟩ : ∃ u ∈ rndBinSeqs, u ⊆ x ∧ u ∉ K := by
      simpa only [InTreeBody, not_forall, exists_prop] using hxK
    obtain ⟨n, rfl⟩ := eq_str hx huB hux
    have hss : s ⊆ str (apply p s) (max l k) := by
      conv_lhs => rw [hl]
      exact str_mono (le_max_left _ _)
    obtain ⟨j, hj⟩ := eq_str hx (hNB hs) (fun _ h ↦ hsx (hss h))
    let r := max (max m n) (j + 1)
    have hmr : m ≤ r := (le_max_left m n).trans (le_max_left _ _)
    have hnr : n ≤ r := (le_max_right m n).trans (le_max_left _ _)
    have h0r : str (apply p s) (max l k) ⊆ str x r := by rw [hm]; exact str_mono hmr
    refine ⟨str x r, hxl _ (str_mem hx r) str_subset, ?_⟩
    intro s' _ k' _ he y' _ hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := hpe hp'
    refine ⟨fun _ h ↦ h0r (hss h), ?_, fun i hi b _ hib ↦ ?_, fun T hT hyT v _ hv hvT ↦ ?_⟩
    · intro h
      rw [hj] at h
      exact str_ne hx (Nat.lt_of_succ_le (le_max_right _ _)) h
    · exact h0r (pair_mem_restrict.mpr ⟨hib, zfNat_subset_iff.mpr (le_max_right l k) hi⟩)
    · rw [hKu T ⟨hT, hyT⟩] at hvT
      exact huK (hvT _ huB fun _ h ↦ hv (str_mono hnr h))
  refine ⟨S, hS, hSf, fun s hs ↦ ?_⟩
  have hy := apply_mem_codomain hpf hs
  have hpy := pair_apply_mem (isFunction_of_isFunc hpf) ((dom_eq_of_isFunc hpf).symm ▸ hs)
  have key (k : ℕ) := hSs _ (ZFSet.pair_mem_prod.mpr ⟨hs, zfNat_mem_omega k⟩) s hs _
    (zfNat_mem_omega k) rfl _ hy hpy
  refine ⟨fun k ↦ ⟨(key k).1, (key k).2.1⟩, fun T hT ↦ ?_⟩
  by_cases h : InTreeBody (apply p s) T
  · exact ⟨0, fun k x hx hSx hxT ↦ ((key k).2.2.2 T hT h x hx hSx hxT).elim⟩
  obtain ⟨u, huB, huy, huT⟩ : ∃ u ∈ rndBinSeqs, u ⊆ apply p s ∧ u ∉ T := by
    simpa only [InTreeBody, not_forall, exists_prop] using h
  obtain ⟨g, rfl⟩ := eq_str hy huB huy
  refine ⟨g, fun k x hx hSx hxT ↦ ?_⟩
  by_contra! hgk
  refine huT (hxT _ huB fun q hq ↦ hSx ?_)
  obtain ⟨hq, i, hi, b, rfl⟩ := mem_restrict.mp hq
  exact (key k).2.2.1 i (zfNat_subset_iff.mpr hgk hi) b
    (ZFSet.pair_mem_prod.mp ((mem_cantorRealsIn.mp hy).2.1 hq)).2 hq

end Partition

/-! ### Paths -/

/-- The sequence `q` of strings is obtained from `f` by the step function `S`, and `x` is a point
through all of them. -/
private def Run (N S f q x : ZFSet.{u}) : Prop :=
  (∀ e ∈ ZFSet.omega, ∀ s ∈ N, e = ∅ → ZFSet.pair e s ∈ q → s = ∅) ∧
  (∀ k ∈ ZFSet.omega, ∀ k' ∈ ZFSet.omega, ∀ s ∈ N, ∀ t ∈ N, k' = insert k k →
    ZFSet.pair k s ∈ q → ZFSet.pair k' t ∈ q → ∃ n ∈ ZFSet.omega,
      ∃ z ∈ ZFSet.prod N ZFSet.omega, ZFSet.pair k n ∈ f ∧ z = ZFSet.pair s n ∧
        ZFSet.pair z t ∈ S) ∧
  ∀ k ∈ ZFSet.omega, ∀ s ∈ N, ZFSet.pair k s ∈ q → s ⊆ x

private theorem run_iff {N S f q x : ZFSet.{u}}
    (hS : ZFSet.IsFunc (ZFSet.prod N ZFSet.omega) N S)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) (hq : ZFSet.IsFunc ZFSet.omega N q) :
    Run N S f q x ↔ apply q ∅ = ∅ ∧ (∀ k : ℕ, apply q (zfNat (k + 1)) =
      apply S (ZFSet.pair (apply q (zfNat k)) (apply f (zfNat k)))) ∧
      ∀ k : ℕ, apply q (zfNat k) ⊆ x := by
  have ev {a b g i : ZFSet.{u}} (hg : ZFSet.IsFunc a b g) (hi : i ∈ a) :
      ZFSet.pair i (apply g i) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hi)
  have ve {a b g i j : ZFSet.{u}} (hg : ZFSet.IsFunc a b g) (h : ZFSet.pair i j ∈ g) :
      apply g i = j := apply_eq_of_mem (isFunction_of_isFunc hg) h
  have hqk (k : ℕ) := apply_mem_codomain hq (zfNat_mem_omega k)
  constructor
  · rintro ⟨h0, h1, h2⟩
    refine ⟨h0 _ ZFSet.omega_zero _ (hqk 0) rfl (ev hq ZFSet.omega_zero), fun k ↦ ?_,
      fun k ↦ h2 _ (zfNat_mem_omega k) _ (hqk k) (ev hq (zfNat_mem_omega k))⟩
    obtain ⟨n, -, z, -, hn, rfl, hz⟩ := h1 _ (zfNat_mem_omega k) _ (zfNat_mem_omega (k + 1)) _
      (hqk k) _ (hqk (k + 1)) rfl (ev hq (zfNat_mem_omega k)) (ev hq (zfNat_mem_omega _))
    rw [ve hf hn, ve hS hz]
  · rintro ⟨h0, h1, h2⟩
    refine ⟨?_, ?_, ?_⟩
    · rintro _ _ s _ rfl hs
      exact (ve hq hs).symm.trans h0
    · rintro k hk _ _ s hs t _ rfl hks hkt
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain rfl := ve hq hks
      have hz := ZFSet.pair_mem_prod.mpr ⟨hs, apply_mem_codomain hf hk⟩
      refine ⟨_, apply_mem_codomain hf hk, _, hz, ev hf hk, rfl, ?_⟩
      have := ev hS hz
      rwa [← h1 k, show apply q (zfNat (k + 1)) = t from ve hq hkt] at this
    · intro k hk s _ hs
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ve hq hs ▸ h2 k

/-- The set of pairs `(f, T)` such that `T` contains a point given by `f`. -/
private theorem exists_paths {𝒦 N S : ZFSet.{u}} (h𝒦 : 𝒦 ∈ M) (hN : N ∈ M) (hS : S ∈ M) :
    ∃ Φ ∈ M, ∀ f ∈ omegaFunsIn M, ∀ T ∈ 𝒦, ZFSet.pair f T ∈ Φ ↔
      ∃ q ∈ funsIn M ZFSet.omega N, ∃ x ∈ cantorRealsIn M, Run N S f q x ∧ InTreeBody x T := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let P (f T : ZFSet.{u}) := ∃ q ∈ funsIn M ZFSet.omega N, ∃ x ∈ cantorRealsIn M,
    Run N S f q x ∧ InTreeBody x T
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ ρ 2, ∃ x ∈ ρ 3,
        ((∀ e ∈ ρ 4, ∀ s ∈ ρ 5, e = ∅ → ZFSet.pair e s ∈ q → s = ∅) ∧
        (∀ k ∈ ρ 4, ∀ k' ∈ ρ 4, ∀ s ∈ ρ 5, ∀ t ∈ ρ 5, k' = insert k k →
          ZFSet.pair k s ∈ q → ZFSet.pair k' t ∈ q → ∃ n ∈ ρ 4, ∃ z ∈ ρ 6,
            ZFSet.pair k n ∈ ρ 0 ∧ z = ZFSet.pair s n ∧ ZFSet.pair z t ∈ ρ 7) ∧
        ∀ k ∈ ρ 4, ∀ s ∈ ρ 5, ZFSet.pair k s ∈ q → s ⊆ x) ∧
        ∀ u ∈ ρ 8, u ⊆ x → u ∈ ρ 1) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 (((PureDelta0.ball 6 (PureDelta0.ball 8
        ((PureDelta0.isEmpty 1).imp ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.isEmpty 0))))).and
        ((PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 9 (PureDelta0.ball 10
          ((PureDelta0.isSucc 3 2).imp ((PureDelta0.pair_mem 3 1 5).imp
            ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.bex 10 (PureDelta0.bex 13
              ((PureDelta0.pair_mem 5 1 8).and ((PureDelta0.isPair 3 1 0).and
                (PureDelta0.pair_mem 0 2 15)))))))))))).and
        (PureDelta0.ball 6 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.subset 0 2)))))).and
        (PureDelta0.ball 10 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 4)))))
    exact (h.toDefinable2 (M := M) [funsIn M ZFSet.omega N, cantorRealsIn M, ZFSet.omega, N,
      ZFSet.prod N ZFSet.omega, S, rndBinSeqs]
      (by simp [funsIn_mem hw hN, cantorRealsIn_mem, hw, hN, prod_mem hN hw, hS,
        rndBinSeqs_mem])).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨ZFSet.pairSep P (omegaFunsIn M) 𝒦, pairSep_mem hP omegaFunsIn_mem h𝒦,
    fun f hf T hT ↦ ?_⟩
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨f', -, T', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨f, hf, T, hT, rfl, h⟩

/-- Every function of the model gives a path in the model. -/
private theorem exists_run {N S f : ZFSet.{u}} (hN : N ∈ M) (hS : S ∈ M) (hNB : N ⊆ rndBinSeqs)
    (h0 : ∅ ∈ N) (hSf : ZFSet.IsFunc (ZFSet.prod N ZFSet.omega) N S)
    (hinc : ∀ s ∈ N, ∀ k : ℕ, s ⊆ apply S (ZFSet.pair s (zfNat k)) ∧
      s ≠ apply S (ZFSet.pair s (zfNat k))) (hf : f ∈ omegaFunsIn M) :
    ∃ q ∈ funsIn M ZFSet.omega N, ∃ x ∈ cantorRealsIn M, Run N S f q x := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨hfM, hff⟩ := mem_omegaFunsIn.mp hf
  let R (k s t : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod N ZFSet.omega,
    ZFSet.pair k n ∈ f ∧ z = ZFSet.pair s n ∧ ZFSet.pair z t ∈ S
  have hR : Definable3 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 3, ∃ z ∈ ρ 4,
        ZFSet.pair (ρ 0) n ∈ ρ 5 ∧ z = ZFSet.pair (ρ 1) n ∧ ZFSet.pair z (ρ 2) ∈ ρ 6) :=
      PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 1 7).and
        ((PureDelta0.isPair 3 1 0).and (PureDelta0.pair_mem 0 4 8))))
    exact (h.toDefinable3 (M := M) [ZFSet.omega, ZFSet.prod N ZFSet.omega, f, S]
      (by simp [hw, prod_mem hN hw, hfM, hS])).of_iff fun _ _ ↦ Iff.rfl
  have hRe {k s t : ZFSet.{u}} (h : R k s t) : t = apply S (ZFSet.pair s (apply f k)) := by
    obtain ⟨n, -, z, -, hn, rfl, hz⟩ := h
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) hn,
      apply_eq_of_mem (isFunction_of_isFunc hSf) hz]
  obtain ⟨q, hq, hqf, hq0, hqs⟩ := exists_sequence_of_definable hN h0 hR fun k hk s hs ↦ by
    have hz := ZFSet.pair_mem_prod.mpr ⟨hs, apply_mem_codomain hff hk⟩
    exact ⟨_, apply_mem_codomain hSf hz, _, apply_mem_codomain hff hk, _, hz,
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hk), rfl,
      pair_apply_mem (isFunction_of_isFunc hSf) ((dom_eq_of_isFunc hSf).symm ▸ hz)⟩
  have hstep (k : ℕ) := hRe (hqs _ (zfNat_mem_omega k))
  obtain ⟨x, hx, hqx⟩ := union_mem_cantorRealsIn hNB hq hqf fun k ↦ by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega k))
    have := hinc _ (apply_mem_codomain hqf (zfNat_mem_omega k)) n
    rw [← hn, ← hstep k] at this
    exact this
  exact ⟨q, (mem_funsIn hw hN).mpr ⟨hq, hqf⟩, x, hx, (run_iff hSf hff hqf).mpr
    ⟨hq0, hstep, hqx⟩⟩

/-- A partition of Cantor space into `ℵ₁` closed sets gives a dominating family of size `ℵ₁`. -/
theorem not_closedPartitionIn_of_not_dominatingNumberEqAleph1In
    (hd : ¬ DominatingNumberEqAleph1In M) : ¬ ClosedPartitionIn M := by
  rintro ⟨𝒦, h𝒦, h𝒦1, h𝒦c, h𝒦n, hu⟩
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hW : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hN := large_mem h𝒦
  have hNB : large M 𝒦 ⊆ rndBinSeqs := ZFSet.sep_subset
  have hne : ∃ K, K ∈ 𝒦 := by
    by_contra! h
    exact h𝒦c (((ZFSet.eq_empty 𝒦).mpr h) ▸ isCountableIn_empty)
  have h0 : ∅ ∈ large M 𝒦 := by
    refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    convert h𝒦c
    refine ZFSet.ext fun T ↦ ZFSet.mem_sep.trans (and_iff_left_of_imp fun hT ↦ ?_)
    obtain ⟨x, hx, hxT⟩ := h𝒦n T hT
    exact ⟨x, hx, ZFSet.empty_subset _, hxT⟩
  obtain ⟨S, hS, hSf, hSs⟩ := exists_step h𝒦 hu hne
  obtain ⟨Φ, hΦ, hΦs⟩ := exists_paths h𝒦 hN hS
  -- Only finitely many strings occur at stage `i` of the paths which end in `T`.
  have hfin (T) (hT : T ∈ 𝒦) (i : ℕ) : ∃ A : Set ZFSet.{u}, A.Finite ∧
      ∀ f ∈ omegaFunsIn M, ∀ q ∈ funsIn M ZFSet.omega (large M 𝒦), ∀ x ∈ cantorRealsIn M,
        Run (large M 𝒦) S f q x → InTreeBody x T → apply q (zfNat i) ∈ A := by
    induction i with
    | zero =>
      refine ⟨{∅}, Set.finite_singleton _, fun f hf q hq x _ h _ ↦ ?_⟩
      exact ((run_iff hSf (mem_omegaFunsIn.mp hf).2 ((mem_funsIn hw hN).mp hq).2).mp h).1
    | succ i ih =>
      obtain ⟨A, hA, hAs⟩ := ih
      choose! g hg using fun s hs ↦ (hSs s hs).2 T hT
      refine ⟨⋃ s ∈ A, (fun k ↦ apply S (ZFSet.pair s (zfNat k))) '' Set.Iio (g s),
        hA.biUnion fun s _ ↦ (Set.finite_Iio _).image _, fun f hf q hq x hx h hxT ↦ ?_⟩
      have hff := (mem_omegaFunsIn.mp hf).2
      have hqf := ((mem_funsIn hw hN).mp hq).2
      obtain ⟨-, h1, h2⟩ := (run_iff hSf hff hqf).mp h
      obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega i))
      have h1 := h1 i
      rw [hn] at h1
      exact Set.mem_biUnion (hAs f hf q hq x hx h hxT) ⟨n, hg _ (apply_mem_codomain hqf
        (zfNat_mem_omega i)) n x hx (h1 ▸ h2 (i + 1)) hxT, h1.symm⟩
  have hbound (T) (hT : T ∈ 𝒦) (i : ℕ) : ∃ n : ℕ, ∀ f ∈ omegaFunsIn M,
      ZFSet.pair f T ∈ Φ → apply f (zfNat i) ⊆ zfNat n := by
    obtain ⟨A, hA, hAs⟩ := hfin T hT i
    choose! g hg using fun s hs ↦ (hSs s hs).2 T hT
    obtain ⟨n, hn⟩ := (hA.image g).bddAbove
    refine ⟨n, fun f hf h ↦ ?_⟩
    obtain ⟨q, hq, x, hx, h, hxT⟩ := (hΦs f hf T hT).mp h
    have hff := (mem_omegaFunsIn.mp hf).2
    have hqf := ((mem_funsIn hw hN).mp hq).2
    obtain ⟨-, h1, h2⟩ := (run_iff hSf hff hqf).mp h
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega i))
    have h1 := h1 i
    rw [hm] at h1
    rw [hm, zfNat_subset_iff]
    exact (hg _ (apply_mem_codomain hqf (zfNat_mem_omega i)) m x hx (h1 ▸ h2 (i + 1)) hxT).le.trans
      (hn ⟨_, hAs f hf q hq x hx h hxT, rfl⟩)
  let P (T h : ZFSet.{u}) := ∀ f ∈ omegaFunsIn M, ZFSet.pair f T ∈ Φ →
    ∀ i ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      ZFSet.pair i l ∈ f → ZFSet.pair i n ∈ h → l ⊆ n
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ f ∈ ρ 2, ZFSet.pair f (ρ 0) ∈ ρ 3 →
        ∀ i ∈ ρ 4, ∀ l ∈ ρ 4, ∀ n ∈ ρ 4,
          ZFSet.pair i l ∈ f → ZFSet.pair i n ∈ ρ 1 → l ⊆ n) :=
      PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.ball 5 (PureDelta0.ball 6
        (PureDelta0.ball 7 ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 5).imp
          (PureDelta0.subset 1 0)))))))
    exact (h.toDefinable2 (M := M) [omegaFunsIn M, Φ, ZFSet.omega] (by simp [hW, hΦ, hw])).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨H, hH, hHf, hHs⟩ := exists_selector_of_definable h𝒦 hW hP fun T hT ↦ by
    let Q (i n : ZFSet.{u}) := ∀ f ∈ omegaFunsIn M, ZFSet.pair f T ∈ Φ →
      ∀ l ∈ ZFSet.omega, ZFSet.pair i l ∈ f → l ⊆ n
    have hQ : Definable2 M Q := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ f ∈ ρ 2, ZFSet.pair f (ρ 5) ∈ ρ 3 →
          ∀ l ∈ ρ 4, ZFSet.pair (ρ 0) l ∈ f → l ⊆ ρ 1) :=
        PureDelta0.ball 2 ((PureDelta0.pair_mem 0 6 4).imp (PureDelta0.ball 5
          ((PureDelta0.pair_mem 2 0 1).imp (PureDelta0.subset 0 3))))
      exact (h.toDefinable2 (M := M) [omegaFunsIn M, Φ, ZFSet.omega, T]
        (by simp [hW, hΦ, hw, TransitiveModel.trans h𝒦 hT])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable hw hw hQ fun i hi ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨n, hn⟩ := hbound T hT i
      refine ⟨_, zfNat_mem_omega n, fun f hf hfT l _ hl ↦ ?_⟩
      exact apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hf).2) hl ▸ hn f hf hfT
    refine ⟨h, mem_omegaFunsIn.mpr ⟨hh, hhf⟩, fun f hf hfT i hi l hl n _ hil hin ↦ ?_⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hhf) hin ▸ hhs i hi f hf hfT l hl hil
  refine hd ⟨ran H, ran_mem hH, hasInjectionIn_trans (ran_mem hH) h𝒦 aleph1In_mem
    (hasInjectionIn_ran_of_func h𝒦 hH hHf) h𝒦1, fun h hh ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨T, hT⟩ := mem_ran.mp hh
    exact (ZFSet.pair_mem_prod.mp (hHf.1 hT)).2
  obtain ⟨q, hq, x, hx, hr⟩ := exists_run hN hS hNB h0 hSf (fun s hs ↦ (hSs s hs).1) hf
  obtain ⟨T, ⟨hT, hxT⟩, -⟩ := hu x hx
  refine ⟨apply H T, mem_ran.mpr ⟨T, pair_apply_mem (isFunction_of_isFunc hHf)
    ((dom_eq_of_isFunc hHf).symm ▸ hT)⟩, ∅, ZFSet.omega_zero, fun i hi _ ↦ ?_⟩
  have hff := (mem_omegaFunsIn.mp hf).2
  have hhf := (mem_omegaFunsIn.mp (apply_mem_codomain hHf hT)).2
  exact hHs T hT f hf ((hΦs f hf T hT).mpr ⟨q, hq, x, hx, hr, hxT⟩) i hi _
    (apply_mem_codomain hff hi) _ (apply_mem_codomain hhf hi)
    (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi))
    (pair_apply_mem (isFunction_of_isFunc hhf) ((dom_eq_of_isFunc hhf).symm ▸ hi))

end TopologyByExample.Forcing
