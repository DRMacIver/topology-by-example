/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWKlein
import TopologyByExample.Theorems.CWCylinders
public import TopologyByExample.Spaces.CWWildTwins

/-!
# Contractible attachments to the Klein bottle

An attached interval leaves finitely many orbits and an attached oscillating
cylinder gives infinitely many. Attaching two oscillating cylinders on opposite
ends of a prism restores a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWKleinBottle

open CWComplexes Wild GraphStick

attribute [local instance] cwComplexSpace homogeneous nontrivial

theorem cylinder_not_homogeneous : ¬HomogeneousSpace (CWKleinBottle × I) :=
  CWComplexes.cylinder_not_homogeneous

theorem punctured (x : CWKleinBottle) : IsPreconnected ({x}ᶜ : Set CWKleinBottle) := by
  let J := Ico (-1 : ℝ) 1
  let a : J := ⟨0, by norm_num [J]⟩
  let b : J := ⟨-1, by norm_num [J]⟩
  have : Nontrivial J := ⟨a,b, fun h ↦ by
    have he : (0 : ℝ) = -1 := congrArg Subtype.val h
    norm_num at he⟩
  have : PathConnectedSpace J :=
    isPathConnected_iff_pathConnectedSpace.mp ((convex_Ico _ _).isPathConnected ⟨_, a.property⟩)
  let f (p : J × J) := q (p.1,p.2)
  have hc : Continuous f := q_cont.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))
  have he : f '' {(a,a)}ᶜ = {q 0}ᶜ := by
    ext z
    constructor
    · rintro ⟨⟨u,v⟩, h, rfl⟩ hz
      have hp : (u.val,v.val) = (0,0) :=
        square_inj ⟨u.property, v.property⟩ ⟨a.property,a.property⟩ hz
      exact h (Prod.ext (Subtype.ext (congrArg Prod.fst hp)) (Subtype.ext (congrArg Prod.snd hp)))
    · intro hz
      obtain ⟨⟨u,v⟩, ⟨hu,hv⟩, rfl⟩ := square_surj z
      exact ⟨(⟨u,hu⟩,⟨v,hv⟩), fun h ↦ hz (congrArg f (show _ = (a,a) from h)), rfl⟩
  have hp := (prod_compl_singleton_isPreconnected a a).image f hc.continuousOn
  rw [he] at hp
  obtain ⟨φ,rfl⟩ := homogeneous.out (q 0) x
  have hi := hp.image φ φ.continuous.continuousOn
  change IsPreconnected (φ.toEquiv '' _) at hi
  rw [Equiv.image_compl, image_singleton] at hi
  exact hi

private theorem noFpp : ¬FixedPointProperty CWKleinBottle :=
  fun _ ↦ not_hfpp HomeoGroups.fixedPointProperty_hfpp

/-- An interval attached at the image of the origin. -/
abbrev Stick := CWStick CWKleinBottle (q 0)

namespace Stick

theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace
theorem compact : CompactSpace Stick := cwStick_compactSpace
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace (x₀ := q 0)).toPreconnectedSpace
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (punctured _)
theorem fpp : ¬FixedPointProperty Stick := cwStick_not_fixedPointProperty noFpp
theorem not_homogeneous : ¬HomogeneousSpace Stick := cwStick_not_homogeneous (punctured _)
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  have := cw_compact_finiteDimensional (X := CWKleinBottle)
  have := cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous (X := CWKleinBottle)
  exact cwStick_finitelyManyOrbits (punctured _)
theorem asph : AsphericalSpace Stick := cwStick_aspherical_iff.mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr euler
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ not_torsionFreeHomology (cwStick_torsionFreeHomology_iff.mp h)
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ not_trivialFirstHomology (cwStick_trivialFirstHomology_iff.mp h)

end Stick

/-- A single oscillating cylinder attached at a vertex. -/
abbrev Single := Attach (point CWKleinBottle)

namespace Single

theorem cw : CWComplexSpace Single := attach_cw
theorem compact : CompactSpace Single := attach_compact
theorem connected : PreconnectedSpace Single := attach_connected
theorem hfpp : HomeomorphismFixedPointProperty Single := attach_hfpp punctured
theorem orbits : ¬FinitelyManyOrbitsSpace Single := attach_infinite punctured
theorem fpp : ¬FixedPointProperty Single := attach_noFpp noFpp

theorem asph : AsphericalSpace Single :=
  (asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)).mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Single :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)).mpr euler
theorem homology : ¬TorsionFreeHomologySpace Single :=
  fun h ↦ not_torsionFreeHomology
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)).mp h)
theorem first : ¬TrivialFirstHomologySpace Single :=
  fun h ↦ not_trivialFirstHomology
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)).mp h)

end Single

/-- Two oscillating cylinders attached at opposite prism vertices. -/
abbrev Double := Paired (point CWKleinBottle)

namespace Double

theorem cw : CWComplexSpace Double := paired_cw
theorem compact : CompactSpace Double := paired_compact
theorem connected : PreconnectedSpace Double := paired_connected
theorem hfpp : ¬HomeomorphismFixedPointProperty Double := by
  obtain ⟨g, hg, hi, h₀, h₁⟩ := vertical_motion
  exact paired_motion g hg hi (h₀ _) h₁
theorem orbits : ¬FinitelyManyOrbitsSpace Double := paired_infinite

theorem asph : AsphericalSpace Double :=
  (asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)).mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Double :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)).mpr euler
theorem homology : ¬TorsionFreeHomologySpace Double :=
  fun h ↦ not_torsionFreeHomology
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)).mp h)
theorem first : ¬TrivialFirstHomologySpace Double :=
  fun h ↦ not_trivialFirstHomology
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)).mp h)

end Double

end TopologyByExample.CWKleinBottle
