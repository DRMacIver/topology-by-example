/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Spaces.FiveLetters.Natural

/-!
# Acting on path covers

A map of spaces takes a path class to the class of the mapped path.
The resulting continuous map of path covers is equivariant for the
induced homomorphism on loops. A prescribed initial path can change
the chosen basepoint of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem route_trans {x y z : X} (p : Path.Homotopic.Quotient x y)
    (q : Path.Homotopic.Quotient y z) (f : C(X, Y)) :
    (p.trans q).map f = (p.map f).trans (q.map f) := by
  obtain ⟨p⟩ := p
  obtain ⟨q⟩ := q
  exact congrArg Path.Homotopic.Quotient.mk (p.map_trans q f.continuous)

theorem pathCover_ext {x y z : X} {p : Path x y} {q : Path x z}
    (h : ∀ t, p t = q t) :
    (⟨y, .mk p⟩ : PathCover x) = ⟨z, .mk q⟩ := by
  have he : y = z := p.target.symm.trans ((h 1).trans q.target)
  subst z
  rw [show p = q from Path.ext (funext h)]

/-- Apply a map to the representative path. -/
def follow (f : C(X, Y)) (x : X) : C(PathCover x, PathCover (f x)) where
  toFun u := ⟨f u.proj, u.path.map f⟩
  continuous_toFun := by
    apply continuous_def.mpr
    intro S hS u hu
    obtain ⟨V, hV, hv, h⟩ := hS ⟨f u.proj, u.path.map f⟩ hu
    refine ⟨f ⁻¹' V, hV.preimage f.continuous, hv, ?_⟩
    intro z p hp
    change (⟨f z, (u.path.trans (.mk p)).map f⟩ : PathCover (f x)) ∈ S
    rw [route_trans]
    exact h (p.map f.continuous) hp

theorem follow_smul (f : C(X, Y)) {x : X} (g : Loops x) (u : PathCover x) :
    follow f x (g • u) = (FundamentalGroup.map f x).op g • follow f x u :=
  congrArg (PathCover.mk _) (route_trans g.unop.toPath u.path f)

/-- Prepend a given path to all paths in the cover. -/
def prepend {x y : X} (p : Path x y) : C(PathCover y, PathCover x) where
  toFun u := ⟨u.proj, (Path.Homotopic.Quotient.mk p).trans u.path⟩
  continuous_toFun := by
    apply continuous_def.mpr
    intro S hS u hu
    let w : PathCover x := ⟨u.proj, (Path.Homotopic.Quotient.mk p).trans u.path⟩
    obtain ⟨V, hV, hv, h⟩ := hS w hu
    refine ⟨V, hV, hv, ?_⟩
    intro z q hq
    change (⟨z, (Path.Homotopic.Quotient.mk p).trans (u.path.trans (.mk q))⟩ :
      PathCover x) ∈ S
    rw [← Path.Homotopic.Quotient.trans_assoc]
    exact h q hq

end TopologyByExample.FiveLetters
