/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Horizontal

/-!
# Interpreting tree records

The table of guide records also stores the projection maps at the spare
index ω₁. A label denotes the marked region it generates, when there is
one. Otherwise it may denote any marked region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

/-- The system and a guide at every index, in one model. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] (Ω U : ZFSet.{u}) : Prop where
  /-- The record is internal. -/
  mem : U ∈ V
  /-- The tree stored in it passes all tests. -/
  system : Tall V Ω (apply U Ω)
  /-- The records below the height form a family of guides. -/
  guides : ∃ S B, Panel V Ω (apply U Ω) S B U

/-- The order interpreted by this record. -/
abbrev Data.poset (H : Data V Ω U) := H.system.poset

/-- An ordinary marked region, for use at the given index. -/
def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (Ω U η R : ZFSet.{u}) :=
  R ∈ regions V Ω (apply U Ω) ∧ Marks Ω (guideAt Ω U η) R

/-- If the label generates a marked region, use it. -/
def Means (V : Set ZFSet.{u}) [TransitiveModel V] (Ω U η c R : ZFSet.{u}) :=
  Valid V Ω U η R ∧ ∀ p ∈ regions V Ω (apply U Ω), Marks Ω (guideAt Ω U η) p →
    Horizontal Ω (apply U Ω) p c → R = p

namespace Data

variable (H : Data V Ω U)
include H

/-- The top works at all indices. -/
theorem top (hη : η ∈ Ω) : Valid V Ω U η (nodes Ω) := by
  obtain ⟨_, _, A⟩ := H.guides
  exact ⟨H.poset.one_mem_P, marks_top H.system.levels (A.family _ hη)⟩

/-- Marked regions admit intersections within each guide. -/
theorem inter (hη : η ∈ Ω) (hp : Valid V Ω U η p) (hq : Valid V Ω U η q) :
    Valid V Ω U η (p ∩ q) := by
  obtain ⟨_, _, A⟩ := H.guides
  exact marks_inter H.system.levels (A.family _ hη) hp.1 hq.1 hp.2 hq.2

/-- Every condition belongs to some guide. -/
theorem entry (hp : p ∈ H.poset.P) : ∃ η ∈ Ω, Valid V Ω U η p := by
  obtain ⟨_, _, A⟩ := H.guides
  obtain ⟨α, ha, k, hk, hl⟩ := exists_cone H.system.levels hp
  obtain ⟨η, hη, hh⟩ := A.covers _ ha _ hk
  exact ⟨_, hη, hp, marks_mono (marks_cone H.system.levels ha hk hh)
    ((le_order H.system.levels).mp hl).2.2⟩

/-- The interpretation of any label can be chosen in the model. -/
theorem means (hη : η ∈ Ω) (c : ZFSet.{u}) : ∃ R ∈ V, Means V Ω U η c R := by
  by_cases h : ∃ p, Valid V Ω U η p ∧ Horizontal Ω (apply U Ω) p c
  · obtain ⟨p, hp, hh⟩ := h
    exact ⟨_, trans H.poset.P_mem hp.1, hp, fun _ hq _ hh' ↦
      Horizontal.unique H.system.levels hp.1 hq hh hh'⟩
  exact ⟨_, H.poset.one_mem, H.top hη, fun p hp hm hh ↦ (h ⟨p, ⟨hp, hm⟩, hh⟩).elim⟩

end Data

open CaptureFormula

/-- Uniform requirement for marked regions. -/
def validTest : Requirement.{u} where
  test := fun V _ R U η _ ↦ Valid V (aleph1In V) U η R
  uniform := by
    unfold Valid
    uform [Formula.conditions, Formula.marked, Formula.guide, Term.value]

/-- Uniform requirement for a label and its region. -/
def meansTest : Requirement.{u} where
  test := fun V _ R U η c ↦ Means V (aleph1In V) U η c R
  uniform := by
    unfold Means Valid
    uform [Formula.conditions, Formula.marked, Formula.guide, Term.value, Formula.horizontal]

/-- Uniform requirement for a slice generating a given region. -/
def sliceTest : Requirement.{u} where
  test := fun V _ c U R _ ↦ Horizontal (aleph1In V) (apply U (aleph1In V)) R c
  uniform := by uform [Term.value, Formula.horizontal]


end TopologyByExample.Forcing.CaptureBranch
