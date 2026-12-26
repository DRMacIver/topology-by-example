/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.PowerCohen
public import TopologyByExample.Forcing.OpenColouringRow.CohenColours
import TopologyByExample.Forcing.QSetIteration.Ground

/-!
# A colour pair over a common ground

Keep GCH and the new colour pair together after the Cohen step, as in
`CohenColours` by Claude (Anthropic's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel KeptPair CohenReal

theorem builds_colour_pair : CTM.Builds Ground.{u} fun M ↦
    GCHIn M.carrier ∧ ∃ D : Bool → ZFSet.{u}, IsColourPair M.carrier D := by
  refine CTM.Builds.single fun M hg ↦ ?_
  refine CTM.Next.of_splits (realPoset M.carrier) realPoset_splits fun _ hG ↦ ?_
  exact ⟨ccc_small_preserves_gchIn M _ realPoset_hasCCC
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)) hg.1 hG,
    exists_isColourPair M hG⟩

end TopologyByExample.Forcing.Signed
