/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
public import Mathlib.Data.ZMod.Basic

/-!
# Singular cochains modulo two

We work with linear functionals on concrete singular chains. The coboundary
evaluates on a simplex as a sum of the values on all its faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWPower

open Convexity

/-- Coefficients for the square operation. -/
abbrev F := ZMod 2

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- Singular simplices in a fixed degree. -/
abbrev Simplex (X : Type) [TopologicalSpace X] (n : ℕ) := C(StdSimplex ℝ (Fin (n + 1)), X)

/-- Singular chains modulo two. -/
abbrev Chains (X : Type) [TopologicalSpace X] (n : ℕ) := ConcreteChain F X n

/-- A cochain assigns a scalar to each chain, linearly. -/
abbrev Co (X : Type) [TopologicalSpace X] (n : ℕ) := Chains X n →ₗ[F] F

/-- Coboundary of a cochain. -/
def δ (a : Co X n) : Co X (n + 1) := a.comp (concreteBoundary F X n)

/-- Pullback along a continuous map. -/
def pull (f : C(X, Y)) (a : Co Y n) : Co X n := a.comp (concreteMapChain F f n)

/-- A cochain of positive degree is exact if it is a coboundary. -/
def Exact (a : Co X (n + 1)) : Prop := ∃ b : Co X n, δ b = a

/-- Evaluate on a single simplex. -/
def atSimplex (a : Co X n) (s : Simplex X n) : F := a (Finsupp.single s 1)

/-- Linear extension from values on simplices. -/
def ofFn (a : Simplex X n → F) : Co X n :=
  Finsupp.lsum F fun s ↦ LinearMap.smulRight (LinearMap.id (R := F) (M := F)) (a s)

@[simp] theorem atSimplex_ofFn (a : Simplex X n → F) (s : Simplex X n) :
    atSimplex (ofFn a) s = a s := by
  simp [atSimplex, ofFn]

@[simp] theorem atSimplex_pull (f : C(X, Y)) (a : Co Y n) (s : Simplex X n) :
    atSimplex (pull f a) s = atSimplex a (f.comp s) := by
  simp [atSimplex, pull]

@[ext] theorem co_ext {a b : Co X n} (h : ∀ s, atSimplex a s = atSimplex b s) : a = b := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  change a (Finsupp.single s r) = b (Finsupp.single s r)
  rcases (show ∀ c : F, c = 0 ∨ c = 1 by decide) r with rfl | rfl
  · simp
  · exact h s

theorem atSimplex_δ (a : Co X n) (s : Simplex X (n + 1)) :
    atSimplex (δ a) s = ∑ i : Fin (n + 2), atSimplex a (s.comp (stdFaceMap i)) := by
  have h : (-1 : F) = 1 := by decide
  simp [atSimplex, δ, h]

@[simp] theorem pull_pull {Z : Type} [TopologicalSpace Z] (g : C(Y, Z)) (f : C(X, Y))
    (a : Co Z n) : pull f (pull g a) = pull (g.comp f) a := by
  simp [pull, concreteMapChain_comp, LinearMap.comp_assoc]

@[simp] theorem δ_pull (f : C(X, Y)) (a : Co Y n) : δ (pull f a) = pull f (δ a) := by
  simp only [δ, pull, LinearMap.comp_assoc, concreteBoundary_comp_mapChain]

@[simp] theorem δ_δ (a : Co X n) : δ (δ a) = 0 := by
  simp [δ, LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary]

@[simp] theorem δ_add (a b : Co X n) : δ (a + b) = δ a + δ b := rfl

@[simp] theorem pull_add (f : C(X, Y)) (a b : Co Y n) :
    pull f (a + b) = pull f a + pull f b := rfl

@[simp] theorem pull_zero (f : C(X, Y)) : pull f (0 : Co Y n) = 0 := rfl

@[simp] theorem δ_zero : δ (0 : Co X n) = 0 := rfl

end TopologyByExample.CWPower
