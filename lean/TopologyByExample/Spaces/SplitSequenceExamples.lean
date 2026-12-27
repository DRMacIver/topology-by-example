/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceMeta
public import TopologyByExample.Spaces.SplitSequenceDiscrete
public import TopologyByExample.Spaces.SplitSequenceContact
public import TopologyByExample.Spaces.SplitSequenceBasisFacts
public import TopologyByExample.Spaces.SplitSequenceLocal
public import TopologyByExample.Spaces.SplitSequenceImage
public import TopologyByExample.Spaces.SplitSequenceUnbounded
public import TopologyByExample.Spaces.SplitSequenceSeparable
public import TopologyByExample.Spaces.SplitSequenceScattered

/-!
# Split sequence fans with discrete or compact fibres

Both versions admit a closed discrete set of size continuum
on infinitely many rows. With at least continuum many rows,
both supply compact tests of countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Cardinal Set Space CompactTraceTests

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

theorem large_discrete [Infinite X] :
    ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D :=
  ⟨M.special, M.special_closed, M.special_discrete, M.special_large⟩

theorem not_weaklyLocallyCompact [Nonempty X] [Infinite F] [DiscreteTopology F] :
    ¬ WeaklyLocallyCompactSpace M.Space := by
  intro h
  have := M.local_iff.mp h
  have : Finite F := finite_of_compact_of_discrete
  exact _root_.not_finite F

theorem real_tests (hx : #X = 𝔠) : CompactTests M.Space := by
  obtain ⟨a⟩ : Nonempty (ℝ ↪ X) := mk_real.le.trans hx.ge
  exact M.tests a

theorem tags_large [Infinite X] : Uncountable (Tags X) := by
  apply aleph0_lt_mk_iff.mp
  rw [mk_congr (WithTopology.equiv (Direction X) ⊥)]
  exact aleph0_lt_continuum.trans_le directions_large

theorem tags_developable (X : Type) : Develop.Developable (Tags X) := Develop.metric

theorem bits_large : Uncountable Bits :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq bits_size.symm)

theorem natural_bound : #ℕ ≤ 𝔠 := mk_nat.le.trans aleph0_le_continuum

/-- Cantor fibres over the real rows. -/
def compactReal := cantor mk_real.le

/-- Cantor fibres over the natural rows. -/
def compactNat := cantor natural_bound

end TopologyByExample.SplitSequences.Data
