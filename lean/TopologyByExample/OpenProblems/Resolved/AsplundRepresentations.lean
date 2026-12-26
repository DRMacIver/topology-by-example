/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.Banach.Asplund.ConvergentDual
public import TopologyByExample.Theorems.Banach.Asplund.GNS
import TopologyByExample.Theorems.Banach.Asplund.StrongEmbedding
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Strong operator representations of the group of convergent sequences

The two formulations of reflexive and Asplund representability in the
catalogue agree. Real convergent sequences form a Polish group. Its pointwise
representation on convergent sequences of Hilbert vectors is an embedding
on an Asplund space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.ReflexiveRepresentability
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.AsplundRepresentations

variable {G V : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The two formulations of the Asplund property agree. -/
theorem asplund_iff : RecentProgress3Part2.IsAsplundBanach V ↔ IsAsplundBanach V := by
  constructor
  · intro h
    have : CompleteSpace V := h.1
    exact ⟨h.1, fun W hW ↦ h.2 W W.subtypeL hW.completeSpace_coe (fun _ ↦ rfl)⟩
  · intro h
    refine ⟨h.1, ?_⟩
    intro E _ _ i _ hi _
    exact IsAsplund.separableSpace_dual h.2 { i.toLinearMap with norm_map' := hi }

/-- The finite-neighbourhood test and the strong operator embedding condition agree. -/
theorem sot_iff (h : G → LinIsoOp V) :
    RecentProgress3Part2.IsSotIsoEmbedding G V (fun g ↦ (h g).val) ↔
      IsLinearIsoRep h ∧ IsEmbedding h := by
  have hi (g : G) : Isometry (h g).val := by
    let L : V →ₗ[ℝ] V :=
      { toFun := (h g).val
        map_add' := (h g).property.1
        map_smul' := (h g).property.2.1 }
    refine Isometry.of_dist_eq fun x y ↦ ?_
    change dist (L x) (L y) = dist x y
    rw [dist_eq_norm, ← map_sub, dist_eq_norm]
    exact (h g).property.2.2.2 _
  constructor
  · rintro ⟨⟨_, h₁, hm, hc⟩, he⟩
    have hem := (isEmbedding_iff_finite_tests h₁ hm hi hc).mpr he
    have he' : IsEmbedding h := IsEmbedding.subtypeVal.of_comp_iff.mp hem
    exact ⟨⟨he'.continuous, h₁, hm⟩, he'⟩
  · rintro ⟨⟨_, h₁, hm⟩, he⟩
    have hem := IsEmbedding.subtypeVal.comp he
    have hc (x : V) : Continuous fun g ↦ (h g).val x := (continuous_apply x).comp hem.continuous
    refine ⟨⟨fun g ↦ ?_, h₁, hm, hc⟩, (isEmbedding_iff_finite_tests h₁ hm hi hc).mp hem⟩
    exact ⟨(h g).property.1, (h g).property.2.1, (h g).property.2.2.2, (h g).property.2.2.1⟩

/-- Reflexive representability agrees across the two formulations. -/
theorem reflexivelyRepresentable_iff :
    RecentProgress3Part2.IsReflexivelyRepresentable G ↔ IsReflexivelyRep G := by
  constructor
  · rintro ⟨E, hE, hR, π, hr, hs⟩
    have h := hs.1.1
    let ρ : G → LinIsoOp E := fun g ↦
      ⟨π g, (h g).1, (h g).2.1, (h g).2.2.2, (h g).2.2.1⟩
    exact ⟨E, hE, hR, ρ, hr, (sot_iff ρ).mp hs⟩
  · rintro ⟨E, hE, hR, ρ, hr, hs⟩
    exact ⟨E, hE, hR, _, hr, (sot_iff ρ).mpr hs⟩

/-- Asplund representability agrees across the two formulations. -/
theorem asplundRepresentable_iff :
    RecentProgress3Part2.IsAsplundRepresentable G ↔ IsAsplundRep G := by
  constructor
  · rintro ⟨E, hE, hR, π, hr, hs⟩
    have h := hs.1.1
    let ρ : G → LinIsoOp E := fun g ↦
      ⟨π g, (h g).1, (h g).2.1, (h g).2.2.2, (h g).2.2.1⟩
    exact ⟨E, hE, hR, ρ, asplund_iff.mp hr, (sot_iff ρ).mp hs⟩
  · rintro ⟨E, hE, hR, ρ, hr, hs⟩
    exact ⟨E, hE, hR, _, asplund_iff.mpr hr, (sot_iff ρ).mpr hs⟩

/-- A strongly continuous isometric action on an Asplund space with one
embedded orbit gives Asplund representability. -/
theorem asplundRep_of_orbit {A : Type} [AddGroup A] [TopologicalSpace A]
    [CompleteSpace V] (R : IsometricRepresentation A V) (hV : IsAsplund V)
    {v : V} (hv : IsEmbedding fun a ↦ R.act a v) : IsAsplundRep (Multiplicative A) := by
  let ρ : Multiplicative A → LinIsoOp V := fun a ↦
    ⟨R.act a.toAdd, map_add _, map_smul _, R.bijective _, R.norm_act _⟩
  have he : IsEmbedding ρ := IsEmbedding.subtypeVal.of_comp_iff.mp (R.isEmbedding_of_orbit hv)
  exact ⟨V, inferInstance, inferInstance, ρ, ⟨inferInstance, hV⟩,
    ⟨he.continuous, R.zero_act, R.add_act⟩, he⟩

/-- Real convergent sequences form a Polish group in the supremum norm. -/
theorem polish_convergent : PolishSpace (Multiplicative C(OnePoint ℕ, ℝ)) := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  exact inferInstanceAs (PolishSpace C(OnePoint ℕ, ℝ))

/-- The additive group of real convergent sequences is Asplund representable. -/
theorem asplund_convergent : IsAsplundRep (Multiplicative C(OnePoint ℕ, ℝ)) := by
  have : SeparableSpace (StrongDual ℝ (GNSSpace expKernel)) := separableSpace_dual_expKernel
  exact asplundRep_of_orbit ((gnsAction expKernel continuous_expKernel).pointwise (OnePoint ℕ))
    (Convergent.isAsplund _) (isEmbedding_expKernel_pointwise _)

end TopologyByExample.OpenProblems.Resolved.AsplundRepresentations
