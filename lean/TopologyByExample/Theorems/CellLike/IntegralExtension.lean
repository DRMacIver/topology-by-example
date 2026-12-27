/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EdgeBundle
public import TopologyByExample.Theorems.CellLike.EdgeExhaustion
public import TopologyByExample.Theorems.CellLike.TorsionStages
public import TopologyByExample.Theorems.CellLike.DivisibleTriangles
public import TopologyByExample.Theorems.CellLike.TriangleBundle
public import TopologyByExample.Theorems.CellLike.EdgeClassifier

/-!
# The pointed extension property for integral triangle cocycles

The dyadic torsion quotient is exhausted by successive
extensions with kernel of order two. The edge classifier of
each such extension satisfies the pointed test. Combining the
union theorem with acyclicity of the uniquely two-divisible middle
group gives the assertion for integral triangle data.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

open DyadicQuotient

variable {m : ℕ} (T : Tower m) (hm : 2 ≤ m)

include hm

theorem moves : Moves T.target := fun _ ↦ T.point_simplex hm _ _

theorem edge_level (n : ℕ) : Good T.target (KOne.pt (DyadicQuotient.level n)) := by
  induction n with
  | zero => exact KOne.good_trivial _
  | succ n ih =>
    exact (level_sequence n).edge_good (T.moves hm) (KOne.good_projective T hm _) ih _

theorem edge_dyadic : Good T.target (KOne.pt Torsion) :=
  KOne.good_union level_mono bounded (T.moves hm) (T.edge_level hm)

theorem triangle_integral (x : Simplex 0 ⟶ KTwo ℤ) : Good T.target x :=
  sequence.triangle_good (T.moves hm) (T.edge_dyadic hm)
    (T.point_acyclic hm (KTwo.acyclic doubling) (KTwo.pt Middle)) x

end Adams.Tower

end TopologyByExample.CellLike
