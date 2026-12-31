/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondState
public import TopologyByExample.Spaces.AlphaTwoDiamondTables

/-!
# Registering a guessed sequence of cylinders

One cylinder from each row of the guessed cover table suffices to
cover every currently active finite block. An invalid guess registers
the entire cube at every index.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The guessed cylinders are supported on old coordinates and contain
the respective finite blocks. -/
def ValidCover (s : State) (T : CoverTable) : Prop :=
  ∀ n, ∀ d : Finset R, ↑d ⊆ s.rows →
    ↑(T n d).1 ⊆ s.cols ∧ ∀ x ∈ block s.M d, holds (T n d) x

/-- A new covering commitment. -/
structure Ready (s : State) (o : ℕ → Cyl) : Prop where
  supp : ∀ i, ↑(o i).1 ⊆ s.cols
  cover : ∀ d : Finset R, ↑d ⊆ s.rows → Covers o s.M d

variable {s : State} {T : CoverTable}

/-- At each index select the entry for a specified finite old block. -/
def FromTable (s : State) (T : CoverTable) (o : ℕ → Cyl) : Prop :=
  ∀ n, ∃ d : Finset R, ↑d ⊆ s.rows ∧ o n = T n d

theorem choose_cover (h : s.rows.Countable) (T : CoverTable) :
    ∃ o, Ready s o ∧ (ValidCover s T → FromTable s T o) := by
  by_cases ht : ValidCover s T
  · obtain ⟨e,he⟩ := fins_enum h
    refine ⟨fun n ↦ T n (e n).val,⟨fun n ↦ (ht n _ (e n).property).1,?_⟩,
      fun _ n ↦ ⟨_,(e n).property,rfl⟩⟩
    intro d hd
    obtain ⟨n,hn⟩ := he ⟨d,hd⟩
    refine ⟨n,?_⟩
    dsimp only
    rw [hn]
    exact (ht n d hd).2
  · refine ⟨fun _ ↦ ⟨∅,univ⟩,⟨?_,fun _ _ ↦ ⟨0,fun _ _ ↦ mem_univ _⟩⟩,fun h ↦ (ht h).elim⟩
    simp

/-- Insert a sequence of cylinders into the permanent list. -/
def register (s : State) (o : ℕ → Cyl) : State := {s with req := insert o s.req}

theorem register_ext (s : State) (o : ℕ → Cyl) : Ext s (register s o) :=
  ⟨Subset.rfl,Subset.rfl,subset_insert ..,fun _ _ _ _ _ ↦ rfl,fun _ _ _ _ h ↦ h⟩

theorem register_good (g : Good s) {o : ℕ → Cyl} (h : Ready s o) : Good (register s o) := by
  refine ⟨g.baseR,g.baseC,g.basis,g.pad,g.rich,?_,?_⟩
  · rintro p (rfl | hp)
    · exact h.supp
    · exact g.supp _ hp
  · rintro p (rfl | hp)
    · exact h.cover
    · exact g.cover _ hp

end TopologyByExample.Alpha.DiamondGroup
