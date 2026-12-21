/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Spaces.Zigzag.Lift
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.CurveTestsPower

/-!
# Compact homotopy tests in a zigzag

Every map from a compact domain factors up to homotopy through a vertex copy.
This suffices to test higher homotopy groups and power relations in the
fundamental group, in particular for the zigzag of the circle squaring map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Zigzag

variable {X : Type} [TopologicalSpace X] (f : C(X, X))

private theorem vertex_factors {P : ∀ Y : Type, TopologicalSpace Y → Prop}
    (h : P X inferInstance) : CurveTests.Factors P (Zigzag f) := by
  intro A _ _ _ _ _ g
  obtain ⟨n, hn⟩ := compact_bounds f (range g) (isCompact_range g.continuous)
  obtain ⟨r, hr⟩ := factor f (K := range g) (a := -(n : ℤ)) (k := n) (by omega) hn
  let j : C(A, range g) := ⟨_, g.continuous.rangeFactorization⟩
  exact ⟨X, inferInstance, h, r.comp j, level f n, hr.comp (.refl j)⟩

/-- A sphere map factors up to homotopy through an aspherical vertex copy. -/
theorem aspherical_of_selfMap [h : AsphericalSpace X] : AsphericalSpace (Zigzag f) := by
  have hf : CurveTests.Factors @AsphericalSpace (Zigzag f) :=
    vertex_factors f (P := @AsphericalSpace) h
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  exact hf.homotopy m (fun _ _ ht y ↦ ht.out y _ hn) x

/-- A loop and a nullhomotopy of its power can be tested in a single vertex copy. -/
theorem torsionFreeFundamentalGroup_of_selfMap [h : TorsionFreeFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace (Zigzag f) := by
  have hf : CurveTests.Factors @TorsionFreeFundamentalGroupSpace (Zigzag f) :=
    vertex_factors f (P := @TorsionFreeFundamentalGroupSpace) h
  exact ⟨fun x a n hn ↦ hf.power n hn (fun _ _ ht y b ↦ ht.out y b n hn) x a⟩

/-- The unsuspended circle zigzag has trivial higher homotopy groups. -/
theorem circle_aspherical : AsphericalSpace (Zigzag sq) := by
  have := CWManifolds.circle_aspherical
  exact aspherical_of_selfMap sq

/-- The unsuspended circle zigzag has torsion-free fundamental groups. -/
theorem circle_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace (Zigzag sq) := by
  have := CWManifolds.circle_torsionFreeFundamentalGroup
  exact torsionFreeFundamentalGroup_of_selfMap sq

end TopologyByExample.Zigzag
