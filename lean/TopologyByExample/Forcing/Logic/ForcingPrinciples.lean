/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingTopology
public import TopologyByExample.Forcing.Logic.Principles

/-!
# Forcing views of the universe table

Each of the fourteen principles has a `forced` theorem.
It rewrites forcing the closed statement to explicit conditions
on names for spaces, families of sets, sequences and functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

derive_forcing TransitiveSet
derive_forcing WellFoundedOn
derive_forcing Ordinal
derive_forcing Hartogs
derive_forcing Two
derive_forcing FunctionSpace
derive_forcing FiniteString

namespace Topology

derive_forcing DisjointExpansion
derive_forcing F
derive_forcing ConvergingSet
derive_forcing AlphaOne
derive_forcing AlphaTwo
derive_forcing Al
derive_forcing AdherentImage
derive_forcing BetaSequence
derive_forcing CountablePiCharacter
derive_forcing InjectiveOn
derive_forcing NontrivialSequence
derive_forcing I
derive_forcing IndexedCover
derive_forcing LocallyFiniteFamily
derive_forcing Refines
derive_forcing Paracompact
derive_forcing Subspace
derive_forcing HereditarilyParacompact
derive_forcing CorsonFamily
derive_forcing HasCorsonFamily
derive_forcing Hp
derive_forcing Below
derive_forcing Agree
derive_forcing Total
derive_forcing LiftsOrderAut
derive_forcing GivenByMap
derive_forcing Tr
derive_forcing MengerOpen
derive_forcing Rectangular
derive_forcing ProductOpens
derive_forcing PrefixOpen
derive_forcing CantorOpens
derive_forcing MengerProduct
derive_forcing Mp

end Topology

end TopologyByExample.Forcing.MembershipModel
