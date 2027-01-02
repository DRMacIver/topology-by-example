/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Marked
public import TopologyByExample.Theorems.CompactTests.MarkedClassification
public import TopologyByExample.Spaces.MarkedCoarseningExamples

/-!
# Markings of two circles and Cantor space

All the marked spaces in each family give the same ordinary and light condensed
objects. The dimension and fixed point properties vary within those fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CondensedTopology

open MarkedCoarsening

/-- One mark on the first of two circles leaves the ordinary condensed set unchanged. -/
def Ordinary.oneMarkIso : Ordinary.obj (Bool × Circle) ≅ Ordinary.obj (TwoCircles ∅) :=
  Ordinary.markedIso (marks (twoMarks ∅))

/-- One mark on the first of two circles leaves the light condensed set unchanged. -/
def Light.oneMarkIso :
    (TopCat.of (Bool × Circle)).toLightCondSet ≅ (TopCat.of (TwoCircles ∅)).toLightCondSet :=
  Light.markedIso (marks (twoMarks ∅))

/-- The exact classification for finite markings within the ordinary and light fibres
of two circles. The witnesses realise the requested dimension and fixed point properties
simultaneously on the same marked space. -/
theorem Marks.classification_in_fibre (d : ℕ) (P H : Prop) :
    (∃ B, Marks.Realizes B d P H ∧
      Nonempty (Ordinary.obj (Bool × Circle) ≅ Ordinary.obj (MarkedCoarsening (marks B))) ∧
      Nonempty ((TopCat.of (Bool × Circle)).toLightCondSet ≅
        (TopCat.of (MarkedCoarsening (marks B))).toLightCondSet)) ↔
      (d = 1 ∧ (P ↔ H)) ∨ (d = 2 ∧ ¬P ∧ ¬H) ∨ (3 ≤ d ∧ ¬P) := by
  rw [← Marks.classification]
  exact ⟨fun ⟨B, h, _⟩ ↦ ⟨B, h⟩,
    fun ⟨B, h⟩ ↦ ⟨B, h, ⟨Ordinary.markedIso _⟩, ⟨Light.markedIso _⟩⟩⟩

/-- Every finite covering dimension occurs among markings in both fibres of Cantor space.
At infinity one marking fails every finite bound. -/
theorem Marks.cantor_range_in_fibre (d : ENat) :
    ∃ S : Set (ℕ → Bool), (∀ n : ℕ, CoveringDimLe (MarkedCoarsening S) n ↔ d ≤ n) ∧
      Nonempty (Ordinary.obj (ℕ → Bool) ≅ Ordinary.obj (MarkedCoarsening S)) ∧
      Nonempty ((TopCat.of (ℕ → Bool)).toLightCondSet ≅
        (TopCat.of (MarkedCoarsening S)).toLightCondSet) := by
  obtain ⟨S, -, h⟩ := Marks.cantor_range d
  exact ⟨S, h, ⟨Ordinary.markedIso _⟩, ⟨Light.markedIso _⟩⟩

end TopologyByExample.CondensedTopology
