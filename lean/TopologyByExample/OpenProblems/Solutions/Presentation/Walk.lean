/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.GroupTheory.Perm.Basic

/-!
# Paths indexed by permutations

A path over each label goes from its labelled vertex to the vertex of the
permuted label. Concatenation changes the starting label of the second path.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation



variable {L X : Type} [TopologicalSpace X]

/-- A family of paths permuting the labelled vertices. -/
structure Walk (v : L → X) where
  /-- Permutation of the labels. -/
  perm : Equiv.Perm L
  /-- Paths from each vertex to the permuted vertex. -/
  path : ∀ i, Path (v i) (v (perm i))

namespace Walk

variable {v : L → X}

/-- Traverse the first family, then the second. -/
def seq (a b : Walk v) : Walk v :=
  ⟨b.perm * a.perm, fun i ↦ (a.path i).trans (b.path (a.perm i))⟩

/-- Reverse every path, relabelling by its endpoint. -/
def rev (a : Walk v) : Walk v :=
  ⟨a.perm⁻¹, fun i ↦ (a.path (a.perm.symm i)).symm.cast
    (congrArg v (a.perm.apply_symm_apply i).symm) rfl⟩

/-- The loop at a fixed label. -/
def loop (a : Walk v) (i : L) (h : a.perm i = i) : Path (v i) (v i) :=
  (a.path i).cast rfl (congrArg v h.symm)

/-- First relation, `a² b⁻³`. -/
def first (a b : Walk v) := (a.seq a).seq ((b.seq b).seq b).rev

/-- Second relation, `a² (b⁻¹ a)⁻⁵`. -/
def second (a b : Walk v) :=
  let c := b.rev.seq a
  (a.seq a).seq ((((c.seq c).seq c).seq c).seq c).rev

end Walk

end TopologyByExample.Presentation
