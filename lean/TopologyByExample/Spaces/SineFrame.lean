/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArclessFrame
public import TopologyByExample.Spaces.ArclessDecomposableProperties
import TopologyByExample.Theorems.TinyBundle058

/-!
# A frame built from copies of the iterated radial sine continuum

Choose distinct points of the continuum as endpoints of every edge. The frame
inherits total path disconnectedness and a countable dispersion set, and the
cyclic permutation of coordinates has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SineFrame

open SineInsertionConstruction (Space)

/-- Common first endpoint of the model edge. -/
def p : Space := (exists_pair_ne Space).choose

/-- Common second endpoint of the model edge. -/
def q : Space := (exists_pair_ne Space).choose_spec.choose

/-- The two endpoint labels are distinct. -/
theorem ne : p ≠ q := (exists_pair_ne Space).choose_spec.choose_spec

/-- The four-coordinate frame over the iterated radial sine continuum. -/
abbrev Frame := ArclessFrame.Space p q

instance : Nontrivial Frame := ArclessFrame.nontrivial ne

/-- The frame admits a countable dispersion set. -/
theorem dispersion : HasCountableDispersionSet Frame := by
  have : HasCountableDispersionSet Space :=
    SpaceProperties.ArclessDispersion.hasCountableDispersionSet
  exact inferInstanceAs (HasCountableDispersionSet (ArclessFrame.Space p q))

/-- Rotation of the four coordinates precludes the fixed-point property. -/
theorem not_fixedPointProperty : ¬ FixedPointProperty Frame :=
  ArclessFrame.not_fixedPointProperty ne

/-- Each point is fixed by a nonidentity transposition. -/
theorem stabilizer (x : Frame) :
    ∃ e : Frame ≃ₜ Frame, e x = x ∧ e ≠ Homeomorph.refl Frame :=
  ArclessFrame.exists_nonidentity_fixing ne x

/-- The frame has a nonidentity homeomorphism. -/
theorem not_rigid : ¬ RigidSpace Frame := ArclessFrame.not_rigidSpace ne

end TopologyByExample.SineFrame
