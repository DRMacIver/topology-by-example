/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Products with `σ`-centred posets

Every countable poset is `σ`-centred, and every `σ`-centred poset has property (K). Therefore the
product of a `σ`-centred poset and a ccc poset is ccc (`prod_hasCCC_of_sigmaCentred`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A countable poset is `σ`-centred: the sets with one member are centred. -/
theorem isSigmaCentredIn_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hCnt : IsCountableIn M poset.P) : IsSigmaCentredIn M poset := by
  have hP := poset.P_mem
  have hS : ZFSet.sep (fun C ↦ ∃ p ∈ poset.P, C = {p}) (powersetIn M poset.P) ∈ M :=
    sep_mem_of_definable (by zfdef) (powersetIn_mem hP)
  refine ⟨_, hS, hasInjectionIn_trans hS hP omega_mem (hasInjectionIn_of_selector hS hP
    (P := fun C p ↦ C = {p}) (by zfdef) (fun C hC ↦ (ZFSet.mem_sep.mp hC).2)
    fun C _ C' _ p _ h h' ↦ h.trans h'.symm) hCnt, fun C hC ↦ ?_, fun p hp ↦ ⟨{p}, ?_, ?_⟩⟩
  · obtain ⟨-, p, hp, rfl⟩ := ZFSet.mem_sep.mp hC
    refine ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hp, fun F _ hF _ ↦ ⟨p, hp, fun q hq ↦ ?_⟩⟩
    exact ZFSet.mem_singleton.mp (hF hq) ▸ poset.le_refl p hp
  · have hpM := trans hP hp
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨singleton_mem hpM,
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hp⟩, p, hp, rfl⟩
  · exact ZFSet.mem_singleton.mpr rfl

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
