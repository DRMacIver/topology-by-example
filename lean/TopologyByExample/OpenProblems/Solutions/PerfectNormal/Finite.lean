/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Finiteness in transitive models

A finite collection of elements of a transitive model is itself represented in the
model. Finiteness of a set in the model agrees with finiteness of its set of members.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {A : ZFSet.{0}}

omit [TransitiveModel M] in
/-- The members of an internally finite set form a finite set. -/
theorem finite_members {F : ZFSet.{0}} (hF : IsFiniteIn M F) :
    Set.Finite {x : ZFSet.{0} | x ∈ F} := by
  obtain ⟨n, f, _, hf, hs⟩ := hF
  apply (Set.finite_range (fun i : Fin n ↦ apply f (zfNat i.val))).subset
  intro x hx
  obtain ⟨j, hj, hjx⟩ := hs.2 x hx
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj)
  exact ⟨⟨m, zfNat_mem_iff.mp hj⟩, apply_eq_of_mem (isFunction_of_isFunc hf.1) hjx⟩

/-- A finite set of model elements is coded by an internally finite set. -/
theorem realize_finite_aux {B : Set ZFSet.{0}} (hf : B.Finite) (hm : ∀ b ∈ B, b ∈ M) :
    ∃ C ∈ M, C.toSet = B ∧ IsFiniteIn M C := by
  induction B, hf using Set.Finite.induction_on with
  | empty =>
    refine ⟨∅, empty_mem M, ?_, isFiniteIn_empty⟩
    exact Set.ext fun x ↦ iff_of_false (ZFSet.notMem_empty x) (Set.notMem_empty x)
  | @insert a S _ _ ih =>
    obtain ⟨C, hc, he, hcf⟩ := ih fun b hb ↦ hm b (Set.mem_insert_of_mem _ hb)
    have ha := hm a (Set.mem_insert _ _)
    refine ⟨insert a C, insert_mem ha hc, ?_, isFiniteIn_insert ha hc hcf⟩
    rw [← he]
    exact Set.ext fun _ ↦ ZFSet.mem_insert_iff.trans Set.mem_insert_iff.symm

/-- Every finite set of elements of M belongs to M. -/
theorem realize_finite {B : Set ZFSet.{0}} (hf : B.Finite) (hm : ∀ b ∈ B, b ∈ M) :
    ∃ C ∈ M, C.toSet = B := by
  obtain ⟨C, hc, he, _⟩ := realize_finite_aux hf hm
  exact ⟨C, hc, he⟩

/-- Finiteness is absolute for transitive models. -/
theorem finite_internal_iff (hA : A ∈ M) : IsFiniteIn M A ↔ A.toSet.Finite := by
  constructor
  · exact finite_members
  · intro hf
    obtain ⟨C, _, he, hcf⟩ := realize_finite_aux hf fun _ h ↦ trans hA h
    have h : C = A := ZFSet.ext fun x ↦ Set.ext_iff.mp he x
    exact h ▸ hcf

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
