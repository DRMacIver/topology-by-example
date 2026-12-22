/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairCardinal
public import TopologyByExample.Theorems.GammaPairReal
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.TinyBundle005
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# CH consequences of the γ pair for selection principles

The catalogue expresses finite selections by finite sets in place of finsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.GammaPair

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

private theorem ufin_iff : IsHurewiczSpace X ↔ Hurewicz X := by
  constructor
  · intro h U ho hn
    obtain ⟨F, hF, hγ⟩ := h U fun n ↦ ⟨ho n, hn n⟩
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa only [Set.Finite.coe_toFinset] using fun n ↦ (hF n).2
    simpa only [Set.Finite.coe_toFinset] using hγ
  · intro h U hU
    obtain ⟨F, hF, hγ⟩ := h U (fun n ↦ (hU n).1) (fun n ↦ (hU n).2)
    exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hγ⟩

private theorem sfin_iff :
    SelectionSfin (omegaCovers X) (omegaCovers X) ↔ SFinite (omegaCovers X) (omegaCovers X) := by
  constructor
  · intro h U ho
    obtain ⟨F, hF, hω⟩ := h U ho
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa only [Set.Finite.coe_toFinset] using fun n ↦ (hF n).2
    simpa only [Set.Finite.coe_toFinset] using hω
  · intro h U ho
    obtain ⟨F, hF, hω⟩ := h U ho
    exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hω⟩

/-- TBE-OP-1061, the positive consistency direction. -/
theorem metrizable_gamma_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    RecentProgress3Part2.GerlitsNagyMetrizableGammaSpaceCardP := by
  obtain ⟨S, hs, hc⟩ := TopologyByExample.GammaPair.exists_gerlitsNagy_cardinal_p hCH
  exact ⟨S, inferInstance, inferInstance, hs, hc⟩

/-- TBE-OP-0287, the negative consistency direction. -/
theorem not_productive_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬SelectionAndReals.HurewiczAndRothbergerPreservedByProducts := by
  obtain ⟨A, B, ha, hb, hm, _⟩ := TopologyByExample.GammaPair.exists_real_pair hCH
  intro h
  have hp := h A B (ufin_iff.mpr ha.hurewicz) ha.rothberger
    (ufin_iff.mpr hb.hurewicz) hb.rothberger
  exact hm (ufin_iff.mp hp.1).menger

/-- TBE-OP-0206, the product can fail even with a Hurewicz Rothberger first factor. -/
theorem not_hurewicz_rothberger_product_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬SelectionAndReals.HurewiczRothbergerTimesRothbergerIsRothberger := by
  obtain ⟨A, B, ha, hb, hm, _⟩ := TopologyByExample.GammaPair.exists_real_pair hCH
  intro h
  have hp : Rothberger (A × B) := h A B ha.rothberger (ufin_iff.mpr ha.hurewicz) hb.rothberger
  exact hm hp.menger

/-- TBE-OP-0286, a γ-factor need not preserve Rothberger selection. -/
theorem not_gamma_rothberger_product_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬SelectionAndReals.GammaSpaceTimesRothbergerIsRothberger := by
  obtain ⟨A, B, ha, hb, hm, _⟩ := TopologyByExample.GammaPair.exists_real_pair hCH
  intro h
  have hp : Rothberger (A × B) := h A B ha hb.rothberger
  exact hm hp.menger

/-- TBE-OP-2177, the negative consistency direction for additivity. -/
theorem not_additive_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬SelectionAndReals.SfinOmegaOmegaConsistentlyAdditive := by
  obtain ⟨A, B, ha, hb, _, hu⟩ := TopologyByExample.GammaPair.exists_real_pair hCH
  intro h
  exact hu (sfin_iff.mp (h A B (sfin_iff.mpr ha.sOne_omega_omega.sFinite)
    (sfin_iff.mpr hb.sOne_omega_omega.sFinite)))

end TopologyByExample.OpenProblems.Solutions.GammaPair
