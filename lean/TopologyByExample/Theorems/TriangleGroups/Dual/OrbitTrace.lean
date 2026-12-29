/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Translation
public import TopologyByExample.Theorems.TriangleGroups.Dual.Orbits
public import Mathlib.Algebra.BigOperators.Finprod

/-!
# Trace on a finite set of cell orbits

Push each image of an orbit representative to the orbit complex and
read the coefficient at that orbit. When the map respects orbits this
diagonal entry is independent of the choice of representative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual

/-- The alternating signs are inserted only after taking the trace in
each degree. -/
def traceOrbit (G : Type) [Group G] {S : Type} [MulAction G S] (F : Ch S →ₗ[ℤ] Ch S) : ℤ :=
  ∑ᶠ x : Orbits G S, descend G (F (atom x.out)) x

variable {t : Signature} (K : Subgroup t.D)

/-- The subgroup action on vertices. -/
@[instance_reducible] def act₀ : MulAction K (Vertex t) where
  smul g := tr₀ g.val
  one_smul := tr₀_one
  mul_smul g h := tr₀_mul g.val h.val

/-- The subgroup action on edges. -/
@[instance_reducible] def act₁ : MulAction K (Edge t) where
  smul g := tr₁ g.val
  one_smul := tr₁_one
  mul_smul g h := tr₁_mul g.val h.val

/-- The subgroup action on chambers. -/
@[instance_reducible] def act₂ : MulAction K t.W where
  smul g := tr₂ g.val
  one_smul := tr₂_one
  mul_smul g h := tr₂_mul g.val h.val

/-- Alternating trace on coinvariants of the three surface chain groups. -/
def surfaceTrace (F₀ : Ch (Vertex t) →ₗ[ℤ] Ch (Vertex t))
    (F₁ : Ch (Edge t) →ₗ[ℤ] Ch (Edge t)) (F₂ : Ch t.W →ₗ[ℤ] Ch t.W) : ℤ :=
  letI := act₀ K
  letI := act₁ K
  letI := act₂ K
  traceOrbit K F₀ - traceOrbit K F₁ + traceOrbit K F₂

end TopologyByExample.TriangleGroups.Dual
