/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PromotedAsphericalUnionVanKampen
import TopologyByExample.Slices.FiniteT0.BundlePart05

/-!
# Detecting group quotients with a two-set open cover

Label an overlap by elements of a discrete group. Use the labels as
changes of fibre coordinates. A path out in the first chart and back
in the second chart detects the label of its turning point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory Set Topology

namespace TopologyByExample.TwoChartHolonomy

open FinitePoset AsphericalUnion

variable {X G : Type*} [TopologicalSpace X] [Group G] [TopologicalSpace G]
  [DiscreteTopology G] {U V : Set X} {f : X → G}

private def weight (f : X → G) (i : Bool) (x : X) : G := if i then f x else 1

private noncomputable def charts (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hf : ContinuousOn f (U ∩ V)) : DiscreteTransitionSystem X Bool G := by
  classical
  refine {
    chart := fun i ↦ if i then U else V
    open_chart := by rintro (_ | _) <;> assumption
    index := fun x ↦ decide (x ∈ U)
    mem_chart_index := ?_
    transition := fun i j x ↦ (weight f j x)⁻¹ * weight f i x
    transition_self := fun _ _ _ ↦ inv_mul_cancel _
    continuousOn_transition := ?_
    transition_comp := by intros; simp [mul_assoc]
  }
  · intro x
    have h : x ∈ U ∪ V := hc.symm ▸ mem_univ x
    by_cases hx : x ∈ U
    · simp [hx]
    simpa [hx] using h.resolve_left hx
  rintro (_ | _) (_ | _)
  · simpa [weight] using (continuousOn_const (s := V) (c := (1 : G)))
  · have hi : Continuous (fun y : G ↦ y⁻¹) := continuous_of_discreteTopology
    simpa [weight, inter_comm, Function.comp_def] using hi.comp_continuousOn hf
  · simpa [weight] using hf
  · simpa [weight] using (continuousOn_const (s := U) (c := (1 : G)))

/-- The loop homomorphism detects every label used on the overlap. -/
theorem overlapHom (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (hU : IsPathConnected U) (hV : IsPathConnected V) (hf : ContinuousOn f (U ∩ V))
    {b : X} (hb : b ∈ U ∩ V) (he : f b = 1) :
    ∃ φ : FundamentalGroup X b →* G, ∀ x ∈ U ∩ V, f x ∈ range φ := by
  classical
  let T := charts hu hv hc hf
  refine ⟨loopHom T.holonomy b, fun x hx ↦ ?_⟩
  obtain ⟨p, hp⟩ := hU.joinedIn b hb.1 x hx.1
  obtain ⟨q, hq⟩ := hV.joinedIn x hx.2 b hb.2
  have hp' : range p ⊆ T.chart true := by rintro _ ⟨t, rfl⟩; exact hp t
  have hq' : range q ⊆ T.chart false := by rintro _ ⟨t, rfl⟩; exact hq t
  let P := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)
  let Q := FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk q)
  refine ⟨FundamentalGroup.fromPath ((Path.Homotopic.Quotient.mk p).trans (.mk q)), ?_⟩
  change (T.holonomy.map (P ≫ Q) : G) = f x
  rw [Functor.map_comp, SingleObj.comp_as_mul]
  unfold P Q
  rw [T.holonomy_of_range_subset_chart p true hp', T.holonomy_of_range_subset_chart q false hq']
  simp [T, charts, weight, he, hb.1, hx.1]

end TopologyByExample.TwoChartHolonomy
