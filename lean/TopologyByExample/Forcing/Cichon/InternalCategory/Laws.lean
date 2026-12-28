/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Values
public import TopologyByExample.Forcing.Cichon.Families.Laws

/-!
# The internal meagre ideal is a proper σ-ideal

The uncountability of the predicted additivity and uniformity gives
closure under internal countable unions and inclusion of all internal
countable sets. The uniformity witness gives properness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s : Hull.{u}} {p : Thinning.Targets.{u} 4}

theorem MeagreValues.laws (h : MeagreValues N s.π p) :
    SigmaIdealIn N (omegaFunsIn N) (MeagreIn N) :=
  h.internal.baire.sigmaIdeal h.add h.non (s.omega_below (p.uncountable 2))
    (s.omega_below (p.uncountable 3))

end TopologyByExample.Forcing.Reflection
