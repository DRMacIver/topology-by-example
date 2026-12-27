/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigma
public import TopologyByExample.Theorems.PointedContractionLaws

/-!
# Pointed contractions of Σ-products

A contraction which holds its target fixed can be applied independently
in every coordinate, without introducing changes outside the supports
of the initial and target tuples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

open ContinuousMap

/-- Existence of a contraction to every point fixing that point throughout. -/
abbrev Pointed (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}

variable {A X : Type*} [TopologicalSpace X] {b : A → X}

/-- Applying pointed contractions in each factor keeps support countable. -/
theorem pointed (h : Pointed X) : Pointed (sigmaSet b) := by
  intro z
  let H (i : A) := (h (z.val i)).some
  let F (p : unitInterval × sigmaSet b) (i : A) := H i (p.1, p.2.val i)
  have hm (p : unitInterval × sigmaSet b) : F p ∈ sigmaSet b := by
    have hz : (support b z.val).Countable := z.property
    have hx : (support b p.2.val).Countable := p.2.property
    refine (hz.union hx).mono ?_
    intro i hi
    by_contra hn
    have h₁ : z.val i = b i := not_not.mp fun h' ↦ hn (.inl h')
    have h₂ : p.2.val i = b i := not_not.mp fun h' ↦ hn (.inr h')
    exact hi (((H i).eq_fst p.1 (show p.2.val i ∈ {z.val i} from h₂.trans h₁.symm)).trans h₂)
  refine ⟨{
    toFun := fun p ↦ ⟨F p, hm p⟩
    continuous_toFun := Continuous.subtype_mk (continuous_pi fun i ↦
      (H i).continuous.comp (continuous_fst.prodMk ((continuous_project i).comp continuous_snd))) _
    map_zero_left := fun x ↦ Subtype.ext <| funext fun i ↦ (H i).map_zero_left (x.val i)
    map_one_left := fun x ↦ Subtype.ext <| funext fun i ↦ (H i).map_one_left (x.val i)
    prop' := ?_
  }⟩
  rintro t x (rfl : x = z)
  exact Subtype.ext (funext fun i ↦ (H i).eq_fst t (mem_singleton _))

end TopologyByExample.HomogeneousSigma
