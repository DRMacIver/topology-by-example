/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScalePowers

/-!
# Pairs of complementary Michael families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

/-- Every range in the first family has a complementary range in the second. -/
def Family.Matched (A B : Family) :=
  ∀ f ∈ A.members, ∃ g ∈ B.members, range g = (range f)ᶜ

/-- An uncountable family with only countably many exceptions to
each prescribed bound along a free ultrafilter. -/
structure Fast where
  /-- The isolated enumerations. -/
  family : Family
  /-- They form an uncountable set. -/
  large : ¬family.members.Countable
  /-- Filter measuring growth. -/
  U : Ultrafilter ℕ
  /-- The filter contains the cofinite sets. -/
  free : (U : Filter ℕ) ≤ atTop
  /-- Countably many exceptions for each bound. -/
  fast : family.FastAlong U

/-- Two uncountable families, matched in both directions by complementation.
Their growth can be measured by different ultrafilters. -/
structure Pair where
  /-- First family. -/
  fst : Fast
  /-- Second family. -/
  snd : Fast
  /-- Every range in the first family has a complement in the second. -/
  forward : fst.family.Matched snd.family
  /-- Every range in the second family has a complement in the first. -/
  backward : snd.family.Matched fst.family

namespace Pair

variable (p : Pair)

/-- The same pair in the other order. -/
def swap : Pair := ⟨p.snd, p.fst, p.backward, p.forward⟩

/-- Michael's topology for the first member of the pair. -/
abbrev Space := p.fst.family.space

theorem chooses : Chooses p.fst.U p.Space := p.fst.fast.chooses p.fst.free

theorem lindelof : LindelofSpace p.Space := p.chooses.scheepers.lindelof

end Pair

end TopologyByExample.MichaelScale
