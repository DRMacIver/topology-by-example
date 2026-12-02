/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodDowkerTopology
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Countable metrizable initial stages

Every proper closed ordinal initial segment of Good's space is countable,
clopen, and metrizable. These are actual subspaces of the constructed topology,
providing the ordinal data required for the later surface attachments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (level : OmegaOne → ℕ)

/-- The closed ordinal initial segment, with its induced constructed topology. -/
abbrev Initial (b : OmegaOne) := {a : Space G level // a ≤ ofOrdinal G level b}

instance countable_initial (b : OmegaOne) : Countable (Initial G level b) := by
  obtain ⟨c, hbc⟩ := exists_gt b
  let f : Initial G level b → Iio c := fun a ↦ ⟨a.val,
    (show (a.val : OmegaOne) ≤ b from a.property).trans_lt hbc⟩
  have hf : Function.Injective f := fun x y h ↦
    Subtype.ext (congrArg (fun z : Iio c ↦ z.val) h)
  exact hf.countable

/-- An initial segment embeds as a clopen subspace with the stated topology. -/
theorem isOpenEmbedding_initial (b : OmegaOne) :
    IsOpenEmbedding (Subtype.val : Initial G level b → Space G level) :=
  (isOpen_initial G level b).isOpenEmbedding_subtypeVal

instance (b : OmegaOne) : SecondCountableTopology (Initial G level b) := by
  let : Countable (Initial G level b) := countable_initial G level b
  let : FirstCountableTopology (Initial G level b) :=
    (isOpenEmbedding_initial G level b).isInducing.firstCountableTopology
  infer_instance

instance (b : OmegaOne) : MetrizableSpace (Initial G level b) := inferInstance

/-- Every point has a countable open neighbourhood. -/
theorem exists_countable_open_neighbourhood (a : Space G level) :
    ∃ U : Set (Space G level), U.Countable ∧ IsOpen U ∧ a ∈ U := by
  let U : Set (Space G level) := {x | x ≤ a}
  let : Countable U := countable_initial G level a
  exact ⟨U, to_countable _, isOpen_initial G level a, (show a ≤ a from le_rfl)⟩

end TopologyByExample.GoodDowker
