/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoArcExtensionSwaps
import all TopologyByExample.Theorems.PolishSpacesPseudoArc
import all TopologyByExample.Theorems.PolishSpacesPseudoArcBase

/-!
# Fine interval charts at a pair of points

The endpoint form of the chain construction gives an interval
coordinate with small fibres taking two prescribed points to the
ends of the interval, provided they lie in different composants.
For a pair of points in one composant, pass first to a minimal
subcontinuum joining them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

open PolishSpaces OpenProblems.Solutions.PseudoArcExtension

/-- Arbitrarily fine interval charts with prescribed endpoints. -/
def HasEndpointCharts {K : Type*} [MetricSpace K] (a b : K) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ u : K → ℝ, Continuous u ∧ (∀ x, u x ∈ Icc (0 : ℝ) 1) ∧
    (∀ t ∈ Icc (0 : ℝ) 1, ∃ x, u x = t) ∧ u a = 0 ∧ u b = 1 ∧
    ∀ x y, u x = u y → dist x y < ε

universe u

variable {K : Type u} [MetricSpace K] [CompactSpace K] [ConnectedSpace K] [Nontrivial K]

/-- A pair in different composants of a hereditarily indecomposable
chainable continuum admits fine charts with those endpoints. -/
theorem endpoint_charts (hn : HasNestedSubcontinua K) (hf : FineChains K)
    {a b : K} (hab : b ∉ composant a) : HasEndpointCharts a b := by
  intro ε hε
  have hc (δ : ℝ) (hd : 0 < δ) : ∃ C : TautCoverChain K, C.HasMesh δ := by
    obtain ⟨C, h₁, h₂, h₃⟩ := hf δ hd
    exact ⟨⟨C, h₁, h₂⟩, h₃⟩
  obtain ⟨C, hl, hm, ha, hb⟩ := endpoints_of_nested hn hc hab hε
  obtain ⟨hu, hu₀, hu₁, hs, hi, hc⟩ := C.urysohnMap_props ha hb
  let r : ℝ := (C.length - 1 : ℕ)
  have hr : 0 < r := by unfold r; exact_mod_cast (show 0 < C.length - 1 by omega)
  refine ⟨fun x => C.urysohnMap x / r, hu.div_const _, fun x =>
    ⟨div_nonneg (hi x).1 hr.le, (div_le_one hr).mpr (hi x).2⟩, ?_,
    by dsimp; rw [hu₀, zero_div], by dsimp; rw [hu₁]; exact div_self hr.ne', ?_⟩
  · intro t ht
    obtain ⟨x, hx⟩ := hs (t * r) ⟨mul_nonneg ht.1 hr.le, mul_le_of_le_one_left hr.le ht.2⟩
    exact ⟨x, by dsimp; rw [hx, mul_div_cancel_right₀ _ hr.ne']⟩
  intro x y hxy
  have he := (div_left_inj₀ hr.ne').mp hxy
  obtain ⟨k, hk⟩ := C.exists_mem x
  exact hm k x hk y ((hc k y).mpr (he ▸ (hc k x).mp hk))

/-- Restrict to a subcontinuum irreducible between the chosen points.
The inclusion is recorded explicitly so that a map out of the original
space can be restricted without changing its values at the two ends. -/
theorem exists_endpoint_domain (hn : HasNestedSubcontinua K) (hf : FineChains K)
    {a b : K} (hab : a ≠ b) :
    ∃ (D : Type u) (_ : MetricSpace D) (_ : CompactSpace D) (_ : ConnectedSpace D)
        (i : D → K) (p q : D),
      Continuous i ∧ i p = a ∧ i q = b ∧ HasEndpointCharts p q := by
  by_cases hc : b ∈ composant a
  · obtain ⟨D, hd, hdc, -, ha, hb, h⟩ := minimal_pair hn hc
    have : CompactSpace D := isCompact_iff_compactSpace.mp hd
    have hD : IsConnected D := ⟨⟨a, ha⟩, hdc⟩
    have : ConnectedSpace D := isConnected_iff_connectedSpace.mp hD
    have : Nontrivial D := ⟨⟨⟨a, ha⟩, ⟨b, hb⟩, fun he => hab (congrArg Subtype.val he)⟩⟩
    exact ⟨D, inferInstance, inferInstance, inferInstance, Subtype.val, ⟨a, ha⟩, ⟨b, hb⟩,
      continuous_subtypeVal, rfl, rfl, endpoint_charts
        (hn.of_injective continuous_subtypeVal Subtype.val_injective) (hf.restrict hD) h⟩
  exact ⟨K, inferInstance, inferInstance, inferInstance, id, a, b, continuous_id, rfl, rfl,
    endpoint_charts hn hf hc⟩

end TopologyByExample
