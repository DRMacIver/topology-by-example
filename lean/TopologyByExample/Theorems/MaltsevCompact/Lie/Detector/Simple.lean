/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Ideal
public import Mathlib.Algebra.Lie.Semisimple.Defs

/-!
# Simplicity in matrix and abstract coordinates

View the complexification as a Lie subalgebra of the matrix algebra.
For a nonzero centre-free algebra it suffices to check the dichotomy
for ideals written as ambient matrix subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

namespace Closed

/-- The complexified Lie algebra in its given representation. -/
def cxLie (S : Closed ι) : LieSubalgebra ℂ (Mat ι) where
  toSubmodule := S.cx
  lie_mem' := S.cx_bracket

theorem cx_simple (hc : CentreFree S) (hn : S.cx ≠ ⊥)
    (h : ∀ I, MatrixIdeal S I → I = ⊥ ∨ I = S.cx) : LieAlgebra.IsSimple ℂ S.cxLie where
  eq_bot_or_eq_top I := by
    let W := I.toSubmodule.map S.cxLie.incl.toLinearMap
    have hw : MatrixIdeal S W := by
      constructor
      · rintro _ ⟨x, _, rfl⟩
        exact x.property
      · rintro X hx _ ⟨y, hy, rfl⟩
        let x : S.cxLie := ⟨X, hx⟩
        exact ⟨⁅x, y⁆, I.lie_mem hy, rfl⟩
    rcases h W hw with he | he
    · left
      apply eq_bot_iff.mpr
      intro x hx
      have hy : x.val ∈ W := ⟨x, hx, rfl⟩
      rw [he, Submodule.mem_bot] at hy
      exact (LieSubmodule.mem_bot x).mpr (Subtype.ext hy)
    · right
      apply eq_top_iff.mpr
      intro x _
      have hy : x.val ∈ W := by rw [he]; exact x.property
      obtain ⟨y, hY, e⟩ := hy
      exact (show y = x from Subtype.ext e) ▸ hY
  non_abelian ha := by
    apply hn
    refine eq_bot_iff.mpr fun X hx ↦ hc hx fun Y hy ↦ ?_
    exact congrArg Subtype.val (ha.trivial ⟨Y, hy⟩ ⟨X, hx⟩)

end Closed

end TopologyByExample.MaltsevCompact.Lie
