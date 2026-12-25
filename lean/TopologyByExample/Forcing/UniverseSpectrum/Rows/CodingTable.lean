/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingBorel
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingCanjar
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingCohen
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingHechler
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingNarrow
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingPartition
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingSlaloms
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CodingSplitting

/-!
# Fourteen patterns with uncountable Q-sets

Each pattern admits either tree entry. Three first use Cohen preparation,
the others apply a coding recipe directly over GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

/-- Both choices of Souslin's hypothesis with an uncountable Q-set. -/
@[expose] def BothCodes (x : Pattern) : Prop :=
  ∀ sh, UniformlyPresented.{u} (x.coding sh)

/-- The fourteen coding patterns in the thirteen-property table. -/
@[expose] def codingPatterns : List Pattern :=
  [largeB false true false, largeB false false true, splitBD false true true,
   splitBD false false true, largeB true true false, largeB true false true,
   splitBD true true true, splitBD true true false, splitBD true false true,
   splitBD true false false, smallD true false, smallD true true, smallD false false,
   smallD false true]

/-- Twenty-eight coding assignments. Each witnessing poset works for every generic. -/
theorem bothCodes_of_mem : ∀ x ∈ codingPatterns, x.BothCodes.{u} := by
  simp only [codingPatterns, List.forall_mem_cons]
  exact ⟨fun sh ↦ (codes_tower sh).uniform, fun sh ↦ (codes_borel_tower sh).uniform,
    fun sh ↦ AfterCohen.uniform (codes_canjar sh), fun sh ↦ (codes_splitting false sh).uniform,
    fun sh ↦ (codes_hechler sh).uniform, fun sh ↦ (codes_borel_measured sh).uniform,
    fun sh ↦ AfterCohen.uniform (codes_narrow sh),
    fun sh ↦ AfterCohen.uniform (codes_cohen sh),
    fun sh ↦ (codes_splitting true sh).uniform, fun sh ↦ (codes_slaloms sh).uniform,
    fun sh ↦ (codes_smallD true false sh).uniform,
    fun sh ↦ (codes_smallD true true sh).uniform,
    fun sh ↦ (codes_smallD false false sh).uniform,
    fun sh ↦ (codes_smallD false true sh).uniform, by simp⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
