/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Borel
public import TopologyByExample.Theorems.AlphaBranch.Prime
public import TopologyByExample.Theorems.TsabanSelection.BorelImages
public import TopologyByExample.Theorems.AlphaRigidity.Compression
import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Classifying compactified branch families

For λ-sets of labels there are exactly three cases to distinguish.
The first two α-properties coincide with Borel Hurewicz selection on
the label set. The second gap corresponds to λ′ without this selection,
and the third to failure of λ′. For a Q-set the Borel test reduces to
cardinality below the bounding number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open SelectionPrinciples SelectionPrinciples.CoverKind

/-- The compactified branch family always has the third α-property. -/
theorem profile (T : Set Bits) :
    let X := (branches T).compactum
    CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X :=
  profile_of_injection (branches T) (branches.continuous_injection T)

/-- The first α-property on the compactified branch family is equivalent
to Borel Hurewicz selection on the labels. -/
theorem one_iff_borel_hurewicz :
    Space .one (branches T).compactum ↔ UFinite (borelCovers T) (borelGammaCovers T) :=
  one_iff_borel.trans uFinite_borel_gamma_iff_bounded.symm

/-- Small label sets always give α₁. -/
theorem one_of_small (ht : #T < boundingNumber) :
    Space .one (branches T).compactum :=
  one_iff_borel.mpr fun _ _ ↦ isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt ht)

/-- For Q-sets of labels small cardinality is necessary as well. -/
theorem one_iff_small_of_qSet (hq : QSet T) :
    Space .one (branches T).compactum ↔ #T < boundingNumber := by
  refine ⟨fun h ↦ lt_of_not_ge fun ht ↦ ?_, one_of_small⟩
  obtain ⟨e⟩ : Nonempty (BoundingIndex ↪ T) := cardinal_boundingIndex.le.trans ht
  obtain ⟨f, -, -, hu⟩ := exists_bounding_scale
  let g : T → ℕ → ℕ := extend e f (fun _ _ ↦ 0)
  let : MeasurableSpace T := borel T
  have : BorelSpace T := ⟨rfl⟩
  have hm : Measurable[borel T, borel _] g := fun {_} _ ↦ (hq _).measurableSet
  obtain ⟨b, hb⟩ := one_iff_borel.mp h g hm
  refine hu ⟨b, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact hb _ ⟨e i, e.injective.extend_apply f _ i⟩

/-- On branch compactifications strict Fréchet is equivalent to α₂. -/
theorem strict_iff_two :
    StrictlyFrechetUrysohn (branches T).compactum ↔ Space .two (branches T).compactum := by
  refine ⟨fun h ↦ h.alphaTwo, fun h ↦ ?_⟩
  have := (branches.compact_strong T).frechet
  exact StrictlyFrechetUrysohn.of_alphaTwo

/-- Pseudonormality of the punctured space gives an exact classification
by Borel Hurewicz selection and the λ′ property. -/
theorem classification (hp : PseudonormalSpace (branches T).Space) :
    let X := (branches T).compactum
    (Space .one X ↔ UFinite (borelCovers T) (borelGammaCovers T)) ∧
      (Space .half X ↔ Space .one X) ∧
      (Space .two X ↔ LambdaPrime T) ∧
      (StrictlyFrechetUrysohn X ↔ LambdaPrime T) ∧ Space .three X := by
  have h := two_iff ((branches.pseudonormalSpace_iff _).mp hp)
  exact ⟨one_iff_borel_hurewicz, half_iff_one, h, strict_iff_two.trans h,
    (profile T).2.2.2.2.2.2⟩

/-- With a normal punctured space the thresholds are the bounding number
and λ′. These determine every α-property. -/
theorem classification_normal (hn : NormalSpace (branches T).Space) :
    let X := (branches T).compactum
    (Space .one X ↔ #T < boundingNumber) ∧
      (Space .half X ↔ #T < boundingNumber) ∧
      (Space .two X ↔ LambdaPrime T) ∧
      (StrictlyFrechetUrysohn X ↔ LambdaPrime T) ∧ Space .three X := by
  have hq := (branches.normalSpace_iff _).mp hn
  have h := one_iff_small_of_qSet hq
  have h' := two_iff (T := T) fun S _ ↦ hq S
  exact ⟨h, half_iff_one.trans h, h', strict_iff_two.trans h',
    (profile T).2.2.2.2.2.2⟩

end TopologyByExample.Alpha.Branch
