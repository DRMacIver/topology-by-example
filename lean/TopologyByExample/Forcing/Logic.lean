/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Universe
public import TopologyByExample.Forcing.Logic.Answers
public import TopologyByExample.Forcing.Logic.CubeLaws
public import TopologyByExample.Forcing.Logic.CantorChoice
public import TopologyByExample.Forcing.Logic.CantorCompact
public import TopologyByExample.Forcing.Logic.CubePartitions
public import TopologyByExample.Forcing.Logic.ChoiceCosts
public import TopologyByExample.Forcing.Logic.ChoiceHierarchy
public import TopologyByExample.Forcing.Logic.ForcingTheorem
public import TopologyByExample.Forcing.Logic.GraphRecursion
public import TopologyByExample.Forcing.Logic.QuotientIso
public import TopologyByExample.Forcing.Logic.SymmetricZF
public import TopologyByExample.Forcing.Logic.ForcingPrinciples
public import TopologyByExample.Forcing.Logic.SequenceForcing
public import TopologyByExample.Forcing.Logic.ForcedCantor
public import TopologyByExample.Forcing.Logic.GroundNaturals
public import TopologyByExample.Forcing.Logic.CantorIndependence
public import TopologyByExample.Forcing.Logic.CohenJ
public import TopologyByExample.Forcing.Logic.CohenRow
public import TopologyByExample.Forcing.Logic.ForcingOrdinals
public import TopologyByExample.Forcing.Logic.LegacyCosts
public import TopologyByExample.Forcing.Logic.MultipleChoiceEquivalent
public import TopologyByExample.Forcing.Logic.CohenWitnesses

/-!
# The membership library

This is the entry point for work using only Lean and the membership
language. The standalone package in `lean/Foundations` checks the
same files with no external libraries. A downstream proof can use
a narrower import from `Forcing.Logic` to reduce compilation time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/
