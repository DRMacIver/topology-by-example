/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParacompactLimits
public import TopologyByExample.Theorems.WeakFiniteLimits
public import TopologyByExample.Theorems.KolmogorovWeak
import TopologyByExample.Theorems.QuotientCoverProperties
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.AlphaCsNetwork
import all TopologyByExample.Theorems.WeakFiniteLimits
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Weak bases and hereditary paracompactness

In a well-filtered hereditarily paracompact T₁ space, each infinite
set converges to only finitely many points. Apply the weak base argument
also to Kolmogorov quotients, with finite or countable fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient Filter

namespace TopologyByExample.WeakLimits

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y]

/-- Family of weak tests over a countable fibre. -/
theorem FiniteLimits.csStar {q : X → Y} (h : FiniteLimits Y) (hq : IsQuotientMap q)
    [RadialMore.Weak X] (hc : ∀ y, (q ⁻¹' {y}).Countable) : Alpha.CountableCsStar Y := by
  obtain ⟨B, -, ha, ho⟩ := RadialMore.Weak.image_test hq
  intro y
  refine ⟨⋃ i ∈ q ⁻¹' {y}, range (B i), (hc y).biUnion fun i _ ↦ countable_range _,
    fun U hu hy S hS hs ↦ ?_⟩
  have ht : Alpha.Converges y (S \ {y}) :=
    fun U hu ↦ (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
  obtain ⟨i, hi, he⟩ := h.hits ha ho ht (hS.sdiff (finite_singleton y)) (fun h ↦ h.2 rfl)
  obtain ⟨k, hk⟩ := (ho U).mp hu i (hi.symm ▸ hy)
  refine ⟨B i k, mem_iUnion₂.mpr ⟨i, hi, mem_range_self k⟩, hk, ?_⟩
  exact (RadialMore.Weak.infinite_hits (S := S \ {y}) (i := i) ha ho (fun h ↦ h.2 hi) he k).mono
    (inter_subset_inter Subset.rfl sdiff_subset)

variable [HereditarilyParacompactSpace X] [WellFilteredSpace X]

/-- Infinite sets have finitely many limits in the well-filtered T₁ case. -/
theorem finiteLimits_of_paracompact [T1Space X] : FiniteLimits X := by
  intro S hs
  apply finite_of_meeting
  have hl (x) (hx : Alpha.Converges x S) : cofinite ⊓ 𝓟 S ≤ 𝓝 x := by
    intro U hu
    rw [mem_inf_principal, mem_cofinite]
    exact (hx U hu).subset fun y hy ↦
      ⟨by_contra fun h ↦ hy fun e ↦ (h e).elim, fun h ↦ hy fun _ ↦ h⟩
  exact fun a ha b hb ↦ hs.cofinite_inf_principal_neBot.mono (le_inf (hl a ha) (hl b hb))

open KolmogorovQuotient

variable [R0Space X]

/-- On the Kolmogorov quotient the same finiteness holds under R₀. -/
theorem finiteLimits_quotient : FiniteLimits (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := wellFilteredSpace_iff.mpr (inferInstance : WellFilteredSpace X)
  have := hereditarilyParacompactSpace_iff.mpr (inferInstance : HereditarilyParacompactSpace X)
  exact finiteLimits_of_paracompact

/-- Finite fibres allow the weak base itself to pass to the quotient. -/
theorem alpha_of_finite_fibres (hw : RadialMore.Weak (SeparationQuotient X)) :
    Alpha.Space .one X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  exact alphaOne_iff.mp finiteLimits_quotient.alpha

/-- Lift the first countability conclusion as well. -/
theorem first_of_finite_fibres [FrechetUrysohnSpace X]
    (hw : RadialMore.Weak (SeparationQuotient X)) : FirstCountableTopology X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := frechetUrysohnSpace_iff.mpr (inferInstance : FrechetUrysohnSpace X)
  exact firstCountableTopology_iff.mp finiteLimits_quotient.first

variable [RadialMore.Weak X] [HasCountableDispersionSet X]

/-- A countable dispersion set guarantees countable fibres. -/
theorem csStar_paracompact : Alpha.CountableCsStar (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  apply finiteLimits_quotient.csStar isQuotientMap_mk
  intro z
  obtain ⟨x, rfl⟩ := surjective_mk z
  exact (NetworkMultiplicity.dispersion x).mono fun _ h ↦ mk_eq_mk.mp h

variable [Alpha.Space .four X]

/-- The α₄ condition suffices with a countable dispersion set. -/
theorem alpha_of_dispersion : Alpha.Space .one X := by
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  exact alphaOne_iff.mp csStar_paracompact.alphaOne

/-- In a Fréchet space this condition also gives first countability. -/
theorem first_of_dispersion [FrechetUrysohnSpace X] : FirstCountableTopology X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := frechetUrysohnSpace_iff.mpr (inferInstance : FrechetUrysohnSpace X)
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  exact firstCountableTopology_iff.mp csStar_paracompact.first

end TopologyByExample.WeakLimits
