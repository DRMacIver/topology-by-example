/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraSparseMaps
public import TopologyByExample.Spaces.MisraSparseTopology

/-!
# Extending a continuous section from any finite sparse stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.MisraSparse

variable {Y : Type*} [TopologicalSpace Y] (e : OmegaOne → OmegaOne)

/-- Extend a section from any stage through a finite number of later attachments. -/
noncomputable def futureSection {n m : ℕ} (h : n ≤ m)
    (f : MapSection Y e (layer e n)) : MapSection Y e (layer e m) :=
  Nat.leRecOn h (fun {_k} g ↦ g.next) f

@[simp] theorem futureSection_self (n : ℕ) (f : MapSection Y e (layer e n)) :
    futureSection e (le_refl n) f = f := Nat.leRecOn_self _

/-- One additional step takes the constant extension over each new copy. -/
theorem futureSection_succ {n m : ℕ} (h : n ≤ m) (f : MapSection Y e (layer e n)) :
    futureSection e (h.trans (Nat.le_succ m)) f = (futureSection e h f).next :=
  Nat.leRecOn_succ h _

/-- Values on old points are retained by the extended section. -/
theorem futureSection_step {n m : ℕ} (h : n ≤ m) (f : MapSection Y e (layer e n))
    (x : Stage e m) :
    (futureSection e (h.trans (Nat.le_succ m)) f).value (step e m x) =
      (futureSection e h f).value x := by
  rw [futureSection_succ e h]
  rfl

/-- Later sections and earlier pullbacks give a function at every stage. -/
noncomputable def sectionThread (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ) :
    Stage e k → Y :=
  if h : n ≤ k then (futureSection e h f).value
  else f.value ∘ advance e (Nat.le_of_lt (Nat.lt_of_not_ge h))

/-- The section thread retains its starting function. -/
@[simp] theorem sectionThread_self (n : ℕ) (f : MapSection Y e (layer e n)) :
    sectionThread e n f n = f.value := by simp [sectionThread]

/-- The stage functions agree along every bonding map. -/
theorem sectionThread_step (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ)
    (x : Stage e k) :
    sectionThread e n f (k + 1) (step e k x) = sectionThread e n f k x := by
  by_cases h : n ≤ k
  · rw [sectionThread, dite_eq_left (h.trans (Nat.le_succ k)),
      sectionThread, dite_eq_left h, futureSection_step e h]
  · by_cases h' : n ≤ k + 1
    · have he : n = k + 1 := by omega
      subst n
      rw [sectionThread_self, sectionThread, dite_eq_right h]
      change f.value (step e k x) = f.value (advance e _ x)
      congr 1
      exact ((advance_succ e (le_refl k) x).trans
        (congrArg (step e k) (advance_self e k x))).symm
    · rw [sectionThread, dite_eq_right h', sectionThread, dite_eq_right h]
      exact congrArg f.value (advance_succ_left e (by omega) x)

/-- Each stage function of a section thread is continuous. -/
theorem continuous_sectionThread (n : ℕ) (f : MapSection Y e (layer e n)) (k : ℕ) :
    Continuous (sectionThread e n f k) := by
  unfold sectionThread
  split_ifs with h
  · exact (futureSection e h f).continuous_value
  · exact f.continuous_value.comp (continuous_advance e _)

/-- Descend a section starting at an arbitrary finite stage to the whole sparse limit. -/
noncomputable def stageLimitMap (n : ℕ) (f : MapSection Y e (layer e n)) : Limit e → Y :=
  Quot.lift (fun p : Σ k, Stage e k ↦ sectionThread e n f p.1 p.2) (by
    intro a b h
    cases h with
    | step k x => exact (sectionThread_step e n f k x).symm)

/-- The descended map is continuous. -/
theorem continuous_stageLimitMap (n : ℕ) (f : MapSection Y e (layer e n)) :
    Continuous (stageLimitMap e n f) := by
  apply continuous_quot_lift
  exact continuous_sigma (continuous_sectionThread e n f)

/-- The descended map has the prescribed value on its starting stage. -/
theorem stageLimitMap_toLimit_self (n : ℕ) (f : MapSection Y e (layer e n)) (x : Stage e n) :
    stageLimitMap e n f (toLimit e n x) = f.value x := by
  change sectionThread e n f n x = f.value x
  rw [sectionThread_self]

end TopologyByExample.MisraSparse
