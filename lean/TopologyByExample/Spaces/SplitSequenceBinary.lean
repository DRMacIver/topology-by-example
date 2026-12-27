/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceGraph
public import TopologyByExample.Spaces.SplitSequenceCantor

/-!
# Binary choices on a fixed sequence of rows

Two choices of level in each of countably many distinct rows
already give continuum many directions and hence a large closed
discrete set of limit points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space Function Cardinal

variable {X F : Type} [TopologicalSpace F] (x : ℕ ↪ X)

/-- Two possible levels above each index. -/
def binary (b : Bits) : Direction X :=
  Direction.graph x (fun i ↦ i + (b i).toNat) id injective_id fun _ ↦ Nat.le_add_right _ _

theorem binary_cell (b : Bits) (i : ℕ) : (x i, i + (b i).toNat) ∈ (binary x b).cells :=
  ⟨i, rfl⟩

theorem binary_injective : Injective (binary x) := by
  intro b c he
  funext i
  have hh : (x i, i + (c i).toNat) ∈ (binary x b).cells := he.symm ▸ binary_cell x c i
  have hn : i + (b i).toNat = i + (c i).toNat :=
    congrArg Prod.snd ((binary x b).row (binary_cell x b i) hh rfl)
  have hi := Nat.add_left_cancel hn
  cases hb : b i <;> cases hc : c i <;> simp [hb, hc] at hi ⊢

theorem directions_large [Infinite X] : 𝔠 ≤ #(Direction X) :=
  bits_size.ge.trans (mk_le_of_injective (binary_injective (Infinite.natEmbedding X)))

theorem directions_uncountable [Infinite X] : Uncountable (Direction X) :=
  Cardinal.aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_le directions_large)

variable (M : Data X F) [Infinite X]

theorem special_large : 𝔠 ≤ #M.special := by
  let f (d : Direction X) : M.special := ⟨limit d, M.limit_special d⟩
  have hf : Injective f := fun _ _ h ↦ M.limit_injective (congrArg Subtype.val h)
  exact directions_large.trans (mk_le_of_injective hf)

theorem cardinality (hx : #X ≤ 𝔠) (hf : #F ≤ 𝔠) : #M.Space = 𝔠 :=
  (M.upper hx hf).antisymm (directions_large.trans (mk_le_of_injective M.limit_injective))

theorem not_lindelof : ¬ LindelofSpace M.Space := by
  intro h
  have hc := M.special_closed.isLindelof.countable_of_isDiscrete M.special_discrete
  exact aleph0_lt_continuum.not_ge (M.special_large.trans (le_aleph0_iff_set_countable.mpr hc))

end TopologyByExample.SplitSequences.Data
