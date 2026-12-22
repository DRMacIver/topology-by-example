/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Offers
public import TopologyByExample.Forcing.CohenEscape.Statement
public import TopologyByExample.Forcing.CohenEscape.Records
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Reading offers in a generic filter

For ccc forcing, ground-model maps into countable sets of conditions
suffice to read membership on a ground domain. A single condition in
the filter can witness both membership of a record and all the branch
bits requested by its finite observation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- Read the part of an extension set in a ground domain by countable sets
of conditions in the ground model. -/
theorem exists_reading (M : CTM.{u}) (P : ForcingPoset M.carrier) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {D X : ZFSet.{u}} (hd : D ∈ M.carrier)
    (hx : X ∈ (M.extend P hG).carrier) :
    ∃ F ∈ funsIn M.carrier D (cntSubsetsIn M.carrier P.P),
      ∀ i ∈ D, i ∈ X ↔ ∃ r ∈ apply F i, r ∈ G := by
  obtain ⟨τ, ht, hn, rfl⟩ := hx
  obtain ⟨F, hf, _, hr⟩ := ccc_nice_antichain_map M P hd ht hn
  obtain ⟨hfm, hsub, hfun⟩ := (mem_funsIn hd (antichainsIn_mem P)).mp hf
  refine ⟨F, (mem_funsIn hd (cntSubsetsIn_mem P.P_mem)).mpr ⟨hfm, ?_, hfun⟩,
    fun i hi ↦ hr i hi G hG⟩
  intro z hz
  obtain ⟨i, hi, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  obtain ⟨ham, ha⟩ := (mem_antichainsIn P).mp hA
  exact ZFSet.pair_mem_prod.mpr ⟨hi, (mem_cntSubsetsIn P.P_mem).mpr ⟨ham, ha.1, hccc A ham ha⟩⟩

/-- A finite positive test succeeds in the extension exactly when a condition
in the generic filter witnesses an offer for its two readings. -/
theorem offers_iff {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {G : Set ZFSet.{u}} {F H R X a m k : ZFSet.{u}} (hG : IsGeneric P G)
    (hf : ∀ d ∈ CohenEscape.records M, d ∈ R ↔ ∃ r ∈ apply F d, r ∈ G)
    (hh : ∀ i ∈ aleph1In M, i ∈ X ↔ ∃ r ∈ apply H i, r ∈ G)
    (ha : a ∈ aleph1In M) (hm : m ∈ ZFSet.omega) (hk : k ∈ ZFSet.omega) :
    CohenEscape.Offers R X a m k ↔ ∃ q ∈ G, Offer P F H a m k q := by
  constructor
  · rintro ⟨s, hs, hsa, hsX, hrec⟩
    have hobs := CohenEscape.observation_mem ha hs hsa
    obtain ⟨r, hr, hrG⟩ := (hf _ (CohenEscape.record_mem ha hm hk hobs)).mp hrec
    have heach : ∀ i ∈ s, ∃ t ∈ G, t ∈ apply H i := by
      intro i hi
      obtain ⟨t, ht, htG⟩ := (hh i (isOrdinal_aleph1In.isTransitive _ ha (hsa hi))).mp (hsX hi)
      exact ⟨t, htG, ht⟩
    obtain ⟨q, hq, hqr, hbits⟩ :=
      b3_filter_finite_lower_bound P hG.toIsFilter aleph1In_mem hobs hrG heach
    refine ⟨q, hq, s, hobs, hsa, ⟨r, hr, hqr⟩, fun i hi ↦ ?_⟩
    obtain ⟨t, _, ht, hqt⟩ := hbits i hi
    exact ⟨t, ht, hqt⟩
  rintro ⟨q, hq, s, hs, hsa, ⟨r, hr, hqr⟩, hbits⟩
  have up {t : ZFSet.{u}} (ht : P.Le q t) : t ∈ G := hG.upward hq ht.mem_right ht
  obtain ⟨_, hsub, hfin⟩ := (mem_b3FinSubsetsIn aleph1In_mem).mp hs
  refine ⟨s, CohenSymmetry.finite_out hfin, hsa, ?_,
    (hf _ (CohenEscape.record_mem ha hm hk hs)).mpr ⟨r, hr, up hqr⟩⟩
  intro i hi
  obtain ⟨t, ht, hqt⟩ := hbits i hi
  exact (hh i (hsub hi)).mpr ⟨t, ht, up hqt⟩

end TopologyByExample.Forcing.RandomEscape
