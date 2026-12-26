/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.TreeCompletion
public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanSign
public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanInterval
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert

/-!
# Boolean witnesses for three questions about reflexively trivial groups

A single Polish Boolean group admits only trivial continuous reflexive
representations, has a nontrivial discrete representation on the real
line, and excludes any subgroup copy of the increasing homeomorphisms
of the unit interval. This gives abelian witnesses for TBE-OP-2404,
TBE-OP-3270 and TBE-OP-3893.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open UniformSpace Multiplicative
open TopologyByExample.Banach TopologyByExample.Banach.BooleanGrid.Tree
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.BooleanGridRepresentations

/-- The multiplicative presentation of the completed tree group. -/
abbrev TreeGroup := Multiplicative (Completion GroupSpace)

/-- Every element squares to the identity. -/
theorem tree_exponent_two (g : TreeGroup) : g * g = 1 := by
  change g.toAdd + g.toAdd = 0
  simpa only [neg_eq_completion] using neg_add_cancel g.toAdd

/-- Its discrete representation on the real line acts by signs. -/
theorem tree_sign : ∃ ρ : TreeGroup → ℝ ≃ₗᵢ[ℝ] ℝ, (∀ v, ρ 1 v = v) ∧
    (∀ a b v, ρ (a * b) v = ρ a (ρ b v)) ∧ ∃ a v, ρ a v ≠ v := by
  obtain ⟨ρ, h₁, hm, he⟩ := exists_sign_representation neg_eq_completion root_ne_zero
  exact ⟨ρ, h₁, hm, ofAdd (vertex [] : Completion GroupSpace), 1, by rw [he]; norm_num⟩

private theorem tree_trivial {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {π : TreeGroup → V → V} (hV : IsReflexiveBanach V)
    (h : RecentProgress3Part2.IsStronglyContIsoRep TreeGroup V π) : ∀ g v, π g v = v := by
  let ρ : StrongLinearAction TreeGroup V :=
    { act g :=
        { toFun := π g
          map_add' := (h.1 g).1
          map_smul' := (h.1 g).2.1
          norm_map' := (h.1 g).2.2.1 }
      one_act := h.2.1
      mul_act := h.2.2.1
      continuous_act := h.2.2.2 }
  exact trivial_completion (isReflexive_iff_forall_exists.mpr hV.2) ρ

/-- All strongly continuous representations on reflexive spaces are trivial. -/
theorem isReflexivelyTrivial_tree : IsReflexivelyTrivial TreeGroup := by
  intro V _ _ π hV h
  refine tree_trivial (π := fun g ↦ (π g).val) hV ⟨fun g ↦ ?_, h.2.1, h.2.2, fun v ↦ ?_⟩
  · exact ⟨(π g).property.1, (π g).property.2.1, (π g).property.2.2.2, (π g).property.2.2.1⟩
  · exact (continuous_apply v).comp (continuous_subtypeVal.comp h.1)

private theorem reflexive_line : IsReflexiveBanach ℝ :=
  ⟨inferInstance, isReflexive_iff_forall_exists.mp (isReflexive_hilbert ℝ)⟩

/-- TBE-OP-2404 with a Boolean group. -/
theorem op2404_boolean : GlasnerMegrelishviliReflexivelyTrivialPolishWithoutHomeoInterval := by
  refine ⟨TreeGroup, inferInstance, inferInstance, inferInstance, polishSpace_completion,
    ⟨ofAdd (vertex [] : Completion GroupSpace), 1, root_ne_zero⟩, isReflexivelyTrivial_tree, ?_⟩
  rintro H _ _ e _ h₁ hm ⟨π, hπ⟩
  exact not_injective_interval_of_exponent_two e.toEquiv h₁ hm tree_exponent_two π hπ.injective

/-- TBE-OP-3270 with a Boolean group and a one-dimensional discrete representation. -/
theorem op3270_boolean : GlasnerMegrelishviliReflexivelyTrivialPolishNontrivialDiscreteRep := by
  obtain ⟨ρ, h₁, hm, he⟩ := tree_sign
  let f : TreeGroup → LinIsoOp ℝ := fun g ↦
    ⟨ρ g, map_add (ρ g), map_smul (ρ g), (ρ g).bijective, (ρ g).norm_map⟩
  exact ⟨TreeGroup, inferInstance, inferInstance, inferInstance, polishSpace_completion,
    isReflexivelyTrivial_tree, ℝ, inferInstance, inferInstance, f, reflexive_line, inferInstance,
    h₁, hm, he⟩

/-- TBE-OP-3893 with the same group and representation. -/
theorem op3893_boolean :
    RecentProgress3Part2.GlasnerMegrelishviliReflexivelyTrivialPolishDiscreteNontrivial := by
  obtain ⟨ρ, h₁, hm, he⟩ := tree_sign
  exact ⟨TreeGroup, inferInstance, inferInstance, inferInstance, polishSpace_completion,
    fun _ _ _ _ hV h ↦ tree_trivial hV h, ℝ, inferInstance, inferInstance, fun g ↦ ρ g,
    reflexive_line, inferInstance, fun g ↦
      ⟨map_add (ρ g), map_smul (ρ g), (ρ g).norm_map, (ρ g).bijective⟩, h₁, hm, he⟩

end TopologyByExample.OpenProblems.Resolved.BooleanGridRepresentations
