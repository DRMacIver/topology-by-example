/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetrizableLifts
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Homotopy groups under relative lifting

A map lifting metrizable pairs induces bijections on homotopy classes of
cubical loops in every finite dimension. For a loop, prescribe its lift on
the boundary. To compare two lifts, prescribe the two ends and the boundary
of a relative homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.LiftsMetrizablePairs

private theorem cube_closed (N : Type) [Finite N] : IsClosed (Cube.boundary N) := by
  have he : Cube.boundary N = ⋃ i : N, {x : N → I | x i = 0 ∨ x i = 1} := by
    ext x
    simp [Cube.boundary]
  rw [he]
  exact isClosed_iUnion_of_finite fun i ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply i) continuous_const)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : C(X, Y)} (hf : LiftsMetrizablePairs f)

include hf

/-- Cubical loops lift at a prescribed basepoint. -/
theorem genLoop {N : Type} [Finite N] (x : X) (p : GenLoop N Y (f x)) :
    ∃ q : GenLoop N X x, genLoopMap f x q = p := by
  have he (t) (ht : t ∈ Cube.boundary N) : f x = p.val t := (p.property t ht).symm
  obtain ⟨g, hg, hfg, hh⟩ := hf (cube_closed N) p.val.continuous
    (continuousOn_const (c := x)) he
  exact ⟨⟨⟨g, hg⟩, fun t ht ↦ hh ht⟩, GenLoop.ext _ _ hfg⟩

/-- The induced map on cubical homotopy classes is bijective, including
the zero-dimensional case of path components at a chosen basepoint. -/
theorem homotopyGroupMap_bijective (N : Type) [Finite N] (x : X) :
    Bijective (homotopyGroupMap (N := N) f x) := by
  constructor
  · intro a b
    refine Quotient.inductionOn₂ a b fun p q hpq ↦ ?_
    have he : EqOn p.val q.val (Cube.boundary N) :=
      fun t ht ↦ (p.property t ht).trans (q.property t ht).symm
    have hh : GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) := Quotient.exact hpq
    exact Quotient.sound (hf.homotopicRel (cube_closed N) he hh)
  intro a
  refine Quotient.inductionOn a fun p ↦ ?_
  obtain ⟨q, rfl⟩ := hf.genLoop x p
  exact ⟨⟦q⟧, rfl⟩

/-- Relative lifting gives isomorphisms on all positive homotopy groups. -/
noncomputable def homotopyGroupEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) Y (f x) :=
  MulEquiv.ofBijective (homotopyGroupMapHom f x)
    (hf.homotopyGroupMap_bijective (Fin (n + 1)) x)

end TopologyByExample.LiftsMetrizablePairs
