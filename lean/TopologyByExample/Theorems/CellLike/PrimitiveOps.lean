/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Elementary
public import TopologyByExample.Theorems.CellLike.FiniteClassifier

/-!
# Basis of the primitive operations

In positive input degree a homogeneous universal class comes from
a linear combination of words if and only if it is primitive. In
every bidegree there are only finitely many operations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {p q : ℕ}

theorem Space.finiteLevels (p : ℕ) : FiniteLevels (Space p) :=
  FiniteLevels.classifier (FiniteDegrees.of_finite _) True

instance SqOp.finite (p q : ℕ) : Finite (SqOp p q) := by
  let _ := Space.finiteLevels p q
  let _ := finite_normal (Space p) q
  exact Finite.of_injective (fun a : SqOp p q ↦
    (⟨a.val.val, Normal.from_class a.pure⟩ : {c : Co (Space p) // Normal q c}))
    fun _ _ e ↦ Subtype.ext (Subtype.ext (congrArg (fun c : {c : Co (Space p) // Normal q c} ↦
      c.val) e))

namespace Space.Frame

variable (A : Frame p)

/-- Simple generators, viewed as operations. -/
def op (i : ℕ × A.Index) : SqOp p (A.simple.deg i) :=
  SqOp.ofWord ⟨A.simpleWord i, A.simple_valid i, rfl⟩

theorem op_val (i : ℕ × A.Index) : (A.op i).val = A.simple.val i := rfl

theorem simple_mem {i : ℕ × A.Index} (h : A.simple.deg i = q) :
    A.simple.val i ∈ generated p q := by
  subst q
  exact (A.op i).property

theorem simple_independent (q : ℕ) : A.simple.Independent q :=
  A.simple.independent_of_simple (A.simple_basis.independent q)

theorem mem_iff {x : H (Space p)} :
    x ∈ generated p q ↔ ∃ s, A.simple.At q s ∧ A.simple.total s = x := by
  constructor
  · intro h
    let a : SqOp p q := ⟨x, h⟩
    exact A.simple.primitive_span A.simple_finite A.simple_basis A.primitive a.pure a.primitive
  · rintro ⟨s, hs, rfl⟩
    exact (generated p q).sum_mem fun i hi ↦ A.simple_mem (hs i hi)

theorem expand (a : SqOp p q) : ∃ s, A.simple.At q s ∧ A.simple.total s = a.val :=
  A.mem_iff.mp a.property

end Space.Frame

theorem generated_iff (hp : 0 < p) {x : H (Space p)} :
    x ∈ generated p q ↔ Pure q x.val ∧ Primitive (Space.plus p) x := by
  constructor
  · exact fun h ↦ ⟨SqOp.pure ⟨x, h⟩, SqOp.primitive ⟨x, h⟩⟩
  · rintro ⟨hd, hm⟩
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
    let A := Space.frame n
    exact A.mem_iff.mpr
      (A.simple.primitive_span A.simple_finite A.simple_basis A.primitive hd hm)

end TopologyByExample.CellLike
