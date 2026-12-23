/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.RowSouslin
public import TopologyByExample.Forcing.PnRows.Kill

/-!
# Martin's axiom for σ-centred posets without Souslin trees and with finite covers

Let `S` be a set of nodes in a model of the generalised continuum hypothesis. If the extensions
which keep the nodes allow the thinning of families of finite sets, then there is a finite support
iteration in whose last model Martin's axiom for σ-centred posets holds, `2 ^ ω = 2 ^ ω₁ = ω₂`,
there are no Souslin trees, and the principle of finite covers for compact L-spaces holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}}

/-- **The iteration of the row**, with the thinning of families of finite sets as the only
hypothesis on the extensions which keep the nodes. -/
theorem exists_row_of_isThinning {S : ZFSet.{u}} (hS : IsGroundNodes M.carrier S)
    (hGCH : GCHIn M.carrier) (hN : IsThinning M (NodeClass M S)) :
    ∃ B : Book M, ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      MartinAxiomSigmaCentredIn (M.extend _ hG).carrier ∧
        ContinuumEqAleph2In (M.extend _ hG).carrier ∧
          PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
            ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
              CoveredNodesIn (M.extend _ hG).carrier :=
  exists_row_iteration hS hGCH (empty_mem _) fun B _ hα hP _ hF₀ _ hp ↦
    exists_next_destroys hN B hα hP hF₀ ∅ hp

assert_standard_axioms exists_row_of_isThinning

end TopologyByExample.Forcing.PnRows
