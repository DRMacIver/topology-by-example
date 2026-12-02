/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosSelectedStep

/-!
# The complete ordinal recursion for the Nyikos space

At zero the initial block is discrete. At every nonzero block the earlier
coherent history supplies the actual topology and old separation records used
by the simultaneous compact-piece choice. The family is defined by the actual
well-founded step, with its defining equation retained, and all topology,
separation and ladder invariants are proved by induction afterwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- The concrete recursive step, using the valid earlier topology whenever it is available. -/
def stageStep (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne)
    (h : ∀ b, b < a → StageDatum b) : StageDatum a := by
  classical
  exact if hg : ∀ b (hb : b < a), (h b hb).Good (fun c hc ↦ h c (hc.trans hb)) then
    if ha : 0 < a.toOrd.val then StageDatum.nextDatum h hg E G ha else StageDatum.initialDatum a
    else StageDatum.initialDatum a

/-- The actual recursively constructed family of topologies and fixed separation records. -/
def stageFamily (E : StripEnumeration) (G : GuessingLadderSystem) : ∀ a, StageDatum a :=
  WellFounded.fix wellFounded_lt (stageStep E G)

/-- The final family is tied to the concrete recursive attachment step. -/
theorem stageFamily_eq (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    stageFamily E G a = stageStep E G a (fun b _ ↦ stageFamily E G b) :=
  WellFounded.fix_eq _ _ _

/-- All stages of the actual recursive family satisfy the topology and source obligations. -/
theorem stageFamily_valid (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    (stageFamily E G a).Good (fun b _ ↦ stageFamily E G b) ∧
      (stageFamily E G a).Selected E G := by
  classical
  induction a using
      (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction with
  | h a ih =>
    have hg := fun b hb ↦ (ih b hb).1
    rw [stageFamily_eq E G a]
    dsimp only [stageStep]
    rw [dite_eq_left hg]
    by_cases ha : 0 < a.toOrd.val
    · rw [dite_eq_left ha]
      exact ⟨StageDatum.nextDatum_good _ hg E G ha, StageDatum.nextDatum_selected _ hg E G ha⟩
    · rw [dite_eq_right ha]
      have hzero : a.toOrd.val = 0 := le_antisymm (le_of_not_gt ha) zero_le
      exact ⟨StageDatum.initialDatum_good a hzero _, StageDatum.initialDatum_selected a hzero E G⟩

/-- Every stage retains all earlier topologies and fixed separation records. -/
theorem stageFamily_good (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    (stageFamily E G a).Good (fun b _ ↦ stageFamily E G b) :=
  (stageFamily_valid E G a).1

/-- Every stage fulfils its actual enumeration and ladder obligations. -/
theorem stageFamily_selected (E : StripEnumeration) (G : GuessingLadderSystem) (a : OmegaOne) :
    (stageFamily E G a).Selected E G :=
  (stageFamily_valid E G a).2

/-- A complete family exists for the fixed delayed enumeration and guessing ladders. -/
theorem exists_stageFamily (E : StripEnumeration) (G : GuessingLadderSystem) :
    ∃ f : ∀ a, StageDatum a, ∀ a,
      (f a).Good (fun b _ ↦ f b) ∧ (f a).Selected E G :=
  ⟨stageFamily E G, stageFamily_valid E G⟩

end TopologyByExample.NyikosDowker
