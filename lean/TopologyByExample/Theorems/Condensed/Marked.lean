/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Comparison
public import TopologyByExample.Theorems.Condensed.LightComparison
public import TopologyByExample.Theorems.CompactTests.MarkedClassification
public import TopologyByExample.Spaces.MarkedCoarseningExamples

/-!
# Condensation of marked metrizable spaces

The identity from a metrizable space to its marked coarsening induces an isomorphism
on each site. The two circles with a mark on the first circle give concrete examples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory Opposite TopologicalSpace

namespace TopologyByExample.CondensedTopology

open MarkedCoarsening

variable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] (A : Set X)

/-- The ordinary condensed set of a metrizable space is unchanged by marking any subset. -/
def Ordinary.markedIso : Ordinary.obj X ≅ Ordinary.obj (MarkedCoarsening A) :=
  Ordinary.isoOfLift (of A) continuous_of fun _ _ _ _ f ↦
    (MarkedCoarsening.continuous_iff (A := A) ((of A).symm ∘ f)).mp f.continuous

/-- The light condensed set of a metrizable space is unchanged by marking any subset. -/
def Light.markedIso :
    (TopCat.of X).toLightCondSet ≅ (TopCat.of (MarkedCoarsening A)).toLightCondSet :=
  Light.isoOfLift (of A) continuous_of fun _ f ↦
    (MarkedCoarsening.continuous_iff (A := A) ((of A).symm ∘ f)).mp f.continuous

/-- On points, the ordinary comparison is the marking bijection. -/
theorem Ordinary.markedIso_hom_point (x : X) :
    (Ordinary.markedIso A).hom.hom.app _ (Ordinary.point x) = Ordinary.point (of A x) :=
  rfl

/-- On points, the light comparison is the marking bijection. -/
theorem Light.markedIso_hom_point (x : X) :
    (Light.markedIso A).hom.hom.app (op (LightProfinite.of PUnit))
      (ContinuousMap.const _ x) = ContinuousMap.const _ (of A x) :=
  rfl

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
