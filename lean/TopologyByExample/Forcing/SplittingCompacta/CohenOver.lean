/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.CountablyClosed.AddSubsets
import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
import TopologyByExample.Forcing.CountablyClosed.Basic
import TopologyByExample.Forcing.CountablyClosed.NewSubsets
import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Adding `ℵ₂` Cohen reals

The extension of a model of the continuum hypothesis by `ℵ₂` Cohen reals splits with supports over
the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

/-- After adding `ℵ₂` Cohen reals to a model of CH the extension splits with supports over it. -/
theorem cohenPoset_aleph2_splittingOver (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem) G) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  refine cohenPoset_splittingOver M aleph2In_mem hG ?_
  have h := (cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG).2
  rwa [ccc_aleph2In_eq M _ (cohenPoset_hasCCC aleph2In_mem) hG] at h

end TopologyByExample.Forcing.SplittingCompacta
