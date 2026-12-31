/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoLargeGroup
public import TopologyByExample.Theorems.AlphaCountableTraces
import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Selection in countably compact groups above the first uncountable tower number

Compact second countable subgroups control all countable traces, giving both
α₁ and strict Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LargeTower

open CardinalCharacteristics


theorem large_p (h : towerNumber ≠ ℵ₁) : ℵ₁ < pseudoIntersectionNumber :=
  aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦
    h (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)

variable {X : Type*} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X]
  [CountablyCompactSpace X] [CountablyTightSpace X]

theorem countable_closure (h : towerNumber ≠ ℵ₁) (S : Set X) (hs : S.Countable) :
    IsCompact (closure S) ∧ SecondCountableTopology (closure S) := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have := hs.to_subtype
  obtain ⟨K, hk, hc, hK, hm⟩ := hull (large_p h) S
  have hi := closure_minimal hk hc
  exact ⟨hK.of_isClosed_subset isClosed_closure hi,
    (IsEmbedding.inclusion hi).secondCountableTopology⟩

theorem omega (h : towerNumber ≠ ℵ₁) : ∀ S : Set X, S.Countable → IsCompact (closure S) :=
  fun S hs ↦ (countable_closure h S hs).1

theorem selection (h : towerNumber ≠ ℵ₁) :
    Space .one X ∧ StrictlyFrechetUrysohn X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have hf (C : Set X) (_ : IsClosed C) (_ : SeparableSpace C) :
      FirstCountableTopology C := by
    obtain ⟨K, hk, -, -, hm⟩ := hull (large_p h) C
    have : SecondCountableTopology C := (IsEmbedding.inclusion hk).secondCountableTopology
    infer_instance
  exact ⟨(selection_of_separable hf).1, (selection_of_separable hf).2 inferInstance⟩

end TopologyByExample.Alpha.LargeTower
