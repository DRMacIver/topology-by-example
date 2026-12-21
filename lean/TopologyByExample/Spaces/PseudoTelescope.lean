/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Homology
public import TopologyByExample.Spaces.SeparableExtension.Local
public import TopologyByExample.Spaces.DyadicTelescope.Euler

/-!
# A pseudocompact extension of the dyadic telescope

The fifth integral homology group is still not finitely generated.
All rational Betti numbers agree with those of the five-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PseudoTelescope

/-- The south pole of the initial sphere. -/
def base : DyadicTelescope.Space := DyadicTelescope.level 0 (CWManifolds.euclSphereSouthPole 5)

/-- The telescope with a dense set of isolated points specialising to the basepoint. -/
abbrev Space := SeparableExtension.Point base false

instance : Nonempty Space := ⟨.old base⟩

/-- Distinct points are distinguished by open sets. -/
theorem t0 : T0Space Space := SeparableExtension.t0 base false

/-- The original points form a Hausdorff subspace and the added points are isolated. -/
theorem quasiSober : QuasiSober Space := SeparableExtension.quasiSober base false

/-- Add the compact set consisting of the pole and the extra points. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have := DyadicTelescope.locallyCompact
  exact SeparableExtension.sigmaCompact base

/-- Each new point is isolated. -/
theorem isolated : HasIsolatedPoint Space :=
  ⟨⟨.extra 0, SeparableExtension.open_extra 0⟩⟩

/-- Real functions are constant on the dense set of added points. -/
theorem strong : StronglyConnectedSpace Space :=
  SeparableExtension.strong base

/-- Adding the extra points together with their common specialisation
enlarges any compact neighbourhood to one in the extension. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace Space := by
  have := DyadicTelescope.locallyCompact
  exact SeparableExtension.weaklyLocallyCompact base inferInstance

/-- Every loop lifts to the finer topology. -/
theorem simplyConnected : SimplyConnectedSpace Space :=
  SeparableExtension.simplyConnected base DyadicTelescope.simplyConnected

/-- The only nonzero Betti numbers occur in degrees zero and five. -/
theorem euler : EulerCharacteristicZeroSpace Space :=
  SeparableExtension.euler base DyadicTelescope.euler

/-- Integral homology remains torsion-free. -/
theorem torsionFree : TorsionFreeHomologySpace Space :=
  SeparableExtension.torsionFreeHomology base DyadicTelescope.torsionFree

/-- Finite generation would descend to the telescope. -/
theorem infinite : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ DyadicTelescope.infinite (SeparableExtension.reflects_fgHomology base h)

end TopologyByExample.PseudoTelescope
