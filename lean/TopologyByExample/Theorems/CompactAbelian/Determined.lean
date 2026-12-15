/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.CompactOpen

/-!
# Character groups and determined abelian groups

The *character group* `CharDual G` of an abelian topological group `G` is the group of
continuous homomorphisms `G → Circle`, as a subtype of `C(G, Circle)` with the compact-open
topology. A Hausdorff abelian topological group `G` is *determined* if, for every dense subgroup
`D ≤ G`, restriction of characters `CharDual G → CharDual D` is a homeomorphism.

These definitions were written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews them and is responsible for them; they were moved here from an
open-problem statement module by Claude (Anthropic's AI model).
-/

@[expose] public section

open Function

namespace TopologyByExample

universe u

/-- The Pontryagin character dual of an abelian topological group with compact-open topology. -/
abbrev CharDual (G : Type u) [CommGroup G] [TopologicalSpace G] : Type u :=
  {χ : C(G, Circle) // ∀ x y : G, χ (x * y) = χ x * χ y}

/-- A Hausdorff abelian topological group `G` is *determined* if restriction `G^ → D^` is a
homeomorphism for every dense subgroup `D ≤ G`. -/
abbrev IsDeterminedAbelianGroup (G : Type) [CommGroup G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ D : Subgroup G, Dense (D : Set G) →
    let res : CharDual G → CharDual D := fun χ =>
      ⟨⟨fun d => χ.val d.val, χ.val.continuous.comp continuous_subtypeVal⟩,
        fun x y => χ.property x.val y.val⟩
    Bijective res ∧ Continuous res ∧ IsOpenMap res

end TopologyByExample
