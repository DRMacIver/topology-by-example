/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Search.Basic
public import TopologyByExample.Forcing.Cohen.Homogeneity
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.PreservingCCC
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Random
import TopologyByExample.Forcing.AddOmegaOne.Bounds
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Cohen.Power
import TopologyByExample.Forcing.FSRandom.Model
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Random.CantorReals
import TopologyByExample.Forcing.RandomExtension.Model

/-!
# Search by changing covering and the power of the first uncountable cardinal

The ordinary recipe with a tree for the cell `cohenRandom` adds random reals over
Cohen reals. Suppress the Cohen constructor. A finite-support iteration of random
forcing still supplies the two signs needed to reach this cell. A further random step
changes covering, and the collapse changes only the power. The search below checks
the entire path without using the table of profiles.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

open Pattern

/-- Prepare CH, diamond and the power gap by adding subsets of `ω₁`. -/
def powerBase : Edge.{u} .initial :=
  ⟨.power, ⟨``builds_powerBase, "ℵ₃ subsets of ω₁ and a diamond sequence",
    "CH and the finite alephs", "countably closed, ℵ₂-cc under CH",
    [``hasInjectionIn_addOmega1Poset_of_gch_regular], [],
    ⟨[``addOmega1Poset], [``powerBase_of_ch], []⟩⟩, builds_powerBase⟩

/-- Use a recipe preserving ground trees over the prepared power gap. -/
def preserving {x : Pattern} (h : x.Preserving.{u}) (info : Entry) : Edge.{u} .power :=
  ⟨.raised x false, info, CTM.Builds.single h.next_of_powerBase⟩

/-- Cohen reals indexed by `ω₂`. The transpositions concern this step, not the composite. -/
def cohenStep : Edge.{u} .power :=
  preserving preserving_cohen ⟨``preserving_cohen, "Cohen reals",
    "alephs, binary Souslin trees, small splitting and bounding", "finite conditions, ccc",
    [``cohenPoset_dense_diff], [``Cohen.homogeneous],
    ⟨[``cohenPoset], [``cohenPoset_preserves_binarySouslinTree, ``cohenPoset_hasCCC], []⟩⟩

/-- Finite-support random iteration with the two bookkeeping tables. -/
def iteratedRandomStep : Edge.{u} .power :=
  preserving preserving_fsRandom ⟨``preserving_fsRandom,
    "random stages, their enumerations and bit labels",
    "alephs, binary Souslin trees, small splitting and bounding",
    "finite support to ω₂, ccc at every stage", [``hasInjectionIn_fsDomain_aleph2], [],
    ⟨[``exists_fsRandomBook_of_ch, ``exists_fsRandomEnumBook, ``exists_fsRndBitIdx],
      [``fsRandom_preserves_binarySouslinTree], [``fsIter_hasCCC]⟩⟩

/-- A second possible input to random forcing, this time with large bounding. -/
def hechlerStep : Edge.{u} .power :=
  preserving preserving_hechler ⟨``preserving_hechler,
    "Hechler reals and a ground splitting family", "alephs, binary Souslin trees and splitting",
    "finite support to ω₂, σ-centred iterands", [``hasInjectionIn_fsDomain_aleph2], [],
    ⟨[``Hechler.exists_book, ``Hechler.exists_eventuallySplits],
      [``fsIter_sigmaCentred_preserves_binarySouslinTree], [``fsIter_hasCCC]⟩⟩

/-- Lower the power of `ℵ₁` over a raised profile. -/
def collapse (x : Pattern) (sh : Bool) : Edge.{u} (.raised x sh) :=
  ⟨.endpoint (x.ordinary false sh), ⟨``Holds.collapse, "a collapse of the old power set of ω₁",
    "ω₁-sequences and the twelve other signs", "one collapse, no iteration limit", [], [],
    ⟨[``powerCollapsePoset], [``Holds.powerCollapse], []⟩⟩,
    CTM.Builds.single fun _ h ↦ Holds.collapse h.2 rfl h.1⟩

/-- Require both a tree and large covering. Only the bounding sign is passed to the new cell. -/
def randomStep (x : Pattern) (hc : x.covering) : Edge.{u} (.raised x false) :=
  ⟨.raised (randomResult x.bounding) false,
    ⟨``next_random, "ℵ₂ random reals over large covering",
      "a binary Souslin tree, the bounding sign, the continuum and the power gap",
      "one ccc forcing, no iteration limit", [``rnd_decide_bit_dense], [],
      ⟨[``randomAleph2], [``holds_random, ``next_random], []⟩⟩,
    CTM.Builds.single (next_random hc)⟩

/-- Try every available continuation of a raised profile. -/
def continuations (x : Pattern) : (sh : Bool) → List (Edge.{u} (.raised x sh))
  | true => [collapse x true]
  | false =>
    if hc : x.covering then [collapse x false, randomStep x hc] else [collapse x false]

/-- A small index independent of the full classification. -/
def randomIndex : Index.{u} where
  outgoing
    | .initial => [powerBase]
    | .power => [cohenStep, iteratedRandomStep, hechlerStep]
    | .raised x sh => continuations x sh
    | .prepared | .endpoint _ => []

/-- The requested profile is the one usually obtained by random forcing over Cohen reals. -/
def heldOut : UniverseProfile := cohenRandom.ordinary false false

/-- Query the index after deleting the Cohen constructor. -/
def reconstruct (n : ℕ) : List (Plan.{u} .initial) :=
  (randomIndex.hide ``preserving_cohen).find n .initial (signs heldOut)

/-- Three constructors do not reach the requested signs in this index. -/
theorem reconstruct_three : (reconstruct.{u} 3).isEmpty = true := by decide +kernel

/-- At four constructors the search finds exactly this alternative path. -/
theorem reconstruct_four :
    (reconstruct.{u} 4).map (fun p ↦ p.steps.map fun s ↦ s.2.declaration) =
      [[``builds_powerBase, ``preserving_fsRandom, ``next_random, ``Holds.collapse]] := by
  rfl

/-- Verification of all thirteen signs for every generic over every common ground. -/
theorem reconstructed : UniformlyPresented.{u} heldOut := by
  have h : heldOut ∈ (reconstruct.{u} 4).map Plan.profile := by decide +kernel
  exact (Index.sound (b := randomIndex.hide ``preserving_cohen) (n := 4) (s := .initial)
    (wanted := signs heldOut) h).1

end TopologyByExample.Forcing.UniverseProfile.Search
