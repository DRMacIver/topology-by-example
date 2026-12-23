/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinPair.Coherent
public import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.Layer012
import all TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.ValuationGraph

/-!
# Branches of a coherent Souslin tree

A chain of nodes of a Souslin tree which reaches every countable level is generic, in whatever
larger model it is found, provided that it contains all restrictions of its members. If the tree is
coherent, which means that two nodes of one level differ at finitely many places, then two such
branches in a common extension with the same `ω₁` differ at finitely many places. So every cofinal
branch in the extension by a coherent Souslin tree generates the whole extension.

A Souslin tree which is closed under merging two nodes of one level is coherent: if two nodes differ
at infinitely many places then they have uncountably many mergings.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

/-- Two nodes with the same domain differ at finitely many places. -/
@[expose] def Coherent (S : ZFSet.{u}) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, dom x = dom y → Set.Finite {z | z ∈ x ∧ z ∉ y}

/-- A cofinal branch: a chain of nodes with all their restrictions, of every countable length. -/
structure IsBranch (K : Set ZFSet.{u}) [TransitiveModel K] (S : ZFSet.{u}) (b : Set ZFSet.{u}) :
    Prop where
  subset : ∀ s ∈ b, s ∈ S
  chain : ∀ s ∈ b, ∀ t ∈ b, s ⊆ t ∨ t ⊆ s
  down : ∀ s ∈ b, ∀ t ∈ S, t ⊆ s → t ∈ b
  cofinal : ∀ α ∈ aleph1In K, ∃ s ∈ b, α ⊆ dom s

