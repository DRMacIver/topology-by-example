/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Factors
public import TopologyByExample.Slices.Dispersion.StarBlock
public import TopologyByExample.Slices.Dispersion.Open
public import TopologyByExample.Slices.Dispersion.Closed
public import TopologyByExample.Slices.Dispersion.Dimension
public import TopologyByExample.Slices.Dispersion.Weight

/-!
# Independent choices in the bridge family

Each factor can be omitted by using the neutral factor in its place.
We separate individual choices of spaces from the formal proof of
which combinations of signs they give.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- Choose the countable star only when α₁ should fail. -/
theorem chooseAlpha (a : Prop) : Supply a True True True True True True True True True := by
  by_cases h : a
  · simpa only [h] using neutral
  simpa only [h] using PilotStar.available.supply

/-- Choose the open extension of the rationals only when Baire should fail. -/
theorem chooseBaire (b : Prop) : Supply True b True True True True True True True True := by
  by_cases h : b
  · simpa only [h] using neutral
  simpa only [h] using available_openRat.supply

/-- Use the Rubin–Schori–Walsh space to lose countable dimension. -/
theorem chooseDimension (z : Prop) : Supply True True z True True True True True True True := by
  by_cases h : z
  · simpa only [h] using neutral
  simpa only [h] using dimensionSupply

/-- Choose the open extension of the uncountable discrete space to lose countable π-weight. -/
theorem choosePi (p : Prop) : Supply True True True p True True True True True True := by
  by_cases h : p
  · simpa only [h] using neutral
  simpa only [h] using available_openDiscrete.supply

/-- The closed extensions supply three combinations of covering properties. -/
theorem chooseCover {s c : Prop} (h : c → s) :
    Supply True True True True True True s c True True := by
  by_cases hc : c
  · simpa only [hc, h hc] using neutral
  by_cases hs : s
  · simpa only [hs, hc] using available_fork.supply
  simpa only [hs, hc] using available_closedNat.supply

/-- A square or a corner cube supplies failure of countable dispersion with either
semilocal sign. The neutral factor keeps both properties. -/
theorem chooseDispersion {D m : Prop} (h : D → m) :
    Supply True True True True D m True True True True := by
  by_cases hd : D
  · simpa only [hd, h hd] using neutral
  by_cases hm : m
  · simpa only [hd, hm] using squarePiece.supply (isClosed_singleton (x := (0, 0)))
  simpa [hd, hm] using (cornerPiece .plain).supply
    (isClosed_singleton (x := PilotCorner.up .plain 0))

/-- The real line gives the negative fixed-point sign. -/
theorem chooseFixed (F : Prop) : Supply True True True True True True True True True F := by
  by_cases hf : F
  · simpa only [hf] using neutral
  simpa only [hf] using line

/-- Assemble all ten input signs once the weight choice is supplied. -/
theorem combine {a b z p D m s c w F : Prop} (hd : D → m) (hc : c → s)
    (hw : Supply True True True True True True True True w True) :
    Supply a b z p D m s c w F := by
  have h := ((chooseAlpha a).join (chooseBaire b)).join (chooseDimension z)
  have k := ((choosePi p).join (chooseDispersion hd)).join (chooseCover hc)
  simpa only [true_and, and_true] using ((h.join k).join hw).join (chooseFixed F)


/-- A sequence with many limits gives a failure of the weight bound. -/
theorem chooseWeight (w : Prop) : Supply True True True True True True True True w True := by
  by_cases hw : w
  · simpa only [hw] using neutral
  simpa only [hw] using weightSupply

/-- All bridge choices with a cut point. -/
theorem connectedRows {a b z p D m s c w F : Prop} (hd : D → m) (hc : c → s) :
    ∃ (X : Type) (_ : TopologicalSpace X), BridgeRow X a b z p D m s c w F True :=
  (combine hd hc (chooseWeight w)).realize

end TopologyByExample.Pilot
