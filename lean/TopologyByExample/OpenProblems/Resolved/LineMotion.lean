/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.Motion
public import Mathlib.LinearAlgebra.Projectivization.Basic
public import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Data.Finsupp.Encodable

/-!
# Projectivizing the linear motions

The stabilizer of zero acts on lines through the origin. Every motion fixes
the lines of all sufficiently late even coordinate vectors.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

/-- The space of lines through the origin. -/
abbrev P (K : Type) [Field K] := Projectivization K (X K)

/-- The subgroup fixing the origin acts on lines. -/
def group (K : Type) [Field K] : Subgroup (action K) :=
  MulAction.stabilizer (action K) (0 : X K)

variable {K : Type} [Field K]

theorem zero (g : group K) : g.val • (0 : X K) = 0 := g.property

theorem linear (g : group K) (x : X K) : g.val • x = g.val.val.linear x := by
  rw [motion, zero, add_zero, delta_apply]
  abel

theorem nonzero (g : group K) {x : X K} (hx : x ≠ 0) : g.val • x ≠ 0 :=
  fun h ↦ hx (MulAction.injective g.val (h.trans (zero g).symm))

instance : MulAction (group K) (P K) where
  smul g := Projectivization.map g.val.val.linear.toLinearMap g.val.val.linear.injective
  one_smul p := by
    induction p using Projectivization.ind with
    | h v hv => rfl
  mul_smul g h p := by
    induction p using Projectivization.ind with
    | h v hv => rfl

theorem smul_mk (g : group K) (x : X K) (hx : x ≠ 0) :
    g • Projectivization.mk K x hx = Projectivization.mk K (g.val • x) (nonzero g hx) := by
  have hn : g.val.val.linear x ≠ 0 := (linear g x) ▸ nonzero g hx
  change Projectivization.mk K (g.val.val.linear x) hn = _
  exact (Projectivization.mk_eq_mk_iff' K _ _ _ _).mpr
    ⟨1, (one_smul K _).trans (linear g x)⟩

theorem basis_ne (K : Type) [Field K] (i : ℕ) : basis K i ≠ 0 := by
  intro h
  have he := congrArg (fun v : X K ↦ v i) h
  simp [basis] at he

/-- The first coordinate line. -/
def pt (K : Type) [Field K] : P K := Projectivization.mk K (basis K 0) (basis_ne K 0)

open scoped Classical in
/-- The line spanned by a vector, using the first coordinate line at zero. -/
def proj (x : X K) : P K := if h : x ≠ 0 then Projectivization.mk K x h else pt K

theorem proj_ne {x : X K} (hx : x ≠ 0) : proj x = Projectivization.mk K x hx :=
  dite_eq_left hx

theorem proj_rep (p : P K) : proj p.rep = p := by
  rw [proj_ne p.rep_ne_zero, Projectivization.mk_rep]

theorem smul_proj (g : group K) {x : X K} (hx : x ≠ 0) :
    g • proj x = proj (g.val • x) := by
  rw [proj_ne hx, smul_mk, proj_ne (nonzero g hx)]

instance [Countable K] : Countable (P K) :=
  Function.Surjective.countable (f := proj) fun p ↦ ⟨p.rep, proj_rep p⟩

instance : Infinite (P K) := by
  refine Infinite.of_injective (fun n : ℕ ↦ proj (basis K n)) ?_
  intro m n he
  dsimp only at he
  rw [proj_ne (basis_ne K m), proj_ne (basis_ne K n),
    Projectivization.mk_eq_mk_iff'] at he
  obtain ⟨a, ha⟩ := he
  by_contra h
  have e := congrArg (fun x : X K ↦ x m) ha
  simp [basis, Finsupp.single_eq_of_ne h] at e

theorem fixed (g : group K) : ∃ x : P K, g • x = x := by
  obtain ⟨n, hn⟩ := (even g.val).exists
  refine ⟨proj (basis K (2 * n)), ?_⟩
  rw [smul_proj g (basis_ne K _)]
  exact congrArg proj (by simpa only [zero, zero_add] using hn 0)

end TopologyByExample.OpenProblems.Resolved.Motion.Line
