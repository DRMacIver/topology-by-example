/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchStatement
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# A model statement for the family of rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open ThinBranch

variable (T : Set ZFSet.{0}) (w C I D W F R S : ZFSet.{0})

/-- Each ordinal below the given ordinal injects into the predecessor cardinal. -/
def Below : Prop := ZFSet.IsOrdinal I ∧ ∀ i ∈ I, HasInjectionIn T i C

/-- The successor cardinal over the model. -/
def Next : Prop := Below T C I ∧ ¬ HasInjectionIn T I C

/-- Unbounded rows. -/
def High : Prop :=
  ∀ d ∈ D, ∀ i ∈ I, ∃ j ∈ I, i ∈ j ∧ ZFSet.pair d j ∈ W

/-- Different rows have bounded intersection. -/
def Apart : Prop :=
  ∀ d ∈ D, ∀ e ∈ D, d ≠ e → ∃ a ∈ I, ∀ i ∈ I,
    ZFSet.pair d i ∈ W → ZFSet.pair e i ∈ W → i ∈ a

/-- A relation with countable sections. -/
def Small : Prop :=
  ∀ d ∈ D, ∃ S ∈ T, S ⊆ I ∧ HasInjectionIn T S w ∧
    ∀ i ∈ I, ZFSet.pair d i ∈ F → i ∈ S

/-- The rectangle contains all tests assigned to its rows. -/
def Contains : Prop :=
  ∀ d ∈ R, ∀ i ∈ I, ZFSet.pair d i ∈ F → i ∈ S

/-- Every row resembles a cut of a representative. -/
def Same : Prop :=
  ∀ d ∈ D, ∃ e ∈ R, ∃ a ∈ I, ∀ i ∈ S,
    ZFSet.pair d i ∈ W ↔ ZFSet.pair e i ∈ W ∧ i ∈ a

/-- Countable representatives are available for any test assignment. -/
def Capture : Prop :=
  ∀ F ∈ T, Small T w I D F → ∃ R ∈ T, R ⊆ D ∧ HasInjectionIn T R w ∧
    ∃ S ∈ T, S ⊆ I ∧ HasInjectionIn T S w ∧ Contains I F R S ∧ Same I D W R S

/-- A family of more than ℵ₂ rows on the second uncountable ordinal. -/
def Statement : Prop :=
  ∃ C ∈ T, ∃ I ∈ T, ∃ D ∈ T, ∃ W ∈ T, Next T w C ∧ Next T C I ∧
    ¬ HasInjectionIn T D I ∧ High I D W ∧ Apart I D W ∧ Capture T w I D W

end TopologyByExample.Forcing.TaggedRows
