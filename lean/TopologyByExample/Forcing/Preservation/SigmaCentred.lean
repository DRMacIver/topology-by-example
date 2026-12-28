/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Centred
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Products with `σ`-centred posets

Every `σ`-centred poset has property (K). Therefore the product of a `σ`-centred poset and a ccc
poset is ccc (`prod_hasCCC_of_sigmaCentred`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A `σ`-centred poset has property (K). -/
theorem IsSigmaCentredIn.hasPropertyKIn {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M}
    (hQ : IsSigmaCentredIn M Q) : HasPropertyKIn M Q := by
  obtain ⟨𝒞, h𝒞, hc, hC, hcov⟩ := hQ
  refine hasPropertyKIn_of_cover (R := fun C p ↦ p ∈ C) h𝒞 hc (by zfdef) hcov
    fun C hC' p hp q hq hpC hqC ↦ ?_
  have hpM := trans Q.P_mem hp
  have hqM := trans Q.P_mem hq
  obtain ⟨w, hw, h⟩ := (hC C hC').2 {p, q} (upair_mem hpM hqM)
    (fun z hz ↦ (ZFSet.mem_pair.mp hz).elim (· ▸ hpC) (· ▸ hqC))
    (isFiniteIn_of_finite (upair_mem hpM hqM) ((Set.toFinite {p, q}).subset fun z hz ↦ by
      simpa using hz))
  exact ⟨w, hw, h p (ZFSet.mem_pair.mpr (.inl rfl)), h q (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- The product of a `σ`-centred poset and a ccc poset is ccc. -/
theorem prod_hasCCC_of_sigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q Tpos : ForcingPoset M) (hQSC : IsSigmaCentredIn M Q) (hTCCC : HasCCC M Tpos) :
    HasCCC M (prodPoset Q Tpos) :=
  hQSC.hasPropertyKIn.prod_hasCCC hTCCC

end TopologyByExample.Forcing
