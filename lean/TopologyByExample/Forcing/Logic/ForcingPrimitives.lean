/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingViews
public import TopologyByExample.Forcing.Logic.Cartesian
public import TopologyByExample.Forcing.Logic.Products

/-!
# Primitives for forcing views

These views keep coded relations, maps and natural numbers
as usable predicates in statements with names as parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

forcing_atom Included
forcing_atom Edge
forcing_atom Maps
forcing_atom BoundedBy
forcing_atom UnionOf
forcing_atom Naturals
forcing_atom IsZero
forcing_atom Next

forcing_atom Ordered

derive_forcing InProduct
derive_forcing Product
derive_forcing RelationOn

end TopologyByExample.Forcing.MembershipModel
