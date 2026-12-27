/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionDensity
public import TopologyByExample.Cardinals.TinyBundle004
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Cardinals.Inequalities

/-!
# Local π-bases and weight

The support of a local π-base must include the whole ordinal.
For separable metric targets the resulting lower bound is attained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals Sapirovskii

variable {α : Ordinal.{0}} {G : Type} [TopologicalSpace G]

/-- Any nonempty open set allows arbitrary changes at a single coordinate
outside a fixed finite set, possibly changing other values as well. -/
theorem vary {U : Set (Space α G)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ D : Set (Domain α), D.Finite ∧ ∀ i ∉ D, ∀ y : G, ∃ f ∈ U, f.toFun i = y := by
  classical
  obtain ⟨p, hp⟩ := hu
  obtain ⟨D, hd, hs⟩ := finite_agreement
    PointwiseFunctionSpace.isEmbedding_toFun.isInducing (ho.mem_nhds hp)
  refine ⟨D, hd, fun i hi y ↦ ?_⟩
  obtain ⟨f, hf⟩ := interpolate (hd.insert i) (Function.update p.toFun i y)
  refine ⟨f, hs f (fun j hj ↦ (hf (Or.inr hj)).trans ?_),
    (hf (mem_insert _ _)).trans (Function.update_self ..)⟩
  exact Function.update_of_ne (ne_of_mem_of_not_mem hj hi) _ _

/-- A local π-base anywhere sees the whole length of the ordinal. -/
theorem local_bound [T1Space G] [Nontrivial G] {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    {f : Space α G} {B : Set (Set (Space α G))} (hb : IsLocalPiBase f B) (hs : #B ≤ κ) :
    aleph α ≤ κ := by
  choose D hd hv using fun U : B ↦ vary (hb.1 U.val U.property).1 (hb.1 U.val U.property).2
  refine domain_size.symm.trans_le (cover_bound hκ hs hd fun i ↦ ?_)
  obtain ⟨y, hy⟩ := exists_ne (f.toFun i)
  obtain ⟨U, hu, ht⟩ := hb.2 _
    (isClosed_singleton.isOpen_compl.preimage (PointwiseFunctionSpace.continuous_eval i))
    (show f.toFun i ≠ y from hy.symm)
  refine ⟨⟨U, hu⟩, by_contra fun hn ↦ ?_⟩
  obtain ⟨g, hg, he⟩ := hv ⟨U, hu⟩ i hn y
  exact ht hg he

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [MetrizableSpace G]

theorem weight_upper [SeparableSpace G] : weight (Space α G) ≤ aleph α := by
  let := metrizableSpaceMetric G
  exact (Standard.weight_le_of_embedding PointwiseFunctionSpace.isEmbedding_toFun).trans
    (Standard.weight_power_le domain_size.le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_aleph _)))

theorem pi_lower [Nontrivial G] : aleph α ≤ piCharacter (Space α G) := by
  let f : Space α G := ⟨ContinuousMap.const _ (Classical.arbitrary G)⟩
  obtain ⟨B, hb, hs⟩ := (piCharacter_le_iff (aleph0_le_piCharacter _)).mp le_rfl f
  exact local_bound (aleph0_le_piCharacter _) hb hs

variable [SeparableSpace G] [Nontrivial G]

theorem weight_eq : weight (Space α G) = aleph α :=
  le_antisymm (weight_upper _ _) ((pi_lower _ _).trans
    ((piCharacter_le_character _).trans (character_le_weight _)))

theorem character_eq : character (Space α G) = aleph α :=
  le_antisymm ((character_le_weight _).trans (weight_upper _ _))
    ((pi_lower _ _).trans (piCharacter_le_character _))

theorem piCharacter_eq : piCharacter (Space α G) = aleph α :=
  le_antisymm ((piCharacter_le_character _).trans_eq (character_eq _ _)) (pi_lower _ _)

theorem weight_continuum : WeightAtMostContinuum (Space α G) ↔ aleph α ≤ 𝔠 := by
  rw [← weight_le_continuum_iff, weight_eq]

end TopologyByExample.OrdinalFunction
