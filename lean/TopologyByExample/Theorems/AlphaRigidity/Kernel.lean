/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Inclusions
public import TopologyByExample.Theorems.AlphaRigidity.Boundary

/-!
# The common derived subspace

The first derivative is the one-point compactification of the discrete
tips and the second consists of the point at infinity. Inclusions over
the labels preserve both derivatives exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Labelled

open PsiPartitions PsiSpace Orthogonal

variable (A : Labelled)

/-- The Cantor labels give distinct tips. -/
theorem tip_injective : Injective A.tip :=
  fun _ _ h ↦ A.data.injective_tip (coe_injective h)

/-- The first derivative consists of all the tips together with infinity. -/
theorem first_derivative :
    cbDerivedSet (univ : Set A.compactum) = insert ∞ (range A.tip) :=
  A.data.first_derivative

/-- The first derivative has cardinality continuum. -/
theorem first_cardinality : #(cbDerivedSet (univ : Set A.compactum)) = 𝔠 := by
  have hb : #Bits = 𝔠 := by simpa only [mk_univ] using cardinality_fullTree
  exact A.data.first_cardinality.trans hb

/-- All compacta in the construction have exactly one second derivative point. -/
theorem second_derivative :
    cbDerivedSetIter 2 (univ : Set A.compactum) = {∞} :=
  A.data.second_derivative

/-- An inclusion over all labels sends the entire first derivative onto
the entire first derivative. -/
theorem Inclusion.image_first {A B : Labelled} (i : Inclusion A B) :
    i.map '' cbDerivedSet univ = cbDerivedSet univ := by
  rw [A.first_derivative, B.first_derivative, image_insert_eq, ← range_comp]
  have he : i.map ∘ A.tip = B.tip := funext i.map_tip
  rw [he]
  rfl

/-- An inclusion preserves the second derivative as well. -/
theorem Inclusion.image_second {A B : Labelled} (i : Inclusion A B) :
    i.map '' cbDerivedSetIter 2 univ = cbDerivedSetIter 2 univ := by
  rw [A.second_derivative, B.second_derivative, image_singleton]
  rfl

end TopologyByExample.Alpha.Labelled
