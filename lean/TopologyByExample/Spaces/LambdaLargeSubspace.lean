/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaNaturalHull
public import TopologyByExample.Spaces.LambdaCompactHulls
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Spaces.StoneCechNaturals

/-!
# A copy of βℕ retained in Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- Reflection about -1/2, extended to the real Stone–Čech compactification. -/
noncomputable def reflection : StoneCech ℝ → StoneCech ℝ :=
  stoneCechExtend (continuous_stoneCechUnit.comp
    (continuous_neg.sub (continuous_const (y := (1 : ℝ)))))

/-- The extended reflection is continuous. -/
theorem continuous_reflection : Continuous reflection := continuous_stoneCechExtend _

/-- Reflection agrees with x ↦ -x-1 on real points. -/
theorem reflection_unit (x : ℝ) : reflection (stoneCechUnit x) = stoneCechUnit (-x - 1) :=
  stoneCechExtend_stoneCechUnit _ x

/-- The extended reflection is an involution. -/
theorem reflection_involutive : Function.Involutive reflection := by
  have he : reflection ∘ reflection = id := by
    apply stoneCech_hom_ext (continuous_reflection.comp continuous_reflection) continuous_id
    funext x
    simp only [Function.comp_apply, reflection_unit, id_eq]
    congr 1
    ring
  exact fun x ↦ congrFun he x

/-- The reflected natural-number hull lies entirely in Λ. -/
theorem reflected_hull_retained (p : Ultrafilter ℕ) :
    reflection (naturalHullMap p) ∈ range inclusion := by
  have hd : Disjoint (Iic (-1 : ℝ)) (range (Nat.cast : ℕ → ℝ)) := by
    apply disjoint_left.2
    rintro x hx ⟨n, rfl⟩
    have := Nat.cast_nonneg (α := ℝ) n
    simp only [mem_Iic] at hx
    linarith
  apply hull_subset_range_inclusion isClosed_Iic hd
  have hc : IsClosed {q : Ultrafilter ℕ |
      reflection (naturalHullMap q) ∈ closure (stoneCechUnit '' Iic (-1 : ℝ))} :=
    isClosed_closure.preimage (continuous_reflection.comp continuous_naturalHullMap)
  refine denseRange_pure.induction_on p hc ?_
  intro n
  rw [naturalHullMap_pure]
  change reflection (stoneCechUnit (n : ℝ)) ∈ _
  rw [reflection_unit]
  apply subset_closure
  refine ⟨-(n : ℝ) - 1, ?_, rfl⟩
  simp only [mem_Iic]
  have := Nat.cast_nonneg (α := ℝ) n
  linarith

/-- A canonical copy of βℕ in Λ, obtained from the negative integers. -/
noncomputable def retainedNaturals (p : Ultrafilter ℕ) : GillmanJerisonLambda :=
  ⟨reflection (naturalHullMap p), by
    obtain ⟨q, hq⟩ := reflected_hull_retained p
    exact hq ▸ q.property⟩

/-- The retained copy of βℕ is continuous. -/
theorem continuous_retainedNaturals : Continuous retainedNaturals :=
  (continuous_reflection.comp continuous_naturalHullMap).subtype_mk _

/-- Distinct ultrafilters give distinct retained points. -/
theorem injective_retainedNaturals : Function.Injective retainedNaturals := by
  intro p q h
  exact injective_naturalHullMap
    (reflection_involutive.injective (congrArg Subtype.val h))

/-- The retained copy is a closed embedding. -/
theorem isClosedEmbedding_retainedNaturals : Topology.IsClosedEmbedding retainedNaturals :=
  continuous_retainedNaturals.isClosedEmbedding injective_retainedNaturals

/-- Λ has at least two to the continuum many points. -/
theorem two_power_continuum_le_mk :
    2 ^ Cardinal.continuum ≤ Cardinal.mk GillmanJerisonLambda := by
  rw [← UltrafilterCardinalities.stoneCech]
  exact Cardinal.mk_le_of_injective injective_retainedNaturals

/-- Λ does not have cardinality continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum GillmanJerisonLambda := by
  intro h
  have hle := two_power_continuum_le_mk
  change Cardinal.mk GillmanJerisonLambda = Cardinal.continuum at h
  rw [h] at hle
  exact (Cardinal.cantor Cardinal.continuum).not_ge hle

/-- Λ is not first countable, since its retained copy of βℕ is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology GillmanJerisonLambda := by
  intro h
  let := h
  let : FirstCountableTopology (Ultrafilter ℕ) :=
    isClosedEmbedding_retainedNaturals.isEmbedding.firstCountableTopology
  exact StoneCechNaturals.not_seqCompactSpace inferInstance

end TopologyByExample.GillmanJerisonLambda
