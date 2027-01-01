/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.Monomorphisms
public import TopologyByExample.Theorems.CompactTests.DoubledPoint

/-!
# Two charts without a common Hausdorff factor

The two sheets of a space with a doubled point give monomorphisms of condensed sets.
If the original space is compactly generated and the point is nonisolated, then no
monomorphism with Hausdorff realization of its source admits both factorizations.

Quasicompact quasiseparated sources are not treated separately. Applying the theorem to one
uses the fact, not formalised here, that it is the condensed set of a compact Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory Opposite
open scoped Topology

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

open Charts (sheet)

variable {X : Type u} [TopologicalSpace X]

/-- Each of the two charts of a space with a doubled point gives a monomorphism. -/
theorem mono_chart (p : X) (i : Bool) : Mono (map (sheet p i)) :=
  (mono_map_iff _).mpr (WithOrigins.chart_injective i)

/-- The original points of a compactly generated space map continuously to the realization. -/
theorem continuous_point [CompactlyGeneratedSpace X] :
    Continuous (show X → condensedSetToTopCat.obj (obj X) from point) := by
  let Y := TopCat.of (ULift.{u + 1} X)
  let : UCompactlyGeneratedSpace.{u} Y := uCompactlyGeneratedSpace_ulift X
  let e : condensedSetToTopCat.obj (obj X) ≃ₜ Y :=
    CondensedSet.compactlyGeneratedAdjunctionCounitHomeo Y
  exact e.symm.continuous.comp
    continuous_uliftUp

/-- At the native size of the ordinary functor, the counit separates points
of the realization whenever the original space is Hausdorff. -/
theorem t2Space_realization (Y : TopCat.{u + 1}) [T2Space Y] :
    T2Space (condensedSetToTopCat.obj Y.toCondensedSet) := by
  let f : condensedSetToTopCat.obj Y.toCondensedSet ⟶ Y := CondensedSet.topCatAdjunctionCounit Y
  exact T2Space.of_injective_continuous
    (CondensedSet.topCatAdjunctionCounit_bijective Y).injective
    f.hom.continuous

/-- The realization of the ordinary condensed set of a small Hausdorff space is Hausdorff. -/
theorem t2Space_toTopCat (H : Type u) [TopologicalSpace H] [T2Space H] :
    T2Space (condensedSetToTopCat.obj (obj H)) :=
  t2Space_realization (TopCat.of (ULift.{u + 1} H))

variable [CompactlyGeneratedSpace X] (p : X) [(𝓝[≠] p).NeBot]

/-- The two condensed charts have no common factor through a monomorphism from a condensed
set whose realization is Hausdorff. -/
theorem no_common_factor {S : CondensedSet.{u}} [T2Space (condensedSetToTopCat.obj S)]
    (m : S ⟶ obj (WithOrigins X p Bool)) [Mono m] :
    ¬∃ a b : obj X ⟶ S, a ≫ m = map (sheet p false) ∧ b ≫ m = map (sheet p true) := by
  rintro ⟨a, b, ha, hb⟩
  let j : (condensedSetToTopCat.obj S) → WithOrigins X p Bool :=
    (pointEquiv _).symm ∘ m.hom.app (op (CompHaus.of PUnit.{u + 1}))
  have hj : Function.Injective j := (pointEquiv _).symm.injective.comp
    ((mono_iff_injective_app m).mp inferInstance _)
  let lift (c : obj X ⟶ S) : C(X, (condensedSetToTopCat.obj S)) :=
    ⟨condensedSetToTopCat.map c ∘ point,
      (condensedSetToTopCat.map c).hom.continuous.comp continuous_point⟩
  have eq (c : obj X ⟶ S) (i : Bool) (hc : c ≫ m = map (sheet p i)) :
      j ∘ lift c = sheet p i := by
    funext x
    change (pointEquiv _).symm ((c ≫ m).hom.app _ (point x)) = _
    rw [hc, map_point]
    exact (pointEquiv _).symm_apply_apply _
  exact Charts.no_common_factor (p := p) Bool.false_ne_true j hj
    ⟨lift a, lift b, eq a false ha, eq b true hb⟩

/-- In particular, no monomorphism from the ordinary condensed set of any Hausdorff space
contains both chart subobjects. -/
theorem no_common_hausdorff_factor {H : Type u} [TopologicalSpace H] [T2Space H]
    (m : obj H ⟶ obj (WithOrigins X p Bool)) [Mono m] :
    ¬∃ a b : obj X ⟶ obj H, a ≫ m = map (sheet p false) ∧ b ≫ m = map (sheet p true) := by
  let := t2Space_toTopCat H
  exact no_common_factor p m

end TopologyByExample.CondensedTopology.Ordinary
