/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.CountablyClosed

/-!
# Lower bounds of countable chains

The hypothesis on sequences also gives bounds of countable chains
in the model. Enumerate the chain and choose successive lower bounds
in the chain, each below the corresponding term of the enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {p C : ZFSet.{u}}

/-- A countable chain below `p` has a common lower bound below `p`. -/
theorem IsSigmaClosed.chain_bound (hc : IsSigmaClosed M P) (hp : p ∈ P.P)
    (hC : C ∈ M) (hn : IsCountableIn M C) (hs : ∀ q ∈ C, P.Le q p)
    (ht : ∀ q ∈ C, ∀ r ∈ C, P.Le q r ∨ P.Le r q) :
    ∃ t ∈ P.P, P.Le t p ∧ ∀ q ∈ C, P.Le t q := by
  rcases eq_empty_or_nonempty C with rfl | ⟨q₀, hq₀⟩
  · exact ⟨p, hp, .refl hp, fun q hq ↦ (notMem_empty q hq).elim⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hC omega_mem hq₀ hn
  let F (k q t : ZFSet.{u}) := P.Le t q ∧ ∃ r ∈ C, pair k r ∈ g ∧ P.Le t r
  have hd : Definable3 M F :=
    ((P.delta0_le 2 1).and (Delta0Pred.bex_const trans hC
      ((Delta0Pred.pair_mem_const trans nonempty hg 1 0).and (P.delta0_le 3 0)))).toDefinable
  have hex : ∀ k ∈ omega, ∀ q ∈ C, ∃ t ∈ C, F k q t := by
    intro k hk q hq
    obtain ⟨r, hkr, -⟩ := hgf.2 k hk
    have hr := (pair_mem_prod.mp (hgf.1 hkr)).2
    rcases ht q hq r hr with h | h
    · exact ⟨q, hq, .refl h.mem_left, r, hr, hkr, h⟩
    · exact ⟨r, hr, h, r, hr, hkr, .refl h.mem_left⟩
  obtain ⟨f, hf, -, hstep⟩ := exists_omega_chain_of_step hC hq₀ hd hex
  obtain ⟨hf, hu⟩ := (mem_funsIn omega_mem hC).mp hf
  have hu' : IsFunc omega P.P f := by
    refine ⟨fun z hz ↦ ?_, hu.2⟩
    obtain ⟨k, hk, q, hq, rfl⟩ := mem_prod.mp (hu.1 hz)
    exact pair_mem_prod.mpr ⟨hk, (hs q hq).mem_left⟩
  obtain ⟨t, ht, hl⟩ := hc f hf hu' fun n ↦ (hstep n).1
  have hb : ∀ q ∈ C, P.Le t q := by
    intro q hq
    obtain ⟨k, hk, hqk⟩ := hgs q hq
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨r, -, hrk, hr⟩ := (hstep n).2
    obtain rfl := (hgf.2 _ hk).unique hrk hqk
    exact (hl (n + 1)).trans hr
  exact ⟨t, ht, (hb q₀ hq₀).trans (hs q₀ hq₀), hb⟩

end TopologyByExample.Forcing
