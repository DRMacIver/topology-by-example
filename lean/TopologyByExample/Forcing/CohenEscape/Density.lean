/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.CohenEscape.Witnesses
public import TopologyByExample.Forcing.Cohen.Gaps
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Escaping at a single stage

A rule which offers some value at every input admits successful tests
below each condition of the generic filter. Genericity then gives a
successful test inside the filter for every threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
  {π ξ R X F H a N n r v q g : ZFSet.{u}}

private theorem written_iff
    (hi : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π)
    (hn : n ∈ ZFSet.omega) (hr : r ∈ ZFSet.omega) :
    Written ZFSet.omega π ξ n r v q ↔ Bit q ξ (apply π (ZFSet.pair n r)) v := by
  have h := ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩
  constructor
  · rintro ⟨j, _, he, hb⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hi.1) he]
    exact hb
  exact fun hb ↦ ⟨_, apply_mem_codomain hi.1 h, pair_apply_mem_of_isFunc hi.1 h, hb⟩

private theorem extend_test (hG : IsGeneric (Add M) G)
    (hR : Reading M G (records M) R F) (hX : Reading M G (aleph1In M) X H)
    (hi : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π)
    (hξ : ξ ∈ aleph2In M) (ha : a ∈ aleph1In M) (hN : N ∈ ZFSet.omega)
    (hf : ξ ∉ support F)
    (hh : ∀ i ∈ a, ∀ p ∈ apply H i, ∀ m b, ¬Bit p ξ m b)
    (ht : ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Offers R X a n k) :
    ∀ p ∈ G, ∃ q ∈ (CohenSymmetry.Add M).P, (CohenSymmetry.Add M).Le q p ∧
      Success ZFSet.omega (zfNat 0) (zfNat 1) (observations M) F H a N π ξ q := by
  intro p hp
  obtain ⟨n, hn, hlate, hfree⟩ := free_column (hG.subset hp) hi hN ξ
  obtain ⟨k, hk, s, hs, hsa, hsx, hd⟩ := ht n hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  have hu := observation_mem ha hs hsa
  obtain ⟨r, hr, hrp, hrfree, hseen⟩ :=
    combine hG hR hX ha (record_mem ha hn hk hu) hd hs hsa hsx hf hh hp hfree
  obtain ⟨q, hq, hqr, hzero, hone⟩ :=
    rnd_cohen_extend_gap aleph2In_mem hξ hi hr hn hrfree m
  have hsub := ((cohenPoset_le_iff aleph2In_mem).mp hqr).2.2
  obtain ⟨hrec, hbits⟩ := hseen q hsub
  have hl := zfNat_mem_omega.{u} (m + 1)
  refine ⟨q, hq, (cohenPoset_le_iff aleph2In_mem).mpr
    ⟨hq, hG.subset hp, fun _ h ↦ hsub (hrp h)⟩, n, hn, hlate, _, hk, s, hu, hsa, hrec, hbits,
    _, hl, zfNat_mem_iff.mpr (Nat.lt_succ_self m), (written_iff hi hn hl).mpr hone, ?_⟩
  intro r hr
  have hw := isOrdinal_omega.isTransitive _ hl hr
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hw
  exact (written_iff hi hn hw).mpr (hzero i (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hr)))

/-- If the reserved coordinate is absent from the supports of the rule and
all branch bits below this stage, its gap function escapes the offered bounds. -/
theorem escape_at (hG : IsGeneric (Add M) G)
    (hR : Reading M G (records M) R F) (hX : Reading M G (aleph1In M) X H)
    (hπ : π ∈ M) (hi : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega π)
    (hξ : ξ ∈ aleph2In M) (ha : a ∈ aleph1In M)
    (hf : ξ ∉ support F)
    (hh : ∀ i ∈ a, ∀ p ∈ apply H i, ∀ m b, ¬Bit p ξ m b)
    (hg : ∀ n ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ∀ p ∈ G,
      Bit p ξ (apply π (ZFSet.pair n l)) (zfNat 1) →
      (∀ r ∈ l, Bit p ξ (apply π (ZFSet.pair n r)) (zfNat 0)) → apply g n = l)
    (ht : ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Offers R X a n k) :
    ∀ N ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, n ∉ N ∧
      ∃ k ∈ ZFSet.omega, Offers R X a n k ∧ k ∈ apply g n := by
  intro N hN
  have hd := success_definable (finSubsetsIn_mem aleph1In_mem) hR.mem hX.mem
    (trans aleph1In_mem ha) (trans omega_mem hN) hπ (trans aleph2In_mem hξ)
  obtain ⟨q, hq, n, hn, hlate, k, hk, s, hs, hsa, hrec, hbits, l, hl, hkl, ho, hz⟩ :=
    IsGeneric.meets_of_refinements hG hd (extend_test hG hR hX hi hξ ha hN hf hh ht)
  have he := hg n hn l hl q hq ((written_iff hi hn hl).mp ho) fun r hr ↦
    (written_iff hi hn (isOrdinal_omega.isTransitive _ hl hr)).mp (hz r hr)
  refine ⟨n, hn, hlate, k, hk, ⟨s, IsFiniteIn.finite
    ((mem_finSubsetsIn aleph1In_mem).mp hs).2.2, hsa, ?_,
    hR.holds hG (record_mem ha hn hk hs) hq hrec⟩, he.symm ▸ hkl⟩
  exact fun i h ↦ hX.holds hG (isOrdinal_aleph1In.isTransitive _ ha (hsa h)) hq (hbits i h)

end TopologyByExample.Forcing.CohenEscape
