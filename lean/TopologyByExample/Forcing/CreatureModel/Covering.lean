/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Nodes
import TopologyByExample.Forcing.PartitionForcing.Width
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.ProperPreservation.Decided
import all TopologyByExample.Forcing.Miller.Uniformity
import all TopologyByExample.Forcing.ProperPreservation.Category

/-!
# Families avoiding slaloms and coverings of Cantor space

Suppose that `ω₁` functions avoid all slaloms with one element in each section. Then each function
from `ω` to `ω` is eventually different from one of them. The points of Cantor space which code a
partial function eventually different from a given function form a meagre set, and so Cantor space
is covered by `ℵ₁` closed nowhere dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing ProperPreservation CreatureQSet MillerUniformity

/-- The sequence `s` describes the value `a` at the place `j`: in the part of `s` with number `j`,
the first value different from zero occurs at `a`. -/
private def Hit (c s j a : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j a) k ∈ c → ZFSet.pair k (zfNat 1) ∈ s) ∧
    ∀ i ∈ a, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j i) k ∈ c → ZFSet.pair k ∅ ∈ s

/-- The sequences which describe no value of the function with index `l` from `m` on. -/
private noncomputable def missTree (c x l m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∀ j ∈ ZFSet.omega.{u}, m ⊆ j → ∀ a ∈ ZFSet.omega.{u},
    ZFSet.pair l (ZFSet.pair j a) ∈ x → ¬ Hit c s j a) rndBinSeqs

private theorem isNowhereDense_missTree {c x l : ZFSet.{u}}
    (hc : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega c) (m : ℕ)
    (hx : ∀ j : ℕ, ∃ a : ℕ, ZFSet.pair l (ZFSet.pair (zfNat j) (zfNat a)) ∈ x) :
    IsNowhereDenseTree (missTree c x l (zfNat m)) := by
  classical
  refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
  have he (j i : ℕ) : ∃ k : ℕ, ZFSet.pair (ZFSet.pair (zfNat j) (zfNat i)) (zfNat k) ∈ c := by
    obtain ⟨k, hk, -⟩ := hc.1.2 _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega i⟩)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hc.1.1 hk)).2
    exact ⟨k, hk⟩
  choose e he using he
  have heq {j i : ℕ} {k : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair (zfNat j) (zfNat i)) k ∈ c) :
      k = zfNat (e j i) := (isFunction_of_isFunc hc.1).2 _ _ _ h (he j i)
  have hinj {j i j' i' : ℕ} (h : e j i = e j' i') : j = j' ∧ i = i' := by
    have h' := hc.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega i⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j', zfNat_mem_omega i'⟩) _ (zfNat_mem_omega _)
      (he j i) (h ▸ he j' i')
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h'
    exact ⟨zfNat_injective h₁, zfNat_injective h₂⟩
  obtain ⟨n₀, hd⟩ := seq_dom hs
  have hsf := hd ▸ seq_isFunc hs
  -- Take a part of `ω` which is disjoint from the domain of `s`.
  obtain ⟨j, hmj, hj⟩ : ∃ j, m ≤ j ∧ ∀ i, n₀ ≤ e j i := by
    have hfin : {j | ∃ i, e j i < n₀}.Finite := by
      refine ((Set.finite_Iio n₀).preimage (f := fun z : ℕ × ℕ ↦ e z.1 z.2)
        (fun z _ z' _ h ↦ Prod.ext (hinj h).1 (hinj h).2)).image Prod.fst |>.subset ?_
      rintro j ⟨i, hi⟩
      exact ⟨(j, i), hi, rfl⟩
    obtain ⟨n, hn⟩ := hfin.bddAbove
    refine ⟨max m (n + 1), le_max_left _ _, fun i ↦ ?_⟩
    by_contra hlt
    have := hn (show max m (n + 1) ∈ {j | ∃ i, e j i < n₀} from ⟨i, by omega⟩)
    omega
  obtain ⟨a, ha⟩ := hx j
  have hbit (i : ℕ) : ∃ b < 2, i < n₀ → ZFSet.pair (zfNat.{u} i) (zfNat b) ∈ s := by
    by_cases hi : i < n₀
    · obtain ⟨v, hv, -⟩ := hsf.2 _ (zfNat_mem_iff.mpr hi)
      obtain ⟨b, hb, rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hsf.1 hv)).2
      exact ⟨b, hb, fun _ ↦ hv⟩
    · exact ⟨0, by omega, fun h ↦ (hi h).elim⟩
  choose b hb2 hb using hbit
  let g (i : ℕ) : ℕ := if i < n₀ then b i else if i = e j a then 1 else 0
  have hg (i) : g i < 2 := by
    by_cases h : i < n₀
    · simpa [g, h] using hb2 i
    · simp only [g, h, ite_false]
      split <;> decide
  obtain ⟨n, hn⟩ := ((Set.finite_Iic a).image (e j)).bddAbove
  obtain ⟨t, ht, -, hti⟩ := exists_seq.{u} (max n₀ (n + 1)) g hg
  have hlt {i : ℕ} (hi : i ≤ a) : e j i < max n₀ (n + 1) := by
    have := hn ⟨i, hi, rfl⟩
    omega
  refine ⟨t, ht, fun z hz ↦ ?_, fun hT ↦ (ZFSet.mem_sep.mp hT).2 _ (zfNat_mem_omega j)
    (zfNat_subset_iff.mpr hmj) _ (zfNat_mem_omega a) ha ⟨fun k _ hk ↦ ?_, fun i hi k _ hk ↦ ?_⟩⟩
  · obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact (hti _).mpr ⟨i, by omega, by simp [g, hi', seq_unique hs hz (hb i hi')]⟩
  · obtain rfl := heq hk
    exact (hti _).mpr ⟨_, hlt le_rfl, by simp [g, not_lt.mpr (hj a)]⟩
  · obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain rfl := heq hk
    refine (hti _).mpr ⟨_, hlt hi'.le, ?_⟩
    have hne : e j i ≠ e j a := fun h ↦ hi'.ne (hinj h).2
    simp [g, not_lt.mpr (hj i), hne, zfNat]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s : ℕ → ℕ} {x : ZFSet.{u}}

