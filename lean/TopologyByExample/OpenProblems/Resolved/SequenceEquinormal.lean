/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.SpaceOrbit
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# The sphere action is not equinormal for any p other than two

This extends the fourth-power example for TBE-OP-4177 to every
real sequence space in the question. The endpoints, the space of
null families and all infinite index sets are also covered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped lp ENNReal ZeroAtInfty
open TopologyByExample.Banach
open scoped TopologyByExample.Banach.Oscillation.Strong
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.TbeOp2409

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4177

variable {G X : Type} [Group G] [TopologicalSpace G]

/-- The displacement obstruction rules out G-normality. -/
theorem not_isGNormal_of_inseparable [MetricSpace X] {act : G → X → X}
    (h : HasInseparableClosedSets act) : ¬ IsGNormal act := by
  obtain ⟨A, B, ha, hb, hd, hm⟩ := h
  have hp : ArePiDisjoint act A B := by
    refine ⟨univ, isOpen_univ, mem_univ _, Set.disjoint_left.mpr ?_⟩
    rintro _ ⟨g, -, a, ha, rfl⟩ ⟨h, -, b, hb, he⟩
    exact Set.disjoint_left.mp (hd g h) ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
  intro hn
  obtain ⟨f, ⟨hc, -, hu⟩, hA, hB⟩ := hn.2 _ _ ha hb hp
  obtain ⟨U, ho, h₁, hs⟩ := hu (1 / 2) (by norm_num)
  obtain ⟨g, hg, x, hx⟩ := hm f hc hA hB U (ho.mem_nhds h₁)
  exact hx.not_ge (hs g hg x).le

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Apply the strong operator topology obstruction to any group presentation. -/
theorem not_isGNormal_sphere (h : HasInseparableClosedSets (sphereIsometryAction (E := E)))
    (e : G ≃ₜ LinIsoOp E) (h₁ : ∀ v, (e 1).val v = v) :
    ¬ IsGNormal (fun (g : G) (x : {v : E | ‖v‖ = 1}) ↦
      (⟨(e g).val x.val, ((e g).property.2.2.2 x.val).trans x.property⟩ :
        {v : E | ‖v‖ = 1})) := by
  let k : (E ≃ₗᵢ[ℝ] E) ≃ₜ LinIsoOp E := IsoSOT.isoSOTHomeomorph E
  apply not_isGNormal_of_inseparable
  refine h.map (e.symm ∘ k) (e.symm.continuous.comp k.continuous)
    (e.symm.surjective.comp k.surjective) ?_ ?_
  · exact e.symm_apply_eq.mpr (Subtype.ext (funext fun x ↦ (h₁ x).symm))
  · intro g x
    apply Subtype.ext
    change (e (e.symm (k g))).val x.val = g x.val
    rw [e.apply_symm_apply]
    rfl

variable {ι : Type} [Infinite ι]

/-- Negative answer to Megrelishvili's Question 3.5(b) at every
exponent in its range, with both endpoints included as well. -/
theorem not_isGNormal_lp {p : ℝ≥0∞} [Fact (1 ≤ p)] (h₂ : p ≠ 2)
    (e : G ≃ₜ LinIsoOp ℓ^p(ι, ℝ)) (h₁ : ∀ v, (e 1).val v = v) :
    let S := {v : ℓ^p(ι, ℝ) | ‖v‖ = 1}
    ¬ IsGNormal (fun (g : G) (x : S) ↦
      (⟨(e g).val x.val, ((e g).property.2.2.2 x.val).trans x.property⟩ : S)) :=
  not_isGNormal_sphere (hasInseparableClosedSets_lp h₂) e h₁

/-- The analogous action on the sphere of real c₀ also fails to be G-normal. -/
theorem not_isGNormal_c0 [TopologicalSpace ι] [DiscreteTopology ι]
    (e : G ≃ₜ LinIsoOp C₀(ι, ℝ)) (h₁ : ∀ v, (e 1).val v = v) :
    let S := {v : C₀(ι, ℝ) | ‖v‖ = 1}
    ¬ IsGNormal (fun (g : G) (x : S) ↦
      (⟨(e g).val x.val, ((e g).property.2.2.2 x.val).trans x.property⟩ : S)) :=
  not_isGNormal_sphere hasInseparableClosedSets_c0 e h₁

end TopologyByExample.OpenProblems.Solutions.TbeOp4177
