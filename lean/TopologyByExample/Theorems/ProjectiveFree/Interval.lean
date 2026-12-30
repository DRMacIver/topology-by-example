/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveFree.ReflectingData
public import TopologyByExample.Theorems.ProjectiveFree.Selfmaps
public import TopologyByExample.Theorems.ProjectiveTree.Clopen

/-!
# A rigid projectively σ-compact example

With the interval as colour space the reflection construction
gives a shrinking weak P-space without strong zero-dimensionality
and with stringent restrictions on all continuous maps from its
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveFree

open SuslinLine

open ProjectiveTree
open Cardinal hiding univ

/-- No choice of tree and schedules allows clopen separation of
the endpoint fibres of the interval-coloured construction. -/
theorem not_strong (D : Data unitInterval) : ¬ StronglyZeroDimensionalSpace D.Space := by
  intro h
  have hz (t : unitInterval) : ZeroSets.IsZeroSet (D.colour ⁻¹' {t}) := by
    refine ⟨fun x ↦ (D.colour x : ℝ) - (t : ℝ),
      (continuous_subtypeVal.comp D.continuous_colour).sub continuous_const,?_⟩
    ext x
    exact sub_eq_zero.trans Subtype.val_injective.eq_iff
  obtain ⟨U,hu,h₀,h₁⟩ := h.out _ _ (hz 0) (hz 1)
    ((disjoint_singleton.mpr zero_ne_one).preimage D.colour)
  obtain ⟨x,hx⟩ := D.onto_colour 0
  obtain ⟨y,hy,he⟩ := D.presentation.clopen_projects hu ⟨x,h₀ hx⟩ 1
  exact h₁ he hy

/-- Under diamond one may choose the interval-coloured tree to be
rigid even on all crowded subspaces. -/
theorem rigid_interval (h : OrdinalCombinatorics.Diamond) :
    ∃ D : Data unitInterval,
      (Continuous D.colour ∧ IsOpenMap D.colour ∧ Surjective D.colour) ∧
      HereditarilyLindelofSpace D.Space ∧ CountableSetsClosed D.Space ∧
      ProjectivelySigmaCompact D.Space ∧ ShrinkingSpace D.Space ∧
      ¬ StronglyZeroDimensionalSpace D.Space ∧ RigidSpace D.Space ∧
      (∀ S : Set D.Space, (∀ x : S, ¬ IsOpen {x}) → RigidSpace S) ∧
      ∀ (S : Set D.Space) (f : S → D.Space), Continuous f →
        (f '' {x | f x ≠ x.val}).Countable := by
  have hc : #unitInterval ≤ 𝔠 := (mk_set_le _).trans_eq mk_real
  let D := reflectingData h hc
  have ht : ReflectsPairs D.tree := reflectingData_spec h hc
  exact ⟨D,⟨D.continuous_colour,D.presentation.open_colour,D.onto_colour⟩,
    D.hereditarily_lindelof,D.countable_closed,D.projectively_sigma_compact,
    D.shrinking,not_strong D,rigid ht,rigid_subspace ht,
    fun _ _ hf ↦ countable_moved_image ht hf⟩

end TopologyByExample.ProjectiveFree
