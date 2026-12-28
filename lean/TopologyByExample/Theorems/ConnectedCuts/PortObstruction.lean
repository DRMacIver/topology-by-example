/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.TraceNorm
public import TopologyByExample.Theorems.ConnectedCuts.Ports

/-!
# Separated labelled endpoints cannot realize the norm hull

In each half an injective clopen trace map into the restricted norm cover
has countable domain if clopens separate the labelled endpoints. When both
halves have this property, their cuts cannot contain all infinite-subspace
indicators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
  {p q : Coordinate → X} {H : Set X}

theorem Orients.countable_of_separates (h : Orients p q H)
    (hH : IsClopen H) (hk : ConstantKernel p q)
    (hs : Separates h.port) (hc : cutSet p q ⊆ covered) :
    {U : Set H | IsClopen U}.Countable :=
  countable_clopens_of_norm hs (h.hits hH hk) fun U hu ↦ hc (h.trace_mem hH U hu)

theorem countable_cuts_of_separates (hk : ConstantKernel p q)
    (hH : IsClopen H) (h : Orients p q H) (hs : Separates h.port)
    (hs' : Separates h.compl.port) (hc : cutSet p q ⊆ covered) :
    (cutSet p q).Countable :=
  countable_cuts_of_halves (h.countable_of_separates hH hk hs hc)
    (h.compl.countable_of_separates hH.compl hk hs' hc) p q

theorem not_subset_norm_cover (hk : ConstantKernel p q)
    (hh : (subgroup : Set Bits) ⊆ cutSet p q) (hH : IsClopen H)
    (h : Orients p q H) (hs : Separates h.port) (hs' : Separates h.compl.port) :
    ¬ cutSet p q ⊆ covered :=
  fun hc ↦ subgroup_uncountable ((countable_cuts_of_separates hk hH h hs hs' hc).mono hh)

theorem not_subset_hull (hk : ConstantKernel p q)
    (hh : (subgroup : Set Bits) ⊆ cutSet p q) (hH : IsClopen H)
    (h : Orients p q H) (hs : Separates h.port) (hs' : Separates h.compl.port) :
    ¬ cutSet p q ⊆ hull :=
  fun hc ↦ not_subset_norm_cover hk hh hH h hs hs' (hc.trans hull_covered)

end TopologyByExample.ConnectedCuts.Boolean
