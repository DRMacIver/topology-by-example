/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalTipProfile
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Topology.Sequences

/-!
# Convergent sets and π-bases after adjoining a cocountable point

For a sequential Hausdorff space the open copy is sequentially closed, so no
infinite set converges to the added point. The original copy therefore decides
each α-property. Its π-base needs at most one additional member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

namespace CountableTip

variable {X : Type} [TopologicalSpace X]

/-- All five α-properties are preserved and reflected by the extension. -/
theorem alpha_iff [T2Space X] [SequentialSpace X] {k : Alpha.Kind} :
    Alpha.Space k (Space X) ↔ Alpha.Space k X := by
  refine ⟨fun _ ↦ Alpha.of_embedding old_embedding.isEmbedding, fun h ↦ ?_⟩
  constructor
  intro z s hs hp
  cases z with
  | some x => exact Alpha.amalgamate old_embedding h x s hs hp
  | none =>
    have hi := (hs 0).2.1.sdiff (finite_singleton tip)
    obtain ⟨u, -, hu, ht⟩ := Alpha.tendsto_of_infinite (x := tip) (A := s 0 \ {tip})
      (fun U hU ↦ ((hs 0).2.2 U hU).subset fun _ hz ↦ ⟨hz.1.1, hz.2⟩) hi
    have hm (n : ℕ) : u n ∈ range old := by
      by_contra hn
      exact (hu n).2 (compl_range_old ▸ (show u n ∈ (range old)ᶜ from hn))
    obtain ⟨x, hx⟩ := isSeqClosed_range_old hm ht
    exact (old_ne_tip x hx).elim

/-- First countability of the original Hausdorff space suffices for α₁. -/
theorem alphaOne [T2Space X] [FirstCountableTopology X] :
    Alpha.Space .one (Space X) :=
  alpha_iff.mpr Alpha.firstCountable

/-- A π-base of the original copy needs only the added singleton when it is open. -/
theorem piWeight [CountablePiWeight X] : CountablePiWeight (Space X) := by
  refine CountablePiWeight.extend old_embedding tip fun z ↦ ?_
  cases z with
  | none => exact Or.inl rfl
  | some x => exact Or.inr (mem_range_self x)

end CountableTip

namespace AntipodalTip

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.second_countable

/-- First countability on the antipodal quotient gives α₁ on the extension. -/
theorem alphaOne : Alpha.Space .one Space := CountableTip.alphaOne

/-- The countable basis on the quotient supplies a countable π-base. -/
theorem piWeight : CountablePiWeight Space := by
  have : CountablePiWeight AntipodalSequences.Space := CountablePiWeight.of_second
  exact CountableTip.piWeight

/-- The same π-base works at every point. -/
theorem piCharacter : CountablePiCharacter Space := by
  have := piWeight
  exact CountablePiWeight.character

end AntipodalTip

end TopologyByExample