variable {K : Set ZFSet.{u}} [TransitiveModel K] {S A : ZFSet.{u}} {b b' : Set ZFSet.{u}}

/-- An infinite set contains a copy of `ω`. -/
theorem hasInjectionIn_omega_of_not_finite (hA : A ∈ K) (h : ¬ Set.Finite {x | x ∈ A}) :
    HasInjectionIn K ZFSet.omega A := by
  obtain ⟨γ, hγ, ho, f, hf, hb⟩ := exists_hasBijectionIn_ordinal (M := K) hA
  have hs : ZFSet.omega ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ho isOrdinal_omega with h' | rfl | h'
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h'
      exact (h (CohenSymmetry.finite_out ⟨n, f, hf, hb⟩)).elim
    · exact fun _ h ↦ h
    exact ho.isTransitive _ h'
  exact hasInjectionIn_trans omega_mem hγ hA (hasInjectionIn_of_subset omega_mem hs)
    ⟨f, hf, hb.1⟩

/-- A Souslin tree closed under merging is coherent. -/
theorem coherent_of_merging (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S)
    (hm : ∀ α ∈ aleph1In K, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ K,
      Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ S) : Coherent S := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  intro x hx y hy hxy
  by_contra hinf
  obtain ⟨α, hα, hxb⟩ : ∃ α ∈ aleph1In K, Bin α x := hT.1 x hx
  obtain ⟨β, hβ, hyb⟩ : ∃ α ∈ aleph1In K, Bin α y := hT.1 y hy
  obtain rfl : α = β := hxb.dom_eq.symm.trans (hxy.trans hyb.dom_eq)
  have hαK := ht aleph1In_mem hα
  have hxK := ht hS hx
  have hyK := ht hS hy
  have h2 : zfNat.{u} 2 ∈ K := ht omega_mem (zfNat_mem_omega 2)
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_omega_of_not_finite (sdiff_mem hxK hyK)
    fun h ↦ hinf (h.subset fun z hz ↦ ZFSet.mem_sdiff.mpr hz)
  let Z := ZFSet.sep (fun z ↦ dom z = α) S
  have hZ : Z ∈ K := sep_mem_of_definable (((pureDelta0_dom_eq 0 1).toDefinable1 (M := K) [α]
    (by simp [hαK])).of_iff fun _ _ ↦ Iff.rfl) hS
  obtain ⟨j, hj, hji⟩ : IsCountableIn K Z := by
    refine hT.2.2.2.2.2 Z hZ ZFSet.sep_subset fun s hs t ht' hne h ↦ hne ?_
    obtain ⟨hs, hsd⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht', htd⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨σ, -, hs⟩ : ∃ α ∈ aleph1In K, Bin α s := hT.1 s hs
    obtain ⟨τ, -, ht'⟩ : ∃ α ∈ aleph1In K, Bin α t := hT.1 t ht'
    have hsb := hs
    have htb := ht'
    rw [hsb.dom_eq.symm.trans hsd] at hsb
    rw [htb.dom_eq.symm.trans htd] at htb
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ h hz, fun hz ↦ ?_⟩
    obtain ⟨ξ, hξ, b, -, rfl⟩ := htb.cases hz
    exact hsb.mem_of_subset htb h hξ hz
  let B := ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ w ∈ Z, ZFSet.pair n p ∈ i ∧
    ZFSet.pair w n ∈ j ∧ p ∉ w) (x \ y)
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const ht omega_mem
    (DefinablePred.bex_const ht hZ ((Delta0Pred.pair_mem_const ht hn hi 1 2).toDefinable.and
      ((Delta0Pred.pair_mem_const ht hn hj 0 1).toDefinable.and
        (DefinablePred.mem hn 2 0).not)))).of_iff fun _ _ ↦ Iff.rfl) (sdiff_mem hxK hyK)
  let C := ZFSet.sep (fun p ↦ ∃ ξ ∈ α, ∃ b ∈ zfNat.{u} 2, ∃ c ∈ zfNat.{u} 2,
    p = ZFSet.pair ξ b ∧ ZFSet.pair ξ c ∈ B) y
  have hC : C ∈ K := sep_mem_of_definable ((Delta0Pred.bex_const ht hαK (Delta0Pred.bex_const ht h2
    (Delta0Pred.bex_const ht h2 ((Delta0Pred.isPair ht hn 2 1 3).and
      (Delta0Pred.pair_mem_const ht hn hB 2 0))))).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hyK
  have hBx {p} (h : p ∈ B) : p ∈ x ∧ p ∉ y := ZFSet.mem_sdiff.mp (ZFSet.mem_sep.mp h).1
  have hzm (p) : p ∈ B ∪ (y \ C) ↔ p ∈ B ∨ p ∈ y ∧ p ∉ C := by
    rw [ZFSet.mem_union, ZFSet.mem_sdiff]
  have hzx : B ∪ (y \ C) ⊆ x ∪ y := fun p hp ↦ ZFSet.mem_union.mpr
    (((hzm p).mp hp).imp (fun h ↦ (hBx h).1) (·.1))
  have hzb : Bin α (B ∪ (y \ C)) := by
    refine Bin.mk (fun p hp ↦ ?_) (fun ξ hξ ↦ ?_) fun ξ b c hb hc ↦ ?_
    · rcases ZFSet.mem_union.mp (hzx hp) with h | h
      exacts [hxb.cases h, hyb.cases h]
    · obtain ⟨b, hb⟩ := hyb.total hξ
      by_cases h : ZFSet.pair ξ b ∈ C
      · obtain ⟨-, η, -, b', -, c, -, he, hc⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨c, (hzm _).mpr (.inl hc)⟩
      exact ⟨b, (hzm _).mpr (.inr ⟨hb, h⟩)⟩
    have aux {b c} (hb : ZFSet.pair ξ b ∈ B) (hc : ZFSet.pair ξ c ∈ y) : ZFSet.pair ξ c ∈ C :=
      ZFSet.mem_sep.mpr ⟨hc, ξ, hyb.idx hc, c, hyb.digit hc, b, hxb.digit (hBx hb).1, rfl, hb⟩
    rcases (hzm _).mp hb with hb | ⟨hb, hb'⟩ <;> rcases (hzm _).mp hc with hc | ⟨hc, hc'⟩
    · exact hxb.uniq (hBx hb).1 (hBx hc).1
    · exact (hc' (aux hb hc)).elim
    · exact (hb' (aux hc hb)).elim
    exact hyb.uniq hb hc
  have hz := hm α hα x hx y hy _ (union_mem hB (sdiff_mem hyK hC)) hxb hyb hzb hzx
  have hzZ : B ∪ (y \ C) ∈ Z := ZFSet.mem_sep.mpr ⟨hz, hzb.dom_eq⟩
  obtain ⟨n, hzn, -⟩ := hji.1.2 _ hzZ
  have hnw := (ZFSet.pair_mem_prod.mp (hji.1.1 hzn)).2
  obtain ⟨p, hnp, -⟩ := hii.1.2 n hnw
  have hp := (ZFSet.pair_mem_prod.mp (hii.1.1 hnp)).2
  have hpB : p ∉ B := fun h ↦ by
    obtain ⟨-, m, hm, w, hw, hmp, hwm, hpw⟩ := ZFSet.mem_sep.mp h
    obtain rfl := hii.2 m hm n hnw p hp hmp hnp
    obtain rfl := hji.2 w hw _ hzZ m hm hwm hzn
    exact hpw ((hzm p).mpr (.inl h))
  by_cases h : p ∈ B ∪ (y \ C)
  · exact ((hzm p).mp h).elim hpB fun h ↦ (ZFSet.mem_sdiff.mp hp).2 h.1
  exact hpB (ZFSet.mem_sep.mpr ⟨hp, n, hnw, _, hzZ, hnp, hzn, h⟩)

private theorem bin_of_mem {s : ZFSet.{u}} (hT : IsBinarySouslinTreeIn K S)
    (hs : s ∈ S) : Bin (dom s) s := by
  obtain ⟨α, -, h⟩ := hT.1 s hs
  exact (dom_eq_of_isFunc h).symm ▸ h

section

variable (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S)
include hT

/-- **Cofinal branches of a Souslin tree are generic.** -/
theorem IsBranch.isGeneric (hb : IsBranch K S b) : IsGeneric (b3SouslinTreePoset S hS hT) b := by
  have hle := @b3SouslinTreePoset_le_iff K _ S hS hT
  have hz : (∅ : ZFSet.{u}) ∈ aleph1In K := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨⟨hb.subset, ?_, fun p q hp hq h ↦ hb.down p hp q hq (hle.mp h).2.2, fun p q hp hq ↦ ?_⟩,
    fun D hD hd ↦ ?_⟩
  · obtain ⟨s, hs, -⟩ := hb.cofinal ∅ hz
    exact hb.down s hs _ (b3_empty_mem_souslin_tree hT) (ZFSet.empty_subset s)
  · have hr {s} (h : s ∈ b) := (b3SouslinTreePoset S hS hT).le_refl s (hb.subset s h)
    rcases hb.chain p hp q hq with h | h
    · exact ⟨q, hq, hle.mpr ⟨hb.subset q hq, hb.subset p hp, h⟩, hr hq⟩
    exact ⟨p, hp, hr hp, hle.mpr ⟨hb.subset p hp, hb.subset q hq, h⟩⟩
  obtain ⟨γ, hγ, h⟩ := hT.exists_level hS (P := fun x ↦ ∃ d ∈ D, d ∈ S ∧ d ⊆ x)
    ((DefinablePred.bex_const trans hD ((DefinablePred.mem_const hS 0).and
      (PureDelta0.subset 0 1).toDefinablePred)).of_iff fun _ _ ↦ Iff.rfl)
    (fun y _ z _ hyz ⟨d, hd, hdS, h⟩ ↦ ⟨d, hd, hdS, fun _ hx ↦ hyz (h hx)⟩) fun x hx ↦ by
      obtain ⟨d, hdD, h⟩ := hd x hx
      obtain ⟨hdS, -, h⟩ := hle.mp h
      exact ⟨d, hdS, h, d, hdD, hdS, fun _ h ↦ h⟩
  obtain ⟨s, hs, hγs⟩ := hb.cofinal γ hγ
  obtain ⟨d, hd, hdS, hds⟩ := h s (hb.subset s hs) hγs
  exact ⟨d, hb.down s hs d hdS hds, hd⟩

/-- A generic filter for a Souslin tree is a cofinal branch. -/
theorem isBranch_of_isGeneric (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) :
    IsBranch K S b := by
  have hle := @b3SouslinTreePoset_le_iff K _ S hS hT
  refine ⟨hb.subset, fun s hs t ht ↦ b3_souslin_compat_comparable hS hT (hb.compat hs ht),
    fun s hs t ht h ↦ hb.upward hs ht (hle.mpr ⟨hb.subset hs, ht, h⟩), fun α hα ↦ ?_⟩
  obtain ⟨s, hs, h, -⟩ := hb.meets_definable_denseBelow hb.one_mem (Q := fun s ↦ α ⊆ dom s)
    ((((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).toDefinable1 (M := K) [α]
      (by simp [trans aleph1In_mem hα]))).of_iff fun _ _ ↦ Iff.rfl) fun q hq _ ↦ by
      have ho := isOrdinal_aleph1In (M := K)
      obtain ⟨s, hs, hd, h⟩ := hT.2.2.2.2.1 q hq (α ∪ dom q)
        (union_mem_of_isOrdinal ho hα (hT.isOrdinal_dom hq)) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      exact ⟨s, hs, hle.mpr ⟨hs, hq, h⟩, fun _ h ↦ hd ▸ ZFSet.mem_union.mpr (.inl h)⟩
  exact ⟨s, hs, h⟩

private theorem mem_branch_iff (hb : IsBranch K S b) {B s : ZFSet.{u}}
    (hB : ∀ z, z ∈ B ↔ ∃ t ∈ b, z ∈ t) (hs : s ∈ S) : s ∈ b ↔ s ⊆ B := by
  refine ⟨fun h z hz ↦ (hB z).mpr ⟨s, h, hz⟩, fun h ↦ ?_⟩
  obtain ⟨t, ht, hd⟩ := hb.cofinal _ (hT.isOrdinal_dom hs)
  refine hb.down t ht s hs fun z hz ↦ ?_
  obtain ⟨ξ, hξ, c, -, rfl⟩ := (bin_of_mem hT hs).cases hz
  obtain ⟨c', hc'⟩ := mem_dom.mp (hd hξ)
  obtain ⟨t', ht', hz'⟩ := (hB _).mp (h hz)
  rcases hb.chain t ht t' ht' with h' | h'
  · rwa [(bin_of_mem hT (hb.subset t' ht')).uniq hz' (h' hc')]
  exact h' hz'

/-- Two cofinal branches of a coherent tree in a common model with the same `ω₁` differ at finitely
many places. -/
private theorem finite_diff {N : Set ZFSet.{u}} [TransitiveModel N] (hc : Coherent S)
    (h1 : aleph1In N = aleph1In K) (hb : IsBranch K S b) (hb' : IsBranch K S b')
    {B B' : ZFSet.{u}} (hBN : B ∈ N) (hBN' : B' ∈ N)
    (hB : ∀ z, z ∈ B ↔ ∃ t ∈ b, z ∈ t) (hB' : ∀ z, z ∈ B' ↔ ∃ t ∈ b', z ∈ t) :
    Set.Finite {z | z ∈ B ∧ z ∉ B'} := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  by_contra hinf
  have hd := sdiff_mem hBN hBN'
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_omega_of_not_finite hd
    fun h ↦ hinf (h.subset fun z hz ↦ ZFSet.mem_sdiff.mpr hz)
  have hif := isFunction_of_isFunc hii.1
  have hcase {z} (hz : z ∈ B) : ∃ ξ ∈ aleph1In N, ∃ c ∈ zfNat.{u} 2, z = ZFSet.pair ξ c := by
    obtain ⟨t, ht, hz⟩ := (hB z).mp hz
    obtain ⟨ξ, hξ, c, hc, rfl⟩ := (bin_of_mem hT (hb.subset t ht)).cases hz
    exact ⟨ξ, h1 ▸ isOrdinal_aleph1In.isTransitive _ (hT.isOrdinal_dom (hb.subset t ht)) hξ,
      c, hc, rfl⟩
  have h2 : zfNat.{u} 2 ∈ N := ht omega_mem (zfNat_mem_omega 2)
  obtain ⟨α, hα, hαb⟩ := exists_countable_bound (N := N) omega_mem isCountableIn_omega
    (R := fun n ξ ↦ ∃ c ∈ zfNat.{u} 2, ∃ p ∈ B, p = ZFSet.pair ξ c ∧ ZFSet.pair n p ∈ i)
    ((Delta0Pred.bex_const ht h2 (Delta0Pred.bex_const ht hBN ((Delta0Pred.isPair ht hn 3 1 0).and
      (Delta0Pred.pair_mem_const ht hn hi 2 0)))).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    fun n hn ↦ by
      obtain ⟨p, hp, -⟩ := hii.1.2 n hn
      have hpB := (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hii.1.1 hp)).2).1
      obtain ⟨ξ, hξ, c, hc, rfl⟩ := hcase hpB
      exact ⟨ξ, hξ, c, hc, _, hpB, rfl, hp⟩
  rw [h1] at hα
  obtain ⟨s, hs, hαs⟩ := hb.cofinal α hα
  obtain ⟨s', hs', hαs'⟩ := hb'.cofinal α hα
  have hsS := hb.subset s hs
  have hsS' := hb'.subset s' hs'
  have hcut {t} (h : t ∈ S) (hαt : α ⊆ dom t) :
      restrictBin t α ∈ S ∧ Bin α (restrictBin t α) := by
    refine ⟨?_, restrictBin_isFunc hαt (bin_of_mem hT h)⟩
    by_cases h' : α ∈ dom t
    · exact hT.2.2.1 t h α h'
    have : α = dom t := by
      rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous
        (isOrdinal_aleph1In.mem (hT.isOrdinal_dom h)) with h'' | h'' | h''
      · exact (h' h'').elim
      · exact h''
      exact (ZFSet.mem_irrefl _ (hαt h'')).elim
    rw [this, restrictBin_eq_self (bin_of_mem hT h)]
    exact h
  obtain ⟨hr, hrb⟩ := hcut hsS hαs
  obtain ⟨hr', hrb'⟩ := hcut hsS' hαs'
  have hf := hc _ hr _ hr' (hrb.dom_eq.trans hrb'.dom_eq.symm)
  have hgw {n} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply i n) ∈ i :=
    pair_apply_mem hif ((dom_eq_of_isFunc hii.1).symm ▸ hn)
  have hinj : Set.InjOn (fun n : ℕ ↦ apply i (zfNat.{u} n)) Set.univ := fun m _ n _ he ↦ by
    have hm := hgw (zfNat_mem_omega.{u} m)
    refine zfNat_injective (hii.2 _ (zfNat_mem_omega m) _ (zfNat_mem_omega n) _
      (ZFSet.pair_mem_prod.mp (hii.1.1 hm)).2 hm ?_)
    exact (show apply i (zfNat.{u} m) = apply i (zfNat.{u} n) from he) ▸
      hgw (zfNat_mem_omega.{u} n)
  refine Set.infinite_univ (Set.Finite.of_finite_image (hf.subset ?_) hinj)
  rintro _ ⟨n, -, rfl⟩
  dsimp only
  have hnp := hgw (zfNat_mem_omega.{u} n)
  obtain ⟨hpB, hpB'⟩ := ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hii.1.1 hnp)).2
  obtain ⟨ξ, hξ, c, -, p, -, rfl, hp⟩ := hαb _ (zfNat_mem_omega.{u} n)
  rw [hif.2 _ _ _ hnp hp] at hpB hpB' ⊢
  refine ⟨(mem_cut (bin_of_mem hT hsS)).mpr ⟨?_, hξ⟩, fun h ↦ hpB' ((hB' _).mpr
    ⟨s', hs', ((mem_cut (bin_of_mem hT hsS')).mp h).1⟩)⟩
  obtain ⟨t, ht, hz⟩ := (hB _).mp hpB
  rcases hb.chain s hs t ht with h | h
  · exact (bin_of_mem hT hsS).mem_of_subset (bin_of_mem hT (hb.subset t ht)) h (hαs hξ) hz
  exact h hz

/-- A model containing one of two branches of a coherent tree contains the other one, if
the two branches occur in a common model with the same `ω₁`. -/
theorem IsBranch.sep_mem {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hS : S ∈ N') (hc : Coherent S) (h1 : aleph1In N = aleph1In K)
    (hb : IsBranch K S b) (hb' : IsBranch K S b') {c c' : ZFSet.{u}} (hcN : c ∈ N)
    (hcN' : c' ∈ N) (hcb : ∀ z, z ∈ c ↔ z ∈ b) (hcb' : ∀ z, z ∈ c' ↔ z ∈ b') (hc' : c' ∈ N') :
    c ∈ N' := by
  have hB (z) : z ∈ ZFSet.sUnion c ↔ ∃ t ∈ b, z ∈ t := ZFSet.mem_sUnion.trans
    ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, (hcb t).mp ht, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, (hcb t).mpr ht, h⟩⟩
  have hB' (z) : z ∈ ZFSet.sUnion c' ↔ ∃ t ∈ b', z ∈ t := ZFSet.mem_sUnion.trans
    ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, (hcb' t).mp ht, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, (hcb' t).mpr ht, h⟩⟩
  have hU := sUnion_mem hcN
  have hU' := sUnion_mem hcN'
  have hsub {a : Set ZFSet.{u}} (ha : IsBranch K S a) {z} (h : ∃ t ∈ a, z ∈ t) : z ∈ N' := by
    obtain ⟨t, ht, h⟩ := h
    exact trans (trans hS (ha.subset t ht)) h
  obtain ⟨F, hF, -, hFm⟩ := CohenSymmetry.realise_finite (M := N')
    (finite_diff hT hc h1 hb hb' hU hU' hB hB') fun z hz ↦ hsub hb ((hB z).mp hz.1)
  obtain ⟨F', hF', -, hFm'⟩ := CohenSymmetry.realise_finite (M := N')
    (finite_diff hT hc h1 hb' hb hU' hU hB' hB) fun z hz ↦ hsub hb' ((hB' z).mp hz.1)
  have he : ZFSet.sUnion c = (ZFSet.sUnion c' \ F') ∪ F := by
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sdiff, hFm, hFm']
    change _ ↔ z ∈ _ ∧ ¬ (z ∈ _ ∧ z ∉ _) ∨ z ∈ _ ∧ z ∉ _
    tauto
  have hUN : ZFSet.sUnion c ∈ N' := he ▸ union_mem (sdiff_mem (sUnion_mem hc') hF') hF
  have : c = ZFSet.sep (fun s ↦ s ⊆ ZFSet.sUnion c) S := by
    ext s
    rw [ZFSet.mem_sep, hcb]
    exact ⟨fun h ↦ ⟨hb.subset s h, (mem_branch_iff hT hb hB (hb.subset s h)).mp h⟩,
      fun h ↦ (mem_branch_iff hT hb hB h.1).mpr h.2⟩
  rw [this]
  exact sep_mem_of_definable (((PureDelta0.subset 0 1).toDefinable1 (M := N') [ZFSet.sUnion c]
    fun _ h ↦ List.mem_singleton.mp h ▸ hUN).of_iff fun _ _ ↦ Iff.rfl) hS

end

/-- **Cofinal branches of a coherent Souslin tree generate the whole extension.** -/
theorem extend_subset_of_branch (N : CTM.{u}) (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hc : Coherent S)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    (hb' : IsGeneric (b3SouslinTreePoset S hS hT) b') {c : ZFSet.{u}}
    (hcN : c ∈ (N.extend _ hb).carrier) (hcb : ∀ z, z ∈ c ↔ z ∈ b') :
    (N.extend _ hb).carrier ⊆ (N.extend _ hb').carrier := by
  have hs (a) (ha : IsGeneric (b3SouslinTreePoset S hS hT) a) :
      N.carrier ⊆ (N.extend _ ha).carrier :=
    subset_genericExtension _ ha.one_mem
  refine genericExtension_subset_of_mem _ hb.subset (hs b' hb') ?_
  refine IsBranch.sep_mem hT (hs b' hb' hS) hc
    (ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb)
    (isBranch_of_isGeneric hS hT hb) (isBranch_of_isGeneric hS hT hb')
    (genericSet_mem_genericExtension _ hb.toIsFilter) hcN (fun z ↦ mem_genericSet hb.subset) hcb ?_
  have : c = genericSet _ b' := ZFSet.ext fun z ↦ (hcb z).trans (mem_genericSet hb'.subset).symm
  exact this ▸ genericSet_mem_genericExtension _ hb'.toIsFilter

end TopologyByExample.Forcing.CoherentTree
