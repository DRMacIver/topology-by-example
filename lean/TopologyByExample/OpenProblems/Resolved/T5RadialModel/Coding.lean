/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Uniform
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Full

/-!
# A sentence for the column dichotomy and a code for full ladder systems

The code records the ordinal labels and the ternary incidence table.
The same formula tests fullness in every intermediate model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel

open TreePoset StageChoice

/-- The column dichotomy is first order. -/
theorem uniform_dichotomy : Uniform.{u} fun V _ _ ↦ Dichotomy V := by
  unfold Dichotomy Bounded Tall Avoid Large
  udef

/-- A single sentence expresses the column dichotomy, including in the universe. -/
theorem dichotomy_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set ZFSet.{0}, ∀ [TransitiveModel V], Satisfies V φ ↔ Dichotomy V :=
  sentence uniform_dichotomy

/-- The requirements on a labelled table of ladders. -/
def Complete (V : Set ZFSet.{u}) [TransitiveModel V] (I g : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, ZFSet.IsOrdinal i) ∧
  (∀ i ∈ I, ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V,
    ZFSet.pair i (ZFSet.pair α x) ∈ g → x ∈ α) ∧
  (∀ i ∈ I, ∀ α ∈ aleph1In V, ∀ β ∈ aleph1In V, α ∈ β →
    Set.Finite {x | x ∈ aleph1In V ∧ ZFSet.pair i (ZFSet.pair α x) ∈ g ∧
      ZFSet.pair i (ZFSet.pair β x) ∉ g}) ∧
  ∀ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → Increasing (aleph1In V) R →
    ∃ i ∈ I, ∀ α ∈ aleph1In V, ∀ x ∈ aleph1In V,
      ZFSet.pair i (ZFSet.pair α x) ∈ g ↔ ZFSet.pair α x ∈ R

/-- A full family of ladders has the required code. -/
theorem Full.complete {V : Set ZFSet.{u}} [TransitiveModel V] {T : ENS.Ladder V}
    (h : Full T) : Complete V T.I T.graph :=
  ⟨T.ord, T.below, T.inc, h⟩

/-- Any code satisfying the tests decodes to a full family. -/
theorem Complete.decode {V : Set ZFSet.{u}} [TransitiveModel V] {I g : ZFSet.{u}}
    (h : Complete V I g) (hi : I ∈ V) (hg : g ∈ V) :
    ∃ T : ENS.Ladder V, T.I = I ∧ T.graph = g ∧ Full T :=
  ⟨⟨I, hi, h.1, g, hg, h.2.1, h.2.2.1⟩, rfl, rfl, h.2.2.2⟩

/-- The two arguments can occupy arbitrary positions. -/
theorem uniform_complete (i j : ℕ) : Uniform.{u} fun V _ ρ ↦ Complete V (ρ i) (ρ j) := by
  unfold Complete Increasing
  udef

end TopologyByExample.Forcing.Columns
