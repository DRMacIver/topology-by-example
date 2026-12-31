/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PFAFor
public import TopologyByExample.Axioms.PFAConsequences

/-!
# Consequences and the model for the universe-polymorphic Proper Forcing Axiom

The universe of the forcing axioms on the reals is fixed. Lift orders
from that universe to apply the axiom and project the resulting filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

open SetTheory

universe u

namespace SetTheory.PFAFor

theorem oca (h : PFAFor.{u}) : OCA := oca_of_pfa h.base

theorem no_tower (h : PFAFor.{u}) : ¬ OrdinalCombinatorics.ExistsNSVTower :=
  not_existsNSVTower_of_pfa h.base

end SetTheory.PFAFor

namespace Forcing

/-- The standard PFA certificate applies unchanged. -/
noncomputable def pfaForConsistent : ConsistentRelativeToSupercompact PFAFor.{0} :=
  pfaConsistentRelativeToSupercompact

end Forcing

end TopologyByExample
