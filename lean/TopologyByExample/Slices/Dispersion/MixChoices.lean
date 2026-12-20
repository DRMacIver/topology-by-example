/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Mix
public import TopologyByExample.Slices.Dispersion.FanHomology
public import TopologyByExample.Slices.Dispersion.Algebra
import all TopologyByExample.Slices.Dispersion.Sine
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.LeafBundle002

/-!
# Algebraic choices along the bridge

For non-semilocally contractible spaces use one closed sine curve or the
shrinking bouquet, according to the requested finite generation sign.
The circle and projective plane supply the other changes independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Pilot

open PilotBridge PolishSpaces SatW1SineCurve

variable {X : Type} [TopologicalSpace X] {a b z p g D m s c t h w F : Prop}

/-- A connected summand with a marked closed point can also be used on a bridge. -/
theorem Summand.mix (u : Summand X g D t h) [PreconnectedSpace X] [T1Space X]
    (hf : FixedPointProperty X ↔ F) :
    Mix True True True True g D True True True t h True F := by
  obtain ⟨⟨x⟩, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw⟩ := u
  exact ⟨X, inferInstance, inferInstance, ⟨x, isClosed_singleton⟩,
    iff_true_intro (alphaOne_iff.mpr ha), iff_true_intro hb, iff_true_intro hz,
    iff_true_intro hp, hg, hd, iff_true_intro hm, iff_true_intro hs, iff_true_intro hc,
    ht, hh, iff_true_intro hw, hf⟩

/-- Rotation has no fixed point. -/
theorem circleMix : Mix True True True True True True True True True True False True False := by
  apply circleSummand.mix
  refine iff_false_intro fun hf ↦ ?_
  obtain ⟨x, hx⟩ := hf.out (fun x ↦ -x) continuous_neg
  exact x.neg_ne_self hx

/-- Torsion and nontrivial first homology with the fixed-point property. -/
theorem planeMix :
    Mix True True True True True False True True True False False True True := by
  have := RealProjectivePlane.metrizableSpace
  have := RealProjectivePlane.pathPreconnectedSpace
  exact projectiveSummand.mix (iff_true_intro realProjectivePlane_fixedPointProperty)

/-- Two path components, with positive finite generation. -/
theorem sineMix :
    Mix True True True True True True False True True True True True True := by
  let y := ClosedTopologistsSineCurve.origin
  exact ⟨ClosedTopologistsSineCurve, inferInstance, inferInstance, ⟨y, isClosed_singleton⟩,
    iff_true_intro alphaOne_of_firstCountable, iff_true_intro inferInstance,
    iff_true_intro sine_dimension, iff_true_intro CountablePiWeight.of_second,
    iff_true_intro closedSineCurve_finitelyGeneratedHomologySpace,
    iff_true_intro closedSineCurve_hasCountableDispersionSet, iff_false_intro no_semi,
    iff_true_intro strong_of_paracompact, iff_true_intro subparacompact_compact,
    iff_true_intro ((torsionFree_iff () y).mp (PilotSine.torsionFree ())).2,
    iff_true_intro closedSineCurve_trivialFirstHomologySpace, iff_true_intro sine_weight,
    iff_true_intro closedSineCurve_fixedPointProperty⟩

/-- Infinitely many path components, with no other change from the sine curve. -/
theorem fanMix :
    Mix True True True True False True False True True True True True True :=
  ⟨PilotFan.Space, inferInstance, inferInstance, ⟨_, PilotFan.closed_vertex⟩,
    iff_true_intro PilotFan.alphaOne, iff_true_intro PilotFan.baireSpace,
    iff_true_intro PilotFan.countableDimensionalSpace, iff_true_intro PilotFan.countablePiWeight,
    iff_false_intro PilotFan.not_finitelyGeneratedHomologySpace,
    iff_true_intro PilotFan.hasCountableDispersionSet,
    iff_false_intro PilotFan.not_semiContractible,
    iff_true_intro PilotFan.stronglyParacompact, iff_true_intro PilotFan.subparacompact,
    iff_true_intro PilotFan.torsionFreeFundamentalGroupSpace,
    iff_true_intro PilotFan.trivialFirstHomologySpace,
    iff_true_intro PilotFan.weightAtMostContinuum,
    iff_true_intro PilotFan.fixedPointProperty⟩

/-- Choose the number of path components, leaving all other inputs free. -/
theorem chooseComponents (hm : m → g) :
    Mix True True True True g True m True True True True True True := by
  by_cases he : m
  · simpa only [he, hm he] using neutral.mix
  by_cases hg : g
  · simpa only [he, hg] using sineMix
  simpa only [he, hg] using fanMix

/-- Introduce first homology or torsion when the available signs permit it. -/
theorem Mix.algebra (u : Mix a b z p g D m s c True True w F)
    (ht : ¬t → ¬D ∧ ¬h) (hh : ¬h → ¬t ∨ ¬F) :
    Mix a b z p g D m s c t h w F := by
  by_cases he : t
  · by_cases he' : h
    · simpa only [he, he'] using u
    have hf := (hh he').resolve_left (not_not.mpr he)
    simpa only [he, he', hf, and_true, and_false] using u.join circleMix
  obtain ⟨hd, hn⟩ := ht he
  simpa only [he, hd, hn, and_true, and_false] using u.join planeMix

/-- Combine all thirteen input signs in the stated range. -/
theorem mixChoices (hc : c → s) (hm : m → g) (ht : ¬t → ¬D ∧ ¬h) (hh : ¬h → ¬t ∨ ¬F) :
    Mix a b z p g D m s c t h w F := by
  have u : Supply a b z p D True s c w F := combine (fun _ ↦ trivial) hc (chooseWeight w)
  apply Mix.algebra _ ht hh
  simpa only [and_true, true_and] using u.mix.join (chooseComponents hm)

end TopologyByExample.Pilot
