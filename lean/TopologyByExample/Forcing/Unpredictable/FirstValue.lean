/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Trees
public import TopologyByExample.Forcing.Unpredictable.Bounded
public import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.System

/-!
# The exchange of two first values for conditions with stems

A subset of `(ω × ω) ∪ ω` codes a finite sequence of natural numbers, its stem, and a set of
natural numbers. The exchange of the numbers `0` and `1` as first values of the stem, together with
an involution of `ω`, gives an involution of `(ω × ω) ∪ ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration DiamondModels TreePoset Runs CanjarIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ψ x y s n i j c d z : ZFSet.{u}}

/-- The exchange of the first values `0` and `1` in pairs, with the relation `ψ` on `ω`. -/
@[expose] noncomputable def onBase (ψ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z w ↦ (∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    z = ZFSet.pair n i ∧ w = ZFSet.pair n j ∧ ZFSet.pair n (ZFSet.pair i j) ∈ exchange) ∨
      ZFSet.pair z w ∈ ψ) base base

theorem onBase_mem (hψ : ψ ∈ V) : onBase ψ ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hr : exchange.{u} ∈ V := exchange_mem
  exact pairSep_mem (by zfdef) base_mem base_mem

/-- The pairs `(0, k)`. -/
@[expose] noncomputable def firsts : ZFSet.{u} := ZFSet.prod {∅} ZFSet.omega

theorem firsts_mem : firsts.{u} ∈ V := prod_mem (singleton_mem (empty_mem V)) omega_mem

theorem mem_firsts : z ∈ firsts ↔ ∃ k ∈ ZFSet.omega, z = ZFSet.pair ∅ k := by
  rw [firsts, ZFSet.mem_prod]
  constructor
  · rintro ⟨a, ha, k, hk, rfl⟩
    exact ⟨k, hk, by rw [ZFSet.mem_singleton.mp ha]⟩
  · rintro ⟨k, hk, rfl⟩
    exact ⟨∅, ZFSet.mem_singleton.mpr rfl, k, hk, rfl⟩

omit [TransitiveModel V] in
private theorem mem_base : z ∈ base ↔ (∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, z = ZFSet.pair n i) ∨
    z ∈ ZFSet.omega := by
  rw [base, ZFSet.mem_union, ZFSet.mem_prod]

section

variable (hψ : IsInvolution ZFSet.omega ψ)

include hψ

theorem pair_mem_onBase : ZFSet.pair (ZFSet.pair n i) z ∈ onBase ψ ↔
    ∃ j, z = ZFSet.pair n j ∧ Tr exchange n i j := by
  rw [onBase, RandomGuess.pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, ⟨n', -, i', -, j, -, h1, rfl, h2⟩ | h⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨j, rfl, h2⟩
    · exact absurd (ZFSet.pair_mem_prod.mp (hψ.sub h)).1 pair_notMem_omega
  · rintro ⟨j, rfl, h⟩
    obtain ⟨hn, hi, hj⟩ := exchange_isLevelwise.sub h
    exact ⟨mem_base.mpr (.inl ⟨n, hn, i, hi, rfl⟩), mem_base.mpr (.inl ⟨n, hn, j, hj, rfl⟩),
      .inl ⟨n, hn, i, hi, j, hj, rfl, rfl, h⟩⟩

theorem number_mem_onBase (hc : c ∈ ZFSet.omega) :
    ZFSet.pair c z ∈ onBase ψ ↔ ZFSet.pair c z ∈ ψ := by
  rw [onBase, RandomGuess.pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, ⟨n, -, i, -, j, -, rfl, -⟩ | h⟩
    exacts [absurd hc pair_notMem_omega, h]
  · intro h
    exact ⟨mem_base.mpr (.inr hc), mem_base.mpr (.inr (ZFSet.pair_mem_prod.mp (hψ.sub h)).2),
      .inr h⟩

theorem onBase_isInvolution : IsInvolution base (onBase ψ) where
  sub z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  total z hz := by
    rcases mem_base.mp hz with ⟨n, hn, i, hi, rfl⟩ | hz
    · obtain ⟨j, hj⟩ := exchange_isLevelwise.total n hn i hi
      exact ⟨_, (pair_mem_onBase hψ).mpr ⟨j, rfl, hj⟩⟩
    · obtain ⟨w, hw⟩ := hψ.total z hz
      exact ⟨w, (number_mem_onBase hψ hz).mpr hw⟩
  unique {z w w'} h h' := by
    rcases mem_base.mp (RandomGuess.pair_mem_pairSep.mp h).1 with ⟨n, hn, i, hi, rfl⟩ | hz
    · obtain ⟨j, rfl, hj⟩ := (pair_mem_onBase hψ).mp h
      obtain ⟨j', rfl, hj'⟩ := (pair_mem_onBase hψ).mp h'
      rw [exchange_isLevelwise.unique hj hj']
    · exact hψ.unique ((number_mem_onBase hψ hz).mp h) ((number_mem_onBase hψ hz).mp h')
  symm {z w} h := by
    rcases mem_base.mp (RandomGuess.pair_mem_pairSep.mp h).1 with ⟨n, hn, i, hi, rfl⟩ | hz
    · obtain ⟨j, rfl, hj⟩ := (pair_mem_onBase hψ).mp h
      exact (pair_mem_onBase hψ).mpr ⟨i, rfl, exchange_isLevelwise.symm hj⟩
    · have h := (number_mem_onBase hψ hz).mp h
      exact (number_mem_onBase hψ (ZFSet.pair_mem_prod.mp (hψ.sub h)).2).mpr (hψ.symm h)

theorem pair_mem_img : ZFSet.pair n j ∈ img base (onBase ψ) x ↔
    ∃ i, ZFSet.pair n i ∈ x ∧ Tr exchange n i j := by
  have h := onBase_isInvolution hψ
  rw [h.mem_img]
  constructor
  · rintro ⟨z, hz, hzw⟩
    obtain ⟨i, rfl, hi⟩ := (pair_mem_onBase hψ).mp (h.symm hzw)
    exact ⟨i, hz, exchange_isLevelwise.symm hi⟩
  · rintro ⟨i, hi, hij⟩
    exact ⟨_, hi, (pair_mem_onBase hψ).mpr ⟨j, rfl, hij⟩⟩

theorem number_mem_img (hdc : ZFSet.pair d c ∈ ψ) : c ∈ img base (onBase ψ) x ↔ d ∈ x :=
  (onBase_isInvolution hψ).mem_img_iff
    ((number_mem_onBase hψ (ZFSet.pair_mem_prod.mp (hψ.sub hdc)).1).mpr hdc)

theorem firsts_closed (h : ZFSet.pair z c ∈ onBase ψ) (hz : z ∈ firsts) : c ∈ firsts := by
  obtain ⟨k, -, rfl⟩ := mem_firsts.mp hz
  obtain ⟨j, rfl, hj⟩ := (pair_mem_onBase hψ).mp h
  exact mem_firsts.mpr ⟨j, (exchange_isLevelwise.sub hj).2.2, rfl⟩

/-- The stem of the image is the image of the stem. -/
theorem hasStem_img (hs : s ∈ finSeqs ZFSet.omega) (h : HasStem s x) :
    HasStem (turn ZFSet.omega exchange s) (img base (onBase ψ) x) := by
  have hl := exchange_isLevelwise.{u}
  constructor
  · intro z hz
    obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (turn_mem hl hs)
    obtain ⟨n, -, j, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨i, hi, hij⟩ := (mem_turn hl hs).mp hz
    exact (pair_mem_img hψ).mpr ⟨i, h.1 hi, hij⟩
  · intro z hz
    rcases mem_base.mp (ZFSet.mem_sep.mp hz).1 with ⟨n, -, j, -, rfl⟩ | hz
    · obtain ⟨i, hi, hij⟩ := (pair_mem_img hψ).mp hz
      exact .inl ((mem_turn hl hs).mpr ⟨i, h.pair_mem_iff.mp hi, hij⟩)
    · exact .inr hz

end

/-- The pairs in the image, when the first value does not matter. -/
theorem tr_exchange_of_ne (hn : n ≠ ∅) (h : Tr exchange n i j) : i = j := by
  obtain ⟨-, -, -, ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩⟩ := tr_exchange.mp h
  exacts [absurd h hn, absurd h hn, h]

/-- The set with the pair `(0, 0)` as its only element. -/
@[expose] noncomputable def zeroPair : ZFSet.{u} := {ZFSet.pair ∅ ∅}

theorem singleton_mem_finSeqs (hi : i ∈ ZFSet.omega) :
    ({ZFSet.pair ∅ i} : ZFSet.{u}) ∈ finSeqs ZFSet.omega := by
  have hd : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hz
    exact ZFSet.notMem_empty _ hy
  have h : ({ZFSet.pair ∅ i} : ZFSet.{u}) = snoc ∅ i := ZFSet.ext fun z ↦ by
    rw [mem_snoc, hd, or_iff_left (ZFSet.notMem_empty z)]
    exact ZFSet.mem_singleton
  exact h ▸ snoc_mem_finSeqs empty_mem_finSeqs_omega hi

theorem zeroPair_mem_finSeqs : zeroPair.{u} ∈ finSeqs ZFSet.omega :=
  singleton_mem_finSeqs ZFSet.omega_zero

/-- A condition with a stem does not contain both `(0, 0)` and its image. -/
theorem not_img_zeroPair_subset (hψ : IsInvolution ZFSet.omega ψ) (hs : s ∈ finSeqs ZFSet.omega)
    (h : HasStem s x) (h0 : zeroPair ⊆ x) : ¬ img base (onBase ψ) zeroPair ⊆ x := by
  intro h1
  have ha := h.pair_mem_iff.mp (h0 (ZFSet.mem_singleton.mpr rfl))
  have hb := h.pair_mem_iff.mp (h1 ((pair_mem_img hψ).mpr ⟨∅, ZFSet.mem_singleton.mpr rfl,
    tr_exchange.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero, zfNat_mem_omega 1,
      .inl ⟨rfl, rfl, rfl⟩⟩⟩))
  obtain ⟨m, -, hm⟩ := mem_finSeqs.mp hs
  exact empty_ne_zfNat_one ((isFunction_of_isFunc hm).2 _ _ _ ha hb)

/-- If two comparable conditions with stems have a first value, then it is the same. -/
theorem firsts_mem_iff {t : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega) (h : HasStem s x)
    (hyx : y ⊆ x) (hy : ∃ z ∈ y, z ∈ firsts) (ht : t ∈ x) (htf : t ∈ firsts) : t ∈ y := by
  obtain ⟨z, hz, hzf⟩ := hy
  obtain ⟨k, -, rfl⟩ := mem_firsts.mp hzf
  obtain ⟨j, -, rfl⟩ := mem_firsts.mp htf
  obtain ⟨m, -, hm⟩ := mem_finSeqs.mp hs
  rwa [(isFunction_of_isFunc hm).2 _ _ _ (h.pair_mem_iff.mp ht) (h.pair_mem_iff.mp (hyx hz))]

/-- The identity of `ω`. -/
@[expose] noncomputable def idω : ZFSet.{u} := ZFSet.pairSep (· = ·) ZFSet.omega ZFSet.omega

theorem idω_mem : idω.{u} ∈ V := pairSep_mem (by zfdef) omega_mem omega_mem

omit [TransitiveModel V] in
theorem mem_idω : ZFSet.pair c d ∈ idω ↔ c ∈ ZFSet.omega ∧ c = d := by
  rw [idω, RandomGuess.pair_mem_pairSep]
  exact ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, h.2 ▸ h.1, h.2⟩⟩

theorem idω_isInvolution : IsInvolution ZFSet.omega idω.{u} where
  sub z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  total z hz := ⟨z, mem_idω.mpr ⟨hz, rfl⟩⟩
  unique h h' := (mem_idω.mp h).2.symm.trans (mem_idω.mp h').2
  symm h := by
    obtain ⟨h1, rfl⟩ := mem_idω.mp h
    exact h

end TopologyByExample.Forcing.Unpredictable
