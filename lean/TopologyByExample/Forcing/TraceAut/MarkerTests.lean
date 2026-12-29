/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.TraceAut.Markers
import TopologyByExample.Forcing.CantorSpace.Category

/-!
# Dense requirements for markers

On a test set not almost covered on one side there must be arbitrarily
late counterexamples to inclusion in the interpolant on that side.
After any initial word of length `k`, choose a position `n` outside
all the first `k` sets. Fill with zeros up to that position to prevent
any further marker protecting it, and set the desired bit there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s n m b c P e Q f : ZFSet.{u}}

/-- A position carrying bit `c`, unprotected on the first side, if needed. -/
def Test (P e Q f b m c z : ZFSet.{u}) : Prop :=
  (∃ p ∈ P, AlmostSubset b p) ∨ ∃ n ∈ b, m ∈ n ∧ ZFSet.pair n c ∈ z ∧ ¬ Protected P e Q f z n

private theorem pad (hs : s ∈ rndBinSeqs) (hn : n ∈ ZFSet.omega) (hl : dom s ∈ n)
    (hc : c ∈ zfNat 2) : ∃ t ∈ rndBinSeqs, s ⊆ t ∧ ZFSet.pair n c ∈ t ∧
      ∀ k ∈ n, k ∉ dom s → ZFSet.pair k (zfNat 0) ∈ t := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, ht, hst, hd, hfill⟩ := extend_const_mem_rndBinSeqs hs
    (zfNat_mem_iff.mpr zero_lt_two) j
  obtain ⟨l, -, htf⟩ := mem_finSeqs.mp ht
  rw [dom_eq_of_isFunc htf] at hd
  have hu := isFunc_restrict_of_subset htf hd
  have hr := extend_mem_rndBinSeqs (mem_finSeqs.mpr ⟨_, zfNat_mem_omega j, hu⟩) hc
  rw [dom_eq_of_isFunc hu] at hr
  refine ⟨_, hr, fun a ha ↦ ZFSet.mem_insert_of_mem _ ?_, ZFSet.mem_insert _ _,
    fun k hk hk' ↦ ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hfill _
      ((dom_eq_of_isFunc htf).symm ▸ hd hk) hk', hk⟩)⟩
  obtain ⟨l, -, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 ha)
  exact pair_mem_restrict.mpr ⟨hst ha, (isOrdinal_omega.mem (zfNat_mem_omega j)).isTransitive
    _ hl ((dom_eq_of_isFunc hsf).symm ▸ hx)⟩

private theorem length_mem_omega (hs : s ∈ rndBinSeqs) : dom s ∈ ZFSet.omega := by
  obtain ⟨l, hl, hf⟩ := mem_finSeqs.mp hs
  rwa [dom_eq_of_isFunc hf]

/-- A finite word can always be extended to place a marker after a given cutoff. -/
theorem exists_late_marker (hs : s ∈ rndBinSeqs) (hm : m ∈ ZFSet.omega) :
    ∃ t ∈ rndBinSeqs, s ⊆ t ∧ ∃ n ∈ ZFSet.omega, m ∈ n ∧ ZFSet.pair n (zfNat 1) ∈ t := by
  obtain ⟨M, hM, hb⟩ := omega_max hm (length_mem_omega hs)
  obtain ⟨n, hn, hMn⟩ := isInfinite_omega.2 M hM
  obtain ⟨hmn, hsn⟩ := hb _ hn hMn
  obtain ⟨t, ht, hst, h1, -⟩ := pad hs hn hsn (zfNat_mem_iff.mpr one_lt_two)
  exact ⟨_, ht, hst, n, hn, hmn, h1⟩

/-- From every initial word one can ensure this test by extending the word. -/
theorem Side.test (h : Side P e) (hb : b ⊆ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hc : c ∈ zfNat 2) (Q f : ZFSet.{u}) (hs : s ∈ rndBinSeqs) :
    ∃ t ∈ rndBinSeqs, s ⊆ t ∧ ∀ z ∈ cantorRealsIn V, t ⊆ z → Test P e Q f b m c z := by
  by_cases hy : ∃ p ∈ P, AlmostSubset b p
  · exact ⟨s, hs, subset_rfl, fun _ _ _ ↦ .inl hy⟩
  have hl := length_mem_omega hs
  obtain ⟨r, hr, M, hM, ha⟩ := h.collect hl
  obtain ⟨J, hJ, hj⟩ := omega_max hm hM
  obtain ⟨K, hK, hk⟩ := omega_max hJ hl
  obtain ⟨n, hn, hKn, hnr⟩ : ∃ n ∈ b, K ∈ n ∧ n ∉ r := by
    by_contra! hno
    exact hy ⟨r, hr, K, hK, hno⟩
  have hnω := hb hn
  obtain ⟨hJn, hln⟩ := hk _ hnω hKn
  obtain ⟨hmn, hMn⟩ := hj _ hnω hJn
  obtain ⟨t, ht, hst, hc', h0⟩ := pad hs hnω hln hc
  refine ⟨_, ht, hst, fun z hz htz ↦ .inr ⟨n, hn, hmn, htz hc', ?_⟩⟩
  rintro ⟨k, hkn, h1, ⟨p, hp, he, hnp⟩, -⟩
  have hkl : k ∈ dom s := by
    by_contra hno
    exact zfNat_zero_ne_zfNat_one
      ((isFunction_of_isFunc (mem_cantorRealsIn.mp hz).2).2 _ _ _ (htz (h0 k hkn hno)) h1)
  exact hnr (ha _ hnω hMn ⟨p, hp, (isOrdinal_omega.mem hl).isTransitive _ hkl he, hnp⟩)

end TopologyByExample.Forcing.TraceAut
