/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Prepared
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingCohen
public import TopologyByExample.Forcing.QSetColumns.Models
import all TopologyByExample.Forcing.TightnessKept.QSets
import all TopologyByExample.Forcing.QSetColumns.Models

/-!
# Test two extra properties on a Q-set iteration

The profile, the splitting columns and the inseparable steps are all
read from exactly the same book and the same generic. The tree choice is
a parameter of the book.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open UniverseProfile TopologyByExample.Forcing.SplittingColumns

/-- Both choices of tree bookkeeping, with the whole joint conclusion. -/
theorem qset_columns (sh : Bool) : CTM.Builds Ground fun N : CTM.{u} =>
    (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      InseparableStepsIn N.carrier := by
  apply prepare_cohen.step
  rintro M ⟨M₀, d, h⟩
  obtain ⟨B, hr, ht, hcode⟩ := h.cohenBook sh
  refine CTM.Next.of_change M (B.poset B.index_top)
    (fun he => continuumEqAleph2In_implies_not_chIn he.2.1 (gchIn_implies_chIn h.gch)) ?_
  intro G hG
  obtain ⟨hT, hQ, htow, hfit⟩ := hcode G hG
  obtain ⟨hc, hp⟩ := hr.cardinals h.gch hG
  have hd := And.intro h.sub (And.intro h.gch (And.intro h.labels
    (And.intro h.finite (And.intro h.join (And.intro hr ht)))))
  exact ⟨hfit.coding hT hQ htow, hc, SplittingColumns.splittingColumnsIn_of_ready hd hc hp,
    inseparableStepsIn_of_ready hd⟩

end Signed

end TopologyByExample.Forcing
