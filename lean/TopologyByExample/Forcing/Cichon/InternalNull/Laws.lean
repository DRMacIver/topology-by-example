/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalNull.Values
public import TopologyByExample.Forcing.Cichon.Families.Laws

/-!
# Countable closure of the null ideal in the extension

Small additivity witnesses and small positive sets are both excluded by
the lower bounds. This proves the ideal laws for all internal families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s : Hull.{u}} {p : Thinning.Targets.{u} 4}

theorem NullValues.laws (h : NullValues N s.π p) :
    SigmaIdealIn N (cantorRealsIn N) (NullIn N) := by
  obtain ⟨_, hf⟩ := exists_cantorMap (N := N)
  exact (hf.presentation h.internal).sigmaIdeal h.add h.non (s.omega_below (p.uncountable 0))
    (s.omega_below ((p.uncountable 1).trans_le (p.le 1)))

end TopologyByExample.Forcing.Reflection
