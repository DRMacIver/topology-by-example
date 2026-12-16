/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart03
public import TopologyByExample.Cardinals.ConsolidatedPart05
public import TopologyByExample.Cardinals.ConsolidatedPart06
public import TopologyByExample.Cardinals.ConsolidatedPart08
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ConsolidatedPart08

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart09`

Consolidated from 21 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.LargePowerPlateauRecipes
section _Consolidated_001

/-!
# Classic Six profiles from the cube of weight ℵ₁

These sums yield 910 profiles simultaneously. Of these, 24 have no
invariant between ℵ₀ and the continuum, but fail the GCH test. The other
886 have a gap ruling out CH itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace Plateau

/-- Sums passing the CH test and failing the GCH test. -/
def chRecipes : List Recipe := [
  (.small (.chi 7), [.small (.dup 7), .marked 0]),
  (.small (.chi 7), [.small (.dup 7), .punct, .marked 0]),
  (.small (.chi 7), [.small (.dup 7), .part 1, .marked 0]),
  (.small (.dup 7), [.sig 8, .marked 1]),
  (.small (.dup 7), [.sig 8, .punct, .marked 1]),
  (.small (.dup 7), [.sig 8, .part 2, .marked 1]),
  (.small (.chi 7), [.partialAD 0]),
  (.small (.chi 7), [.punct, .partialAD 0]),
  (.small (.chi 7), [.part 1, .partialAD 0]),
  (.small (.chi 7), [.marked 1, .partialAD 0]),
  (.fort 8, [.marked 1]),
  (.small (.chi 7), [.punct, .marked 1, .partialAD 0]),
  (.small (.chi 7), [.part 2, .marked 1, .partialAD 0]),
  (.fort 8, [.punct, .marked 1]),
  (.fort 8, [.part 2, .marked 1]),
  (.fort 8, [.sig 9, .marked 2]),
  (.fort 8, [.sig 9, .punct, .marked 2]),
  (.fort 8, [.sig 9, .part 3, .marked 2]),
  (.fort 8, [.partialAD 1]),
  (.fort 8, [.punct, .partialAD 1]),
  (.fort 8, [.part 2, .partialAD 1]),
  (.fort 8, [.marked 2, .partialAD 1]),
  (.fort 8, [.punct, .marked 2, .partialAD 1]),
  (.fort 8, [.part 3, .marked 2, .partialAD 1])
]

/-- Sums with a gap below the continuum, part 1. -/
def gapRecipes1 : List Recipe := [
  (.cube, []),
  (.small (.niem 1), [.cube]),
  (.small (.sorg 7), [.cube]),
  (.small (.niem 1), [.small (.sorg 7), .cube]),
  (.small (.niem 7), [.cube]),
  (.punct, []),
  (.part 0, []),
  (.apex, []),
  (.small (.niem 1), [.punct]),
  (.small (.niem 1), [.part 0]),
  (.small (.niem 1), [.apex]),
  (.small (.niem 7), [.punct]),
  (.small (.niem 7), [.part 0]),
  (.dense 0, []),
  (.cube, [.dense 0]),
  (.punct, [.dense 0]),
  (.dense 0, [.part 1]),
  (.tail 0, [.cube]),
  (.small (.pr 1), [.cube]),
  (.tail 0, [.small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.niem 7), .cube]),
  (.tail 0, [.punct]),
  (.tail 0, [.part 0]),
  (.tail 0, [.apex]),
  (.small (.pr 1), [.punct]),
  (.small (.pr 1), [.part 0]),
  (.small (.pr 1), [.apex]),
  (.small (.pr 1), [.small (.niem 7), .punct]),
  (.small (.pr 1), [.small (.niem 7), .part 0]),
  (.kat 0, []),
  (.cube, [.kat 0]),
  (.tallApex, []),
  (.punct, [.kat 0]),
  (.kat 0, [.part 1]),
  (.bern, [.cube]),
  (.small (.niem 1), [.bern, .cube]),
  (.small (.pr 7), [.cube]),
  (.bern, [.punct]),
  (.bern, [.part 0]),
  (.small (.niem 1), [.bern, .punct]),
  (.small (.niem 1), [.bern, .part 0]),
  (.small (.pr 7), [.punct]),
  (.small (.pr 7), [.part 0]),
  (.small (.pr 7), [.kat 0]),
  (.small (.pr 7), [.cube, .kat 0]),
  (.small (.pr 7), [.punct, .kat 0]),
  (.small (.pr 7), [.kat 0, .part 1]),
  (.wide 0, []),
  (.cube, [.wide 0]),
  (.small (.chi 7), [.wide 0]),
  (.small (.chi 7), [.cube, .wide 0]),
  (.small (.niem 7), [.wide 0]),
  (.small (.niem 7), [.cube, .wide 0]),
  (.kat 0, [.wide 0]),
  (.cube, [.kat 0, .wide 0]),
  (.punct, [.wide 0]),
  (.wide 0, [.part 1]),
  (.small (.chi 7), [.punct, .wide 0]),
  (.small (.chi 7), [.wide 0, .part 1]),
  (.small (.niem 7), [.punct, .wide 0]),
  (.small (.niem 7), [.wide 0, .part 1]),
  (.punct, [.kat 0, .wide 0]),
  (.kat 0, [.wide 0, .part 1]),
  (.wide 0, [.kat 1]),
  (.cube, [.wide 0, .kat 1]),
  (.punct, [.wide 0, .kat 1]),
  (.wide 0, [.kat 1, .part 2]),
  (.sig 8, [.cube, .wide 1]),
  (.kat 0, [.wide 1]),
  (.cube, [.kat 0, .wide 1]),
  (.sig 8, [.punct, .wide 1]),
  (.sig 8, [.wide 1, .part 2]),
  (.punct, [.kat 0, .wide 1]),
  (.kat 0, [.wide 1, .part 2]),
  (.small (.dup 1), [.cube]),
  (.small (.niem 1), [.small (.dup 1), .cube]),
  (.small (.dup 1), [.small (.sorg 7), .cube]),
  (.small (.sorg 7), [.disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 7), .cube]),
  (.small (.dup 1), [.punct]),
  (.small (.dup 1), [.part 0]),
  (.small (.dup 1), [.apex]),
  (.small (.niem 1), [.small (.dup 1), .punct]),
  (.small (.niem 1), [.small (.dup 1), .part 0]),
  (.small (.niem 1), [.small (.dup 1), .apex]),
  (.small (.dup 1), [.small (.niem 7), .punct]),
  (.small (.dup 1), [.small (.niem 7), .part 0]),
  (.small (.dup 1), [.kat 0]),
  (.small (.dup 1), [.cube, .kat 0]),
  (.small (.dup 1), [.tallApex]),
  (.small (.dup 1), [.punct, .kat 0]),
  (.small (.dup 1), [.kat 0, .part 1]),
  (.small (.dup 1), [.bern, .cube]),
  (.bern, [.disc 1, .cube]),
  (.small (.dup 1), [.small (.pr 7), .cube]),
  (.small (.dup 1), [.bern, .punct]),
  (.small (.dup 1), [.bern, .part 0]),
  (.bern, [.disc 1, .punct]),
  (.bern, [.disc 1, .part 0]),
  (.small (.dup 1), [.small (.pr 7), .punct]),
  (.small (.dup 1), [.small (.pr 7), .part 0]),
  (.small (.dup 1), [.small (.pr 7), .kat 0]),
  (.small (.dup 1), [.small (.pr 7), .cube, .kat 0]),
  (.small (.dup 1), [.small (.pr 7), .punct, .kat 0]),
  (.small (.dup 1), [.small (.pr 7), .kat 0, .part 1]),
  (.marked 0, []),
  (.small (.chi 7), [.marked 0]),
  (.small (.dup 1), [.wide 0]),
  (.small (.dup 1), [.cube, .wide 0]),
  (.small (.dup 1), [.small (.chi 7), .wide 0]),
  (.small (.dup 1), [.small (.chi 7), .cube, .wide 0]),
  (.small (.dup 1), [.small (.niem 7), .wide 0]),
  (.small (.dup 1), [.small (.niem 7), .cube, .wide 0]),
  (.small (.dup 1), [.kat 0, .wide 0]),
  (.small (.dup 1), [.cube, .kat 0, .wide 0]),
  (.punct, [.marked 0]),
  (.part 1, [.marked 0]),
  (.small (.chi 7), [.punct, .marked 0]),
  (.small (.chi 7), [.part 1, .marked 0]),
  (.small (.dup 1), [.punct, .wide 0]),
  (.small (.dup 1), [.wide 0, .part 1]),
  (.small (.dup 1), [.small (.chi 7), .punct, .wide 0]),
  (.small (.dup 1), [.small (.chi 7), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.niem 7), .punct, .wide 0]),
  (.small (.dup 1), [.small (.niem 7), .wide 0, .part 1]),
  (.small (.dup 1), [.punct, .kat 0, .wide 0]),
  (.small (.dup 1), [.kat 0, .wide 0, .part 1]),
  (.small (.dup 1), [.wide 0, .kat 1]),
  (.small (.dup 1), [.cube, .wide 0, .kat 1]),
  (.small (.dup 1), [.punct, .wide 0, .kat 1]),
  (.small (.dup 1), [.wide 0, .kat 1, .part 2]),
  (.sig 8, [.marked 1]),
  (.small (.dup 1), [.sig 8, .cube, .wide 1]),
  (.small (.dup 1), [.kat 0, .wide 1]),
  (.small (.dup 1), [.cube, .kat 0, .wide 1]),
  (.sig 8, [.punct, .marked 1]),
  (.sig 8, [.part 2, .marked 1]),
  (.small (.dup 1), [.sig 8, .punct, .wide 1]),
  (.small (.dup 1), [.sig 8, .wide 1, .part 2]),
  (.small (.dup 1), [.punct, .kat 0, .wide 1]),
  (.small (.dup 1), [.kat 0, .wide 1, .part 2]),
  (.small (.dup 7), [.cube]),
  (.small (.niem 1), [.small (.dup 7), .cube]),
  (.small (.niem 7), [.small (.dup 7), .cube]),
  (.small (.dup 7), [.punct]),
  (.small (.dup 7), [.part 0]),
  (.small (.niem 1), [.small (.dup 7), .punct]),
  (.small (.niem 1), [.small (.dup 7), .part 0]),
  (.small (.niem 7), [.small (.dup 7), .punct])
]

/-- Sums with a gap below the continuum, part 2. -/
def gapRecipes2 : List Recipe := [
  (.small (.niem 7), [.small (.dup 7), .part 0]),
  (.small (.dup 7), [.kat 0]),
  (.small (.dup 7), [.cube, .kat 0]),
  (.small (.dup 7), [.punct, .kat 0]),
  (.small (.dup 7), [.kat 0, .part 1]),
  (.small (.dup 7), [.marked 0]),
  (.small (.dup 7), [.wide 0]),
  (.small (.dup 7), [.cube, .wide 0]),
  (.small (.chi 7), [.small (.dup 7), .wide 0]),
  (.small (.chi 7), [.small (.dup 7), .cube, .wide 0]),
  (.small (.niem 7), [.small (.dup 7), .wide 0]),
  (.small (.niem 7), [.small (.dup 7), .cube, .wide 0]),
  (.small (.dup 7), [.kat 0, .wide 0]),
  (.small (.dup 7), [.cube, .kat 0, .wide 0]),
  (.small (.dup 7), [.punct, .marked 0]),
  (.small (.dup 7), [.part 1, .marked 0]),
  (.small (.dup 7), [.punct, .wide 0]),
  (.small (.dup 7), [.wide 0, .part 1]),
  (.small (.chi 7), [.small (.dup 7), .punct, .wide 0]),
  (.small (.chi 7), [.small (.dup 7), .wide 0, .part 1]),
  (.small (.niem 7), [.small (.dup 7), .punct, .wide 0]),
  (.small (.niem 7), [.small (.dup 7), .wide 0, .part 1]),
  (.small (.dup 7), [.punct, .kat 0, .wide 0]),
  (.small (.dup 7), [.kat 0, .wide 0, .part 1]),
  (.small (.dup 7), [.wide 0, .kat 1]),
  (.small (.dup 7), [.cube, .wide 0, .kat 1]),
  (.small (.dup 7), [.punct, .wide 0, .kat 1]),
  (.small (.dup 7), [.wide 0, .kat 1, .part 2]),
  (.small (.dup 7), [.sig 8, .cube, .wide 1]),
  (.small (.dup 7), [.kat 0, .wide 1]),
  (.small (.dup 7), [.cube, .kat 0, .wide 1]),
  (.small (.dup 7), [.sig 8, .punct, .wide 1]),
  (.small (.dup 7), [.sig 8, .wide 1, .part 2]),
  (.small (.dup 7), [.punct, .kat 0, .wide 1]),
  (.small (.dup 7), [.kat 0, .wide 1, .part 2]),
  (.dupcube, []),
  (.partialAD 0, []),
  (.ad 0, []),
  (.cube, [.ad 0]),
  (.small (.chi 7), [.cube, .ad 0]),
  (.small (.niem 7), [.dupcube]),
  (.small (.niem 7), [.cube, .ad 0]),
  (.punct, [.partialAD 0]),
  (.part 1, [.partialAD 0]),
  (.punct, [.ad 0]),
  (.ad 0, [.part 1]),
  (.small (.chi 7), [.punct, .ad 0]),
  (.small (.chi 7), [.ad 0, .part 1]),
  (.small (.niem 7), [.punct, .ad 0]),
  (.small (.niem 7), [.ad 0, .part 1]),
  (.disc 8, [.part 1]),
  (.disc 8, [.cube, .kat 1]),
  (.disc 8, [.punct, .kat 1]),
  (.disc 8, [.kat 1, .part 2]),
  (.marked 1, [.partialAD 0]),
  (.ad 0, [.wide 1]),
  (.cube, [.ad 0, .wide 1]),
  (.small (.chi 7), [.ad 0, .wide 1]),
  (.small (.chi 7), [.cube, .ad 0, .wide 1]),
  (.fort 8, [.cube, .wide 1]),
  (.small (.niem 7), [.ad 0, .wide 1]),
  (.small (.niem 7), [.cube, .ad 0, .wide 1]),
  (.disc 8, [.cube, .wide 1]),
  (.disc 8, [.cube, .kat 1, .wide 1]),
  (.punct, [.marked 1, .partialAD 0]),
  (.part 2, [.marked 1, .partialAD 0]),
  (.punct, [.ad 0, .wide 1]),
  (.ad 0, [.wide 1, .part 2]),
  (.small (.chi 7), [.punct, .ad 0, .wide 1]),
  (.small (.chi 7), [.ad 0, .wide 1, .part 2]),
  (.fort 8, [.punct, .wide 1]),
  (.fort 8, [.wide 1, .part 2]),
  (.small (.niem 7), [.punct, .ad 0, .wide 1]),
  (.small (.niem 7), [.ad 0, .wide 1, .part 2]),
  (.disc 8, [.punct, .wide 1]),
  (.disc 8, [.wide 1, .part 2]),
  (.disc 8, [.punct, .kat 1, .wide 1]),
  (.disc 8, [.kat 1, .wide 1, .part 2]),
  (.disc 8, [.wide 1, .kat 2]),
  (.disc 8, [.cube, .wide 1, .kat 2]),
  (.disc 8, [.punct, .wide 1, .kat 2]),
  (.disc 8, [.wide 1, .kat 2, .part 3]),
  (.fort 8, [.sig 9, .cube, .wide 2]),
  (.disc 8, [.kat 1, .wide 2]),
  (.disc 8, [.cube, .kat 1, .wide 2]),
  (.fort 8, [.sig 9, .punct, .wide 2]),
  (.fort 8, [.sig 9, .wide 2, .part 3]),
  (.disc 8, [.punct, .kat 1, .wide 2]),
  (.disc 8, [.kat 1, .wide 2, .part 3]),
  (.fort 8, [.cube, .ad 1]),
  (.disc 8, [.cube, .ad 1]),
  (.fort 8, [.punct, .ad 1]),
  (.fort 8, [.ad 1, .part 2]),
  (.disc 8, [.punct, .ad 1]),
  (.disc 8, [.ad 1, .part 2]),
  (.fort 8, [.ad 1, .wide 2]),
  (.fort 8, [.cube, .ad 1, .wide 2]),
  (.disc 8, [.ad 1, .wide 2]),
  (.disc 8, [.cube, .ad 1, .wide 2]),
  (.fort 8, [.punct, .ad 1, .wide 2]),
  (.fort 8, [.ad 1, .wide 2, .part 3]),
  (.disc 8, [.punct, .ad 1, .wide 2]),
  (.disc 8, [.ad 1, .wide 2, .part 3]),
  (.small (.sorg 2), [.cube]),
  (.small (.niem 1), [.small (.sorg 2), .cube]),
  (.small (.niem 1), [.small (.chi 2), .cube]),
  (.small (.niem 2), [.cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.sorg 7), .cube]),
  (.small (.niem 2), [.small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.chi 2), .punct]),
  (.small (.niem 1), [.small (.chi 2), .part 0]),
  (.small (.niem 1), [.small (.sub 2), .apex]),
  (.small (.niem 2), [.punct]),
  (.small (.niem 2), [.part 0]),
  (.tail 0, [.small (.sorg 2), .cube]),
  (.tail 0, [.small (.chi 2), .cube]),
  (.small (.pr 1), [.small (.sorg 2), .cube]),
  (.small (.pr 1), [.small (.chi 2), .cube]),
  (.small (.pr 1), [.small (.niem 2), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 2), .cube]),
  (.tail 0, [.small (.chi 2), .small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.chi 2), .small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 2), .small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 7), .cube]),
  (.tail 0, [.small (.chi 2), .punct]),
  (.tail 0, [.small (.chi 2), .part 0]),
  (.tail 0, [.small (.sub 2), .apex]),
  (.small (.pr 1), [.small (.chi 2), .punct]),
  (.small (.pr 1), [.small (.chi 2), .part 0]),
  (.small (.pr 1), [.small (.sub 2), .apex]),
  (.small (.pr 1), [.small (.niem 2), .punct]),
  (.small (.pr 1), [.small (.niem 2), .part 0]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 2), .punct]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 2), .part 0]),
  (.small (.pr 1), [.small (.niem 2), .apex]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 7), .punct]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 7), .part 0]),
  (.small (.chi 2), [.kat 0]),
  (.small (.chi 2), [.cube, .kat 0]),
  (.small (.niem 2), [.tallApex]),
  (.small (.chi 2), [.punct, .kat 0]),
  (.small (.chi 2), [.kat 0, .part 1]),
  (.tail 1, [.cube]),
  (.small (.niem 1), [.tail 1, .cube]),
  (.small (.niem 1), [.sig 2, .cube]),
  (.small (.pr 2), [.cube]),
  (.tail 1, [.small (.sorg 7), .cube]),
  (.small (.niem 1), [.tail 1, .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.sorg 7), .sig 2, .cube])
]

/-- Sums with a gap below the continuum, part 3. -/
def gapRecipes3 : List Recipe := [
  (.small (.pr 2), [.small (.sorg 7), .cube]),
  (.small (.pr 2), [.small (.niem 7), .cube]),
  (.tail 1, [.punct]),
  (.tail 1, [.part 0]),
  (.small (.niem 1), [.tail 1, .punct]),
  (.small (.niem 1), [.tail 1, .part 0]),
  (.small (.niem 1), [.sig 2, .punct]),
  (.small (.niem 1), [.sig 2, .part 0]),
  (.small (.niem 1), [.tail 1, .apex]),
  (.small (.pr 2), [.punct]),
  (.small (.pr 2), [.part 0]),
  (.small (.pr 2), [.small (.niem 7), .punct]),
  (.small (.pr 2), [.small (.niem 7), .part 0]),
  (.small (.pr 2), [.kat 0]),
  (.small (.pr 2), [.cube, .kat 0]),
  (.tail 1, [.tallApex]),
  (.small (.pr 2), [.punct, .kat 0]),
  (.small (.pr 2), [.kat 0, .part 1]),
  (.small (.niem 1), [.small (.chi 2), .bern, .cube]),
  (.small (.niem 2), [.bern, .cube]),
  (.small (.niem 1), [.small (.chi 2), .bern, .punct]),
  (.small (.niem 1), [.small (.chi 2), .bern, .part 0]),
  (.small (.niem 2), [.bern, .punct]),
  (.small (.niem 2), [.bern, .part 0]),
  (.small (.chi 2), [.wide 0]),
  (.small (.chi 2), [.cube, .wide 0]),
  (.small (.niem 2), [.wide 0]),
  (.small (.niem 2), [.cube, .wide 0]),
  (.small (.chi 2), [.punct, .wide 0]),
  (.small (.chi 2), [.wide 0, .part 1]),
  (.small (.niem 2), [.punct, .wide 0]),
  (.small (.niem 2), [.wide 0, .part 1]),
  (.small (.dup 1), [.small (.sorg 2), .cube]),
  (.small (.dup 1), [.small (.chi 2), .cube]),
  (.small (.sorg 2), [.disc 1, .cube]),
  (.small (.chi 2), [.disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.sorg 7), .cube]),
  (.small (.chi 2), [.small (.sorg 7), .disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .punct]),
  (.small (.dup 1), [.small (.chi 2), .part 0]),
  (.small (.dup 1), [.small (.sub 2), .apex]),
  (.small (.chi 2), [.disc 1, .punct]),
  (.small (.chi 2), [.disc 1, .part 0]),
  (.small (.sub 2), [.disc 1, .apex]),
  (.small (.dup 1), [.small (.niem 2), .punct]),
  (.small (.dup 1), [.small (.niem 2), .part 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .punct]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .part 0]),
  (.small (.dup 1), [.small (.niem 2), .apex]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .part 0]),
  (.small (.dup 1), [.small (.chi 2), .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .cube, .kat 0]),
  (.small (.dup 1), [.small (.niem 2), .tallApex]),
  (.small (.dup 1), [.small (.chi 2), .punct, .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .kat 0, .part 1]),
  (.small (.dup 1), [.tail 1, .cube]),
  (.small (.dup 1), [.sig 2, .cube]),
  (.tail 1, [.disc 1, .cube]),
  (.small (.chi 2), [.tail 1, .disc 1, .cube]),
  (.small (.dup 1), [.small (.pr 2), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 2), .cube]),
  (.small (.dup 1), [.tail 1, .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.sorg 7), .sig 2, .cube]),
  (.tail 1, [.small (.sorg 7), .disc 1, .cube]),
  (.small (.sorg 7), [.disc 1, .sig 2, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 2), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 7), .cube]),
  (.small (.dup 1), [.small (.niem 7), .sig 2, .cube]),
  (.small (.dup 1), [.tail 1, .punct]),
  (.small (.dup 1), [.tail 1, .part 0]),
  (.small (.dup 1), [.sig 2, .punct]),
  (.small (.dup 1), [.sig 2, .part 0]),
  (.small (.dup 1), [.tail 1, .apex]),
  (.tail 1, [.disc 1, .punct]),
  (.tail 1, [.disc 1, .part 0]),
  (.small (.chi 2), [.tail 1, .disc 1, .punct]),
  (.small (.chi 2), [.tail 1, .disc 1, .part 0]),
  (.tail 1, [.disc 1, .apex]),
  (.small (.dup 1), [.small (.pr 2), .punct]),
  (.small (.dup 1), [.small (.pr 2), .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 2), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 2), .part 0]),
  (.small (.dup 1), [.small (.pr 2), .apex]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 7), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 7), .part 0]),
  (.small (.dup 1), [.small (.niem 7), .sig 2, .punct]),
  (.small (.dup 1), [.small (.niem 7), .sig 2, .part 0]),
  (.small (.dup 1), [.small (.pr 2), .kat 0]),
  (.small (.dup 1), [.small (.pr 2), .cube, .kat 0]),
  (.small (.dup 1), [.sig 2, .kat 0]),
  (.small (.dup 1), [.sig 2, .cube, .kat 0]),
  (.small (.dup 1), [.tail 1, .tallApex]),
  (.small (.dup 1), [.small (.pr 2), .tallApex]),
  (.small (.dup 1), [.small (.pr 2), .punct, .kat 0]),
  (.small (.dup 1), [.small (.pr 2), .kat 0, .part 1]),
  (.small (.dup 1), [.sig 2, .punct, .kat 0]),
  (.small (.dup 1), [.sig 2, .kat 0, .part 1]),
  (.small (.dup 1), [.small (.chi 2), .bern, .cube]),
  (.small (.chi 2), [.bern, .disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .bern, .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .bern, .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .bern, .punct]),
  (.small (.dup 1), [.small (.chi 2), .bern, .part 0]),
  (.small (.chi 2), [.bern, .disc 1, .punct]),
  (.small (.chi 2), [.bern, .disc 1, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .bern, .punct]),
  (.small (.dup 1), [.small (.niem 2), .bern, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .bern, .punct]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .bern, .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .cube, .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .punct, .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 7), .kat 0, .part 1]),
  (.small (.chi 2), [.marked 0]),
  (.small (.dup 1), [.small (.chi 2), .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .cube, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .cube, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .cube, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 7), .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 7), .cube, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .cube, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .kat 0, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .cube, .kat 0, .wide 0]),
  (.small (.chi 2), [.punct, .marked 0]),
  (.small (.chi 2), [.part 1, .marked 0]),
  (.small (.dup 1), [.small (.chi 2), .punct, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.niem 2), .punct, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .punct, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 7), .punct, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 7), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .punct, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 7), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.chi 2), .punct, .kat 0, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .kat 0, .wide 0, .part 1])
]

/-- Sums with a gap below the continuum, part 4. -/
def gapRecipes4 : List Recipe := [
  (.small (.dup 1), [.small (.chi 2), .wide 0, .kat 1]),
  (.small (.dup 1), [.small (.chi 2), .cube, .wide 0, .kat 1]),
  (.small (.dup 1), [.small (.chi 2), .punct, .wide 0, .kat 1]),
  (.small (.dup 1), [.small (.chi 2), .wide 0, .kat 1, .part 2]),
  (.small (.dup 1), [.small (.niem 2), .sig 8, .cube, .wide 1]),
  (.small (.dup 1), [.small (.chi 2), .kat 0, .wide 1]),
  (.small (.dup 1), [.small (.chi 2), .cube, .kat 0, .wide 1]),
  (.small (.dup 1), [.small (.niem 2), .sig 8, .punct, .wide 1]),
  (.small (.dup 1), [.small (.niem 2), .sig 8, .wide 1, .part 2]),
  (.small (.dup 1), [.small (.chi 2), .punct, .kat 0, .wide 1]),
  (.small (.dup 1), [.small (.chi 2), .kat 0, .wide 1, .part 2]),
  (.small (.dup 2), [.cube]),
  (.small (.niem 1), [.small (.dup 2), .cube]),
  (.small (.niem 1), [.fort 2, .cube]),
  (.small (.niem 2), [.small (.dup 2), .cube]),
  (.small (.dup 2), [.small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.sorg 7), .fort 2, .cube]),
  (.small (.sorg 7), [.disc 2, .cube]),
  (.small (.dup 2), [.small (.niem 7), .cube]),
  (.small (.dup 2), [.punct]),
  (.small (.dup 2), [.part 0]),
  (.small (.niem 1), [.small (.dup 2), .punct]),
  (.small (.niem 1), [.small (.dup 2), .part 0]),
  (.small (.niem 1), [.fort 2, .punct]),
  (.small (.niem 1), [.fort 2, .part 0]),
  (.small (.niem 1), [.small (.dup 2), .apex]),
  (.small (.niem 2), [.small (.dup 2), .punct]),
  (.small (.niem 2), [.small (.dup 2), .part 0]),
  (.small (.dup 2), [.small (.niem 7), .punct]),
  (.small (.dup 2), [.small (.niem 7), .part 0]),
  (.small (.dup 2), [.kat 0]),
  (.small (.dup 2), [.cube, .kat 0]),
  (.small (.dup 2), [.tallApex]),
  (.small (.dup 2), [.punct, .kat 0]),
  (.small (.dup 2), [.kat 0, .part 1]),
  (.small (.dup 2), [.bern, .cube]),
  (.small (.niem 1), [.small (.dup 2), .bern, .cube]),
  (.small (.niem 1), [.bern, .fort 2, .cube]),
  (.bern, [.disc 2, .cube]),
  (.small (.dup 2), [.small (.pr 7), .cube]),
  (.small (.dup 2), [.bern, .punct]),
  (.small (.dup 2), [.bern, .part 0]),
  (.small (.niem 1), [.small (.dup 2), .bern, .punct]),
  (.small (.niem 1), [.small (.dup 2), .bern, .part 0]),
  (.small (.niem 1), [.bern, .fort 2, .punct]),
  (.small (.niem 1), [.bern, .fort 2, .part 0]),
  (.bern, [.disc 2, .punct]),
  (.bern, [.disc 2, .part 0]),
  (.small (.dup 2), [.small (.pr 7), .punct]),
  (.small (.dup 2), [.small (.pr 7), .part 0]),
  (.small (.dup 2), [.small (.pr 7), .kat 0]),
  (.small (.dup 2), [.small (.pr 7), .cube, .kat 0]),
  (.small (.dup 2), [.small (.pr 7), .punct, .kat 0]),
  (.small (.dup 2), [.small (.pr 7), .kat 0, .part 1]),
  (.small (.dup 2), [.marked 0]),
  (.small (.dup 2), [.wide 0]),
  (.small (.dup 2), [.cube, .wide 0]),
  (.small (.chi 2), [.small (.dup 2), .wide 0]),
  (.small (.chi 2), [.small (.dup 2), .cube, .wide 0]),
  (.small (.dup 2), [.small (.chi 7), .wide 0]),
  (.small (.dup 2), [.small (.chi 7), .cube, .wide 0]),
  (.small (.niem 2), [.small (.dup 2), .wide 0]),
  (.small (.niem 2), [.small (.dup 2), .cube, .wide 0]),
  (.small (.dup 2), [.small (.niem 7), .wide 0]),
  (.small (.dup 2), [.small (.niem 7), .cube, .wide 0]),
  (.small (.dup 2), [.kat 0, .wide 0]),
  (.small (.dup 2), [.cube, .kat 0, .wide 0]),
  (.small (.dup 2), [.punct, .marked 0]),
  (.small (.dup 2), [.part 1, .marked 0]),
  (.small (.dup 2), [.punct, .wide 0]),
  (.small (.dup 2), [.wide 0, .part 1]),
  (.small (.chi 2), [.small (.dup 2), .punct, .wide 0]),
  (.small (.chi 2), [.small (.dup 2), .wide 0, .part 1]),
  (.small (.dup 2), [.small (.chi 7), .punct, .wide 0]),
  (.small (.dup 2), [.small (.chi 7), .wide 0, .part 1]),
  (.small (.niem 2), [.small (.dup 2), .punct, .wide 0]),
  (.small (.niem 2), [.small (.dup 2), .wide 0, .part 1]),
  (.small (.dup 2), [.small (.niem 7), .punct, .wide 0]),
  (.small (.dup 2), [.small (.niem 7), .wide 0, .part 1]),
  (.small (.dup 2), [.punct, .kat 0, .wide 0]),
  (.small (.dup 2), [.kat 0, .wide 0, .part 1]),
  (.small (.dup 2), [.wide 0, .kat 1]),
  (.small (.dup 2), [.cube, .wide 0, .kat 1]),
  (.small (.dup 2), [.punct, .wide 0, .kat 1]),
  (.small (.dup 2), [.wide 0, .kat 1, .part 2]),
  (.small (.dup 2), [.sig 8, .cube, .wide 1]),
  (.small (.dup 2), [.kat 0, .wide 1]),
  (.small (.dup 2), [.cube, .kat 0, .wide 1]),
  (.small (.dup 2), [.sig 8, .punct, .wide 1]),
  (.small (.dup 2), [.sig 8, .wide 1, .part 2]),
  (.small (.dup 2), [.punct, .kat 0, .wide 1]),
  (.small (.dup 2), [.kat 0, .wide 1, .part 2]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 7), .cube]),
  (.small (.niem 2), [.small (.dup 7), .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 7), .punct]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 7), .part 0]),
  (.small (.niem 2), [.small (.dup 7), .punct]),
  (.small (.niem 2), [.small (.dup 7), .part 0]),
  (.small (.chi 2), [.small (.dup 7), .wide 0]),
  (.small (.chi 2), [.small (.dup 7), .cube, .wide 0]),
  (.small (.niem 2), [.small (.dup 7), .wide 0]),
  (.small (.niem 2), [.small (.dup 7), .cube, .wide 0]),
  (.small (.chi 2), [.small (.dup 7), .punct, .wide 0]),
  (.small (.chi 2), [.small (.dup 7), .wide 0, .part 1]),
  (.small (.niem 2), [.small (.dup 7), .punct, .wide 0]),
  (.small (.niem 2), [.small (.dup 7), .wide 0, .part 1]),
  (.small (.chi 2), [.ad 0]),
  (.small (.chi 2), [.cube, .ad 0]),
  (.small (.niem 2), [.dupcube]),
  (.small (.niem 2), [.cube, .ad 0]),
  (.small (.chi 2), [.punct, .ad 0]),
  (.small (.chi 2), [.ad 0, .part 1]),
  (.small (.niem 2), [.punct, .ad 0]),
  (.small (.niem 2), [.ad 0, .part 1]),
  (.small (.chi 2), [.ad 0, .wide 1]),
  (.small (.chi 2), [.cube, .ad 0, .wide 1]),
  (.small (.niem 2), [.ad 0, .wide 1]),
  (.small (.niem 2), [.cube, .ad 0, .wide 1]),
  (.small (.chi 2), [.punct, .ad 0, .wide 1]),
  (.small (.chi 2), [.ad 0, .wide 1, .part 2]),
  (.small (.niem 2), [.punct, .ad 0, .wide 1]),
  (.small (.niem 2), [.ad 0, .wide 1, .part 2]),
  (.small (.niem 1), [.small (.chi 2), .small (.sorg 3), .cube]),
  (.small (.niem 2), [.small (.sorg 3), .cube]),
  (.tail 0, [.small (.chi 2), .small (.sorg 3), .cube]),
  (.small (.pr 1), [.small (.chi 2), .small (.sorg 3), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.sorg 3), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 2), .small (.sorg 3), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 3), .cube]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 3), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 3), .small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 3), .small (.sorg 7), .cube]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 3), .punct]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 3), .part 0]),
  (.small (.pr 1), [.small (.niem 2), .small (.sub 3), .apex]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 3), .punct]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 3), .part 0]),
  (.tail 1, [.small (.sorg 3), .cube]),
  (.small (.niem 1), [.tail 1, .small (.sorg 3), .cube]),
  (.small (.niem 1), [.small (.sorg 3), .sig 2, .cube]),
  (.small (.niem 1), [.tail 1, .small (.chi 3), .cube]),
  (.small (.pr 2), [.small (.sorg 3), .cube]),
  (.small (.pr 2), [.small (.niem 3), .cube]),
  (.small (.niem 1), [.tail 1, .small (.chi 3), .small (.sorg 7), .cube]),
  (.small (.pr 2), [.small (.niem 3), .small (.sorg 7), .cube]),
  (.small (.niem 1), [.tail 1, .small (.chi 3), .punct]),
  (.small (.niem 1), [.tail 1, .small (.chi 3), .part 0]),
  (.small (.niem 1), [.tail 1, .small (.sub 3), .apex]),
  (.small (.pr 2), [.small (.niem 3), .punct])
]

/-- Sums with a gap below the continuum, part 5. -/
def gapRecipes5 : List Recipe := [
  (.small (.pr 2), [.small (.niem 3), .part 0]),
  (.small (.niem 1), [.small (.chi 2), .tail 2, .cube]),
  (.small (.niem 2), [.tail 2, .cube]),
  (.small (.niem 1), [.small (.chi 2), .tail 2, .small (.sorg 7), .cube]),
  (.small (.niem 2), [.tail 2, .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.chi 2), .tail 2, .punct]),
  (.small (.niem 1), [.small (.chi 2), .tail 2, .part 0]),
  (.small (.niem 2), [.tail 2, .punct]),
  (.small (.niem 2), [.tail 2, .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.sorg 3), .cube]),
  (.small (.chi 2), [.small (.sorg 3), .disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.sorg 3), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .small (.sorg 3), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .punct]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .part 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.sub 3), .apex]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .part 0]),
  (.small (.dup 1), [.tail 1, .small (.sorg 3), .cube]),
  (.small (.dup 1), [.small (.sorg 3), .sig 2, .cube]),
  (.small (.dup 1), [.tail 1, .small (.chi 3), .cube]),
  (.tail 1, [.small (.sorg 3), .disc 1, .cube]),
  (.small (.sorg 3), [.disc 1, .sig 2, .cube]),
  (.tail 1, [.small (.chi 3), .disc 1, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.sorg 3), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 2), .small (.sorg 3), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .cube]),
  (.small (.dup 1), [.small (.niem 3), .sig 2, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 3), .cube]),
  (.small (.dup 1), [.tail 1, .small (.chi 3), .small (.sorg 7), .cube]),
  (.tail 1, [.small (.chi 3), .small (.sorg 7), .disc 1, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 3), .small (.sorg 7), .sig 2, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 3), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 7), .cube]),
  (.small (.dup 1), [.tail 1, .small (.chi 3), .punct]),
  (.small (.dup 1), [.tail 1, .small (.chi 3), .part 0]),
  (.small (.dup 1), [.tail 1, .small (.sub 3), .apex]),
  (.tail 1, [.small (.chi 3), .disc 1, .punct]),
  (.tail 1, [.small (.chi 3), .disc 1, .part 0]),
  (.tail 1, [.small (.sub 3), .disc 1, .apex]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .part 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.sub 3), .apex]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .part 0]),
  (.small (.dup 1), [.small (.niem 3), .sig 2, .punct]),
  (.small (.dup 1), [.small (.niem 3), .sig 2, .part 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 3), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 3), .part 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .apex]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 7), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 7), .part 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .kat 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .cube, .kat 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .tallApex]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .punct, .kat 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .kat 0, .part 1]),
  (.small (.dup 1), [.small (.chi 2), .tail 2, .cube]),
  (.small (.chi 2), [.tail 2, .disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .tail 2, .cube]),
  (.small (.dup 1), [.small (.niem 2), .sig 3, .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .cube]),
  (.small (.dup 1), [.small (.chi 2), .tail 2, .small (.sorg 7), .cube]),
  (.small (.chi 2), [.tail 2, .small (.sorg 7), .disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .tail 2, .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.sorg 7), .sig 3, .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .tail 2, .punct]),
  (.small (.dup 1), [.small (.chi 2), .tail 2, .part 0]),
  (.small (.chi 2), [.tail 2, .disc 1, .punct]),
  (.small (.chi 2), [.tail 2, .disc 1, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .punct]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .tail 2, .punct]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .tail 2, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .sig 3, .punct]),
  (.small (.dup 1), [.small (.niem 2), .sig 3, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .apex]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 7), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 7), .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .cube, .kat 0]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .tallApex]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .punct, .kat 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .kat 0, .part 1]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .bern, .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .bern, .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .bern, .punct]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .bern, .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .bern, .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .bern, .part 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .cube, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .cube, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .punct, .wide 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .wide 0, .part 1]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .punct, .wide 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .wide 0, .part 1]),
  (.small (.dup 2), [.small (.sorg 3), .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.sorg 3), .cube]),
  (.small (.niem 1), [.small (.sorg 3), .fort 2, .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .cube]),
  (.small (.sorg 3), [.disc 2, .cube]),
  (.small (.dup 2), [.small (.niem 3), .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .small (.sorg 7), .cube]),
  (.small (.dup 2), [.small (.niem 3), .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .punct]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .part 0]),
  (.small (.niem 1), [.small (.dup 2), .small (.sub 3), .apex]),
  (.small (.dup 2), [.small (.niem 3), .punct]),
  (.small (.dup 2), [.small (.niem 3), .part 0]),
  (.small (.dup 2), [.tail 2, .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .cube]),
  (.small (.niem 1), [.tail 2, .fort 2, .cube]),
  (.small (.niem 1), [.small (.dup 2), .sig 3, .cube]),
  (.tail 2, [.disc 2, .cube]),
  (.small (.dup 2), [.small (.pr 3), .cube]),
  (.small (.dup 2), [.tail 2, .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.sorg 7), .cube]),
  (.small (.niem 1), [.tail 2, .small (.sorg 7), .fort 2, .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.sorg 7), .sig 3, .cube]),
  (.tail 2, [.small (.sorg 7), .disc 2, .cube]),
  (.small (.dup 2), [.small (.pr 3), .small (.sorg 7), .cube]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 7), .cube]),
  (.small (.dup 2), [.tail 2, .punct]),
  (.small (.dup 2), [.tail 2, .part 0]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .punct]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .part 0]),
  (.small (.niem 1), [.tail 2, .fort 2, .punct]),
  (.small (.niem 1), [.tail 2, .fort 2, .part 0]),
  (.small (.niem 1), [.small (.dup 2), .sig 3, .punct]),
  (.small (.niem 1), [.small (.dup 2), .sig 3, .part 0]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .apex]),
  (.tail 2, [.disc 2, .punct]),
  (.tail 2, [.disc 2, .part 0]),
  (.small (.dup 2), [.small (.pr 3), .punct]),
  (.small (.dup 2), [.small (.pr 3), .part 0])
]

/-- Sums with a gap below the continuum, part 6. -/
def gapRecipes6 : List Recipe := [
  (.small (.dup 2), [.small (.pr 3), .small (.niem 7), .punct]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 7), .part 0]),
  (.small (.dup 2), [.small (.pr 3), .kat 0]),
  (.small (.dup 2), [.small (.pr 3), .cube, .kat 0]),
  (.small (.dup 2), [.tail 2, .tallApex]),
  (.small (.dup 2), [.small (.pr 3), .punct, .kat 0]),
  (.small (.dup 2), [.small (.pr 3), .kat 0, .part 1]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .bern, .cube]),
  (.small (.dup 2), [.small (.niem 3), .bern, .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .bern, .punct]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .bern, .part 0]),
  (.small (.dup 2), [.small (.niem 3), .bern, .punct]),
  (.small (.dup 2), [.small (.niem 3), .bern, .part 0]),
  (.small (.dup 2), [.small (.chi 3), .wide 0]),
  (.small (.dup 2), [.small (.chi 3), .cube, .wide 0]),
  (.small (.dup 2), [.small (.niem 3), .wide 0]),
  (.small (.dup 2), [.small (.niem 3), .cube, .wide 0]),
  (.small (.dup 2), [.small (.chi 3), .punct, .wide 0]),
  (.small (.dup 2), [.small (.chi 3), .wide 0, .part 1]),
  (.small (.dup 2), [.small (.niem 3), .punct, .wide 0]),
  (.small (.dup 2), [.small (.niem 3), .wide 0, .part 1]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .cube]),
  (.small (.niem 2), [.small (.dup 3), .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .small (.sorg 7), .cube]),
  (.small (.niem 2), [.small (.dup 3), .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .punct]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .part 0]),
  (.small (.niem 2), [.small (.dup 3), .punct]),
  (.small (.niem 2), [.small (.dup 3), .part 0]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .bern, .cube]),
  (.small (.niem 2), [.small (.dup 3), .bern, .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .bern, .punct]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .bern, .part 0]),
  (.small (.niem 2), [.small (.dup 3), .bern, .punct]),
  (.small (.niem 2), [.small (.dup 3), .bern, .part 0]),
  (.small (.chi 2), [.small (.dup 3), .wide 0]),
  (.small (.chi 2), [.small (.dup 3), .cube, .wide 0]),
  (.small (.niem 2), [.small (.dup 3), .wide 0]),
  (.small (.niem 2), [.small (.dup 3), .cube, .wide 0]),
  (.small (.chi 2), [.small (.dup 3), .punct, .wide 0]),
  (.small (.chi 2), [.small (.dup 3), .wide 0, .part 1]),
  (.small (.niem 2), [.small (.dup 3), .punct, .wide 0]),
  (.small (.niem 2), [.small (.dup 3), .wide 0, .part 1]),
  (.small (.pr 1), [.small (.niem 2), .small (.chi 3), .small (.sorg 4), .cube]),
  (.small (.pr 1), [.small (.chi 2), .small (.niem 3), .small (.sorg 4), .cube]),
  (.small (.niem 1), [.tail 1, .small (.chi 3), .small (.sorg 4), .cube]),
  (.small (.pr 2), [.small (.niem 3), .small (.sorg 4), .cube]),
  (.small (.niem 1), [.small (.chi 2), .tail 2, .small (.sorg 4), .cube]),
  (.small (.niem 2), [.tail 2, .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .small (.sorg 4), .cube]),
  (.small (.dup 1), [.tail 1, .small (.chi 3), .small (.sorg 4), .cube]),
  (.tail 1, [.small (.chi 3), .small (.sorg 4), .disc 1, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.niem 3), .small (.sorg 4), .sig 2, .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 3), .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 4), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 4), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 4), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 4), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 4), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 4), .part 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.sub 4), .apex]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 4), .punct]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 4), .part 0]),
  (.small (.dup 1), [.small (.chi 2), .tail 2, .small (.sorg 4), .cube]),
  (.small (.chi 2), [.tail 2, .small (.sorg 4), .disc 1, .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 2), .tail 2, .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.sorg 4), .sig 3, .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.chi 4), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.sorg 4), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 4), .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.chi 4), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 4), .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.chi 4), .punct]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.chi 4), .part 0]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.sub 4), .apex]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 4), .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 4), .part 0]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .tail 3, .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .tail 3, .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .tail 3, .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .tail 3, .small (.sorg 7), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .tail 3, .punct]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .tail 3, .part 0]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .tail 3, .punct]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .tail 3, .part 0]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .small (.sorg 4), .cube]),
  (.small (.dup 2), [.small (.niem 3), .small (.sorg 4), .cube]),
  (.small (.dup 2), [.tail 2, .small (.sorg 4), .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.sorg 4), .cube]),
  (.small (.niem 1), [.tail 2, .small (.sorg 4), .fort 2, .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.sorg 4), .sig 3, .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.chi 4), .cube]),
  (.tail 2, [.small (.sorg 4), .disc 2, .cube]),
  (.small (.dup 2), [.small (.pr 3), .small (.sorg 4), .cube]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 4), .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.chi 4), .small (.sorg 7), .cube]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 4), .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.chi 4), .punct]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.chi 4), .part 0]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.sub 4), .apex]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 4), .punct]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 4), .part 0]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .tail 3, .cube]),
  (.small (.dup 2), [.small (.niem 3), .tail 3, .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .tail 3, .small (.sorg 7), .cube]),
  (.small (.dup 2), [.small (.niem 3), .tail 3, .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .tail 3, .punct]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .tail 3, .part 0]),
  (.small (.dup 2), [.small (.niem 3), .tail 3, .punct]),
  (.small (.dup 2), [.small (.niem 3), .tail 3, .part 0]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .small (.sorg 4), .cube]),
  (.small (.niem 2), [.small (.dup 3), .small (.sorg 4), .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .tail 3, .cube]),
  (.small (.niem 2), [.small (.dup 3), .tail 3, .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .tail 3, .small (.sorg 7), .cube]),
  (.small (.niem 2), [.small (.dup 3), .tail 3, .small (.sorg 7), .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .tail 3, .punct]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .tail 3, .part 0]),
  (.small (.niem 2), [.small (.dup 3), .tail 3, .punct]),
  (.small (.niem 2), [.small (.dup 3), .tail 3, .part 0]),
  (.small (.dup 1), [.small (.pr 2), .small (.niem 3), .small (.chi 4), .small (.sorg 5), .cube]),
  (.small (.dup 1), [.small (.pr 2), .small (.chi 3), .small (.niem 4), .small (.sorg 5), .cube]),
  (.small (.dup 1), [.small (.niem 2), .tail 2, .small (.chi 4), .small (.sorg 5), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.pr 3), .small (.niem 4), .small (.sorg 5), .cube]),
  (.small (.dup 1), [.small (.niem 2), .small (.chi 3), .tail 3, .small (.sorg 5), .cube]),
  (.small (.dup 1), [.small (.chi 2), .small (.niem 3), .tail 3, .small (.sorg 5), .cube]),
  (.small (.niem 1), [.small (.dup 2), .tail 2, .small (.chi 4), .small (.sorg 5), .cube]),
  (.small (.dup 2), [.small (.pr 3), .small (.niem 4), .small (.sorg 5), .cube]),
  (.small (.niem 1), [.small (.dup 2), .small (.chi 3), .tail 3, .small (.sorg 5), .cube]),
  (.small (.dup 2), [.small (.niem 3), .tail 3, .small (.sorg 5), .cube]),
  (.small (.niem 1), [.small (.chi 2), .small (.dup 3), .tail 3, .small (.sorg 5), .cube]),
  (.small (.niem 2), [.small (.dup 3), .tail 3, .small (.sorg 5), .cube])
]

/-- The gap sums in order of increasing rank key. -/
def gapRecipes : List Recipe :=
  gapRecipes1 ++ gapRecipes2 ++ gapRecipes3 ++ gapRecipes4 ++ gapRecipes5 ++ gapRecipes6

end Plateau

/-- Profiles that pass the CH test. -/
def plateauChRanks : List Rank8 := Plateau.chRecipes.map Plateau.rank

/-- Profiles in which some invariant separates ℵ₀ and the continuum. -/
def plateauGapRanks : List Rank8 := Plateau.gapRecipes.map Plateau.rank

/-- All profiles in the two lists. -/
def plateauRanks : List Rank8 := plateauChRanks ++ plateauGapRanks

theorem plateauChRanks_summary :
    plateauChRanks.length = 24 ∧ isStrictlySorted (plateauChRanks.map Rank8.key) = true ∧
      plateauChRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem plateauGapRanks_summary :
    plateauGapRanks.length = 886 ∧ isStrictlySorted (plateauGapRanks.map Rank8.key) = true ∧
      plateauGapRanks.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

theorem plateauChRanks_length : plateauChRanks.length = 24 := plateauChRanks_summary.1

theorem plateauGapRanks_length : plateauGapRanks.length = 886 := plateauGapRanks_summary.1

theorem plateauRanks_length : plateauRanks.length = 910 := by
  rw [plateauRanks, List.length_append, plateauChRanks_length, plateauGapRanks_length]

theorem plateauChRanks_rules {r : Rank8} (hr : r ∈ plateauChRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp plateauChRanks_summary.2.2 r hr

theorem plateauGapRanks_not_ch {r : Rank8} (hr : r ∈ plateauGapRanks) :
    r.isChRule = false := by
  simpa using List.all_eq_true.mp plateauGapRanks_summary.2.2 r hr

theorem plateauRanks_not_gch {r : Rank8} (hr : r ∈ plateauRanks) : r.isGchRule = false := by
  rcases List.mem_append.mp hr with hc | hg
  · exact (plateauChRanks_rules hc).2
  · have hn := plateauGapRanks_not_ch hg
    unfold Rank8.isChRule at hn
    simp only [Rank8.isGchRule, hn, Bool.false_and]

theorem plateauChRanks_nodup : plateauChRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key plateauChRanks plateauChRanks_summary.2.1

theorem plateauGapRanks_nodup : plateauGapRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key plateauGapRanks plateauGapRanks_summary.2.1

theorem plateauRanks_nodup : plateauRanks.Nodup := by
  refine List.nodup_append.mpr ⟨plateauChRanks_nodup, plateauGapRanks_nodup, ?_⟩
  rintro r hc _ hg rfl
  exact Bool.noConfusion ((plateauChRanks_rules hc).1.symm.trans (plateauGapRanks_not_ch hg))

/-- Every listed profile is attained under the same cardinal hypotheses. -/
theorem plateauRanks_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ plateauRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases List.mem_append.mp hr with hc | hg
  · obtain ⟨p, -, rfl⟩ := List.mem_map.mp hc
    exact Plateau.rank_realised h p
  · obtain ⟨p, -, rfl⟩ := List.mem_map.mp hg
    exact Plateau.rank_realised h p

/-- The two cardinal hypotheses give opposite outcomes for every listed profile. -/
theorem strict_independence_plateauRanks {r : Rank8} (hr : r ∈ plateauRanks) :
    (Plateau.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ plateauRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (plateauRanks_not_gch hr) X⟩

assert_standard_axioms plateauRanks_realised
assert_standard_axioms strict_independence_plateauRanks

end TopologyByExample.Cardinals

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerRecipes
section _Consolidated_002

/-!
# Classic Six profiles with gaps above the continuum

With five intermediate cardinals between the continuum and its power set,
these 319 distinct profiles occur simultaneously. GCH rules each of them out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- First half of the power gap recipes. -/
def LargePower.firstRecipes : List LargePower.Recipe := [
  (.part 0, []),
  (.beth (.fortCantNext 0), [.apex 0]),
  (.beth .niem1, [.part 0]),
  (.beth .niem1, [.beth (.fortCantNext 0), .apex 0]),
  (.beth (.fortCantNext 0), [.dense 0]),
  (.beth (.fortCantNext 0), [.dense 0, .apex 0]),
  (.beth (.punctNext 0), [.apex 0]),
  (.apex 0, [.part 1]),
  (.beth .niem1, [.beth (.punctNext 0), .apex 0]),
  (.beth .niem1, [.apex 0, .part 1]),
  (.beth (.punctNext 0), [.dense 0]),
  (.dense 0, [.part 1]),
  (.beth (.punctNext 0), [.dense 0, .apex 0]),
  (.dense 0, [.apex 0, .part 1]),
  (.beth (.starFanNext 0), [.dense 0]),
  (.beth (.fortCantNext 0), [.dense 0, .apex 1]),
  (.apex 0, [.dense 1]),
  (.beth (.fortCantNext 0), [.apex 0, .dense 1]),
  (.beth (.punctNext 0), [.dense 0, .apex 1]),
  (.dense 0, [.apex 1, .part 2]),
  (.beth .bernBetaN, [.dense 0]),
  (.beth (.punctNext 0), [.apex 0, .dense 1]),
  (.apex 0, [.dense 1, .part 2]),
  (.beth (.sig0 1), [.part 0]),
  (.beth .prSub1, [.part 0]),
  (.beth (.fortCantNext 0), [.kat 0]),
  (.beth (.sig0 1), [.apex 0, .part 1]),
  (.beth .prSub1, [.apex 0, .part 1]),
  (.beth (.punctNext 0), [.kat 0]),
  (.kat 0, [.part 1]),
  (.kat 0, [.apex 0, .part 1]),
  (.beth (.sig0CantNext 1), [.kat 0]),
  (.beth (.fortCantNext 0), [.apex 0, .kat 1]),
  (.beth (.punctNext 1), [.kat 0]),
  (.kat 0, [.apex 1, .part 2]),
  (.beth (.punctNext 0), [.apex 0, .kat 1]),
  (.apex 0, [.kat 1, .part 2]),
  (.beth (.fortCantNext 0), [.tail 0]),
  (.beth (.fortCantNext 0), [.kat 1, .wide 1]),
  (.sig 0, [.part 1]),
  (.beth (.punctNext 0), [.tail 0]),
  (.tail 0, [.part 1]),
  (.sig 0, [.beth .niem1, .part 1]),
  (.beth (.punctNext 0), [.kat 1, .wide 1]),
  (.kat 1, [.wide 1, .part 2]),
  (.sig 0, [.kat 0, .part 1]),
  (.beth (.katFilter 0), [.tail 0]),
  (.beth (.fortCantNext 0), [.tail 0, .kat 1]),
  (.sig 0, [.beth (.fortCantNext 0), .kat 1]),
  (.sig 0, [.apex 1, .part 2]),
  (.tail 0, [.apex 1, .part 2]),
  (.sig 0, [.kat 0, .apex 1, .part 2]),
  (.beth (.punctNext 0), [.tail 0, .kat 1]),
  (.tail 0, [.kat 1, .part 2]),
  (.sig 0, [.beth (.punctNext 0), .kat 1]),
  (.sig 0, [.kat 1, .part 2]),
  (.sig 0, [.kat 1, .apex 1, .part 2]),
  (.sig 0, [.beth (.sig0CantNext 1), .kat 1]),
  (.sig 0, [.beth (.fortCantNext 0), .apex 1, .kat 2]),
  (.sig 0, [.beth (.punctNext 1), .kat 1]),
  (.sig 0, [.kat 1, .apex 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .apex 1, .kat 2]),
  (.sig 0, [.apex 1, .kat 2, .part 3]),
  (.sig 0, [.beth (.fortCantNext 0), .wide 1]),
  (.kat 0, [.wide 1]),
  (.beth (.fortCantNext 0), [.kat 0, .wide 1]),
  (.beth (.fortCantNext 0), [.tail 1]),
  (.beth (.fortCantNext 0), [.tail 1, .kat 1]),
  (.sig 0, [.beth (.punctNext 0), .wide 1]),
  (.sig 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.kat 0, .wide 1]),
  (.kat 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.tail 1]),
  (.tail 1, [.part 2]),
  (.sig 1, [.kat 0, .part 2]),
  (.beth (.punctNext 0), [.tail 1, .kat 1]),
  (.tail 1, [.kat 1, .part 2]),
  (.beth (.katFilter 0), [.tail 1]),
  (.beth (.fortCantNext 0), [.tail 1, .kat 2]),
  (.tail 1, [.apex 2, .part 3]),
  (.beth (.punctNext 0), [.tail 1, .kat 2]),
  (.tail 1, [.kat 2, .part 3]),
  (.sig 1, [.beth (.fortCantNext 0), .kat 0, .wide 2]),
  (.sig 0, [.kat 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .kat 1, .wide 2]),
  (.sig 1, [.beth (.punctNext 0), .kat 0, .wide 2]),
  (.sig 1, [.kat 0, .wide 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .kat 1, .wide 2]),
  (.sig 0, [.kat 1, .wide 2, .part 3]),
  (.beth (.fort 1), [.part 0]),
  (.beth (.disc 1), [.part 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .kat 0]),
  (.beth (.fort 1), [.apex 0, .part 1]),
  (.beth (.disc 1), [.apex 0, .part 1]),
  (.beth (.disc 1), [.beth (.punctNext 0), .kat 0]),
  (.beth (.disc 1), [.kat 0, .part 1]),
  (.beth (.disc 1), [.kat 0, .apex 0, .part 1]),
  (.beth (.fortCantNext 1), [.kat 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .apex 0, .kat 1]),
  (.beth (.disc 1), [.beth (.punctNext 1), .kat 0]),
  (.beth (.disc 1), [.kat 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .apex 0, .kat 1]),
  (.beth (.disc 1), [.apex 0, .kat 1, .part 2]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .kat 1, .wide 1]),
  (.beth (.fort 1), [.sig 0, .part 1]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 0]),
  (.beth (.disc 1), [.tail 0, .part 1]),
  (.beth (.disc 1), [.sig 0, .part 1]),
  (.beth (.disc 1), [.beth (.punctNext 0), .kat 1, .wide 1]),
  (.beth (.disc 1), [.kat 1, .wide 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .kat 0, .part 1]),
  (.beth (.disc 1), [.beth (.katFilter 0), .tail 0]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 0, .kat 1]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .kat 1]),
  (.beth (.fort 1), [.sig 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .kat 0, .apex 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 0, .kat 1]),
  (.beth (.disc 1), [.tail 0, .kat 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .kat 1]),
  (.beth (.disc 1), [.sig 0, .kat 1, .part 2]),
  (.beth (.disc 1), [.sig 0, .kat 1, .apex 1, .part 2]),
  (.sig 0, [.beth (.fortCantNext 1), .kat 1]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .apex 1, .kat 2]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 1), .kat 1]),
  (.beth (.disc 1), [.sig 0, .kat 1, .apex 2, .part 3]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .apex 1, .kat 2]),
  (.beth (.disc 1), [.sig 0, .apex 1, .kat 2, .part 3]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .wide 1]),
  (.beth (.disc 1), [.kat 0, .wide 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .kat 0, .wide 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 1, .kat 1]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .wide 1]),
  (.beth (.disc 1), [.sig 0, .wide 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .kat 0, .wide 1]),
  (.beth (.disc 1), [.kat 0, .wide 1, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 1]),
  (.beth (.disc 1), [.tail 1, .part 2]),
  (.beth (.disc 1), [.sig 1, .kat 0, .part 2]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 1, .kat 1]),
  (.beth (.disc 1), [.tail 1, .kat 1, .part 2]),
  (.beth (.disc 1), [.beth (.katFilter 0), .tail 1]),
  (.beth (.disc 1), [.beth (.fortCantNext 0), .tail 1, .kat 2]),
  (.beth (.disc 1), [.tail 1, .apex 2, .part 3]),
  (.beth (.disc 1), [.beth (.punctNext 0), .tail 1, .kat 2]),
  (.beth (.disc 1), [.tail 1, .kat 2, .part 3]),
  (.beth (.disc 1), [.sig 1, .beth (.fortCantNext 0), .kat 0, .wide 2]),
  (.beth (.disc 1), [.sig 0, .kat 1, .wide 2]),
  (.beth (.disc 1), [.sig 0, .beth (.fortCantNext 0), .kat 1, .wide 2]),
  (.beth (.disc 1), [.sig 1, .beth (.punctNext 0), .kat 0, .wide 2]),
  (.beth (.disc 1), [.sig 1, .kat 0, .wide 2, .part 3]),
  (.beth (.disc 1), [.sig 0, .beth (.punctNext 0), .kat 1, .wide 2]),
  (.beth (.disc 1), [.sig 0, .kat 1, .wide 2, .part 3]),
  (.beth (.fortCantNext 0), [.ad 0]),
  (.fort 0, [.part 1]),
  (.beth (.punctNext 0), [.ad 0]),
  (.ad 0, [.part 1])
]

/-- Second half of the power gap recipes. -/
def LargePower.lastRecipes : List LargePower.Recipe := [
  (.beth (.disc 1), [.fort 0, .part 1]),
  (.disc 0, [.part 1]),
  (.sig 0, [.disc 0, .part 1]),
  (.beth (.fortCantNext 0), [.disc 0, .kat 1]),
  (.beth (.fortCantNext 0), [.fort 0, .kat 1]),
  (.fort 0, [.apex 1, .part 2]),
  (.ad 0, [.apex 1, .part 2]),
  (.disc 0, [.apex 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .kat 1]),
  (.disc 0, [.kat 1, .part 2]),
  (.beth (.punctNext 0), [.fort 0, .kat 1]),
  (.fort 0, [.kat 1, .part 2]),
  (.disc 0, [.kat 1, .apex 1, .part 2]),
  (.beth (.fortCantNext 1), [.disc 0, .kat 1]),
  (.beth (.fortCantNext 0), [.disc 0, .apex 1, .kat 2]),
  (.beth (.punctNext 1), [.disc 0, .kat 1]),
  (.disc 0, [.kat 1, .apex 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .apex 1, .kat 2]),
  (.disc 0, [.apex 1, .kat 2, .part 3]),
  (.ad 0, [.wide 1]),
  (.beth (.fortCantNext 0), [.ad 0, .wide 1]),
  (.beth (.fortCantNext 0), [.fort 0, .wide 1]),
  (.beth (.fortCantNext 0), [.disc 0, .wide 1]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 1]),
  (.beth (.fortCantNext 0), [.disc 0, .kat 1, .wide 1]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 1, .kat 1]),
  (.sig 1, [.fort 0, .part 2]),
  (.beth (.punctNext 0), [.ad 0, .wide 1]),
  (.ad 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.fort 0, .wide 1]),
  (.fort 0, [.wide 1, .part 2]),
  (.sig 1, [.ad 0, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .wide 1]),
  (.disc 0, [.wide 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .tail 1]),
  (.disc 0, [.tail 1, .part 2]),
  (.sig 1, [.disc 0, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .kat 1, .wide 1]),
  (.disc 0, [.kat 1, .wide 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .tail 1, .kat 1]),
  (.disc 0, [.tail 1, .kat 1, .part 2]),
  (.sig 1, [.disc 0, .kat 1, .part 2]),
  (.disc 0, [.wide 1, .kat 2]),
  (.beth (.fortCantNext 0), [.disc 0, .wide 1, .kat 2]),
  (.disc 0, [.tail 1, .kat 2]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 1, .kat 2]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .kat 2]),
  (.sig 1, [.fort 0, .apex 2, .part 3]),
  (.sig 1, [.ad 0, .apex 2, .part 3]),
  (.sig 1, [.disc 0, .apex 2, .part 3]),
  (.sig 1, [.disc 0, .kat 1, .apex 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .wide 1, .kat 2]),
  (.disc 0, [.wide 1, .kat 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .tail 1, .kat 2]),
  (.disc 0, [.tail 1, .kat 2, .part 3]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .kat 2]),
  (.sig 1, [.disc 0, .kat 2, .part 3]),
  (.sig 1, [.disc 0, .kat 2, .apex 2, .part 3]),
  (.sig 1, [.beth (.fortCantNext 1), .disc 0, .kat 2]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .apex 2, .kat 3]),
  (.sig 1, [.beth (.punctNext 1), .disc 0, .kat 2]),
  (.sig 1, [.disc 0, .kat 2, .apex 3, .part 4]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .apex 2, .kat 3]),
  (.sig 1, [.disc 0, .apex 2, .kat 3, .part 4]),
  (.sig 1, [.beth (.fortCantNext 0), .fort 0, .wide 2]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .wide 2]),
  (.disc 0, [.kat 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .kat 1, .wide 2]),
  (.fort 0, [.kat 1, .wide 2]),
  (.beth (.fortCantNext 0), [.fort 0, .kat 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 2]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 2, .kat 2]),
  (.sig 1, [.beth (.punctNext 0), .fort 0, .wide 2]),
  (.sig 1, [.fort 0, .wide 2, .part 3]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .wide 2]),
  (.sig 1, [.disc 0, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .kat 1, .wide 2]),
  (.disc 0, [.kat 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.fort 0, .kat 1, .wide 2]),
  (.fort 0, [.kat 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .tail 2]),
  (.disc 0, [.tail 2, .part 3]),
  (.sig 2, [.disc 0, .kat 1, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .tail 2, .kat 2]),
  (.disc 0, [.tail 2, .kat 2, .part 3]),
  (.disc 0, [.tail 2, .kat 3]),
  (.beth (.fortCantNext 0), [.disc 0, .tail 2, .kat 3]),
  (.disc 0, [.tail 2, .apex 3, .part 4]),
  (.beth (.punctNext 0), [.disc 0, .tail 2, .kat 3]),
  (.disc 0, [.tail 2, .kat 3, .part 4]),
  (.sig 2, [.beth (.fortCantNext 0), .disc 0, .kat 1, .wide 3]),
  (.sig 1, [.disc 0, .kat 2, .wide 3]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .kat 2, .wide 3]),
  (.sig 2, [.beth (.punctNext 0), .disc 0, .kat 1, .wide 3]),
  (.sig 2, [.disc 0, .kat 1, .wide 3, .part 4]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .kat 2, .wide 3]),
  (.sig 1, [.disc 0, .kat 2, .wide 3, .part 4]),
  (.sig 0, [.beth (.fortCantNext 0), .ad 1]),
  (.beth (.fortCantNext 0), [.disc 0, .ad 1]),
  (.beth (.fortCantNext 0), [.tail 1, .ad 1]),
  (.sig 0, [.beth (.punctNext 0), .ad 1]),
  (.sig 0, [.ad 1, .part 2]),
  (.beth (.punctNext 0), [.disc 0, .ad 1]),
  (.disc 0, [.ad 1, .part 2]),
  (.beth (.punctNext 0), [.tail 1, .ad 1]),
  (.tail 1, [.ad 1, .part 2]),
  (.disc 0, [.fort 1, .part 2]),
  (.sig 0, [.disc 1, .part 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .kat 2]),
  (.disc 0, [.fort 1, .apex 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .kat 2]),
  (.sig 0, [.disc 1, .kat 2, .part 3]),
  (.sig 0, [.ad 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .ad 1, .wide 2]),
  (.disc 0, [.ad 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .ad 1, .wide 2]),
  (.tail 1, [.ad 1, .wide 2]),
  (.beth (.fortCantNext 0), [.tail 1, .ad 1, .wide 2]),
  (.beth (.fortCantNext 0), [.disc 0, .fort 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .wide 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .kat 2, .wide 2]),
  (.sig 0, [.beth (.punctNext 0), .ad 1, .wide 2]),
  (.sig 0, [.ad 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .ad 1, .wide 2]),
  (.disc 0, [.ad 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.tail 1, .ad 1, .wide 2]),
  (.tail 1, [.ad 1, .wide 2, .part 3]),
  (.beth (.punctNext 0), [.disc 0, .fort 1, .wide 2]),
  (.disc 0, [.fort 1, .wide 2, .part 3]),
  (.sig 2, [.disc 0, .fort 1, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .wide 2]),
  (.sig 0, [.disc 1, .wide 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .kat 2, .wide 2]),
  (.sig 0, [.disc 1, .kat 2, .wide 2, .part 3]),
  (.sig 0, [.disc 1, .wide 2, .kat 3]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .wide 2, .kat 3]),
  (.sig 2, [.disc 0, .fort 1, .apex 3, .part 4]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .wide 2, .kat 3]),
  (.sig 0, [.disc 1, .wide 2, .kat 3, .part 4]),
  (.sig 2, [.beth (.fortCantNext 0), .disc 0, .fort 1, .wide 3]),
  (.sig 0, [.disc 1, .kat 2, .wide 3]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .kat 2, .wide 3]),
  (.sig 2, [.beth (.punctNext 0), .disc 0, .fort 1, .wide 3]),
  (.sig 2, [.disc 0, .fort 1, .wide 3, .part 4]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .kat 2, .wide 3]),
  (.sig 0, [.disc 1, .kat 2, .wide 3, .part 4]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .ad 2]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .ad 2]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .ad 2]),
  (.sig 1, [.disc 0, .ad 2, .part 3]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .ad 2]),
  (.sig 0, [.disc 1, .ad 2, .part 3]),
  (.sig 1, [.disc 0, .ad 2, .wide 3]),
  (.sig 1, [.beth (.fortCantNext 0), .disc 0, .ad 2, .wide 3]),
  (.sig 0, [.disc 1, .ad 2, .wide 3]),
  (.sig 0, [.beth (.fortCantNext 0), .disc 1, .ad 2, .wide 3]),
  (.sig 1, [.beth (.punctNext 0), .disc 0, .ad 2, .wide 3]),
  (.sig 1, [.disc 0, .ad 2, .wide 3, .part 4]),
  (.sig 0, [.beth (.punctNext 0), .disc 1, .ad 2, .wide 3]),
  (.sig 0, [.disc 1, .ad 2, .wide 3, .part 4])
]

/-- Finite sums ordered by the key of their resulting dense rank. -/
def LargePower.recipes : List LargePower.Recipe :=
  LargePower.firstRecipes ++ LargePower.lastRecipes

/-- Additional profiles with no invariant strictly between ℵ₀ and the continuum. -/
def largePowerRanks : List Rank8 := LargePower.recipes.map LargePower.rank

/-- The profiles have strictly increasing keys and satisfy the CH rule
while failing the GCH rule. -/
theorem largePowerRanks_summary :
    largePowerRanks.length = 319 ∧ isStrictlySorted (largePowerRanks.map Rank8.key) = true ∧
      largePowerRanks.all (fun r ↦ r.isChRule && !r.isGchRule) = true := by
  decide +kernel

theorem largePowerRanks_length : largePowerRanks.length = 319 :=
  largePowerRanks_summary.1

theorem largePowerRanks_nodup : largePowerRanks.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key largePowerRanks largePowerRanks_summary.2.1

theorem largePowerRanks_rules {r : Rank8} (hr : r ∈ largePowerRanks) :
    r.isChRule = true ∧ r.isGchRule = false := by
  simpa using List.all_eq_true.mp largePowerRanks_summary.2.2 r hr

/-- All the listed sums exist in the same model. -/
theorem largePowerRanks_realised (h : LargePower.Hyp) {r : Rank8} (hr : r ∈ largePowerRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, -, rfl⟩ := List.mem_map.mp hr
  exact LargePower.rank_realised h p

/-- Every listed profile has opposite outcomes under the two hypotheses. -/
theorem strict_independence_largePowerRanks {r : Rank8} (hr : r ∈ largePowerRanks) :
    (LargePower.Hyp → ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r) ∧
    (GCH.{0} → ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ largePowerRanks_realised h hr,
    fun h X _ _ _ ↦ nonGchProfile_not_realised_of_gch h (largePowerRanks_rules hr).2 X⟩

assert_standard_axioms largePowerRanks_realised
assert_standard_axioms strict_independence_largePowerRanks

end TopologyByExample.Cardinals

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerTree
section _Consolidated_003

/-!
# A first-countable Hausdorff space with more than continuum many isolated points

Take the first full binary tree with more than continuum many branches.
Isolate its branches and adjoin all countably generated nodes. Basic neighbourhoods
of a node include branches tracing a given prefix of the node but exclude all
branches passing through the node. This exclusion separates comparable nodes.

Every infinite set of isolated branches accumulates at a node, so covering the
nodes leaves only finitely many points uncovered. The nodes form a closed discrete
set of cardinality continuum. This gives Lindelöf degree exactly continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.NodeTree

/-- Coordinates of the first binary tree with more than continuum many branches. -/
abbrev Coord := (BranchCube.height 𝔠).ord.ToType

theorem mk_coord : #Coord = BranchCube.height 𝔠 := mk_ord_toType _

instance : Infinite Coord :=
  aleph0_le_mk_iff.mp (mk_coord.symm ▸ BranchCube.aleph0_le_height aleph0_lt_continuum.le)

theorem continuum_lt_branches : 𝔠 < #(Coord → Bool) := by
  simp only [mk_arrow, mk_bool, lift_id, mk_coord]
  exact BranchCube.lt_power_height _

private abbrev Prefix := Σ i : Coord, Iic i → Bool

private theorem mk_prefix_le : #Prefix ≤ 𝔠 := by
  have hi : #Coord ≤ 𝔠 := mk_coord.le.trans (BranchCube.height_le _)
  have h (i : Coord) : #(Iic i → Bool) ≤ 𝔠 := by
    have hlt := Cardinal.mk_Iic_lt i (by rw [mk_coord, Ordinal.type_toType])
      (aleph0_le_mk Coord)
    rw [mk_coord] at hlt
    simp only [mk_arrow, mk_bool, lift_id]
    by_contra! he
    exact hlt.not_ge (csInf_le' (show #(Iic i) ∈ {μ : Cardinal.{0} | 𝔠 < 2 ^ μ} from he))
  rw [Prefix, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' hi (ciSup_le' h)).trans_eq continuum_mul_self)

/-- Recording a sequence of prefixes suffices to determine the entire node. -/
private theorem mk_node_le : #(Node Coord) ≤ 𝔠 := by
  let code (p : Node Coord) (n : ℕ) : Prefix := ⟨p.cut n, fun i ↦ p.bits i.val⟩
  have hinj : Function.Injective code := by
    intro p q he
    have hc (n : ℕ) : p.cut n = q.cut n := congrArg Sigma.fst (congrFun he n)
    have hd : p.dom = q.dom := by
      ext i
      simp only [p.mem_iff, q.mem_iff, hc]
    refine Node.ext hd (funext fun i ↦ ?_)
    by_cases hi : i ∈ p.dom
    · obtain ⟨n, hn⟩ := (p.mem_iff _).mp hi
      have hq : i ≤ q.cut n := hc n ▸ hn
      let bit (z : Prefix) := if h : i ≤ z.1 then z.2 ⟨i, h⟩ else false
      simpa only [bit, code, hn, hq, ↓reduceDIte] using congrArg bit (congrFun he n)
    · rw [p.pad i hi, q.pad i (hd ▸ hi)]
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_arrow, mk_nat, lift_id, lift_id]
  exact (power_le_power_right mk_prefix_le).trans_eq continuum_power_aleph0

/-- A fixed countable sequence of distinct coordinates already admits continuum
many assignments of bits. -/
theorem mk_node : #(Node Coord) = 𝔠 := by
  classical
  let s := Infinite.natEmbedding Coord
  let R := {i : Coord | ∃ n, i ≤ s n}
  let p (f : ℕ → Bool) : Node Coord :=
    ⟨R, Function.extend s f (fun _ ↦ false), ⟨s, fun _ ↦ Iff.rfl⟩, by
      intro i hi
      apply Function.extend_apply'
      rintro ⟨n, rfl⟩
      exact hi ⟨n, le_rfl⟩⟩
  have hp : Function.Injective p := by
    intro f g he
    funext n
    simpa only [p, s.injective.extend_apply] using
      congrArg (fun t : Node Coord ↦ t.bits (s n)) he
  have hm : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]
  exact le_antisymm mk_node_le (hm.ge.trans (mk_le_of_injective hp))

/-- Nodes and isolated branches of the binary tree. -/
structure Point where
  /-- Either a node or a full branch. -/
  val : Node Coord ⊕ (Coord → Bool)

/-- Include a node in the disjoint union. -/
abbrev node (p : Node Coord) : Point := ⟨.inl p⟩

/-- Include a full branch as an isolated point. -/
abbrev branch (b : Coord → Bool) : Point := ⟨.inr b⟩

/-- A neighbourhood of a node contains nearby branches but omits all extensions. -/
def basic (p : Node Coord) (i : Coord) : Set Point :=
  {x | x = node p ∨ ∃ b, x = branch b ∧ Near p i b}

private theorem basic_mono (p : Node Coord) {i j : Coord} (h : i ≤ j) :
    basic p j ⊆ basic p i := by
  rintro x (h | ⟨b, rfl, hb⟩)
  · exact Or.inl h
  · exact Or.inr ⟨b, rfl, hb.mono h⟩

instance : TopologicalSpace Point where
  IsOpen U := ∀ p, node p ∈ U → ∃ i ∈ p.dom, basic p i ⊆ U
  isOpen_univ p _ := ⟨_, p.cut_mem 0, subset_univ _⟩
  isOpen_inter _ _ ha hb p hp := by
    obtain ⟨i, hi, hs⟩ := ha p hp.1
    obtain ⟨j, hj, ht⟩ := hb p hp.2
    rcases le_total i j with h | h
    · exact ⟨j, hj, subset_inter ((basic_mono p h).trans hs) ht⟩
    · exact ⟨i, hi, subset_inter hs ((basic_mono p h).trans ht)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨i, hi, hs⟩ := hS U hU p hpU
    exact ⟨i, hi, hs.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ ∀ p, node p ∈ U → ∃ i ∈ p.dom, basic p i ⊆ U := Iff.rfl

@[simp]
theorem node_mem_basic {p q : Node Coord} {i : Coord} : node q ∈ basic p i ↔ q = p := by
  simp [basic, node, branch]

@[simp]
theorem branch_mem_basic {p : Node Coord} {i : Coord} {b : Coord → Bool} :
    branch b ∈ basic p i ↔ Near p i b := by
  simp [basic, node, branch]

theorem isOpen_basic {p : Node Coord} {i : Coord} (hi : i ∈ p.dom) : IsOpen (basic p i) := by
  apply isOpen_iff.mpr
  intro q hq
  obtain rfl := node_mem_basic.mp hq
  exact ⟨i, hi, Subset.rfl⟩

theorem isOpen_branch (b : Coord → Bool) : IsOpen ({branch b} : Set Point) :=
  isOpen_iff.mpr fun p hp ↦ by simp [node, branch] at hp

/-- A branch either extends the node, so is always excluded, or fails at some cutoff. -/
private theorem separates_branch (p : Node Coord) (b : Coord → Bool) :
    ∃ i ∈ p.dom, Disjoint (basic p i) {branch b} := by
  by_cases h : ∃ j ∈ p.dom, b j ≠ p.bits j
  · obtain ⟨i, hi, hne⟩ := h
    refine ⟨i, hi, disjoint_left.mpr ?_⟩
    rintro _ hx (rfl : _ = branch b)
    exact hne ((branch_mem_basic.mp hx).1 i le_rfl)
  · refine ⟨_, p.cut_mem 0, disjoint_left.mpr ?_⟩
    rintro _ hx (rfl : _ = branch b)
    exact h (branch_mem_basic.mp hx).2

/-- If every pair of cutoffs has a common approximating branch, the nodes agree
on their common domain and neither domain can properly contain the other. -/
private theorem separates_nodes (p q : Node Coord) (hne : p ≠ q) :
    ∃ i ∈ p.dom, ∃ j ∈ q.dom, Disjoint (basic p i) (basic q j) := by
  by_contra h
  have hover (i) (hi : i ∈ p.dom) (j) (hj : j ∈ q.dom) :
      ∃ b, Near p i b ∧ Near q j b := by
    by_contra hd
    refine h ⟨i, hi, j, hj, disjoint_left.mpr ?_⟩
    rintro ⟨r | b⟩ hp hq
    · exact hne ((node_mem_basic.mp hp).symm.trans (node_mem_basic.mp hq))
    · exact hd ⟨b, branch_mem_basic.mp hp, branch_mem_basic.mp hq⟩
  have he (i) (hi : i ∈ p.dom) (hj : i ∈ q.dom) : p.bits i = q.bits i := by
    obtain ⟨b, hp, hq⟩ := hover i hi i hj
    exact (hp.1 i le_rfl).symm.trans (hq.1 i le_rfl)
  have hd : p.dom = q.dom := by
    ext i
    constructor
    · intro hi
      by_contra hn
      obtain ⟨b, hp, hq⟩ := hover i hi _ (q.cut_mem 0)
      obtain ⟨j, hj, hne'⟩ := hq.2
      have hji : j ≤ i := not_lt.mp fun hij ↦ hn (q.mem_of_le hj hij.le)
      exact hne' ((hp.1 j hji).trans (he j (p.mem_of_le hi hji) hj))
    · intro hi
      by_contra hn
      obtain ⟨b, hp, hq⟩ := hover _ (p.cut_mem 0) i hi
      obtain ⟨j, hj, hne'⟩ := hp.2
      have hji : j ≤ i := not_lt.mp fun hij ↦ hn (p.mem_of_le hj hij.le)
      exact hne' ((hq.1 j hji).trans (he j hj (q.mem_of_le hi hji)).symm)
  apply hne
  refine Node.ext hd (funext fun i ↦ ?_)
  by_cases hi : i ∈ p.dom
  · exact he i hi (hd ▸ hi)
  · rw [p.pad i hi, q.pad i (hd ▸ hi)]

instance : T2Space Point where
  t2 x y hne := by
    obtain ⟨p | b⟩ := x <;> obtain ⟨q | c⟩ := y
    · obtain ⟨i, hi, j, hj, hd⟩ := separates_nodes p q (fun he ↦ hne (congrArg node he))
      exact ⟨_, _, isOpen_basic hi, isOpen_basic hj,
        node_mem_basic.mpr rfl, node_mem_basic.mpr rfl, hd⟩
    · obtain ⟨i, hi, hd⟩ := separates_branch p c
      exact ⟨_, _, isOpen_basic hi, isOpen_branch _, node_mem_basic.mpr rfl, rfl, hd⟩
    · obtain ⟨j, hj, hd⟩ := separates_branch q b
      exact ⟨_, _, isOpen_branch _, isOpen_basic hj, rfl, node_mem_basic.mpr rfl, hd.symm⟩
    · exact ⟨_, _, isOpen_branch b, isOpen_branch c, rfl, rfl, disjoint_singleton.mpr hne⟩

/-- At each node the generating cutoffs provide a countable base. -/
theorem character_eq : character Point = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  rintro ⟨p | b⟩
  · refine ⟨range (fun n ↦ basic p (p.cut n)), ?_, ?_, mk_range_le.trans_eq mk_nat⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isOpen_basic (p.cut_mem n), node_mem_basic.mpr rfl⟩
    · intro U hu hx
      obtain ⟨i, hi, hs⟩ := isOpen_iff.mp hu p hx
      obtain ⟨n, hn⟩ := (p.mem_iff i).mp hi
      exact ⟨_, ⟨n, rfl⟩, (basic_mono p hn).trans hs⟩
  · refine ⟨{{branch b}}, ?_, fun _ _ hx ↦ ⟨_, rfl, singleton_subset_iff.mpr hx⟩, ?_⟩
    · rintro _ (rfl : _ = {branch b})
      exact ⟨isOpen_branch _, rfl⟩
    · exact (lt_aleph0_of_finite _).le

instance : Infinite Point :=
  Infinite.of_injective branch (fun _ _ he ↦ Sum.inr.inj (congrArg Point.val he))

theorem card_eq : card Point = #(Coord → Bool) := by
  let e : Point ≃ Node Coord ⊕ (Coord → Bool) :=
    ⟨Point.val, Point.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_eq_mk, mk_congr e, mk_sum, lift_id, lift_id, mk_node,
    Cardinal.add_eq_max aleph0_lt_continuum.le, max_eq_right continuum_lt_branches.le]

/-- All full branches are isolated. -/
theorem cellularity_eq : cellularity Point = #(Coord → Bool) := by
  refine le_antisymm ((cellularity_le_card _).trans_eq card_eq) ?_
  let f (b : Coord → Bool) : Set Point := {branch b}
  have hi : Function.Injective f := by
    intro b c h
    have he : branch b = branch c := singleton_injective h
    exact Sum.inr.inj (congrArg Point.val he)
  rw [← mk_range_eq f hi]
  apply mk_le_cellularity
  · rintro _ ⟨b, rfl⟩
    exact ⟨isOpen_branch b, singleton_nonempty _⟩
  · rintro _ ⟨b, rfl⟩ _ ⟨c, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)

theorem density_eq : density Point = #(Coord → Bool) :=
  le_antisymm ((density_le_card _).trans_eq card_eq)
    (cellularity_eq.ge.trans (cellularity_le_density _))

theorem weight_eq : weight Point = #(Coord → Bool) := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (density_eq.ge.trans (density_le_weight _))
  rw [card_eq, character_eq, max_eq_left (aleph0_le_mk _)]

/-- Covering the nodes leaves only finitely many isolated points. -/
private theorem lindelofDegree_le : lindelofDegree Point ≤ 𝔠 := by
  rw [lindelofDegree_le_iff aleph0_lt_continuum.le]
  intro U ho hcov
  have hp (p : Node Coord) : ∃ u ∈ U, node p ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose v hv hmem using hp
  let R := {b | ∀ p, branch b ∉ v p}
  have hf : R.Finite := by
    by_contra hi
    obtain ⟨p, ha⟩ := exists_accumulation_node hi
    obtain ⟨i, hi, hs⟩ := isOpen_iff.mp (ho _ (hv p)) p (hmem p)
    obtain ⟨b, hb, hb'⟩ := ha i hi
    exact hb p (hs (branch_mem_basic.mpr hb'))
  have hr (b : R) : ∃ u ∈ U, branch b.val ∈ u :=
    mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose w hw hbw using hr
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr hv) (range_subset_iff.mpr hw),
    ?_, ?_⟩
  · have hs : #R ≤ 𝔠 := (le_aleph0_iff_set_countable.mpr hf.countable).trans aleph0_lt_continuum.le
    exact (mk_union_le _ _).trans
      ((add_le_add (mk_range_le.trans_eq mk_node) (mk_range_le.trans hs)).trans_eq
        (Cardinal.add_eq_self aleph0_lt_continuum.le))
  · refine eq_univ_of_forall ?_
    rintro ⟨p | b⟩
    · exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), hmem p⟩
    · by_cases hb : b ∈ R
      · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨b, hb⟩ : R)), hbw _⟩
      · obtain ⟨p, hvp⟩ := not_forall.mp hb
        exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self p), not_not.mp hvp⟩

/-- An open cover whose members each cover only one node gives the reverse inequality. -/
theorem lindelofDegree_eq : lindelofDegree Point = 𝔠 := by
  refine le_antisymm lindelofDegree_le ?_
  let U (p : Node Coord) := {x : Point | ∀ q, x = node q → q = p}
  have hu (p : Node Coord) : IsOpen (U p) := by
    apply isOpen_iff.mpr
    intro q hq
    refine ⟨_, q.cut_mem 0, ?_⟩
    intro x hx r
    rintro rfl
    exact (node_mem_basic.mp hx).trans (hq q rfl)
  have hcov : (⋃ p, U p) = Set.univ := by
    have hi : Infinite (Node Coord) := aleph0_le_mk_iff.mp (mk_node.symm ▸ aleph0_lt_continuum.le)
    refine eq_univ_of_forall ?_
    rintro ⟨p | b⟩
    · exact mem_iUnion.mpr ⟨p, fun q he ↦ (Sum.inl.inj (congrArg Point.val he)).symm⟩
    · exact mem_iUnion.mpr ⟨Classical.arbitrary _, fun q he ↦ by cases he⟩
  obtain ⟨s, hs, hcover⟩ := exists_indexed_subcover_of_lindelofDegree_le le_rfl hu hcov
  have he : s = Set.univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨q, hq, hp⟩ := mem_iUnion₂.mp (hcover.symm ▸ mem_univ (node p))
    exact (hp _ rfl).symm ▸ hq
  simpa only [he, mk_univ, mk_node, lift_id] using hs

/-- The isolated branches outnumber the continuum, while the node space has
cardinality and Lindelöf degree exactly continuum. -/
theorem vector :
    classicSixVec Point = ![#(Coord → Bool), #(Coord → Bool), #(Coord → Bool),
      𝔠, ℵ₀, #(Coord → Bool)] := by
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq, density_eq, weight_eq, lindelofDegree_eq,
    character_eq, card_eq]

private def chain : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => #(Coord → Bool)
  | n + 3 => 2 ^ chain (n + 2)

/-- The first-countable profile with maximal cellularity and Lindelöf degree
continuum is realised in ZFC. -/
theorem rank_realised :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = ⟨0, 1, 2, 2, 2, 1, 0, 2⟩ := by
  have hc : StrictMono chain := by
    apply strictMono_nat_of_lt_succ
    rintro (_ | _ | n)
    · exact aleph0_lt_continuum
    · exact continuum_lt_branches
    · exact Cardinal.cantor _
  refine ⟨Point, inferInstance, inferInstance, inferInstance, ?_⟩
  have hv : classicEightVec Point = fun i ↦
      chain ((![0, 1, 2, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun vector 0
    · exact congrFun vector 1
    · exact congrFun vector 2
    · exact congrFun vector 3
    · exact congrFun vector 4
    · exact congrFun vector 5
  rw [hv, denseRank8_comp_strictMono hc]
  decide

assert_standard_axioms vector
assert_standard_axioms rank_realised

end TopologyByExample.Cardinals.NodeTree

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerBranch
section _Consolidated_004

/-!
# Branch families with simultaneous high splits

A family of binary branches has simultaneous high splits when any large
family of finite tuples has two members differing only at pairs with high
first splitting coordinates. We use this property to construct an ordered
set of neighbourhood tests with small cellularity in all finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.BranchTests

/-- Coordinates of the first full binary tree with more than continuum many branches. -/
abbrev I := NodeTree.Coord

/-- An entire branch of the binary tree. -/
abbrev Branch := I → Bool

/-- Pairs of equal branches or pairs whose first split has color at least n. -/
def High (color : I → ℕ) (n : ℕ) (x y : Branch) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- A family of successor size with simultaneous high splits in every finite power. -/
structure Family where
  /-- A coloring of the levels of the tree. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set Branch
  /-- There are continuum-successor many selected branches. -/
  mk_B : #B = Order.succ 𝔠
  /-- Two distinct tuples with high first splits in every differing position. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), 𝔠 < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val

end TopologyByExample.Cardinals.BranchTests

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamilyCones
section _Consolidated_005

/-!
# Avoiding low splits in finite powers of a binary tree

Use cones determined by bounded prefixes of branches. A set of tuples
without two simultaneous high splits misses a smaller box in every box.
This remains true for its closure. Fixing a cone in one slot, the tuples
whose sections contain that cone again form a nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

/-- Shared prefix through the indicated coordinate. -/
def Agree (i : I) (x y : Branch) : Prop := ∀ j ≤ i, x j = y j

theorem Agree.symm {i : I} {x y : Branch} (h : Agree i x y) : Agree i y x :=
  fun j hj ↦ (h j hj).symm

theorem Agree.trans {i : I} {x y z : Branch} (h : Agree i x y) (h' : Agree i y z) :
    Agree i x z := fun j hj ↦ (h j hj).trans (h' j hj)

theorem Agree.mono {i j : I} {x y : Branch} (h : Agree i x y) (hj : j ≤ i) : Agree j x y :=
  fun k hk ↦ h k (hk.trans hj)

/-- The prefixes of nonzero successor length. -/
abbrev Prefix := Σ i : I, Iic i → Bool

/-- Record a prefix. -/
def takePrefix (i : I) (x : Branch) : Prefix := ⟨i, fun j ↦ x j.val⟩

theorem prefix_eq_iff (i : I) (x y : Branch) : takePrefix i x = takePrefix i y ↔ Agree i x y := by
  simp only [takePrefix, Sigma.mk.injEq, heq_eq_eq, true_and]
  exact ⟨fun h j hj ↦ congrFun h ⟨j, hj⟩, fun h ↦ funext fun j ↦ h _ j.property⟩

theorem mk_prefix_le : #Prefix ≤ 𝔠 := by
  have hi : #I ≤ 𝔠 := NodeTree.mk_coord.le.trans (BranchCube.height_le _)
  have h (i : I) : #(Iic i → Bool) ≤ 𝔠 := by
    have hlt := Cardinal.mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
      (aleph0_le_mk I)
    rw [NodeTree.mk_coord] at hlt
    simp only [mk_arrow, mk_bool, lift_id]
    by_contra! he
    exact hlt.not_ge (csInf_le' (show #(Iic i) ∈ {μ : Cardinal.{0} | 𝔠 < 2 ^ μ} from he))
  rw [Prefix, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' hi (ciSup_le' h)).trans_eq continuum_mul_self)

theorem mk_fun_le {A B : Type} (ha : #A ≤ ℵ₀) (hb : #B ≤ 𝔠) : #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hb).trans ((power_le_power_left continuum_pos.ne' ha).trans_eq
    continuum_power_aleph0)

theorem mk_pair_le {A B : Type} (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

theorem mk_sigma_le {A : Type} {B : A → Type} (ha : #A ≤ 𝔠) (hb : ∀ a, #(B a) ≤ 𝔠) :
    #(Σ a, B a) ≤ 𝔠 := by
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' ha (ciSup_le' hb)).trans_eq continuum_mul_self)

/-- A branch set can be avoided by extending any bounded prefix. -/
def Avoidable (s : Set Branch) : Prop :=
  ∀ i x, ∃ j y, i ≤ j ∧ Agree i y x ∧ ∀ z, Agree j z y → z ∉ s

/-- A tuple set misses some smaller box inside every nonempty box. -/
def Thin {n : ℕ} (S : Set (Fin n → Branch)) : Prop :=
  ∀ i (x : Fin n → Branch), ∃ j, ∃ y : Fin n → Branch,
    i ≤ j ∧ (∀ t, Agree i (y t) (x t)) ∧
    ∀ z, (∀ t, Agree j (z t) (y t)) → z ∉ S

/-- Sets of finite lists of prefixes encode all closed sets in all finite powers. -/
abbrev Code := Set (Σ n : ℕ, Fin n → Prefix)

theorem mk_code_le (h : 2 ^ (𝔠 : Cardinal.{0}) = Order.succ 𝔠) :
    #Code ≤ Order.succ 𝔠 := by
  rw [Code, mk_set, ← h]
  exact power_le_power_left (by norm_num) (mk_sigma_le (mk_nat.le.trans aleph0_le_continuum)
    (fun _ ↦ mk_fun_le mk_le_aleph0 mk_prefix_le))

variable {n : ℕ}

/-- A tuple passes a code if every bounded prefix occurs in it. -/
def passes (D : Code) (x : Fin n → Branch) : Prop :=
  ∀ i, (⟨n, fun j ↦ takePrefix i (x j)⟩ : Σ k, Fin k → Prefix) ∈ D

/-- The common prefixes of some tuple from S. -/
def record (S : Set (Fin n → Branch)) : Code :=
  {p | ∃ x ∈ S, ∃ i, p = ⟨n, fun j ↦ takePrefix i (x j)⟩}

theorem passes_record {x : Fin n → Branch} {S : Set (Fin n → Branch)} (hx : x ∈ S) :
    passes (record S) x := fun i ↦ ⟨x, hx, i, rfl⟩

theorem Thin.record {S : Set (Fin (n + 1) → Branch)} (hS : Thin S) :
    Thin {x : Fin (n + 1) → Branch | passes (Selection.record S) x} := by
  intro i x
  obtain ⟨j, y, hij, hy, h⟩ := hS i x
  refine ⟨j, y, hij, hy, fun z hz he ↦ ?_⟩
  obtain ⟨u, hu, k, hk⟩ := he j
  have ht : (fun t ↦ takePrefix j (z t)) = (fun t ↦ takePrefix k (u t)) :=
    eq_of_heq (Sigma.mk.inj hk).2
  have hejk : j = k := congrArg Sigma.fst (congrFun ht 0)
  subst k
  exact h u (fun t ↦ ((prefix_eq_iff _ _ _).mp (congrFun ht t)).symm.trans (hz t)) hu

/-- Put a single branch in the selected position. -/
def put (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) : Fin (n + 1) → Branch :=
  t.insertNth (α := fun _ ↦ Branch) b x

@[simp] theorem put_self (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) :
    put t b x t = b := Fin.insertNth_apply_same ..

@[simp] theorem put_other (t : Fin (n + 1)) (b : Branch) (x : Fin n → Branch) (j : Fin n) :
    put t b x (t.succAbove j) = x j := Fin.insertNth_apply_succAbove ..

/-- A section in one position of a coded closed set. -/
def fiber (D : Code) (t : Fin (n + 1)) (x : Fin n → Branch) : Set Branch :=
  {b | passes D (put t b x)}

/-- The tuples at which the section contains a given cone. -/
def derivative (D : Code) (t : Fin (n + 1)) (p : Prefix) : Set (Fin n → Branch) :=
  {x | ∀ b, takePrefix p.1 b = p → b ∈ fiber D t x}

theorem avoidable_of_no_cone (D : Code) (t : Fin (n + 1)) (x : Fin n → Branch)
    (h : ∀ p, x ∉ derivative D t p) : Avoidable (fiber D t x) := by
  intro i a
  have hn : ¬ ∀ b, takePrefix i b = takePrefix i a → b ∈ fiber D t x := h (takePrefix i a)
  obtain ⟨b, hb'⟩ := not_forall.mp hn
  obtain ⟨hb, he⟩ := not_imp.mp hb'
  obtain ⟨j, hj⟩ := not_forall.mp he
  refine ⟨max i j, b, le_max_left _ _, (prefix_eq_iff _ _ _).mp hb, fun c hc h' ↦ hj ?_⟩
  have hh : (fun k ↦ takePrefix j (put t b x k)) = (fun k ↦ takePrefix j (put t c x k)) := by
    funext k
    rcases t.eq_self_or_eq_succAbove k with rfl | ⟨l, rfl⟩
    · simpa using (prefix_eq_iff j b c).mpr (hc.symm.mono (le_max_right _ _))
    · simp
  rw [hh]
  exact h' j

theorem thin_derivative (D : Code) (t : Fin (n + 1)) (p : Prefix)
    (h : Thin {x : Fin (n + 1) → Branch | passes D x}) : Thin (derivative D t p) := by
  classical
  let b : Branch := fun j ↦ if hj : j ≤ p.1 then p.2 ⟨j, hj⟩ else false
  have hb : takePrefix p.1 b = p := by
    obtain ⟨a, f⟩ := p
    simp only [takePrefix, b, Sigma.mk.injEq, heq_eq_eq, true_and]
    exact funext fun j ↦ dite_eq_left j.property
  intro i x
  obtain ⟨j, y, hj, hy, he⟩ := h (max i p.1) (put t b x)
  refine ⟨j, y ∘ t.succAbove, (le_max_left _ _).trans hj, ?_, ?_⟩
  · intro k
    simpa using (hy (t.succAbove k)).mono (le_max_left _ _)
  · intro z hz hd
    have hp : takePrefix p.1 (y t) = p := by
      apply Eq.trans _ hb
      apply (prefix_eq_iff _ _ _).mpr
      simpa using (hy t).mono (le_max_right _ _)
    refine he (put t (y t) z) ?_ (hd (y t) hp)
    intro k
    rcases t.eq_self_or_eq_succAbove k with rfl | ⟨l, rfl⟩
    · simp [Agree]
    · simpa using hz l

end TopologyByExample.Cardinals.BranchTests.Selection

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamilySelect
section _Consolidated_006

/-!
# A sequence of branches avoiding all earlier nowhere dense sections

Recursion along the levels of the tree produces a branch avoiding a
prescribed family of nowhere dense sets. At each stage in the longer
sequence of branches apply this to all avoidable sections of earlier
codes, as well as to the singletons of all earlier branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

/-- Sufficient cardinal arithmetic for the recursion. -/
structure Arithmetic : Prop where
  /-- All proper levels have cardinality at most the continuum, and the
  height itself reaches the continuum. -/
  height : BranchCube.height 𝔠 = 𝔠
  /-- The height is regular. -/
  regular : Cardinal.IsRegular (𝔠 : Cardinal.{0})
  /-- The number of codes is small enough to list in continuum-successor steps. -/
  power : 2 ^ (𝔠 : Cardinal.{0}) = Order.succ 𝔠

theorem arithmetic_of_gch (h : GCH.{0}) : Arithmetic := by
  refine ⟨le_antisymm (BranchCube.height_le _) ?_, ?_, h _ aleph0_le_continuum⟩
  · by_contra! hlt
    exact (BranchCube.lt_power_height 𝔠).not_ge
      ((h _ (BranchCube.aleph0_le_height aleph0_le_continuum)).le.trans
        (Order.succ_le_of_lt hlt))
  · rw [ch_of_gch h]
    exact Cardinal.isRegular_aleph_one

theorem mk_I (h : Arithmetic) : #I = 𝔠 := NodeTree.mk_coord.trans h.height

theorem mk_before (j : I) : #(Iio j) < #I :=
  Cardinal.mk_Iio_lt j (by rw [NodeTree.mk_coord, Ordinal.type_toType])

private theorem bound (h : Arithmetic) (j : I) (p : Iio j → I) : ∃ i, ∀ t, p t ≤ i := by
  have hc : Order.cof I = 𝔠 := by
    rw [Ordinal.cof_toType, h.height, h.regular.cof_ord]
  have hn : ¬ IsCofinal (range p) := by
    intro he
    exact (mk_before j).not_ge
      ((mk_I h).le.trans (hc.ge.trans ((Order.cof_le he).trans mk_range_le)))
  obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
  exact ⟨i, fun t ↦ (hi _ (mem_range_self t)).le⟩

/-- A pair is a branch together with the last coordinate to be preserved. -/
abbrev Choice := I × Branch

/-- Earlier choices must agree on their fixed coordinates. -/
def Coherent {J : Type} [LinearOrder J] (p : J → Choice) : Prop :=
  ∀ i j, i < j → (p i).1 ≤ (p j).1 ∧ Agree (p i).1 (p j).2 (p i).2

private theorem stitch {J : Type} [LinearOrder J] {p : J → Choice} (hp : Coherent p) :
    ∃ b, ∀ i, Agree (p i).1 b (p i).2 := by
  have hh (k : I) : ∃ v : Bool, ∀ i, k ≤ (p i).1 → v = (p i).2 k := by
    by_cases h : ∃ i, k ≤ (p i).1
    · obtain ⟨i, hi⟩ := h
      refine ⟨(p i).2 k, fun j hj ↦ ?_⟩
      rcases lt_trichotomy i j with hij | rfl | hji
      · exact ((hp i j hij).2 k hi).symm
      · rfl
      · exact (hp j i hji).2 k hj
    · exact ⟨false, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  choose b hb using hh
  exact ⟨b, fun i k hk ↦ hb k i hk⟩

private theorem extend (h : Arithmetic) (j : I) (p : Iio j → Choice)
    (s : Set Branch) (hs : Avoidable s) :
    ∃ q : Choice, (∀ z, Agree q.1 z q.2 → z ∉ s) ∧
      (Coherent p → ∀ i, (p i).1 ≤ q.1 ∧ Agree (p i).1 q.2 (p i).2) := by
  obtain ⟨k, hk⟩ := bound h j (fun i ↦ (p i).1)
  by_cases hp : Coherent p
  · obtain ⟨b, hb⟩ := stitch hp
    obtain ⟨l, y, hl, hy, he⟩ := hs k b
    exact ⟨(l, y), he, fun _ i ↦ ⟨(hk i).trans hl, (hy.mono (hk i)).trans (hb i)⟩⟩
  · obtain ⟨l, y, -, -, he⟩ := hs k (fun _ ↦ false)
    exact ⟨(l, y), he, fun hc ↦ (hp hc).elim⟩

theorem avoid_all (h : Arithmetic) (s : I → Set Branch) (hs : ∀ i, Avoidable (s i)) :
    ∃ b, ∀ i, b ∉ s i := by
  let F (j : I) (p : ∀ i, i < j → Choice) :=
    (extend h j (fun i ↦ p i.val i.property) (s j) (hs j)).choose
  let q := wellFounded_lt.fix F
  have he (j : I) : q j = F j (fun i _ ↦ q i) := WellFounded.fix_eq _ _ _
  have hc : Coherent q := by
    suffices hh : ∀ j i, i < j →
        (q i).1 ≤ (q j).1 ∧ Agree (q i).1 (q j).2 (q i).2 from fun i j ↦ hh j i
    intro j
    induction j using WellFoundedLT.induction with
    | ind j ih =>
      have hp : Coherent (fun i : Iio j ↦ q i.val) :=
        fun i k ↦ ih k.val k.property i.val
      intro i hi
      rw [he j]
      exact (extend h j _ (s j) (hs j)).choose_spec.2 hp ⟨i, hi⟩
  obtain ⟨b, hb⟩ := stitch hc
  refine ⟨b, fun i ↦ ?_⟩
  have hi := hb i
  rw [he i] at hi
  exact (extend h i (fun j ↦ q j.val) (s i) (hs i)).choose_spec.1 b hi

/-- Handle at most continuum many requests, ignoring non-avoidable ones. -/
theorem avoid_family (h : Arithmetic) {J : Type} (hj : #J ≤ 𝔠) (s : J → Set Branch) :
    ∃ b, ∀ j, Avoidable (s j) → b ∉ s j := by
  classical
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp (hj.trans_eq (mk_I h).symm)
  let t (j : J) : Set Branch := if Avoidable (s j) then s j else ∅
  let u := Function.extend f t (fun _ ↦ ∅)
  have hempty : Avoidable ∅ := fun i x ↦ ⟨i, x, le_rfl, fun _ _ ↦ rfl, fun _ _ ↦ id⟩
  have hu (i : I) : Avoidable (u i) := by
    by_cases hi : i ∈ range f
    · obtain ⟨j, rfl⟩ := hi
      rw [show u (f j) = t j from f.injective.extend_apply _ _ _]
      unfold t
      split
      · assumption
      · exact hempty
    · rw [show u i = ∅ from Function.extend_apply' _ _ _ hi]
      exact hempty
  obtain ⟨b, hb⟩ := avoid_all h u hu
  refine ⟨b, fun j hj ↦ ?_⟩
  simpa only [u, f.injective.extend_apply, t, ite_eq_left hj] using hb (f j)

theorem exists_later (i : I) : ∃ j, i < j := by
  by_contra! h
  have hlt := Cardinal.mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
    (aleph0_le_mk I)
  rw [show Iic i = Set.univ from eq_univ_of_forall h, mk_univ] at hlt
  exact lt_irrefl _ hlt

theorem avoid_singleton (y : Branch) : Avoidable {y} := by
  intro i x
  obtain ⟨j, hj⟩ := exists_later i
  refine ⟨j, fun k ↦ if k = j then !(y j) else x k, hj.le, ?_, ?_⟩
  · exact fun k hk ↦ ite_eq_right (hk.trans_lt hj).ne
  · rintro _ hz (rfl : _ = y)
    simpa using hz j le_rfl

/-- The indices of the selected branches. -/
abbrev Stage := SuccOrdIdx (𝔠 : Cardinal.{0})

private abbrev Request (a : Stage) :=
  Iio a ⊕ (Iio a × (Σ n : ℕ, Fin (n + 1) × (Fin n → Iio a)))

private theorem mk_request (a : Stage) : #(Request a) ≤ 𝔠 := by
  have hi := mk_Iio_succOrdIdx_le a
  rw [Request, mk_sum, lift_id, lift_id]
  refine (add_le_add hi (mk_pair_le hi ?_)).trans_eq (add_eq_self aleph0_le_continuum)
  exact mk_sigma_le (mk_nat.le.trans aleph0_le_continuum) fun _ ↦
    mk_pair_le (mk_le_aleph0.trans aleph0_le_continuum) (mk_fun_le mk_le_aleph0 hi)

private def request (e : Stage → Code) (a : Stage) (p : Iio a → Branch) :
    Request a → Set Branch
  | .inl j => {p j}
  | .inr (j, ⟨_, t, x⟩) => fiber (e j.val) t (p ∘ x)

/-- Each branch avoids all avoidable sections of earlier codes evaluated
at arbitrary tuples of earlier branches. -/
structure Sequence where
  /-- The enumeration of codes. -/
  code : Stage → Code
  /-- Every closed set has a code reached by the enumeration. -/
  onto : Surjective code
  /-- The sequence of distinct branches. -/
  branch : Stage ↪ Branch
  /-- Avoidance of earlier sections. -/
  avoids : ∀ {n : ℕ} (a b : Stage), b < a → ∀ (t : Fin (n + 1)) (x : Fin n → Iio a),
    Avoidable (fiber (code b) t (fun k ↦ branch (x k).val)) →
      branch a ∉ fiber (code b) t (fun k ↦ branch (x k).val)

theorem exists_sequence (h : Arithmetic) : Nonempty Sequence := by
  classical
  obtain ⟨g⟩ := (Cardinal.le_def _ _).mp ((mk_code_le h.power).trans_eq
    (mk_succOrdIdx 𝔠).symm)
  let e : Stage → Code := invFun g
  have he : Surjective e := (leftInverse_invFun g.injective).surjective
  let F (j : Stage) (p : ∀ i, i < j → Branch) :=
    (avoid_family h (mk_request j) (request e j (fun i ↦ p i.val i.property))).choose
  let b := wellFounded_lt.fix F
  have hb (j : Stage) : b j = F j (fun i _ ↦ b i) := WellFounded.fix_eq _ _ _
  have ha (j : Stage) (r : Request j) :
      Avoidable (request e j (fun i ↦ b i.val) r) → b j ∉ request e j (fun i ↦ b i.val) r := by
    intro hr
    rw [hb j]
    exact (avoid_family h (mk_request j) (request e j (fun i ↦ b i.val))).choose_spec r hr
  have hne (i j : Stage) (hij : i < j) : b j ≠ b i :=
    ha j (.inl ⟨i, hij⟩) (avoid_singleton _)
  have hinj : Injective b := by
    intro i j h'
    rcases lt_trichotomy i j with hlt | heq | hgt
    · exact (hne i j hlt h'.symm).elim
    · exact heq
    · exact (hne j i hgt h').elim
  exact ⟨e, he, ⟨b, hinj⟩, fun {n} a c hca t x ↦ ha a (.inr (⟨c, hca⟩, ⟨n, t, x⟩))⟩

end TopologyByExample.Cardinals.BranchTests.Selection

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamilyAvoid
section _Consolidated_007

/-!
# Avoidance by late tuples of distinct branches

Induction on the number of slots suffices. For each possible last slot
and each prefix, remove the exceptional indices for the derivative at
that cone. At the largest index in a tuple the corresponding section
was therefore avoidable, so the whole tuple misses the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests.Selection

theorem mk_union_le_continuum {X : Type} {s t : Set X} (hs : #s ≤ 𝔠) (ht : #t ≤ 𝔠) :
    #(s ∪ t : Set X) ≤ 𝔠 :=
  (mk_union_le s t).trans ((add_le_add hs ht).trans_eq (add_eq_self aleph0_le_continuum))

theorem mk_iUnion_le_continuum {X J : Type} {s : J → Set X} (hj : #J ≤ 𝔠)
    (hs : ∀ j, #(s j) ≤ 𝔠) : #(⋃ j, s j) ≤ 𝔠 :=
  (mk_iUnion_le _).trans ((mul_le_mul' hj (ciSup_le' hs)).trans_eq continuum_mul_self)

theorem Sequence.avoid (u : Sequence) {n : ℕ} (E : Set (Fin n → Branch)) (hE : Thin E) :
    ∃ bad : Set Stage, #bad ≤ 𝔠 ∧ ∀ x : Fin n → Stage,
      Injective x → (∀ t, x t ∉ bad) → (fun t ↦ u.branch (x t)) ∉ E := by
  induction n with
  | zero =>
    refine ⟨∅, by simp, fun x _ _ hx ↦ ?_⟩
    obtain ⟨_, _, -, -, he⟩ := hE (Classical.arbitrary I) (fun t ↦ u.branch (x t))
    exact he _ (fun t ↦ Fin.elim0 t) hx
  | succ n ih =>
    let D := record E
    obtain ⟨a, ha⟩ := u.onto D
    have h (p : Fin (n + 1) × Prefix) :=
      ih _ (thin_derivative D p.1 p.2 hE.record)
    choose s hs hex using h
    let bad := Iic a ∪ ⋃ p, s p
    have hb : #bad ≤ 𝔠 := mk_union_le_continuum
      (mk_Iic_succOrdIdx_le aleph0_le_continuum a)
      (mk_iUnion_le_continuum (mk_pair_le (mk_le_aleph0.trans aleph0_le_continuum)
        mk_prefix_le) hs)
    refine ⟨bad, hb, fun x hx hg hmem ↦ ?_⟩
    obtain ⟨t, -, ht⟩ := Finset.univ.exists_max_image x Finset.univ_nonempty
    have hta : a < x t := lt_of_not_ge fun he ↦ hg t (Or.inl he)
    have hlt (k : Fin n) : x (t.succAbove k) < x t :=
      lt_of_le_of_ne (ht _ (Finset.mem_univ _)) (hx.ne (Fin.succAbove_ne _ _))
    let y (k : Fin n) : Iio (x t) := ⟨x (t.succAbove k), hlt k⟩
    let z (k : Fin n) := u.branch (y k).val
    have hy : Avoidable (fiber D t z) := by
      apply avoidable_of_no_cone
      intro p
      exact hex (t, p) (x ∘ t.succAbove) (hx.comp Fin.succAbove_right_injective)
        (fun k hk ↦ hg _ (Or.inr (mem_iUnion.mpr ⟨(t, p), hk⟩)))
    have hn : u.branch (x t) ∉ fiber D t z := by
      rw [← ha] at hy ⊢
      exact u.avoids _ _ hta t y hy
    apply hn
    change passes D (put t (u.branch (x t)) z)
    have eq : put t (u.branch (x t)) z = fun k ↦ u.branch (x k) := by
      funext k
      rcases t.eq_self_or_eq_succAbove k with rfl | ⟨i, rfl⟩
      · exact put_self ..
      · exact put_other ..
    rw [eq]
    exact passes_record hmem

/-- The level coloring takes arbitrarily large values above any cutoff. -/
def Unbounded (color : I → ℕ) : Prop := ∀ i n, ∃ j > i, n ≤ color j

theorem exists_color : ∃ color : I → ℕ, Unbounded color := by
  have he : #(I × ℕ) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_eq_max (aleph0_le_mk I) le_rfl,
      max_eq_left (aleph0_le_mk I)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun j ↦ (e.symm j).2, fun i n ↦ ?_⟩
  have h : ∃ k, i < e (k, n) := by
    by_contra! hn
    let f (k : I) : Iic i := ⟨e (k, n), hn k⟩
    have hf : Injective f := fun _ _ h ↦
      congrArg Prod.fst (e.injective (congrArg Subtype.val h))
    exact (mk_Iic_lt i (by rw [NodeTree.mk_coord, Ordinal.type_toType])
      (aleph0_le_mk I)).not_ge (mk_le_of_injective hf)
  obtain ⟨k, hk⟩ := h
  exact ⟨e (k, n), hk, by simp⟩

variable {color : I → ℕ} {n : ℕ}

/-- Split every coordinate at the same high level to find two separate
subboxes, one of which misses the set. -/
theorem thin_of_no_pair (hc : Unbounded color) (N : ℕ)
    (E : Set (Fin (n + 1) → Branch))
    (h : ∀ x ∈ E, ∀ y ∈ E, x ≠ y → (∀ t, High color N (x t) (y t)) → False) :
    Thin E := by
  intro i x
  obtain ⟨j, hj, hN⟩ := hc i N
  let b (v : Bool) (t : Fin (n + 1)) : Branch := fun k ↦ if k = j then v else x t k
  have hs (v : Bool) (t : Fin (n + 1)) : Agree i (b v t) (x t) :=
    fun k hk ↦ ite_eq_right (hk.trans_lt hj).ne
  suffices he : ∃ v, ∀ z : Fin (n + 1) → Branch,
      (∀ t, Agree j (z t) (b v t)) → z ∉ E by
    obtain ⟨v, hv⟩ := he
    exact ⟨j, b v, hj.le, hs v, hv⟩
  by_contra! hn
  obtain ⟨y, hy, hym⟩ := hn false
  obtain ⟨z, hz, hzm⟩ := hn true
  have hne (t) : y t j ≠ z t j := by rw [hy t j le_rfl, hz t j le_rfl]; simp [b]
  have heq (t) (k) (hk : k < j) : y t k = z t k := by
    rw [hy t k hk.le, hz t k hk.le]
    simp [b, hk.ne]
  apply h y hym z hzm (fun eq ↦ hne 0 (congrFun (congrFun eq 0) j))
  intro t k hprev hd
  rcases lt_trichotomy k j with hlt | rfl | hgt
  · exact (hd (heq t k hlt)).elim
  · exact hN
  · exact (hne t (hprev j hgt)).elim

end TopologyByExample.Cardinals.BranchTests.Selection

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.LargePowerBranchFamily
section _Consolidated_008

/-!
# Simultaneous high splits under GCH

A large family of finite tuples has two members splitting high in all
differing positions. Drop any slot constant or repeated on a large
subfamily, then apply avoidance to an injective tuple whose indices all
avoid the small exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests

namespace Selection

private theorem exists_good_row {n : ℕ} {A : Type} (ha : 𝔠 < #A) (f : A → Fin n → Stage)
    (hf : ∀ i b, #{a | f a i = b} ≤ 𝔠)
    (hg : ∀ i j, i ≠ j → #{a | f a i = f a j} ≤ 𝔠)
    {bad : Set Stage} (hb : #bad ≤ 𝔠) :
    ∃ a, Injective (f a) ∧ ∀ i, f a i ∉ bad := by
  let S (x : Fin n × bad) := {a | f a x.1 = x.2.val}
  let T (x : Fin n × Fin n) := {a | x.1 ≠ x.2 ∧ f a x.1 = f a x.2}
  have hn : #(Fin n) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have hs : #(⋃ x, S x) ≤ 𝔠 :=
    mk_iUnion_le_continuum (mk_pair_le hn hb) (fun x ↦ hf _ _)
  have ht : #(⋃ x, T x) ≤ 𝔠 := by
    apply mk_iUnion_le_continuum (mk_pair_le hn hn)
    intro x
    by_cases he : x.1 = x.2
    · simp [T, he]
    · refine le_trans (mk_le_mk_of_subset ?_) (hg _ _ he)
      exact fun _ h ↦ h.2
  have hh : ∃ a, a ∉ (⋃ x, S x) ∪ ⋃ x, T x := by
    by_contra! hbad
    have hle := mk_union_le_continuum hs ht
    rw [eq_univ_of_forall hbad, mk_univ] at hle
    exact ha.not_ge hle
  obtain ⟨a, h⟩ := hh
  refine ⟨a, fun i j he ↦ ?_, fun i hi ↦ h (Or.inl (mem_iUnion.mpr ⟨(i, ⟨_, hi⟩), rfl⟩))⟩
  by_contra hne
  exact h (Or.inr (mem_iUnion.mpr ⟨(i, j), hne, he⟩))

private theorem high_self (color : I → ℕ) (N : ℕ) (b : Branch) : High color N b b :=
  fun _ _ h ↦ (h rfl).elim

/-- Simultaneous high splits for any large indexed family, with repetitions allowed. -/
theorem Sequence.rich (u : Sequence) {color : I → ℕ} (hc : Unbounded color) (N : ℕ)
    {n : ℕ} {A : Type} (ha : 𝔠 < #A) (f : A → Fin n → Stage) :
    ∃ a b, a ≠ b ∧ ∀ t, High color N (u.branch (f a t)) (u.branch (f b t)) := by
  induction n generalizing A with
  | zero =>
    have : Infinite A := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans ha.le)
    obtain ⟨a, b, hab⟩ := exists_pair_ne A
    exact ⟨a, b, hab, fun t ↦ Fin.elim0 t⟩
  | succ n ih =>
    have drop (i : Fin (n + 1)) (S : Set A) (hs : 𝔠 < #S) :
        ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ ∀ t, t ≠ i →
          High color N (u.branch (f a t)) (u.branch (f b t)) := by
      obtain ⟨a, b, hab, h⟩ := ih hs (fun a ↦ f a.val ∘ i.succAbove)
      refine ⟨a, a.property, b, b.property, fun he ↦ hab (Subtype.ext he), fun t ht ↦ ?_⟩
      obtain ⟨j, rfl⟩ := (i.eq_self_or_eq_succAbove t).resolve_left ht
      exact h j
    by_cases hs : ∃ i c, 𝔠 < #{a | f a i = c}
    · obtain ⟨i, c, h⟩ := hs
      obtain ⟨a, ha, b, hb, hab, hh⟩ := drop i _ h
      refine ⟨a, b, hab, fun t ↦ ?_⟩
      rcases eq_or_ne t i with rfl | hne
      · rw [show f a t = c from ha, show f b t = c from hb]
        exact high_self _ _ _
      · exact hh t hne
    by_cases ht : ∃ i j, i ≠ j ∧ 𝔠 < #{a | f a i = f a j}
    · obtain ⟨i, j, hne, h⟩ := ht
      obtain ⟨a, ha, b, hb, hab, hh⟩ := drop i _ h
      refine ⟨a, b, hab, fun t ↦ ?_⟩
      rcases eq_or_ne t i with rfl | hti
      · rw [show f a t = f a j from ha, show f b t = f b j from hb]
        exact hh j (Ne.symm hne)
      · exact hh t hti
    let g (a : A) (t : Fin (n + 1)) := u.branch (f a t)
    by_contra hn
    have hE : Thin (range g) := by
      apply thin_of_no_pair hc N
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne hgood
      exact hn ⟨a, b, fun he ↦ hne (congrArg g he), hgood⟩
    obtain ⟨bad, hb, hbad⟩ := u.avoid _ hE
    push Not at hs ht
    obtain ⟨a, hi, hx⟩ := exists_good_row ha f hs ht hb
    exact hbad (f a) hi hx (mem_range_self a)

theorem Sequence.family (u : Sequence) : Nonempty Family := by
  obtain ⟨color, hc⟩ := exists_color
  let B := range u.branch
  have hm : #B = Order.succ 𝔠 :=
    (mk_range_eq _ u.branch.injective).trans (mk_succOrdIdx _)
  refine ⟨color, B, hm, ?_⟩
  intro J _ E he N
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin J
  let idx : B → Stage := fun b ↦ b.property.choose
  have hi (b : B) : u.branch (idx b) = b.val := b.property.choose_spec
  obtain ⟨a, b, hab, h⟩ := u.rich hc N he (fun x t ↦ idx (x.val (e.symm t)))
  refine ⟨a, a.property, b, b.property, fun h ↦ hab (Subtype.ext h), fun j ↦ ?_⟩
  simpa only [hi, e.symm_apply_apply] using h (e j)

end Selection

/-- A regular continuum with no smaller cardinal of larger power set
and with the continuum-successor power set supplies the required family. -/
theorem exists_family_of_arithmetic (h : Selection.Arithmetic) : Nonempty Family := by
  obtain ⟨u⟩ := Selection.exists_sequence h
  exact u.family

/-- GCH gives a family of continuum-successor many branches with
simultaneous high splits in every finite power. -/
theorem exists_family (hGCH : GCH.{0}) : Nonempty Family :=
  exists_family_of_arithmetic (Selection.arithmetic_of_gch hGCH)

assert_standard_axioms exists_family

end TopologyByExample.Cardinals.BranchTests

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.LargePowerLayer
section _Consolidated_009

/-!
# Ordered tests for a layered Hausdorff space

The size of the ordinary label set determines the number of points.
The smaller parameter bounds cellularity by compatibility in finite
powers and bounds the Lindelöf degree by capture at special points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Layers

/-- An ordered set of conditions giving countable tests at ordinary and special points. -/
structure Scheme (κ μ : Cardinal.{0}) where
  /-- The smaller parameter is infinite. -/
  countable_le : ℵ₀ ≤ κ
  /-- The smaller parameter is at most the number of points. -/
  le : κ ≤ μ
  /-- Ordinary labels. -/
  A : Type
  /-- Special labels. -/
  S : Type
  /-- Conditions. -/
  P : Type
  /-- Extension order, with stronger conditions larger. -/
  [ord : Preorder P]
  /-- A condition carrying no information. -/
  bot : P
  /-- Every condition extends the empty one. -/
  least : ∀ p : P, bot ≤ p
  /-- The conditions specifying each neighbourhood. -/
  test : (A ⊕ S) → ℕ → P
  /-- Tests grow stronger at higher levels. -/
  mono : ∀ x, Monotone (test x)
  /-- The tests of distinct labels eventually cannot hold at once. -/
  separate : ∀ x y, x ≠ y → ∃ n : ℕ, ∀ p, test x n ≤ p → test y n ≤ p → False
  /-- Every sufficiently large family of ordinary labels approximates a special label. -/
  capture : ∀ E : Set A, κ < #E → ∃ s : S, ∀ n, ∃ a ∈ E, ∃ m,
    test (.inr s) n ≤ test (.inl a) m
  /-- In every finite power two of any large family have a common extension. -/
  merge : ∀ {J : Type} [Finite J] (E : Set (J → P)), κ < #E →
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, ∃ p, x j ≤ p ∧ y j ≤ p
  /-- The ordinary labels supply the desired size. -/
  mk_A : #A = μ
  /-- The set of special labels is small. -/
  mk_S : #S ≤ κ
  /-- The space of conditions is no larger than the ordinary labels. -/
  mk_P : #P ≤ μ

attribute [instance] Scheme.ord

end TopologyByExample.Cardinals.Layers

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.LargePowerLayerSpace
section _Consolidated_010

/-!
# A first-countable Hausdorff topology on layers of labels

An ordinary label carries a finite list of earlier conditions. A special
label carries none. The layer records the intensities already used for
these conditions. At a point the last intensity is still variable, and
increasing it gives a decreasing countable base of open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers

variable {κ μ : Cardinal.{0}}

/-- The layer stores the frozen intensities, one for each earlier position. -/
@[ext]
structure Point (s : Scheme κ μ) where
  /-- Earlier intensities. -/
  tag : List ℕ
  /-- An ordinary or a special label. -/
  label : s.A ⊕ s.S

namespace Point

variable {s : Scheme κ μ}

theorem can_record (s : Scheme κ μ) : ∃ f : s.A → List s.P, Surjective f := by
  have h : #(List s.P) ≤ #s.A := by
    rw [s.mk_A]
    exact (mk_list_le_max _).trans
      (max_le (s.countable_le.trans s.le) s.mk_P)
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- The ordinary labels can encode arbitrary finite lists of earlier conditions. -/
def record (s : Scheme κ μ) : s.A → List s.P := (can_record s).choose

theorem record_surjective (s : Scheme κ μ) : Surjective (record s) := (can_record s).choose_spec

/-- The current position of a point. -/
def level (x : Point s) := x.tag.length

/-- Earlier intensities are fixed. At the current position the intensity is n. -/
def intensity (x : Point s) (n i : ℕ) := x.tag[i]?.getD n

/-- Earlier tests are stored in the label. The current test depends on n. -/
def condition (x : Point s) (n i : ℕ) : s.P :=
  if i < x.level then
    match x.label with
    | .inl a => (record s a)[i]?.getD s.bot
    | .inr _ => s.bot
  else s.test x.label n

@[simp] theorem intensity_self (x : Point s) (n : ℕ) : x.intensity n x.level = n := by
  simp [intensity, level]

@[simp] theorem condition_self (x : Point s) (n : ℕ) :
    x.condition n x.level = s.test x.label n := by simp [condition]

theorem intensity_lt {x : Point s} {i : ℕ} (hi : i < x.level) (n : ℕ) :
    x.intensity n i = x.tag[i]'hi := by
  simp [intensity, List.getElem?_eq_getElem hi]

/-- At a later point the earlier intensities are preserved, the current
intensity may increase and every condition must be extended. -/
structure Extends (x : Point s) (n : ℕ) (y : Point s) (m : ℕ) : Prop where
  /-- Positions advance weakly. -/
  depth : x.level ≤ y.level
  /-- Earlier intensities are retained exactly. -/
  fixed : ∀ i < x.level, x.intensity n i = y.intensity m i
  /-- The current intensity cannot decrease. -/
  last : n ≤ y.intensity m x.level
  /-- All tests become stronger. -/
  tests : ∀ i ≤ x.level, x.condition n i ≤ y.condition m i

theorem extends_self (x : Point s) {m n : ℕ} (h : n ≤ m) : Extends x n x m := by
  refine ⟨le_rfl, fun i hi ↦ (intensity_lt hi n).trans (intensity_lt hi m).symm,
    by simpa using h, ?_⟩
  intro i hi
  rcases hi.eq_or_lt with rfl | hl
  · simpa only [condition_self] using s.mono x.label h
  simp [condition, hl]

theorem Extends.trans {x y z : Point s} {n m k : ℕ}
    (h : Extends x n y m) (g : Extends y m z k) : Extends x n z k := by
  refine ⟨h.depth.trans g.depth, fun i hi ↦
    (h.fixed i hi).trans (g.fixed i (hi.trans_le h.depth)), h.last.trans ?_,
    fun i hi ↦ (h.tests i hi).trans (g.tests i (hi.trans h.depth))⟩
  rcases h.depth.eq_or_lt with he | hl
  · rw [he, intensity_self]
    exact g.last
  exact (g.fixed _ hl).le

/-- All points which extend the given conditions at some intensity. -/
def basic (x : Point s) (n : ℕ) : Set (Point s) :=
  {y | ∃ m, Extends x n y m}

theorem self_mem (x : Point s) (n : ℕ) : x ∈ x.basic n := ⟨n, extends_self _ le_rfl⟩

theorem basic_mono (x : Point s) {n m : ℕ} (h : n ≤ m) : x.basic m ⊆ x.basic n := by
  rintro y ⟨k, g⟩
  exact ⟨k, (extends_self x h).trans g⟩

instance : TopologicalSpace (Point s) where
  IsOpen U := ∀ p ∈ U, ∃ n, p.basic n ⊆ U
  isOpen_univ p _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV p hp := by
    obtain ⟨n, hn⟩ := hU p hp.1
    obtain ⟨m, hm⟩ := hV p hp.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := hS U hu p hp
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_iff {U : Set (Point s)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ n, p.basic n ⊆ U := Iff.rfl

theorem open_basic (x : Point s) (n : ℕ) : IsOpen (x.basic n) := by
  apply open_iff.mpr
  rintro y ⟨m, g⟩
  refine ⟨m, ?_⟩
  rintro z ⟨k, h⟩
  exact ⟨k, g.trans h⟩

private theorem deeper {x y : Point s} (h : x.level < y.level) :
    ∃ n, Disjoint (x.basic n) (y.basic n) := by
  let n := y.tag[x.level]'h + 1
  refine ⟨n, Set.disjoint_left.mpr ?_⟩
  rintro z ⟨k, hx⟩ ⟨l, hy⟩
  have he := (intensity_lt h n).symm.trans (hy.fixed _ h)
  have he' := (intensity_lt (h.trans_le hy.depth) l).trans
    (intensity_lt (h.trans_le hy.depth) k).symm
  exact (Nat.lt_succ_self _).not_ge (hx.last.trans_eq (he.trans he').symm)

private theorem unique {x y : Point s} (he : x.level = y.level)
    (h : ∀ n, ¬Disjoint (x.basic n) (y.basic n)) : x = y := by
  obtain ⟨z, ⟨k, hx⟩, ⟨l, hy⟩⟩ := Set.not_disjoint_iff.mp (h 0)
  refine Point.ext (List.ext_getElem he ?_) ?_
  · intro i hi hj
    exact ((intensity_lt hi 0).symm.trans (hx.fixed i hi)).trans
      (((intensity_lt (hi.trans_le hx.depth) k).trans
        (intensity_lt (hi.trans_le hx.depth) l).symm).trans
        ((hy.fixed i hj).symm.trans (intensity_lt hj 0)))
  · by_contra hne
    obtain ⟨n, hn⟩ := s.separate x.label y.label hne
    obtain ⟨w, ⟨a, ha⟩, ⟨b, hb⟩⟩ := Set.not_disjoint_iff.mp (h n)
    have hg := (extends_self w (le_max_left a b))
    have hi := (extends_self w (le_max_right a b))
    apply hn (w.condition (max a b) x.level)
    · rw [← condition_self]
      exact (ha.trans hg).tests _ le_rfl
    · rw [he, ← condition_self]
      exact (hb.trans hi).tests _ le_rfl

instance : T2Space (Point s) where
  t2 x y hne := by
    have hd : ∃ n, Disjoint (x.basic n) (y.basic n) := by
      rcases lt_trichotomy x.level y.level with h | h | h
      · exact deeper h
      · exact Classical.byContradiction fun h' ↦ hne (unique h (not_exists.mp h'))
      obtain ⟨n, hn⟩ := deeper h
      exact ⟨n, hn.symm⟩
    obtain ⟨n, hn⟩ := hd
    exact ⟨_, _, open_basic x n, open_basic y n, self_mem x n, self_mem y n, hn⟩

theorem character_eq (s : Scheme κ μ) : character (Point s) = ℵ₀ := by
  refine le_antisymm ((character_le_iff le_rfl).mpr ?_) (aleph0_le_character _)
  intro p
  refine ⟨range (basic p), ?_, ?_, mk_range_le.trans_eq mk_nat⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨open_basic _ _, self_mem _ _⟩
  intro U ho hp
  obtain ⟨n, hn⟩ := open_iff.mp ho p hp
  exact ⟨_, mem_range_self n, hn⟩

end Point

end TopologyByExample.Cardinals.Layers

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.LargePowerLayerSpaceBounds
section _Consolidated_011

/-!
# Chain conditions and covers of the layered space

Two compatible finite vectors of conditions give a point in both basic
open sets one layer later. For a cover, first choose one set at each
special label. At most κ points can remain in any one layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Point

variable {κ μ : Cardinal.{0}}

variable {s : Scheme κ μ}

/-- A vector extending the tests in a given layer gives a point of every
basic open set of that intensity whose conditions it extends. -/
theorem next_layer (t : List ℕ) (n : ℕ) (f : Fin (t.length + 1) → s.P) :
    ∃ y : Point s, ∀ x : Point s, x.tag = t →
      (∀ i : Fin (t.length + 1), x.condition n i ≤ f i) → y ∈ x.basic n := by
  obtain ⟨a, ha⟩ := record_surjective s (List.ofFn f)
  let y : Point s := ⟨t ++ [n], .inl a⟩
  refine ⟨y, ?_⟩
  rintro ⟨u, b⟩ rfl h
  change ∀ i : Fin (u.length + 1), (Point.mk u b : Point s).condition n i ≤ f i at h
  refine ⟨0, by simp [level, y], ?_, ?_, ?_⟩
  · intro i hi
    change i < u.length at hi
    simp [intensity, y, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]
  · simp [intensity, y, level]
  · intro i hi
    change i ≤ u.length at hi
    have hy : i < y.level := by simpa [level, y] using hi
    have he : y.condition 0 i = f ⟨i, Nat.lt_succ_of_le hi⟩ := by
      rw [condition, ite_eq_left hy]
      change (record s a)[i]?.getD s.bot = _
      rw [ha, List.getElem?_eq_getElem (by simpa using hi), List.getElem_ofFn]
      rfl
    rw [he]
    exact h ⟨i, Nat.lt_succ_of_le hi⟩

private theorem bound_cells {I : Type} (t : List ℕ) (n : ℕ) (x : I → Point s)
    (ht : ∀ i, (x i).tag = t)
    (hd : ∀ i j, (∃ y, y ∈ (x i).basic n ∧ y ∈ (x j).basic n) → i = j) : #I ≤ κ := by
  let F (i : I) (a : Fin (t.length + 1)) := (x i).condition n a
  have he (i j : I) (h : ∀ a, ∃ p, F i a ≤ p ∧ F j a ≤ p) : i = j := by
    choose f hf hg using h
    obtain ⟨y, hy⟩ := next_layer t n f
    exact hd i j ⟨y, hy _ (ht i) hf, hy _ (ht j) hg⟩
  have hi : Injective F := by
    intro i j hij
    exact he i j fun a ↦ ⟨F j a, (congrFun hij a).le, le_rfl⟩
  rw [← mk_range_eq F hi]
  by_contra! h
  obtain ⟨_, ⟨i, rfl⟩, _, ⟨j, rfl⟩, hne, hj⟩ := s.merge _ h
  exact hne (congrArg F (he i j hj))

theorem cellularity_le (s : Scheme κ μ) : cellularity (Point s) ≤ κ := by
  rw [cellularity_le_iff s.countable_le]
  intro U ho hd
  have hv (u : U) : ∃ x : Point s, ∃ n, x.basic n ⊆ u.val := by
    obtain ⟨x, hx⟩ := (ho _ u.property).2
    exact ⟨x, open_iff.mp (ho _ u.property).1 x hx⟩
  choose x n h using hv
  let f (u : U) := ((x u).tag, n u)
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f ?_).trans
    ((mul_le_mul' (mk_le_aleph0.trans s.countable_le) le_rfl).trans_eq
      (Cardinal.mul_eq_self s.countable_le))
  rintro ⟨t, k⟩
  let I := ↥(f ⁻¹' {(t, k)})
  have hf (u : I) : f u.val = (t, k) := u.property
  apply bound_cells t k (fun u : I ↦ x u.val) (fun u ↦ congrArg Prod.fst (hf u))
  rintro u v ⟨y, hy, hz⟩
  by_contra hne
  have hsub (w : I) : (x w.val).basic k ⊆ w.val.val := by
    have he : n w.val = k := congrArg Prod.snd (hf w)
    exact (basic_mono _ he.le).trans (h w.val)
  have hdisj := hd u.val.property v.val.property
    (fun he ↦ hne (Subtype.ext (Subtype.ext he)))
  exact Set.disjoint_left.mp hdisj (hsub u hy) (hsub v hz)

theorem captured {t : List ℕ} {b : s.S} {a : s.A} {n m : ℕ}
    (h : s.test (.inr b) n ≤ s.test (.inl a) m) :
    (⟨t, .inl a⟩ : Point s) ∈ basic (⟨t, .inr b⟩ : Point s) n := by
  let k := max n m
  refine ⟨k, le_rfl, fun i hi ↦ ?_, ?_, ?_⟩
  · simp [intensity, List.getElem?_eq_getElem (show i < t.length from hi)]
  · simp [intensity, level, k]
  · intro i hi
    change i ≤ t.length at hi
    rcases hi.eq_or_lt with rfl | hl
    · simpa [condition, level] using h.trans (s.mono _ (le_max_right n m))
    · simpa [condition, level, hl] using s.least ((record s a)[i]?.getD s.bot)

theorem lindelofDegree_le (s : Scheme κ μ) : lindelofDegree (Point s) ≤ κ := by
  rw [lindelofDegree_le_iff s.countable_le]
  intro U ho hcov
  have hp (p : Point s) : ∃ u ∈ U, p ∈ u := mem_sUnion.mp (hcov.symm ▸ mem_univ _)
  choose u hu hm using hp
  let v (p : List ℕ × s.S) := u ⟨p.1, .inr p.2⟩
  let R (t : List ℕ) : Set s.A :=
    {a | ∀ b : s.S, (⟨t, .inl a⟩ : Point s) ∉ v (t, b)}
  have hr (t : List ℕ) : #(R t) ≤ κ := by
    by_contra! hi
    obtain ⟨b, hb⟩ := s.capture _ hi
    obtain ⟨n, hn⟩ := open_iff.mp (ho _ (hu _)) _ (hm (⟨t, .inr b⟩ : Point s))
    obtain ⟨a, ha, m, he⟩ := hb n
    exact ha b (hn (captured he))
  let w (p : Σ t, R t) := u ⟨p.1, .inl p.2.val⟩
  refine ⟨range v ∪ range w, union_subset (range_subset_iff.mpr fun _ ↦ hu _)
    (range_subset_iff.mpr fun _ ↦ hu _), ?_, ?_⟩
  · have hv : #(List ℕ × s.S) ≤ κ := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' (mk_le_aleph0.trans s.countable_le) s.mk_S).trans_eq
        (Cardinal.mul_eq_self s.countable_le)
    have hw : #(Σ t, R t) ≤ κ := by
      rw [mk_sigma]
      exact (sum_le_mk_mul_iSup _).trans (Cardinal.mul_le_of_le s.countable_le
        (mk_le_aleph0.trans s.countable_le) (ciSup_le' hr))
    exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hv)
      (mk_range_le.trans hw)).trans_eq (Cardinal.add_eq_self s.countable_le))
  · refine eq_univ_of_forall ?_
    rintro ⟨t, a | b⟩
    · by_cases ha : a ∈ R t
      · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self (⟨t, a, ha⟩ : Σ t, R t)), hm _⟩
      obtain ⟨b, hb⟩ := not_forall.mp ha
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (t, b)), not_not.mp hb⟩
    exact mem_sUnion.mpr ⟨_, Or.inl (mem_range_self (t, b)), hm _⟩

end TopologyByExample.Cardinals.Layers.Point

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.LargePowerSingularTests
section _Consolidated_012

/-!
# Countably many tests for a branch or an accumulation node

A branch test asks for a specified branch at a prescribed minimum level.
A node test asks for a branch following an initial part of the node, but
diverging from it before the end. The level must exceed the color of the
divergence. Two tests are compatible if they admit branches whose first
split is high at both chosen levels. For comparable nodes the low exit
from the shorter node makes this impossible at high enough levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.Layers.Branches

open NodeTree (Node Near)

/-- The split is sufficiently high, allowing identical branches. -/
def High {I : Type} [LinearOrder I] (color : I → ℕ) (n : ℕ) (x y : I → Bool) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- Data for a branching construction. The special nodes used for accumulation
can be a very small subset of all countably generated initial segments. -/
structure Family (κ μ : Cardinal.{0}) where
  /-- The coordinate order. -/
  I : Type
  /-- Coordinates are ordered. -/
  [linear : LinearOrder I]
  /-- Each nonempty set of coordinates has a least one. -/
  [wf : WellFoundedLT I]
  /-- The tree has nonzero height. -/
  [ne : Nonempty I]
  /-- The coloring of the levels. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set (I → Bool)
  /-- The bound is infinite. -/
  infinite : ℵ₀ ≤ κ
  /-- There are at least as many branches as the bound. -/
  le : κ ≤ μ
  /-- The number of levels is small. -/
  mk_I : #I ≤ κ
  /-- The number of branches. -/
  mk_B : #B = μ
  /-- Only prefixes which occur on selected branches need to be counted. -/
  prefixes : ∀ i : I, #(range (fun x : B ↦ fun j : Iic i ↦ x.val j.val)) ≤ κ
  /-- High splits in every finite power. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), κ < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val
  /-- The selected special nodes. -/
  anchors : Set (Node I)
  /-- The special nodes are few. -/
  mk_anchors : #anchors ≤ κ
  /-- Each special node is a limit of branches. -/
  approach : ∀ s ∈ anchors, ∀ i ∈ s.dom, ∃ b : B, Near s i b.val
  /-- Each large set accumulates at a special node. -/
  capture : ∀ E : Set B, κ < #E → ∃ s ∈ anchors, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val

attribute [instance] Family.linear Family.wf Family.ne

variable {κ μ : Cardinal.{0}} {f : Family κ μ}

/-- Labels for ordinary and special points. -/
abbrev Label (f : Family κ μ) := f.B ⊕ f.anchors

/-- A label with a requested level. -/
abbrev Demand (f : Family κ μ) := Label f × ℕ

/-- Coordinates inspected at the indicated level. -/
def Seen {I : Type} [LinearOrder I] (s : Node I) (n : ℕ) (i : I) : Prop := ∃ k ≤ n, i ≤ s.cut k

/-- First splitting coordinate. -/
def Split {I : Type} [LinearOrder I] (b c : I → Bool) (i : I) : Prop :=
  (∀ j < i, b j = c j) ∧ b i ≠ c i

theorem exists_split {I : Type} [LinearOrder I] [WellFoundedLT I]
    {b c : I → Bool} {i : I} (h : b i ≠ c i) :
    ∃ j ≤ i, Split b c j := by
  let E := {j : I | b j ≠ c j}
  have hn : E.Nonempty := ⟨i, h⟩
  let j := WellFounded.min wellFounded_lt E hn
  refine ⟨j, le_of_not_gt (fun hi ↦ WellFounded.not_lt_min wellFounded_lt E h hi),
    fun k hk ↦ of_not_not fun he ↦ WellFounded.not_lt_min wellFounded_lt E he hk,
    WellFounded.min_mem wellFounded_lt E hn⟩

/-- Concrete realizations of a test, as a branch and level. -/
def realizes (d : Demand f) : Set (f.B × ℕ) :=
  {w | d.2 ≤ w.2 ∧ match d.1 with
    | .inl b => w.1 = b
    | .inr s =>
      (∀ i, Seen s.val d.2 i → w.1.val i = s.val.bits i) ∧
      ∃ j ∈ s.val.dom, Split w.1.val s.val.bits j ∧ f.color j < w.2}

/-- Test compatibility only requires one suitable pair of realizations. -/
def Compatible (d e : Demand f) : Prop :=
  ∃ u ∈ realizes d, ∃ v ∈ realizes e, High f.color (max u.2 v.2) u.1.val v.1.val

theorem realizes_mono (x : Label f) {m n : ℕ} (hmn : m ≤ n) :
    realizes (x, n) ⊆ realizes (x, m) := by
  rintro w ⟨hw, hx⟩
  refine ⟨hmn.trans hw, ?_⟩
  cases x with
  | inl b => exact hx
  | inr s =>
    exact ⟨fun i hi ↦ hx.1 i (by
      obtain ⟨k, hk, h⟩ := hi
      exact ⟨k, hk.trans hmn, h⟩), hx.2⟩

theorem realizes_node {s : Node f.I} (hs : s ∈ f.anchors) (n : ℕ) :
    ∃ i ∈ s.dom, ∀ b : f.B, Near s i b.val → ∃ m, (b, m) ∈ realizes (.inr ⟨s, hs⟩, n) := by
  classical
  obtain ⟨k, _, hm⟩ := Finset.exists_max_image (Finset.range (n + 1)) s.cut
    ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩
  refine ⟨s.cut k, s.cut_mem k, fun b hb ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := hb.2
  obtain ⟨j, hj, hsplit⟩ := exists_split he
  refine ⟨max n (f.color j + 1), le_max_left _ _, ?_, j, s.mem_of_le hi hj, hsplit,
    Nat.lt_succ_self _ |>.trans_le (le_max_right _ _)⟩
  rintro a ⟨l, hl, ha⟩
  exact hb.1 a (ha.trans (hm l (Finset.mem_range.mpr (Nat.lt_succ_of_le hl))))

theorem compatible_self (d : Demand f) : Compatible d d := by
  have hn : (realizes d).Nonempty := by
    rcases d with ⟨b | s, n⟩
    · exact ⟨(b, n), le_rfl, rfl⟩
    · obtain ⟨i, hi, h⟩ := realizes_node s.property n
      obtain ⟨b, hb⟩ := f.approach s.val s.property i hi
      obtain ⟨m, hm⟩ := h b hb
      exact ⟨(b, m), hm⟩
  obtain ⟨u, hu⟩ := hn
  exact ⟨u, hu, u, hu, fun _ _ h ↦ (h rfl).elim⟩

theorem compatible_branch {a b : f.B} {m n : ℕ} :
    Compatible (.inl a, m) (.inl b, n) ↔ High f.color (max m n) a.val b.val := by
  constructor
  · rintro ⟨⟨c, i⟩, ⟨hi, rfl⟩, ⟨d, j⟩, ⟨hj, rfl⟩, h⟩ k hk he
    exact (max_le_max hi hj).trans (h k hk he)
  · exact fun h ↦ ⟨(a, m), ⟨le_rfl, rfl⟩, (b, n), ⟨le_rfl, rfl⟩, h⟩

theorem compatible_symm {d e : Demand f} (h : Compatible d e) : Compatible e d := by
  obtain ⟨u, hu, v, hv, h⟩ := h
  refine ⟨v, hv, u, hu, ?_⟩
  rw [max_comm]
  exact fun i hi he ↦ h i (fun j hj ↦ (hi j hj).symm) he.symm

/-- Ordinary branches approximating a node eventually entail any given node test. -/
theorem captures {E : Set f.B} (he : κ < #E) :
    ∃ s : f.anchors, ∀ n, ∃ a ∈ E, ∃ m,
      realizes (.inl a, m) ⊆ realizes (.inr s, n) := by
  obtain ⟨s, hs', hs⟩ := f.capture E he
  refine ⟨⟨s, hs'⟩, fun n ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := realizes_node hs' n
  obtain ⟨a, ha, hb⟩ := hs i hi
  obtain ⟨m, hm⟩ := h a hb
  refine ⟨a, ha, m, ?_⟩
  rintro ⟨b, l⟩ ⟨hl, rfl⟩
  obtain ⟨j, hj, hsplit, hlt⟩ := hm.2.2
  exact ⟨hm.1.trans hl, hm.2.1, j, hj, hsplit, hlt.trans_le hl⟩

private def path : Label f → f.I → Bool
  | .inl b => b.val
  | .inr s => s.val.bits

private def dom : Label f → Set f.I
  | .inl _ => univ
  | .inr s => s.val.dom

private theorem determines {x : Label f} {i : f.I} (hi : i ∈ dom x) :
    ∃ n : ℕ, ∀ m ≥ n, ∀ w ∈ realizes (x, m), ∀ j ≤ i, w.1.val j = path x j := by
  cases x with
  | inl b =>
    exact ⟨0, fun _ _ _ h _ _ ↦ congrFun (congrArg Subtype.val h.2) _⟩
  | inr s =>
    obtain ⟨n, hn⟩ := (s.val.mem_iff i).mp hi
    exact ⟨n, fun _ hm _ h j hj ↦ h.2.1 j ⟨n, hm, hj.trans hn⟩⟩

private theorem excludes_extension {s : f.anchors} {n : ℕ}
    {u v : f.B × ℕ} (hu : u ∈ realizes (.inr s, n))
    (hv : ∀ i ∈ s.val.dom, v.1.val i = s.val.bits i) :
    ¬ High f.color (max u.2 v.2) u.1.val v.1.val := by
  obtain ⟨j, hj, ⟨he, hn⟩, hlt⟩ := hu.2.2
  refine fun h ↦ hlt.not_ge ((le_max_left _ _).trans (h j ?_ ?_))
  · exact fun k hk ↦ (he k hk).trans (hv k (s.val.mem_of_le hj hk.le)).symm
  · exact fun h' ↦ hn (h'.trans (hv j hj))

private theorem separates_node {s : f.anchors} {y : Label f}
    (ha : ∀ i ∈ s.val.dom, ∀ _ : i ∈ dom y, s.val.bits i = path y i)
    (hi : ∃ i ∈ dom y, i ∉ s.val.dom) :
    ∃ n, ¬ Compatible (.inr s, n) (y, n) := by
  obtain ⟨i, hy, hs⟩ := hi
  obtain ⟨n, hn⟩ := determines hy
  refine ⟨n, ?_⟩
  rintro ⟨u, hu, v, hv, h⟩
  refine excludes_extension hu ?_ h
  intro j hj
  have hji : j ≤ i := le_of_not_gt fun h ↦ hs (s.val.mem_of_le hj h.le)
  refine (hn n le_rfl v hv j hji).trans (ha j hj ?_).symm
  cases y with
  | inl b => trivial
  | inr t => exact t.val.mem_of_le hy hji

private theorem separates_compatible_paths {x y : Label f} (hne : x ≠ y)
    (ha : ∀ i ∈ dom x, ∀ _ : i ∈ dom y, path x i = path y i) :
    ∃ n, ¬ Compatible (x, n) (y, n) := by
  rcases x with a | s <;> rcases y with b | t
  · exact (hne (congrArg Sum.inl (Subtype.ext (funext fun i ↦ ha i trivial trivial)))).elim
  · refine ⟨0, ?_⟩
    intro h
    obtain ⟨u, hu, v, hv, hh⟩ := compatible_symm h
    refine excludes_extension hu ?_ hh
    intro i hi
    have hv' : v.1 = a := hv.2
    rw [hv']
    exact ha _ trivial hi
  · refine ⟨0, ?_⟩
    rintro ⟨u, hu, v, hv, hh⟩
    refine excludes_extension hu ?_ hh
    intro i hi
    have hv' : v.1 = b := hv.2
    rw [hv']
    exact (ha _ hi trivial).symm
  · by_cases hts : t.val.dom ⊆ s.val.dom
    · by_cases hst : s.val.dom ⊆ t.val.dom
      · have hd := Subset.antisymm hst hts
        refine (hne (congrArg Sum.inr (Subtype.ext (Node.ext hd (funext fun i ↦ ?_))))).elim
        by_cases hi : i ∈ s.val.dom
        · exact ha i hi (hst hi)
        exact (s.val.pad _ hi).trans (t.val.pad _ (fun h ↦ hi (hts h))).symm
      obtain ⟨n, hn⟩ := separates_node (s := t) (y := .inr s)
        (fun i hi hj ↦ (ha i hj hi).symm) (not_subset.mp hst)
      exact ⟨n, fun h ↦ hn (compatible_symm h)⟩
    exact separates_node ha (not_subset.mp hts)

/-- Distinct labels acquire incompatible tests at some common level. -/
theorem separates {x y : Label f} (hne : x ≠ y) :
    ∃ n, ¬ Compatible (x, n) (y, n) := by
  by_cases hc : ∃ i ∈ dom x, i ∈ dom y ∧ path x i ≠ path y i
  · obtain ⟨i, hx, hy, he⟩ := hc
    obtain ⟨j, hj, hsplit, hne'⟩ := exists_split he
    obtain ⟨m, hm⟩ := determines hx
    obtain ⟨n, hn⟩ := determines hy
    let k := max (f.color j + 1) (max m n)
    refine ⟨k, ?_⟩
    rintro ⟨u, hu, v, hv, hh⟩
    have hx' := hm k ((le_max_left _ _).trans (le_max_right _ _)) u hu
    have hy' := hn k ((le_max_right _ _).trans (le_max_right _ _)) v hv
    have hgt : f.color j < k := (Nat.lt_succ_self _).trans_le (le_max_left _ _)
    refine hgt.not_ge ((hu.1.trans (le_max_left _ _)).trans (hh j ?_ ?_))
    · intro l hl
      rw [hx' l (hl.le.trans hj), hy' l (hl.le.trans hj), hsplit l hl]
    · rw [hx' j hj, hy' j hj]
      exact hne'
  exact separates_compatible_paths hne fun i hx hy ↦
    of_not_not fun h ↦ hc ⟨i, hx, hy, h⟩

assert_standard_axioms separates
assert_standard_axioms captures

end TopologyByExample.Cardinals.Layers.Branches

end

end _Consolidated_012

-- Source: TopologyByExample.Cardinals.LargePowerSingularConditions
section _Consolidated_013

/-!
# Conditions made of compatible branch tests

A condition is a finite list of pairwise compatible demands, with no
multiplicities. A stronger condition can replace each demand by a more
specific one. In a finite tuple of conditions we can replace the branches
by numbered slots and record initial segments that distinguish the slots.
Only prefixes of selected branches are needed in the descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Branches

variable {κ μ : Cardinal.{0}}

/-- A finite collection of pairwise compatible demands. -/
@[ext] structure Condition (f : Family κ μ) where
  /-- The collection. -/
  val : Finset (Demand f)
  /-- Every two demands can be met together. -/
  good : ∀ d ∈ val, ∀ e ∈ val, Compatible d e

variable {f : Family κ μ}

instance : Preorder (Condition f) where
  le p q := ∀ d ∈ p.val, ∃ e ∈ q.val, realizes e ⊆ realizes d
  le_refl _ _ hd := ⟨_, hd, Subset.rfl⟩
  le_trans _ _ _ h₁ h₂ d hd := by
    obtain ⟨e, he, hde⟩ := h₁ d hd
    obtain ⟨g, hg, heg⟩ := h₂ e he
    exact ⟨g, hg, heg.trans hde⟩

/-- No requirements. -/
def emptyCondition (f : Family κ μ) : Condition f := ⟨∅, by simp⟩

theorem emptyCondition_le (p : Condition f) : emptyCondition f ≤ p :=
  fun _ h ↦ (Finset.notMem_empty _ h).elim

/-- A single demand, as a condition. -/
def test (x : Label f) (n : ℕ) : Condition f :=
  ⟨{(x, n)}, by simpa using compatible_self (x, n)⟩

theorem test_mono (x : Label f) : Monotone (test x) := by
  intro m n h d hd
  obtain rfl := Finset.mem_singleton.mp hd
  exact ⟨_, Finset.mem_singleton_self _, realizes_mono x h⟩

theorem test_separate (x y : Label f) (hne : x ≠ y) :
    ∃ n : ℕ, ∀ p, test x n ≤ p → test y n ≤ p → False := by
  obtain ⟨n, hn⟩ := separates hne
  refine ⟨n, fun p hx hy ↦ ?_⟩
  obtain ⟨d, hd, hs⟩ := hx _ (Finset.mem_singleton_self _)
  obtain ⟨e, he, ht⟩ := hy _ (Finset.mem_singleton_self _)
  obtain ⟨u, hu, v, hv, h⟩ := p.good d hd e he
  exact hn ⟨u, hs hu, v, ht hv, h⟩

theorem test_capture (E : Set f.B) (he : κ < #E) :
    ∃ s : f.anchors, ∀ n, ∃ a ∈ E, ∃ m, test (.inr s) n ≤ test (.inl a) m := by
  obtain ⟨s, hs⟩ := captures he
  refine ⟨s, fun n ↦ ?_⟩
  obtain ⟨a, ha, m, hm⟩ := hs n
  refine ⟨a, ha, m, fun d hd ↦ ?_⟩
  obtain rfl := Finset.mem_singleton.mp hd
  exact ⟨_, Finset.mem_singleton_self _, hm⟩

theorem common_extension {p q : Condition f}
    (h : ∀ d ∈ p.val, ∀ e ∈ q.val, Compatible d e) : ∃ r, p ≤ r ∧ q ≤ r := by
  classical
  have hk : ∀ d ∈ p.val ∪ q.val, ∀ e ∈ p.val ∪ q.val, Compatible d e := by
    intro d hd e he
    rcases Finset.mem_union.mp hd with hd | hd <;> rcases Finset.mem_union.mp he with he | he
    · exact p.good d hd e he
    · exact h d hd e he
    · exact compatible_symm (h e he d hd)
    · exact q.good d hd e he
  exact ⟨⟨_, hk⟩, fun d hd ↦ ⟨d, Finset.mem_union_left _ hd, Subset.rfl⟩,
    fun e he ↦ ⟨e, Finset.mem_union_right _ he, Subset.rfl⟩⟩

theorem mk_condition_le (f : Family κ μ) : #(Condition f) ≤ μ := by
  have hi := f.infinite.trans f.le
  have hm : #(Label f) ≤ μ := by
    rw [Label, mk_sum, lift_id, lift_id]
    exact (add_le_add f.mk_B.le (f.mk_anchors.trans f.le)).trans_eq
      (add_eq_self hi)
  refine (mk_le_of_injective (f := Condition.val) (fun _ _ h ↦ Condition.ext h)).trans
    ((mk_finset_le_max_aleph0 _).trans (max_le hi ?_))
  rw [Demand, mk_prod, lift_id, lift_id, mk_nat]
  exact (mul_le_mul' hm hi).trans_eq (mul_eq_self hi)

variable {J : Type} [Finite J]

/-- A demand with slots for ordinary branches. -/
abbrev Slot (f : Family κ μ) (n : ℕ) := (Fin n ⊕ f.anchors) × ℕ

/-- A prefix used by the family at a given level. -/
abbrev Prefix (f : Family κ μ) (t : f.I) :=
  range (fun x : f.B ↦ fun j : Iic t ↦ x.val j.val)

/-- A description shared by tuples of conditions. Distinct slots have distinct prefixes. -/
abbrev Pattern (f : Family κ μ) (J : Type) :=
  Σ n : ℕ, Σ t : f.I, (Fin n → Prefix f t) × (J → Finset (Slot f n))

/-- Substitute the selected branches for the numbered slots of a demand. -/
def decode {n : ℕ} (z : Fin n → f.B) (a : Slot f n) : Demand f :=
  (Sum.map z id a.1, a.2)

/-- The chosen slot values recover the whole tuple. -/
def Describes (p : Pattern f J) (z : Fin p.1 → f.B) (x : J → Condition f) : Prop := by
  classical
  exact Injective p.2.2.1 ∧
    (∀ i j, (p.2.2.1 i).val j = (z i).val j.val) ∧
      ∀ j, (x j).val = (p.2.2.2 j).image (decode z)

theorem mk_pattern_le (f : Family κ μ) (J : Type) [Finite J] : #(Pattern f J) ≤ κ := by
  have hI := f.mk_I
  have hω := f.infinite
  have hs {D : Type} {F : D → Type} (hd : #D ≤ κ) (hf : ∀ d, #(F d) ≤ κ) :
      #(Σ d, F d) ≤ κ := by
    rw [mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' hd (ciSup_le' hf)).trans_eq
      (mul_eq_self hω))
  have hp {M Q : Type} [Finite M] (hq : #Q ≤ κ) : #(M → Q) ≤ κ := by
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right hq).trans (pow_le hω (lt_aleph0_of_finite M))
  apply hs (by rw [mk_nat]; exact hω)
  intro n
  apply hs hI
  intro t
  rw [mk_prod, lift_id, lift_id]
  refine (mul_le_mul' (hp (f.prefixes t)) (hp ?_)).trans_eq (mul_eq_self hω)
  refine (mk_finset_le_max_aleph0 _).trans (max_le hω ?_)
  simp only [Slot, mk_prod, mk_sum, lift_id, mk_nat]
  have hsum := (add_le_add ((lt_aleph0_of_finite (Fin n)).le.trans hω)
    f.mk_anchors).trans_eq (add_eq_self hω)
  exact (mul_le_mul' hsum hω).trans_eq (mul_eq_self hω)

private theorem exists_cut {n : ℕ} (z : Fin n → f.B) (hi : Injective z) :
    ∃ t : f.I, Injective (fun i ↦ fun j : Iic t ↦ (z i).val j.val) := by
  let D := {q : Fin n × Fin n // q.1 ≠ q.2}
  have h (q : D) : ∃ j, (z q.val.1).val j ≠ (z q.val.2).val j :=
    Function.ne_iff.mp fun he ↦ q.property (hi (Subtype.ext he))
  choose k hk using h
  obtain ⟨t, ht⟩ := (finite_range k).bddAbove
  refine ⟨t, fun i j he ↦ ?_⟩
  by_contra hne
  let q : D := ⟨(i, j), hne⟩
  exact hk q (congrFun he ⟨k q, ht (mem_range_self q)⟩)

/-- Enumerate the finitely many distinct branch labels and record a prefix
long enough to tell them apart. -/
theorem exists_pattern (x : J → Condition f) :
    ∃ p : Pattern f J, ∃ z, Describes p z x := by
  classical
  let C := ⋃ j, ((x j).val : Set (Demand f))
  let R : Set f.B := Sum.inl ⁻¹' (Prod.fst '' C)
  have hC : C.Finite := finite_iUnion (fun j ↦ (x j).val.finite_toSet)
  have hR : R.Finite := (hC.image Prod.fst).preimage Sum.inl_injective.injOn
  let _ := hR.fintype
  let n := Fintype.card R
  let e : Fin n ≃ R := (Fintype.equivFin R).symm
  let z (i : Fin n) := (e i).val
  have hi : Injective z := Subtype.val_injective.comp e.injective
  obtain ⟨t, ht⟩ := exists_cut z hi
  have h (j : J) (d : (x j).val) : ∃ a : Slot f n, decode z a = d.val := by
    rcases d with ⟨⟨b | s, m⟩, hd⟩
    · have hb : b ∈ R := ⟨(.inl b, m), mem_iUnion.mpr ⟨j, hd⟩, rfl⟩
      exact ⟨(.inl (e.symm ⟨b, hb⟩), m), by simp [decode, z]⟩
    · exact ⟨(.inr s, m), rfl⟩
  choose a ha using h
  let F (j : J) := (x j).val.attach.image (a j)
  let prefixes (i : Fin n) : Prefix f t := ⟨_, mem_range_self (z i)⟩
  refine ⟨⟨n, t, prefixes, F⟩, z, ?_, fun _ _ ↦ rfl, fun j ↦ ?_⟩
  · exact fun _ _ he ↦ ht (congrArg Subtype.val he)
  change (x j).val = (F j).image (decode z)
  ext d
  simp only [F, Finset.image_image, Function.comp_def, Finset.mem_image, ha]
  exact ⟨fun hd ↦ ⟨⟨d, hd⟩, Finset.mem_attach _ _, rfl⟩, fun ⟨u, _, he⟩ ↦ he ▸ u.property⟩

omit [Finite J] in
theorem Describes.unique {p : Pattern f J} {z : Fin p.1 → f.B} {x y : J → Condition f}
    (hx : Describes p z x) (hy : Describes p z y) : x = y :=
  funext fun j ↦ Condition.ext ((hx.2.2 j).trans (hy.2.2 j).symm)

assert_standard_axioms exists_pattern
assert_standard_axioms test_capture
assert_standard_axioms test_separate

end TopologyByExample.Cardinals.Layers.Branches

end

end _Consolidated_013

-- Source: TopologyByExample.Cardinals.LargePowerSingularMerge
section _Consolidated_014

/-!
# Combining tuples of branch conditions

Among enough tuples of conditions, find a large family
with the same description. Demands at different branch slots retain the
compatibility they already have within each tuple, because the description
fixes the first splitting coordinates between those slots. For demands in
the same slot use the simultaneous high splits of the branch family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.Layers.Branches

variable {κ μ : Cardinal.{0}} {f : Family κ μ}
  {J : Type} {p : Pattern f J} {x y : J → Condition f}
  {z w : Fin p.1 → f.B}

/-- The first split between different slots stays at the same coordinate
when replacing the second tuple by another with the same description. -/
private theorem high_cross (hx : Describes p z x) (hy : Describes p w y)
    {i k : Fin p.1} (hne : i ≠ k) {n : ℕ}
    (h : High f.color n (z i).val (z k).val) :
    High f.color n (z i).val (w k).val := by
  intro a ha hd
  have he (j : f.I) (hj : j ≤ p.2.1) : (z k).val j = (w k).val j :=
    (hx.2.1 k ⟨j, hj⟩).symm.trans (hy.2.1 k ⟨j, hj⟩)
  have hle : a ≤ p.2.1 := by
    by_contra! hgt
    apply hne
    apply hx.1
    apply Subtype.ext
    funext j
    rw [hx.2.1 i j, hy.2.1 k j]
    exact ha _ (j.property.trans_lt hgt)
  apply h a
  · exact fun j hj ↦ (ha j hj).trans (he j (hj.le.trans hle)).symm
  · rwa [he a hle]

private theorem compatible_decode (hx : Describes p z x) (hy : Describes p w y)
    {N : ℕ} (hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N)
    (hh : ∀ i, High f.color N (z i).val (w i).val)
    (j : J) (a : Slot f p.1) (ha : a ∈ p.2.2.2 j)
    (b : Slot f p.1) (hb : b ∈ p.2.2.2 j) :
    Compatible (decode z a) (decode w b) := by
  classical
  have own {u : J → Condition f} {v : Fin p.1 → f.B} (hu : Describes p v u) :
      Compatible (decode v a) (decode v b) := by
    apply (u j).good
    · rw [hu.2.2 j]
      exact Finset.mem_image_of_mem _ ha
    · rw [hu.2.2 j]
      exact Finset.mem_image_of_mem _ hb
  rcases a with ⟨i | s, m⟩
  · rcases b with ⟨k | t, n⟩
    · apply compatible_branch.mpr
      by_cases he : i = k
      · subst k
        exact fun l h₁ h₂ ↦ (max_le (hN j _ ha) (hN j _ hb)).trans (hh i l h₁ h₂)
      exact high_cross hx hy he (compatible_branch.mp (own hx))
    · exact own hx
  · exact own hy

/-- A fixed description and high same-slot splits suffice for a common extension. -/
private theorem merge_described (hx : Describes p z x) (hy : Describes p w y)
    {N : ℕ} (hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N)
    (hh : ∀ i, High f.color N (z i).val (w i).val) :
    ∀ j, ∃ u, x j ≤ u ∧ y j ≤ u := by
  classical
  intro j
  apply common_extension
  rw [hx.2.2 j, hy.2.2 j]
  intro d hd e he
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hd
  obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp he
  exact compatible_decode hx hy hN hh j a ha b hb

private theorem many_same_pattern [Finite J] {E : Set (J → Condition f)} (hE : κ < #E) :
    ∃ p : Pattern f J, κ < #{x ∈ E | ∃ z, Describes p z x} := by
  let family (p : Pattern f J) := {x ∈ E | ∃ z, Describes p z x}
  have hcov : E ⊆ ⋃ p, family p :=
    fun x hx ↦ by
      obtain ⟨p, z, hz⟩ := exists_pattern x
      exact mem_iUnion.mpr ⟨p, hx, z, hz⟩
  by_contra! h
  exact hE.not_ge ((mk_le_mk_of_subset hcov).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' (mk_pattern_le _ _) (ciSup_le' h)).trans_eq (mul_eq_self f.infinite))))

/-- Every finite power of the partial order has cellularity at most κ. -/
theorem merge (f : Family κ μ) {J : Type} [Finite J] (E : Set (J → Condition f)) (hE : κ < #E) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, ∃ u, x j ≤ u ∧ y j ≤ u := by
  obtain ⟨p, hp⟩ := many_same_pattern hE
  let M : Set (Slot f p.1) := ⋃ j, (p.2.2.2 j : Set (Slot f p.1))
  have hm : M.Finite := finite_iUnion fun j ↦ (p.2.2.2 j).finite_toSet
  obtain ⟨N, hn⟩ := (hm.image Prod.snd).bddAbove
  have hN : ∀ j, ∀ a ∈ p.2.2.2 j, a.2 ≤ N :=
    fun j a ha ↦ hn ⟨a, mem_iUnion.mpr ⟨j, ha⟩, rfl⟩
  let D := {x ∈ E | ∃ z, Describes p z x}
  choose g hg using fun x : D ↦ x.property.2
  have hgi : Injective g := by
    intro a b he
    have hb := hg b
    rw [← he] at hb
    exact Subtype.ext ((hg a).unique hb)
  have hr : κ < #(range g) := hp.trans_eq (mk_range_eq _ hgi).symm
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, h⟩ := f.rich _ hr N
  exact ⟨x.val, x.property.1, y.val, y.property.1,
    fun he ↦ hne (congrArg g (Subtype.ext he)), merge_described (hg x) (hg y) hN h⟩

/-- The ordered system of neighbourhood tests associated with a branch family. -/
def scheme (f : Family κ μ) : Scheme κ μ where
  countable_le := f.infinite
  le := f.le
  A := f.B
  S := f.anchors
  P := Condition f
  bot := emptyCondition f
  least := emptyCondition_le
  test := test
  mono := test_mono
  separate := test_separate
  capture := test_capture
  merge := merge f
  mk_A := f.mk_B
  mk_S := f.mk_anchors
  mk_P := mk_condition_le _

assert_standard_axioms scheme

end TopologyByExample.Cardinals.Layers.Branches

end

end _Consolidated_014

-- Source: TopologyByExample.Cardinals.LargePowerBranchMerge
section _Consolidated_015

/-!
# Ordered tests at the first height beyond the continuum

At the first height where the binary tree has more than continuum many
branches, there are only continuum many countably generated nodes. Retain
all nodes approached by the given family of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.BranchTests

open NodeTree (Node Near)

theorem mk_restrictions (t : I) : #(Iic t → Bool) ≤ 𝔠 := by
  let g (u : Iic t → Bool) : Node I :=
    ⟨Iic t, (fun i ↦ if h : i ∈ Iic t then u ⟨i, h⟩ else false),
      ⟨fun _ ↦ t, fun i ↦ ⟨fun hi ↦ ⟨0, hi⟩, fun ⟨_, h⟩ ↦ h⟩⟩,
      fun _ h ↦ dite_eq_right h⟩
  have hi : Injective g := by
    intro x y he
    funext i
    simpa [g, i.property] using congrFun (congrArg Node.bits he) i.val
  exact (mk_le_of_injective hi).trans_eq NodeTree.mk_node

/-- The ordered system of neighbourhood tests associated with a branch family. -/
def scheme (f : Family) : Layers.Scheme 𝔠 (Order.succ 𝔠) :=
  Layers.Branches.scheme {
    I := I
    color := f.color
    B := f.B
    infinite := aleph0_le_continuum
    le := Order.le_succ _
    mk_I := NodeTree.mk_coord.le.trans (BranchCube.height_le _)
    mk_B := f.mk_B
    prefixes := fun i ↦ (mk_set_le _).trans (mk_restrictions i)
    rich := f.rich
    anchors := {s | ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val}
    mk_anchors := (mk_set_le _).trans_eq NodeTree.mk_node
    approach := fun _ h ↦ h
    capture := by
      intro E he
      have hE := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans he.le)
      have hinf : E.Infinite := infinite_coe_iff.mp hE
      obtain ⟨s, hs⟩ := NodeTree.exists_accumulation_node
        (hinf.image Subtype.val_injective.injOn)
      refine ⟨s, ?_, ?_⟩
      · intro i hi
        obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hs i hi
        exact ⟨b, hb⟩
      intro i hi
      obtain ⟨_, ⟨b, hb, rfl⟩, h⟩ := hs i hi
      exact ⟨b, hb, h⟩ }

assert_standard_axioms scheme

end TopologyByExample.Cardinals.BranchTests

end

end _Consolidated_015

-- Source: TopologyByExample.Cardinals.LargePowerSingularScheme
section _Consolidated_016

/-!
# Capturing large families using prefixes of selected branches

At height ω₁, all countably generated nodes together may be too numerous.
Use only nodes which are actual prefixes of selected branches. A large
family has a nonisolated member in the prefix topology, since an isolating
prefix for every member would code the family by the small levels.
Approximations to that member at countably many increasing levels give
a node of the required kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function

namespace TopologyByExample.Cardinals.SingularTests

open NodeTree (Node Near)

variable {μ : Cardinal.{0}}

local instance : Infinite I :=
  aleph0_le_mk_iff.mp ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)

private abbrev Code (f : Family μ) :=
  Σ i : I, range (fun b : f.B ↦ fun j : Iic i ↦ b.val j.val)

private theorem mk_code_le (f : Family μ) : #(Code f) ≤ aleph 1 := by
  rw [Code, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
    (ciSup_le' f.prefixes)).trans_eq (mul_eq_self (aleph0_le_aleph _)))

private theorem nonisolated (f : Family μ) (E : Set f.B) (hE : aleph 1 < #E) :
    ∃ b : E, ∀ i : I, ∃ c ∈ E, (∀ j ≤ i, c.val j = b.val.val j) ∧
      ∃ k, c.val k ≠ b.val.val k := by
  by_contra! h
  choose t ht using h
  let g (b : E) : Code f := ⟨t b, _, mem_range_self b.val⟩
  have hi : Injective g := by
    intro a b he
    let bit (j : I) (z : Code f) := if h : j ≤ z.1 then z.2.val ⟨j, h⟩ else false
    have ht' : t a = t b := congrArg Sigma.fst he
    apply Subtype.ext
    apply Subtype.ext
    symm
    refine funext (ht a b.val b.property ?_)
    intro j hj
    have hj' : j ≤ t b := hj.trans_eq ht'
    simpa only [bit, g, hj, hj', ↓reduceDIte] using congrArg (bit j) he.symm
  exact hE.not_ge ((mk_le_of_injective hi).trans (mk_code_le _))

private theorem first_bound (s : ℕ → I) : ∃ i : I, ∀ j, j < i ↔ ∃ n, j ≤ s n := by
  let U := {i : I | ∀ n, s n < i}
  have hu : U.Nonempty := by
    have hc : Order.cof I = aleph 1 := by
      rw [Ordinal.cof_toType, Cardinal.isRegular_aleph_one.cof_ord]
    have hn : ¬ IsCofinal (range s) := by
      intro he
      have hw : (ℵ₀ : Cardinal.{0}) < aleph 1 := by simp
      exact hw.not_ge (hc.ge.trans ((Order.cof_le he).trans (mk_range_le.trans_eq mk_nat)))
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact ⟨i, fun n ↦ hi _ (mem_range_self n)⟩
  let i := WellFounded.min wellFounded_lt U hu
  have hi : i ∈ U := WellFounded.min_mem wellFounded_lt U hu
  refine ⟨i, fun j ↦ ⟨fun hj ↦ ?_, fun ⟨n, hn⟩ ↦ hn.trans_lt (hi n)⟩⟩
  by_contra! h
  exact WellFounded.not_lt_min wellFounded_lt U (show j ∈ U from h) hj

private def decode (f : Family μ) (z : Code f) : Set I × Branch :=
  (Iio z.1, fun j ↦ if h : j < z.1 then z.2.val ⟨j, h.le⟩ else false)

/-- Keep the countably generated prefixes of actual branches that other
selected branches approach arbitrarily closely. -/
def Family.anchors (f : Family μ) : Set (Node I) :=
  {s | (∃ b : f.B, ∀ i ∈ s.dom, b.val i = s.bits i) ∧
    ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val}

theorem mk_anchors_le (f : Family μ) : #f.anchors ≤ aleph 1 := by
  have hc (s : f.anchors) : (s.val.dom, s.val.bits) ∈ range (decode f) := by
    obtain ⟨i, hi⟩ := first_bound s.val.cut
    obtain ⟨b, hb⟩ := s.property.1
    have h (j : I) : j ∈ s.val.dom ↔ j < i := (s.val.mem_iff j).trans (hi j).symm
    let z : Code f := ⟨i, _, mem_range_self b⟩
    refine ⟨z, Prod.ext (Set.ext fun j ↦ (h j).symm) (funext fun j ↦ ?_)⟩
    by_cases hj : j < i
    · simpa [decode, z, hj] using hb j ((h j).mpr hj)
    · simp [decode, z, hj, s.val.pad j ((h j).not.mpr hj)]
  let code (s : f.anchors) : range (decode f) := ⟨_, hc s⟩
  have hi : Injective code := by
    intro s t he
    have h := congrArg Subtype.val he
    exact Subtype.ext (Node.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
  exact (mk_le_of_injective hi).trans (mk_range_le.trans (mk_code_le _))

theorem capture (f : Family μ) (E : Set f.B) (hE : aleph 1 < #E) :
    ∃ s ∈ f.anchors, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val := by
  obtain ⟨b, hb⟩ := nonisolated f E hE
  choose c hc hag k hk using hb
  let s : ℕ → I := Nat.rec (Classical.arbitrary I) fun _ i ↦ k i
  obtain ⟨i, hi⟩ := first_bound s
  let z : Code f := ⟨i, _, mem_range_self b.val⟩
  let t : Node I := ⟨(decode f z).1, (decode f z).2, ⟨s, hi⟩, by
    intro j hj
    exact dite_eq_right hj⟩
  have he (j : I) (hj : j < i) : t.bits j = b.val.val j := by
    simp [t, decode, z, hj]
  have ht (j : I) (hj : j ∈ t.dom) : ∃ a ∈ E, Near t j a.val := by
    obtain ⟨n, hn⟩ := (hi j).mp hj
    have hs : k (s n) < i := (hi _).mpr ⟨n + 1, le_rfl⟩
    refine ⟨c (s n), hc _, fun l hl ↦ (hag _ _ (hl.trans hn)).trans
      (he l (hl.trans_lt hj)).symm, k (s n), hs, ?_⟩
    rw [he _ hs]
    exact hk _
  refine ⟨t, ⟨⟨b.val, fun j hj ↦ (he j hj).symm⟩, fun j hj ↦ ?_⟩, ht⟩
  obtain ⟨a, _, ha⟩ := ht j hj
  exact ⟨a, ha⟩

/-- At most ℵ₁ special nodes suffice to capture every set of more than ℵ₁ branches. -/
theorem exists_anchors (f : Family μ) :
    ∃ S : Set (Node I), #S ≤ aleph 1 ∧
      (∀ s ∈ S, ∀ i ∈ s.dom, ∃ b : f.B, Near s i b.val) ∧
      ∀ E : Set f.B, aleph 1 < #E → ∃ s ∈ S, ∀ i ∈ s.dom, ∃ b ∈ E, Near s i b.val :=
  ⟨f.anchors, mk_anchors_le f, fun _ h ↦ h.2, capture f⟩

/-- Supply the selected anchors to the general branch construction. -/
def input (h : aleph 1 ≤ μ) (f : Family μ) : Layers.Branches.Family (aleph 1) μ where
  I := I
  color := f.color
  B := f.B
  infinite := aleph0_le_aleph _
  le := h
  mk_I := (mk_ord_toType _).le
  mk_B := f.mk_B
  prefixes := f.prefixes
  rich := f.rich
  anchors := f.anchors
  mk_anchors := mk_anchors_le f
  approach := fun _ h ↦ h.2
  capture := capture f

/-- A family with small levels on ω₁ gives a system of layered tests. -/
def scheme (h : aleph 1 ≤ μ) (f : Family μ) : Layers.Scheme (aleph 1) μ :=
  Layers.Branches.scheme (input h f)

assert_standard_axioms scheme

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_016

-- Source: TopologyByExample.Cardinals.Qualitative
section _Consolidated_017

/-!
# Qualitative consequences of cardinal computations

The inequalities here connect bounds on cardinal functions to properties
of spaces, including the equality case of the power-set bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.Cardinals

variable {X : Type u}

theorem power_le_of_eq (h : #X = 2 ^ (𝔠 : Cardinal.{u})) : #X ≤ 2 ^ (𝔠 : Cardinal.{u}) := h.le

theorem power_le_of_lt (h : #X < 2 ^ (𝔠 : Cardinal.{u})) : #X ≤ 2 ^ (𝔠 : Cardinal.{u}) := h.le

theorem power_not_lt_of_eq (h : #X = 2 ^ (𝔠 : Cardinal.{u})) :
    ¬ #X < 2 ^ (𝔠 : Cardinal.{u}) := h.ge.not_gt

theorem power_eq_of_le_not_lt (h : #X ≤ 2 ^ (𝔠 : Cardinal.{u}))
    (hn : ¬ #X < 2 ^ (𝔠 : Cardinal.{u})) : #X = 2 ^ (𝔠 : Cardinal.{u}) :=
  h.antisymm (le_of_not_gt hn)

/-- Lift CH from the universe of the catalogue axioms. -/
theorem continuum_eq_aleph_one_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    (𝔠 : Cardinal.{u}) = ℵ₁ := by
  simpa using congrArg Cardinal.lift.{u, 0} ch

/-- Lift the strict inequality given by the failure of CH. -/
theorem aleph_one_lt_continuum_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    (ℵ₁ : Cardinal.{u}) < 𝔠 := by
  have hl : (ℵ₁ : Cardinal.{0}) < 𝔠 := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h)
  simpa using Cardinal.lift_lt.{0, u}.mpr hl

theorem mk_eq_continuum_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = ℵ₁) : #X = 𝔠 :=
  h.trans (continuum_eq_aleph_one_of_ch ch).symm

theorem mk_eq_aleph_one_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = 𝔠) : #X = ℵ₁ :=
  h.trans (continuum_eq_aleph_one_of_ch ch)

theorem mk_lt_continuum_of_not_ch (hc : ¬ (𝔠 : Cardinal.{0}) = ℵ₁)
    (h : #X = ℵ₁) : #X < 𝔠 :=
  h.trans_lt (aleph_one_lt_continuum_of_not_ch hc)

variable [TopologicalSpace X]

theorem countablePiWeight_of_separable [SeparableSpace X] [CountablePiCharacter X] :
    CountablePiWeight X := by
  rw [← piWeight_eq_aleph0_iff, piWeight_eq_max_density_piCharacter,
    density_eq_aleph0_iff.mpr inferInstance, piCharacter_eq_aleph0_iff.mpr inferInstance,
    max_self]

theorem gdelta_points_of_hereditarilyLindelof [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  pseudocharacter_eq_aleph0_iff.mp
    (le_antisymm ((pseudocharacter_le_hereditaryLindelof X).trans_eq
      (hereditaryLindelof_countable_iff.mpr inferInstance)) (aleph0_le_pseudocharacter X))

theorem mk_le_continuum_of_smallDensity [T2Space X] [FirstCountableTopology X]
    (hd : density X ≤ (𝔠 : Cardinal.{u})) : #X ≤ (𝔠 : Cardinal.{u}) :=
  (mk_le_card X).trans (card_le_continuum_of_density_le_continuum_of_character_le_aleph0 hd
    (character_eq_aleph0_iff.mpr inferInstance).le)

theorem density_le_continuum_of_smallWeight [WeightAtMostContinuum X] :
    density X ≤ (𝔠 : Cardinal.{u}) :=
  (density_le_weight X).trans (weight_le_continuum_iff.mpr inferInstance)

end TopologyByExample.Cardinals

end

end _Consolidated_017

-- Source: TopologyByExample.Cardinals.RankedCubeWitness
section _Consolidated_018

/-!
# Singular character strictly below density

The ranked cube has small cellularity and Lindelöf degree. By adding two
summands we can vary these independently below the character. At the first
limit beth this gives eleven unconditional profiles, and nine more when
the continuum is large.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.RankedCube

/-- The ranked cube can have singular character and strictly larger density
even when the space is Lindelöf with countable cellularity. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, ℵ₀, κ, Order.succ κ] := by
  obtain ⟨s⟩ := exists_scheme hκ h
  have hL := (lindelofDegree_eq_aleph0_iff (X := Point s)).mpr (lindelof s)
  refine ⟨Point s, inferInstance, infinite s hκ, inferInstance, ?_⟩
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_eq s, density_eq s hκ, weight_eq s hκ, hL,
    character_eq s hκ, card_eq s hκ]

/-- Vary the cellularity and Lindelöf degree independently by taking sums. -/
theorem exists_sum {κ μ ν : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : κ < κ ^ ℵ₀)
    (hμ : ℵ₀ ≤ μ) (hν : ℵ₀ ≤ ν) (hm : μ ≤ κ) (hn : ν ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![μ, Order.succ κ, Order.succ κ, ν, κ, Order.succ κ] := by
  obtain ⟨X, t, hi, ht, hv⟩ := exists_vec hκ h
  have hf : classicSixVec (FortCard μ) = ![μ, μ, μ, ℵ₀, μ, μ] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hμ, FortCard.density_eq hμ,
      FortCard.weight_eq hμ, FortCard.lindelofDegree_eq, FortCard.character_eq hμ,
      FortCard.card_eq hμ]
  have : T2Space (FinalSegCantor ν hν) := FinalSegCantor.t2Space hν
  refine ⟨(X ⊕ FortCard μ) ⊕ FinalSegCantor ν hν, inferInstance, inferInstance,
    inferInstance, ?_⟩
  ext i
  rw [classicSixVec_sum, classicSixVec_sum, hv, hf, classicSixVec_finalSegCantor hν]
  have hm' := hm.trans (Order.le_succ κ)
  have hn' := Order.succ_le_succ hn
  fin_cases i <;> simp [max_eq_right hμ, max_eq_left hμ, max_eq_right hν,
    max_eq_left hm', max_eq_left hn', max_eq_left hm, max_eq_left hn]

private noncomputable def chain (a b c : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => a
  | 2 => b
  | 3 => c
  | n + 4 => singSuccChain (n + 3)

private theorem chain_strict {a b c : Cardinal.{0}} (ha : ℵ₀ < a) (hb : a < b)
    (hc : b < c) (hd : c < bethOmega) : StrictMono (chain a b c) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | _ | _ | n)
  · exact ha
  · exact hb
  · exact hc
  · exact hd
  · exact singSuccChain_strictMono (Nat.lt_succ_self (n + 3))

/-- Rank of a sum with three intermediate cardinal levels below the character. -/
def sumRank (p : ℕ) (ij : Fin 4 × Fin 4) :=
  denseRankNat8 ![0, p, ij.1.val, 5, 5, ij.2.val, 4, 5]

private theorem rank_realised {a b c : Cardinal.{0}} {p : ℕ}
    (hg : StrictMono (chain a b c)) (hp : chain a b c p = 𝔠) (ij : Fin 4 × Fin 4) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = sumRank p ij := by
  have lo (i : Fin 4) : ℵ₀ ≤ chain a b c i.val := hg.monotone (Nat.zero_le _)
  have hi (i : Fin 4) : chain a b c i.val ≤ bethOmega := hg.monotone i.isLt.le
  obtain ⟨X, t, hinf, ht, hv⟩ := exists_sum aleph0_le_bethOmega bethOmega_lt_pow_aleph0
    (lo ij.1) (lo ij.2) (hi ij.1) (hi ij.2)
  refine ⟨X, t, hinf, ht, ?_⟩
  have h8 : classicEightVec X = fun i ↦
      chain a b c ((![0, p, ij.1.val, 5, 5, ij.2.val, 4, 5] : Fin 8 → ℕ) i) := by
    ext i
    fin_cases i
    · rfl
    · exact hp.symm
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono hg]
  rfl

/-- Eleven singular-character profiles with no rank between ℵ₀ and the continuum. -/
def ranks : List Rank8 :=
  [(0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 0), (2, 1), (2, 2),
    (2, 3), (3, 2)].map (sumRank 1)

/-- All eleven profiles in the former singular-character group occur in ZFC. -/
theorem ranks_realised {r : Rank8} (hr : r ∈ ranks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
  exact rank_realised (p := 1) (chain_strict (bethSeq_strictMono (by decide : 0 < 1))
    (bethSeq_strictMono (by decide : 1 < 2)) (bethSeq_strictMono (by decide : 2 < 3))
    (bethSeq_lt_bethOmega 3)) two_power_aleph0 ij

/-- One or two distinct ranks between ℵ₀ and the continuum. -/
def gaps : List Rank8 :=
  [(0, 1), (1, 0), (1, 1), (1, 2), (1, 3), (2, 1), (3, 1)].map (sumRank 2) ++
    [(1, 2), (2, 1)].map (sumRank 3)

/-- The nine profiles with a gap occur when the continuum is large. -/
theorem gaps_realised (h : aleph 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hg := condChain_strictMono h
  rcases List.mem_append.mp hr with hr | hr
  · obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
    exact rank_realised (p := 2) (chain_strict (hg (by decide : 0 < 1)) (hg (by decide : 1 < 7))
      (hg (by decide : 7 < 8)) (bethSeq_lt_bethOmega 2)) condChain_seven ij
  · obtain ⟨ij, _, rfl⟩ := List.mem_map.mp hr
    exact rank_realised (p := 3) (chain_strict (hg (by decide : 0 < 1)) (hg (by decide : 1 < 2))
      (hg (by decide : 2 < 7)) (bethSeq_lt_bethOmega 1)) condChain_seven ij

assert_standard_axioms exists_scheme
assert_standard_axioms exists_sum
assert_standard_axioms ranks_realised
assert_standard_axioms gaps_realised

end TopologyByExample.Cardinals.RankedCube

end

end _Consolidated_018

-- Source: TopologyByExample.Cardinals.CoreCoverage
section _Consolidated_019

/-!
# Accounting for all Classic Six profiles allowed by GCH

All but one of the profiles allowed by GCH have witnesses in ZFC. One
first-countable space with the remaining profile suffices for equality
under GCH. That profile is realised under GCH by
`TopologyByExample.Cardinals.Coverage.smallDegree_of_gch`, so no further
hypothesis beyond GCH is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- The existence question for one profile of an infinite Hausdorff space. -/
def Realised (r : Rank8) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
    denseRank8 (classicEightVec X) = r

/-- The profile with countable cellularity, Lindelöf degree and character,
and with density, weight and size equal to the continuum. -/
def firstCountable : Rank8 := ⟨0, 1, 0, 1, 1, 0, 0, 1⟩

/-- The finite-label refinement of the reals has this profile in ZFC. -/
theorem firstCountable_realised : Realised firstCountable := by
  obtain ⟨X, t, hi, ht, hv⟩ := BernsteinLabels.exists_vec
  refine ⟨X, t, hi, ht, ?_⟩
  have he : classicEightVec X = fun i ↦
      bethChain ((![0, 1, 0, 1, 1, 0, 0, 1] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · rfl
    · exact bethChain_one.symm
    · exact congrFun hv 0
    · exact (congrFun hv 1).trans bethChain_one.symm
    · exact (congrFun hv 2).trans bethChain_one.symm
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact (congrFun hv 5).trans bethChain_one.symm
  rw [he, denseRank8_comp_strictMono bethChain_strictMono]
  decide

/-- The order with more than continuum many isolated points and L = 𝔠. -/
def high : Rank8 := ⟨0, 1, 2, 2, 2, 1, 0, 2⟩

/-- First countable with c = L = 𝔠 and d = w = |X| strictly larger. -/
def smallDegree : Rank8 := ⟨0, 1, 1, 2, 2, 1, 0, 2⟩

/-- A single system of countable neighbourhoods suffices under CH. -/
theorem smallDegree_realised (h : (𝔠 : Cardinal.{0}) = aleph 1)
    (h₁ : ExistsBucketD1Witness) : Realised smallDegree := by
  obtain ⟨W⟩ := h₁
  refine ⟨BucketD1Space W, inferInstance, inferInstance, inferInstance, ?_⟩
  have hv := classicSixVec_bucketD1 h W
  let f : ℕ → Cardinal.{0} := fun i ↦ aleph i
  have hf : StrictMono f := fun _ _ hlt ↦ aleph_lt_aleph.mpr (by exact_mod_cast hlt)
  have he : classicEightVec (BucketD1Space W) =
      fun i ↦ f ((![0, 1, 1, 2, 2, 1, 0, 2] : Fin 8 → ℕ) i) := by
    funext i
    fin_cases i
    · exact aleph_zero.symm
    · exact h.trans (by simp [f])
    · exact (congrFun hv 0).trans (by simp [f])
    · exact (congrFun hv 1).trans (by simp [f])
    · exact (congrFun hv 2).trans (by simp [f])
    · exact (congrFun hv 3).trans (by simp [f])
    · exact (congrFun hv 4).trans (by simp [f])
    · exact (congrFun hv 5).trans (by simp [f])
  rw [he, denseRank8_comp_strictMono hf]
  rfl

/-- Witnesses beyond the original 277 unconditional sums. -/
def newRanks := BranchCube.apexRank :: branchFortRank :: firstCountable :: high ::
  walkRank :: (RankedCube.ranks ++ IndependentCube.ranks ++ bucketBRanksLit)

/-- Profiles with unconditional witnesses. -/
def zfc : List Rank8 := zfcWitnessRanks ++ newRanks

/-- The whole list, including the remaining first-countable profile. -/
def core := zfc ++ [smallDegree]

private def extras := newRanks ++ [smallDegree]

private theorem checks :
    (extras.map Rank8.key).Nodup ∧
    (zfcWitnessRanks.all fun r ↦ !(extras.map Rank8.key).contains r.key) = true ∧
    (extras.all fun r ↦ r.isDense && r.isZfcCore && r.isGchRule) = true := by
  decide +kernel

private theorem split_core : core = zfcWitnessRanks ++ extras := by
  simp only [core, zfc, extras, List.append_assoc]

theorem core_nodup : core.Nodup := by
  rw [split_core]
  refine List.nodup_append.mpr
    ⟨zfcWitnessRanks_nodup, List.Nodup.of_map _ checks.1, ?_⟩
  intro x hx y hy e
  subst y
  have hn := List.all_eq_true.mp checks.2.1 x hx
  have hmem := List.mem_map_of_mem (f := Rank8.key) hy
  simp [hmem] at hn

private theorem valid {r : Rank8} (hr : r ∈ core) :
    r ∈ zfcCandidates ∧ r.isGchRule = true := by
  rw [split_core, List.mem_append] at hr
  rcases hr with h | h
  · obtain ⟨X, t, hi, ht, rfl⟩ := zfcWitnessRanks_realised h
    exact ⟨denseRank8_mem_zfcCandidates X,
      List.all_eq_true.mp zfcWitnessRanks_summary.2.2 _ h⟩
  · have ha := List.all_eq_true.mp checks.2.2 r h
    simp only [Bool.and_eq_true] at ha
    exact ⟨mem_zfcCandidates_of_valid r ha.1.1 ha.1.2, ha.2⟩

theorem zfc_length : zfc.length = 303 := by
  rw [zfc, List.length_append, zfcWitnessRanks_length]
  rfl

theorem core_length : core.length = 304 := by
  rw [core, List.length_append, zfc_length]
  rfl

/-- In ZFC the two parts partition the candidate list exactly, independently of
the set-theoretic hypotheses that produce their witnesses. -/
theorem core_perm : core.Perm gchCandidates := by
  have hsub : core ⊆ gchCandidates := by
    intro r hr
    exact List.mem_filter.mpr (valid hr)
  exact (List.subperm_of_subset core_nodup hsub).perm_of_length_le
    (by rw [core_length, gchCandidates_length])

theorem zfc_nodup : zfc.Nodup := (List.nodup_append.mp core_nodup).1

theorem zfc_isGchRule {r : Rank8} (hr : r ∈ zfc) : r.isGchRule = true :=
  (valid (List.mem_append_left _ hr)).2

theorem zfc_isChRule {r : Rank8} (hr : r ∈ zfc) : r.isChRule = true := by
  have hvalid := zfc_isGchRule hr
  simp only [Bool.and_eq_true, Rank8.isGchRule, Rank8.isChRule] at hvalid ⊢
  exact hvalid.1.1.1.1.1.1

theorem zfc_realised {r : Rank8} (hr : r ∈ zfc) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfcWitnessRanks_realised hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact BranchCube.apexRank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact branchFortRank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact firstCountable_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact NodeTree.rank_realised
  rcases List.mem_cons.mp hr with rfl | hr
  · exact walkRank_realised
  rcases List.mem_append.mp hr with hr | hr
  · exact (List.mem_append.mp hr).elim RankedCube.ranks_realised IndependentCube.ranks_realised
  exact markedRanks_realised hr

theorem core_realised (h : Realised smallDegree) {r : Rank8} (hr : r ∈ core) :
    Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact zfc_realised hr
  rwa [List.mem_singleton.mp hr]

/-- Exact classification under GCH when the last profile is realised. -/
theorem realised_iff (h : GCH.{0}) (h₁ : Realised smallDegree) {r : Rank8} :
    Realised r ↔ r ∈ gchCandidates := by
  constructor
  · rintro ⟨X, t, hi, hT, rfl⟩
    exact denseRank8_mem_gchCandidates X h
  · exact fun hr ↦ core_realised h₁ (core_perm.mem_iff.mpr hr)

theorem zfc_lower : 303 ≤ realisedRows.ncard := by
  rw [← zfc_length]
  exact length_le_realisedRows_ncard zfc zfc_nodup (fun _ hr ↦ zfc_realised hr)

/-- Even without GCH the last profile would give a 304th example. -/
theorem core_lower (h : Realised smallDegree) : 304 ≤ realisedRows.ncard := by
  rw [← core_length]
  exact length_le_realisedRows_ncard core core_nodup (fun _ ↦ core_realised h)

/-- If the remaining profile is impossible, the other 303 exhaust the GCH list. -/
theorem exact_of_missing (h : GCH.{0}) (hm : ¬ Realised smallDegree) :
    realisedRows.ncard = 303 := by
  have hcover (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X] :
      denseRank8 (classicEightVec X) ∈ zfc := by
    have hmemb := core_perm.mem_iff.mpr (denseRank8_mem_gchCandidates X h)
    rcases List.mem_append.mp hmemb with hr | hr
    · exact hr
    exact (hm ⟨X, inferInstance, inferInstance, inferInstance, List.mem_singleton.mp hr⟩).elim
  refine le_antisymm ?_ zfc_lower
  calc
    realisedRows.ncard ≤ ((zfc.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard (realisedRows_subset_list zfc hcover) (Finset.finite_toSet _)
    _ = (zfc.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (zfc.map Rank8.row).length := List.toFinset_card_le _
    _ = 303 := by rw [List.length_map, zfc_length]

/-- The exact GCH count reduces to one first-countable space. -/
theorem core_exact (h : GCH.{0}) : realisedRows.ncard = 304 ↔ Realised smallDegree := by
  constructor
  · intro he
    by_contra hn
    exact absurd (he.symm.trans (exact_of_missing h hn)) (by decide)
  exact fun hr ↦ le_antisymm (realisedRows_ncard_le_gch h) (core_lower hr)

assert_standard_axioms core_perm
assert_standard_axioms realised_iff
assert_standard_axioms zfc_lower
assert_standard_axioms firstCountable_realised
assert_standard_axioms smallDegree_realised
assert_standard_axioms exact_of_missing
assert_standard_axioms core_exact

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_019

-- Source: TopologyByExample.Cardinals.BelowContinuum
section _Consolidated_020

/-!
# All 384 weak orders strictly below the continuum

Retain the countable benchmark but drop the position of the continuum.
The Hasse inequalities and w ≤ max (|X|, χ) are then complete under the
large-continuum hypothesis. In fact one can put all six values strictly
below the continuum at the same time. The construction only takes six
summands and works uniformly with repeated levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- Append the continuum as the unique largest level. -/
def below (s : Rank6) := s.insertShared (s.maxVal + 1)

/-- Supply the density by a final-segment space, or a countable space at
level zero. The other five summands control c, L, χ, min(w, |X|) and |X|. -/
def recipe (s : Rank6) : GapSum.Recipe :=
  (if s.d = 0 then .beth (.disc 0) else .tail (Fin.ofNat 6 (s.d - 1)),
   .adSub (Fin.ofNat 8 s.c),
   [.niem (Fin.ofNat 8 s.L), .cdcube (Fin.ofNat 8 s.chi),
    .sorg (Fin.ofNat 8 (min s.w s.card)), .sub (Fin.ofNat 8 s.card)])

/-- All the ranks computed from the uniform recipe agree with the prescribed ones. -/
theorem recipe_check :
    dense6List.all (fun s ↦ decide (GapSum.rank (recipe s) = below s)) = true := by
  decide +kernel

/-- Every weak order on the six functions with the countable benchmark
from the list is realised strictly below a sufficiently large continuum. -/
theorem below_realised (h : aleph 6 < (𝔠 : Cardinal.{0}))
    {s : Rank6} (hs : s ∈ dense6List) : Realised (below s) := by
  have he := of_decide_eq_true (List.all_eq_true.mp recipe_check s hs)
  rw [← he]
  exact GapSum.rank_realised h _

/-- The Hasse constraints and the weight bound are necessary and sufficient
for a densely numbered order strictly below the continuum. -/
theorem below_iff (h : aleph 6 < (𝔠 : Cardinal.{0}))
    (s : Rank6) (hs : s.isDense = true) :
    Realised (below s) ↔
      s.c ≤ s.d ∧ s.d ≤ s.w ∧ s.L ≤ s.w ∧ s.chi ≤ s.w ∧ s.d ≤ s.card ∧
        s.L ≤ s.card ∧ s.w ≤ max s.card s.chi := by
  constructor
  · rintro ⟨X, t, hi, ht, he⟩
    have hv := denseRank8_isZfcCore X
    rw [he] at hv
    simp only [below, Rank6.insertShared, Rank8.isZfcCore, Bool.and_eq_true] at hv
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨_, hcd⟩, hdw⟩, hlw⟩, hcw⟩, hdx⟩, hlx⟩, hw⟩,
      _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hv
    exact ⟨of_decide_eq_true hcd, of_decide_eq_true hdw, of_decide_eq_true hlw,
      of_decide_eq_true hcw, of_decide_eq_true hdx, of_decide_eq_true hlx, of_decide_eq_true hw⟩
  · rintro ⟨hcd, hdw, hlw, hcw, hdx, hlx, hw⟩
    have hlt (i : ℕ) (hi : i ∈ s.toList) : i < 7 := by
      have ha := List.all_eq_true.mp hs i hi
      simp only [Bool.and_eq_true] at ha
      exact of_decide_eq_true ha.1
    apply below_realised h
    exact mem_dense6List_of_valid s (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) (hlt _ (by simp [Rank6.toList]))
      (hlt _ (by simp [Rank6.toList])) hcd hdx hlx hdw hlw hcw hw hs

assert_standard_axioms below_realised
assert_standard_axioms below_iff

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_020

-- Source: TopologyByExample.Cardinals.JointConsistency
section _Consolidated_021

/-!
# A single model for all the hypotheses in the GCH classification

Start with both first-countable witnesses and GCH. Add three higher
Souslin trees in descending order, preserving the two witnesses at every
step. The final countable transitive model satisfies the conjunction
of the four closed sentences.

The consistency certificate concerns this conjunction. The classification
of the 304 profiles is a Lean consequence of the four hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The four hypotheses hold in one countable transitive model of ZFC. -/
theorem exists_ctm_gch_higherSouslinTrees123_bucketD :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsHigherSouslinTrees123In M.carrier ∧
      ExistsBucketD1WitnessIn M.carrier ∧ ExistsBucketD2WitnessIn M.carrier := by
  obtain ⟨M, hg, hd⟩ := exists_ctm_gch_bucketD.{u}
  have hpres : PreservedByHigherSouslin fun N : CTM.{u} ↦
      ExistsBucketD1WitnessIn N.carrier ∧ ExistsBucketD2WitnessIn N.carrier := by
    intro N hGCH κ hκM hκReg hω G P hG hD
    exact higherSouslinPoset_preserves_bucketD N hGCH hκM hκReg hω hG hD.1 hD.2
  exact hpres.add_trees123 M hg hd

/-- One closed sentence expressing the joint hypotheses. -/
def gchHigherSouslinBucketDSentence : ZFFormula :=
  gchSentence.and (existsHigherSouslinTrees123Sentence.and
    (existsBucketD1Sentence.and existsBucketD2Sentence))

theorem isSentence_gchHigherSouslinBucketDSentence :
    gchHigherSouslinBucketDSentence.IsSentence := rfl

/-- Interpretation of the joint sentence inside a transitive model. -/
theorem satisfies_gchHigherSouslinBucketDSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M gchHigherSouslinBucketDSentence ↔
      GCHIn M ∧ ExistsHigherSouslinTrees123In M ∧
        ExistsBucketD1WitnessIn M ∧ ExistsBucketD2WitnessIn M := by
  simp only [gchHigherSouslinBucketDSentence, Satisfies, Realize]
  exact and_congr satisfies_gchSentence_iff
    (and_congr satisfies_existsHigherSouslinTrees123Sentence_iff
      (and_congr (satisfies_existsBucketD1Sentence_iff M)
        (satisfies_existsBucketD2Sentence_iff M)))

/-- A simultaneous realisation of all four closed sentences. -/
theorem exists_ctm_satisfies_gchHigherSouslinBucketDSentence :
    ∃ M : CTM.{u}, Satisfies M.carrier gchHigherSouslinBucketDSentence := by
  obtain ⟨M, h⟩ := exists_ctm_gch_higherSouslinTrees123_bucketD.{u}
  exact ⟨M, satisfies_gchHigherSouslinBucketDSentence_iff.mpr h⟩

/-- The ZFC calculus does not refute the conjunction of the four hypotheses. -/
theorem not_provable_not_gchHigherSouslinBucketDSentence :
    ¬ Provable zfcTheory (.not gchHigherSouslinBucketDSentence) :=
  not_provable_not_of_exists_ctm exists_ctm_satisfies_gchHigherSouslinBucketDSentence.{0}

assert_standard_axioms not_provable_not_gchHigherSouslinBucketDSentence
assert_standard_axioms exists_ctm_gch_higherSouslinTrees123_bucketD
assert_standard_axioms exists_ctm_satisfies_gchHigherSouslinBucketDSentence

end TopologyByExample.Forcing

namespace TopologyByExample.Cardinals

open TopologyByExample.Forcing

/-- In the ambient universe the joint sentence expresses exactly the four
hypotheses used in the original constructions. -/
theorem satisfies_gchHigherSouslinBucketDSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) gchHigherSouslinBucketDSentence ↔
      GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness :=
  satisfies_gchHigherSouslinBucketDSentence_iff.trans
    (and_congr gchIn_univ_iff (and_congr existsHigherSouslinTrees123In_univ_iff
      (and_congr existsBucketD1WitnessIn_univ_iff existsBucketD2WitnessIn_univ_iff)))

/-- Joint consistency of GCH, the three higher Souslin trees and both
first-countable witnesses. -/
def gchAndHigherSouslinTrees123AndBucketDConsistentWithZFC :
    ConsistentWithZFC (GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧
      ExistsBucketD1Witness ∧ ExistsBucketD2Witness) where
  sentence := gchHigherSouslinBucketDSentence
  isSentence := isSentence_gchHigherSouslinBucketDSentence
  faithful := satisfies_gchHigherSouslinBucketDSentence_univ_iff
  model := exists_ctm_satisfies_gchHigherSouslinBucketDSentence.{0}

/-- Only the first of the two base systems is required to reach the GCH bound. -/
theorem Coverage.exact_of_base_system (hg : GCH.{0}) (h₁ : ExistsBucketD1Witness) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Coverage.Realised r ↔ r ∈ gchCandidates := by
  have hw := Coverage.smallDegree_realised (ch_of_gch hg) h₁
  exact ⟨(Coverage.core_exact hg).mpr hw, fun _ ↦ Coverage.realised_iff hg hw⟩

/-- The joint hypotheses give precisely the 304 profiles on the GCH list. -/
theorem Coverage.joint_exact
    (h : GCH.{0} ∧ ExistsHigherSouslinTrees123 ∧ ExistsBucketD1Witness ∧ ExistsBucketD2Witness) :
    realisedRows.ncard = 304 ∧ ∀ r : Rank8, Coverage.Realised r ↔ r ∈ gchCandidates := by
  exact Coverage.exact_of_base_system h.1 h.2.2.1

assert_standard_axioms Coverage.exact_of_base_system
assert_standard_axioms gchAndHigherSouslinTrees123AndBucketDConsistentWithZFC
assert_standard_axioms Coverage.joint_exact

end TopologyByExample.Cardinals

end

end _Consolidated_021