/-- **Coverings from families avoiding slaloms.** If a sequence of length `ω₁` of functions avoids
the slaloms with one element in each section, then `cov(ℳ) = ℵ₁`. -/
theorem _root_.TopologyByExample.Forcing.CreatureQSet.Avoiding.meagreCoveringEqAleph1In
    (h : CreatureQSet.Avoiding V s x) (hs : ∀ n, 1 ≤ s n) (hxV : x ∈ V)
    (hx : ∀ l ∈ aleph1In V, ∀ j : ℕ, ∃ a : ℕ,
      ZFSet.pair l (ZFSet.pair (zfNat j) (zfNat a)) ∈ x) : MeagreCoveringEqAleph1In V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hPB := powersetIn_mem hB
  obtain ⟨c, hcV, hc⟩ := hasInjectionIn_omega_prod_omega (M := V)
  have hI := prod_mem h1 hω
  let R (T z : ZFSet.{u}) := ∃ l ∈ aleph1In V, ∃ m ∈ ZFSet.omega.{u}, z = ZFSet.pair l m ∧
    ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ ∀ j ∈ ZFSet.omega.{u}, m ⊆ j → ∀ a ∈ ZFSet.omega.{u},
      ZFSet.pair l (ZFSet.pair j a) ∈ x → ¬ Hit c t j a
  have hR : Definable2 V R := by unfold R Hit; zfdef
  let ℱ := ZFSet.sep (fun T ↦ ∃ z ∈ ZFSet.prod (aleph1In V) ZFSet.omega, R T z)
    (powersetIn V rndBinSeqs)
  have hℱ : ℱ ∈ V := sep_mem_of_definable (by zfdef [hR]) hPB
  have hsub {T} (hT : T ∈ ℱ) : T ⊆ rndBinSeqs :=
    ((mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT).1).2
  refine ⟨ℱ, hℱ, ?_, fun T hT ↦ ?_, fun y hy ↦ ?_⟩
  · refine hasInjectionIn_trans hℱ hI h1 (hasInjectionIn_of_determined hℱ hI hR
      (fun T hT ↦ (ZFSet.mem_sep.mp hT).2) fun T hT T' hT' z _ hz hz' ↦ ?_)
      (hasInjectionIn_trans hI (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hI fun z hz ↦ ?_)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    · obtain ⟨l, -, m, -, rfl, h⟩ := hz
      obtain ⟨l', -, m', -, he, h'⟩ := hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.ext fun t ↦ ⟨fun ht ↦ (h' t (hsub hT ht)).mpr ((h t (hsub hT ht)).mp ht),
        fun ht ↦ (h t (hsub hT' ht)).mpr ((h' t (hsub hT' ht)).mp ht)⟩
    · obtain ⟨l, hl, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hl, omega_subset_alephNatIn 1 hm⟩
  · obtain ⟨-, -, l, hl, m, hm, -, h⟩ := (ZFSet.mem_sep.mp hT).2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have : T = missTree c x l (zfNat m) := ZFSet.ext fun t ↦
      ⟨fun ht ↦ ZFSet.mem_sep.mpr ⟨hsub hT ht, (h t (hsub hT ht)).mp ht⟩, fun ht ↦
        (h t (ZFSet.mem_sep.mp ht).1).mpr (ZFSet.mem_sep.mp ht).2⟩
    exact this ▸ isNowhereDense_missTree hc m (hx l hl)
  · obtain ⟨hyV, hyf⟩ := mem_cantorRealsIn.mp hy
    let S := ZFSet.pairSep (Hit c y) ZFSet.omega ZFSet.omega
    have hS : S ∈ V := pairSep_mem (by unfold Hit; zfdef) hω hω
    have hSi {j a} : ZFSet.pair j a ∈ S ↔ j ∈ ZFSet.omega ∧ a ∈ ZFSet.omega ∧ Hit c y j a :=
      Filling.pair_mem_pairSep
    have hlt {j a a' : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (ha' : a' ∈ ZFSet.omega)
        (h : Hit c y j a) (h' : Hit c y j a') : a' ∉ a := fun haa ↦ by
      obtain ⟨k, hk, -⟩ := hc.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hj, ha'⟩)
      have hkω := (ZFSet.pair_mem_prod.mp (hc.1.1 hk)).2
      exact empty_ne_zfNat_one.symm ((isFunction_of_isFunc hyf).2 _ _ _ (h'.1 k hkω hk)
        (h.2 a' haa k hkω hk))
    have hslim : Slim V ZFSet.omega s S := by
      refine ⟨hS, fun z hz ↦ ?_, fun n ↦ le_trans (Set.encard_le_one_iff.mpr ?_)
        (by exact_mod_cast hs n)⟩
      · obtain ⟨j, hj, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩
      · intro a a' ha ha'
        obtain ⟨hj, ha, h⟩ := hSi.mp ha
        obtain ⟨-, ha', h'⟩ := hSi.mp ha'
        rcases (isOrdinal_omega.mem ha).mem_trichotomous (isOrdinal_omega.mem ha') with h₁ | h₁ | h₁
        exacts [(hlt hj ha h' h h₁).elim, h₁, (hlt hj ha' h h' h₁).elim]
    obtain ⟨ξ, hξ, hmiss⟩ := h S hslim
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.mp (hmiss ξ hξ fun _ h ↦ h)
    have hTm : missTree c x ξ (zfNat m) ∈ V := by
      have hξV := trans h1 hξ
      have hmV := trans hω (zfNat_mem_omega.{u} m)
      exact sep_mem_of_definable (by unfold Hit; zfdef) hB
    refine ⟨missTree c x ξ (zfNat m), ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr
      ⟨hTm, ZFSet.sep_subset⟩, _, ZFSet.pair_mem_prod.mpr ⟨hξ, zfNat_mem_omega m⟩, ξ, hξ, _,
      zfNat_mem_omega m, rfl, fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩,
      fun t ht hty ↦ ZFSet.mem_sep.mpr ⟨ht, fun j hj hmj a ha hxa hit ↦ ?_⟩⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact hm j (zfNat_subset_iff.mp hmj) a hxa (hSi.mpr ⟨hj, ha,
      fun k hk h ↦ hty (hit.1 k hk h), fun i hi k hk h ↦ hty (hit.2 i hi k hk h)⟩)

end TopologyByExample.Forcing.CreatureModel
