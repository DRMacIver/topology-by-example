/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Cohen.Poset

/-!
# Two families of Cohen reals at stage zero

The conditions are numbered by the first uncountable ordinal. Each condition assigns
finitely many bits to rows in the two families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

/-- Rows in two copies of the first uncountable ordinal. -/
abbrev zeroRows (M : CTM.{u}) : ZFSet.{u} := ZFSet.prod (zfNat 2) (aleph1In M.carrier)

/-- The poset adding both families of reals. -/
abbrev zeroPoset (M : CTM.{u}) : ForcingPoset M.carrier :=
  cohenPoset M.carrier (zeroRows M) (prod_mem zfNat_two_mem aleph1In_mem)

/-- A copy of the Cohen order on the stage indices. -/
structure CohenCopy (M : CTM.{u}) (R e : ZFSet.{u}) : Prop where
  /-- The enumeration belongs to the ground model. -/
  mem : e ∈ M.carrier
  /-- Each index codes a Cohen condition. -/
  func : ZFSet.IsFunc (aleph1In M.carrier) (zeroPoset M).P e
  /-- Zero names the empty condition. -/
  top : apply e ∅ = ∅
  /-- All the Cohen conditions have indices. -/
  onto : ∀ p ∈ (zeroPoset M).P, ∃ i ∈ aleph1In M.carrier, apply e i = p
  /-- The order on indices is pulled back from reverse inclusion. -/
  le : ∀ i ∈ aleph1In M.carrier, ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ R ↔
    apply e j ⊆ apply e i

end TopologyByExample.Forcing.FreeQSet
