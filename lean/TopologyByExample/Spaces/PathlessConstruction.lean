/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessSplit
public import TopologyByExample.Spaces.PathlessJoint
public import TopologyByExample.Spaces.PathlessChoice
public import TopologyByExample.Spaces.PathlessLimit
public import TopologyByExample.Spaces.PathlessCube

/-!
# Suppressing all paths by successive resolutions

One circle factor suffices at each stage. A moving path in the old
coordinates cannot lift across the resolution at its chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Pathless

private theorem stage_step (X : Stage) (t : Moving X → I)
    (ha : Function.Injective (fun g : Moving X ↦ g.val (t g)))
    (S : ∀ g : Moving X, Split (g.val (t g)))
    (hd : ∀ g, (S g).R ⊆ closure {p | p ∈ (S g).R ∧ p.1 ≠ g.val (t g)})
    (hk : ∀ g, ¬∃ f : C(I, ℝ), ∀ s, (g.val s, f s) ∈ (S g).R) :
    ∃ Y : Stage, Nonempty (Step X Y) := by
  let : LocallyConnectedSpace (X × Circle) := X.circle.loc
  let : ConnectedSpace (X × Circle) := X.circle.conn
  let B := Joint.base S
  have bo : Function.Surjective B := Joint.onto S
  have pull {A : Set (X × Circle)} :=
    isPreconnected_preimage_of_connectedFibers B.continuous.isClosedMap (Joint.mono S) (S := A)
  let : PreconnectedSpace (Joint S) := ⟨by
    simpa using pull isPreconnected_univ (by simp [range_eq_univ.mpr bo])⟩
  let F : C(Joint S, X) := ⟨fun p ↦ (B p).1, continuous_fst.comp B.continuous⟩
  have fo : Function.Surjective F := fun x ↦ by
    obtain ⟨p,hp⟩ := bo (x, 1)
    exact ⟨p, congrArg Prod.fst hp⟩
  let : Nontrivial (Joint S) := fo.nontrivial
  let : FirstCountableTopology (Joint S) := Joint.first S ha
  let : LocallyConnectedSpace (Joint S) := Joint.loc S ha
  let : SeparableSpace (Joint S) := Joint.separable S ha hd
  let : ConnectedSpace (Joint S) :=
    { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }
  let Y : Stage := { carrier := Joint S }
  refine ⟨Y, ⟨F, fo, ?_, ?_⟩⟩
  · intro x
    have he : F ⁻¹' {x} = B ⁻¹' ({x} ×ˢ (univ : Set Circle)) := by
      ext p
      simp [F]
    change IsPreconnected (F ⁻¹' {x})
    rw [he]
    let : ConnectedSpace Circle := by infer_instance
    exact pull (isPreconnected_singleton.prod isPreconnected_univ)
      (by simp [range_eq_univ.mpr bo])
  · intro γ i j
    by_contra hn
    let g : Moving X := ⟨B.comp γ, i, j, hn⟩
    exact hk g ⟨⟨fun s ↦ (γ s).val.2 g, (continuous_apply g).comp
      (continuous_snd.comp (continuous_subtypeVal.comp γ.continuous))⟩,
      fun s ↦ (γ s).property g⟩

/-- One stage suffices to obstruct every moving path in the previous stage. -/
theorem step (X : Stage) : ∃ Y : Stage, Nonempty (Step X Y) := by
  obtain ⟨t, ha, hu⟩ := choose_parameters X
  choose u ht hi hn using hu
  choose S hd hk using fun g ↦ obstruct X g.val (t g) (u g) (ht g) (hi g) (hn g)
  exact stage_step X t ha S hd hk

/-- Start the construction with the circle. -/
def initial : Stage := by
  let : LocallyPathConnectedSpace Circle := Circle.locallyPathConnectedSpace
  let : Nontrivial Circle := Circle.nontrivial
  exact { carrier := Circle }

/-- The inverse limit beginning with the circle. -/
def continuum : Stage := (limit step initial).choose

/-- A nonconstant path would move in some finite coordinate. -/
instance : TotallyPathDisconnectedSpace continuum :=
  (limit step initial).choose_spec.1

/-- The cube of the inverse limit. -/
abbrev Cube := continuum × continuum × continuum

/-- Connected compact Hausdorff spaces with more than one point have cardinality
at least the continuum, and first countability and separability give the reverse bound. -/
theorem cube_card : Cardinal.mk Cube = Cardinal.continuum :=
  Stage.card { carrier := Cube }

/-- A path in the cube is constant in all three projections. -/
theorem pathless_cube : TotallyPathDisconnectedSpace Cube :=
  cube_totallyPathDisconnected continuum inferInstance

/-- Complete normality of the cube would force metrizability of the limit. -/
theorem cube_not_hn : ¬CompletelyNormalSpace Cube :=
  cube_not_completelyNormal continuum inferInstance

end TopologyByExample.Pathless
