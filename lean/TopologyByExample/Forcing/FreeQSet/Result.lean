/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Endpoint
public import TopologyByExample.Forcing.FreeQSet.Opposite
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free or bounded sets with an uncountable Q-set and a small splitting number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open UniverseProfile TransitiveModel

/-- In the model with a designated Q-set, the common presentation names allow
the second family of Cohen reals to remain splitting through the full iteration. -/
theorem exists_hechler_qset :
    ∃ N : CTM.{u}, (withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨R, e, T, _, hc, hs, -, hl, -⟩ := exists_initial M
  refine exists_profile hGCH hs fun B hb G hg ↦ ?_
  obtain ⟨A, ha⟩ := hb.names hs.table
  have h : Setup B R e T A := ⟨hc, hs, hl, hb, ha⟩
  exact h.splitting (omega_subset_alephNatIn 2 ZFSet.omega_zero) hg

assert_standard_axioms exists_hechler_qset

end TopologyByExample.Forcing.FreeQSet
