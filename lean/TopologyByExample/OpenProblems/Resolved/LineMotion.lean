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
the lines of a filter-large family of coordinate vectors.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

/-- Projective space of the direct sum of the coordinate lines indexed by I. -/
abbrev POn (I K : Type) [Field K] := Projectivization K (V I K)

/-- The projective space for a countable basis. -/
abbrev P (K : Type) [Field K] := POn ℕ K

variable {I : Type} {p : Filter I}

/-- The stabilizer of the origin, acting linearly. -/
def groupOn (p : Filter I) (K : Type) [Field K] : Subgroup (actionOn p K) :=
  MulAction.stabilizer (actionOn p K) (0 : V I K)

variable {K : Type} [Field K]

theorem zero (g : groupOn p K) : g.val • (0 : V I K) = 0 := g.property

theorem linear (g : groupOn p K) (x : V I K) : g.val • x = g.val.val.linear x := by
  rw [motion, zero, add_zero, delta_apply]
  abel

theorem nonzero (g : groupOn p K) {x : V I K} (hx : x ≠ 0) : g.val • x ≠ 0 :=
  fun h ↦ hx (MulAction.injective g.val (h.trans (zero g).symm))

instance : MulAction (groupOn p K) (POn I K) where
  smul g := Projectivization.map g.val.val.linear.toLinearMap g.val.val.linear.injective
  one_smul p := by
    induction p using Projectivization.ind with
    | h v hv => rfl
  mul_smul g h p := by
    induction p using Projectivization.ind with
    | h v hv => rfl

theorem smul_mk (g : groupOn p K) (x : V I K) (hx : x ≠ 0) :
    g • Projectivization.mk K x hx = Projectivization.mk K (g.val • x) (nonzero g hx) := by
  have hn : g.val.val.linear x ≠ 0 := (linear g x) ▸ nonzero g hx
  change Projectivization.mk K (g.val.val.linear x) hn = _
  exact (Projectivization.mk_eq_mk_iff' K _ _ _ _).mpr
    ⟨1, (one_smul K _).trans (linear g x)⟩

theorem basis_ne (K : Type) [Field K] (i : I) : basis K i ≠ 0 := by
  intro h
  have he := congrArg (fun v : V I K ↦ v i) h
  simp [basis] at he

variable [Zero I]

/-- The line spanned by the zeroth basis vector. -/
def base (I K : Type) [Zero I] [Field K] : POn I K :=
  Projectivization.mk K (basis K 0) (basis_ne K 0)

/-- Distinguished projective point for a countable basis. -/
abbrev pt (K : Type) [Field K] : P K := base ℕ K

open scoped Classical in
/-- The line of a vector, using the distinguished point for zero. -/
def proj (x : V I K) : POn I K := if h : x ≠ 0 then Projectivization.mk K x h else base I K

theorem proj_ne {x : V I K} (hx : x ≠ 0) : proj x = Projectivization.mk K x hx :=
  dite_eq_left hx

theorem proj_rep (p : POn I K) : proj p.rep = p := by
  rw [proj_ne p.rep_ne_zero, Projectivization.mk_rep]

theorem smul_proj (g : groupOn p K) {x : V I K} (hx : x ≠ 0) :
    g • proj x = proj (g.val • x) := by
  rw [proj_ne hx, smul_mk, proj_ne (nonzero g hx)]

/-- Linear motions fixing all sufficiently late even basis vectors. -/
abbrev group (K : Type) [Field K] := groupOn evens K

instance [Countable K] : Countable (P K) :=
  Function.Surjective.countable (f := proj) fun p ↦ ⟨p.rep, proj_rep p⟩

instance [Infinite I] : Infinite (POn I K) := by
  refine Infinite.of_injective (fun n : I ↦ proj (basis K n)) ?_
  intro m n he
  dsimp only at he
  rw [proj_ne (basis_ne K m), proj_ne (basis_ne K n),
    Projectivization.mk_eq_mk_iff'] at he
  obtain ⟨a, ha⟩ := he
  by_contra h
  have e := congrArg (fun x : V I K ↦ x m) ha
  simp [basis, Finsupp.single_eq_of_ne h] at e

theorem fixed_on [p.NeBot] (g : groupOn p K) : ∃ x : POn I K, g • x = x := by
  obtain ⟨n, hn⟩ := (fixed_basis g.val).exists
  refine ⟨proj (basis K n), ?_⟩
  rw [smul_proj g (basis_ne K _)]
  exact congrArg proj (by simpa only [zero, zero_add] using hn 0)

theorem fixed (g : group K) : ∃ x : P K, g • x = x := by
  have : evens.NeBot := by unfold evens; infer_instance
  exact fixed_on g

end TopologyByExample.OpenProblems.Resolved.Motion.Line
