/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Implications for Toronto spaces

The two questions about zero sets have positive answers under GCH.
All four implications concern arbitrary spaces, with no separation or
cardinality hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.TorontoImplications

/-- Must every cozero set in a Toronto space have a disjoint cozero set
whose union with it is dense? -/
def cozero : Prop :=
  ∀ (X : Type) [TopologicalSpace X], TorontoSpace X → CozeroComplementedSpace X

/-- Must every two disjoint zero sets in a Toronto space have a clopen separator? -/
def strongZero : Prop :=
  ∀ (X : Type) [TopologicalSpace X], TorontoSpace X → StronglyZeroDimensionalSpace X

/-- Is the fundamental group of a Toronto space finitely generated at every basepoint? -/
def finiteGeneration : Prop :=
  ∀ (X : Type) [TopologicalSpace X], TorontoSpace X → FinitelyGeneratedFundamentalGroupSpace X

/-- In a Toronto space, must sufficiently small based loops contract in the ambient space? -/
def semilocal : Prop :=
  ∀ (X : Type) [TopologicalSpace X], TorontoSpace X → LocalHomotopy.SemiSimple X

end TopologyByExample.OpenProblems.TorontoImplications
