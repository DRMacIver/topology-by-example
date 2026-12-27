/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Point

/-!
# Principal extensions by adjoining primitives

A principal extension represents the problem of supplying normalized
primitives for a family of closed cochains. The universal example is
the map sending an arbitrary cochain array to its differential. Its
domain is contractible by interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {K : Type} {g : K → ℕ} {f : E ⟶ B}

namespace Classifier

/-- A simplicial contraction of the cochain space. -/
def contract (g : K → ℕ) : Simplex 1 ⊗ Paths g ⟶ Paths g :=
  classify (a := fun k ↦ interpolate (coord g k)) (g := g) fun k ↦
    ⟨(normal g False k).interpolate, False.elim⟩

theorem pull_contract (g : K → ℕ) (k : K) :
    pull (contract g) (coord g k) = interpolate (coord g k) := pull_classify _ _

theorem paths_acyclic (g : K → ℕ) : PositiveAcyclic (Paths g) := by
  obtain ⟨e, he⟩ := zero_map g False (Simplex 0)
  refine positive_acyclic_of_homotopy (contract g) e ?_ ?_
  · apply ext_paths
    intro k
    rw [pull_comp, pull_contract, interpolate_zero, pull_comp,
      show pull e (coord g k) = 0 from he k, map_zero]
  · apply ext_paths
    intro k
    rw [pull_comp, pull_contract, interpolate_one, pull_id]

end Classifier

/-- A simplicial extension characterized by freely adjoining normalized
cochains with specified differential. -/
structure Principal (f : E ⟶ B) (g : K → ℕ) where
  /-- The obstruction cochains. -/
  a : K → Co B
  /-- The universal primitives. -/
  b : K → Co E
  closed : Admissible (raise g) True a
  normal : ∀ k, Normal (g k) (b k)
  boundary : ∀ k, d (b k) = pull f (a k)
  property : ∀ {Y : SSet.{0}} (h : Y ⟶ B) (z : K → Co Y),
    (∀ k, Normal (g k) (z k)) → (∀ k, d (z k) = pull h (a k)) →
    ∃! v : Y ⟶ E, v ≫ f = h ∧ ∀ k, pull v (b k) = z k

namespace Principal

open Classifier

/-- The path object is the principal extension given by the universal cocycles. -/
def path (g : K → ℕ) : Principal (differential g) g where
  a := cocycle (raise g)
  b := coord g
  closed := admissible _ _
  normal := Classifier.normal g False
  boundary k := (pull_differential g k).symm
  property {Y} h z hn hd := by
    have hz : Admissible g False z := fun k ↦ ⟨hn k, False.elim⟩
    have he (k : K) : pull (classify hz) (coord g k) = z k := pull_classify hz k
    refine ⟨classify hz, ⟨?_, he⟩, fun v hv ↦ ext_paths fun k ↦ (hv.2 k).trans (he k).symm⟩
    apply ext_em
    intro k
    rw [pull_comp, pull_differential, ← d_pull, he, hd]

variable (P : Principal f g)

theorem ext {u v : X ⟶ E} (hp : u ≫ f = v ≫ f)
    (hb : ∀ k, pull u (P.b k) = pull v (P.b k)) : u = v := by
  have hd (k) : d (pull v (P.b k)) = pull (v ≫ f) (P.a k) := by
    rw [d_pull, P.boundary, pull_comp]
  exact (P.property _ _ (fun k ↦ (P.normal k).pull v) hd).unique ⟨hp, hb⟩ ⟨rfl, fun _ ↦ rfl⟩

theorem exists_primitive {n : ℕ} (u : Simplex n ⟶ B) :
    ∃ z : K → Co (Simplex n), (∀ k, Normal (g k) (z k)) ∧
      ∀ k, d (z k) = pull u (P.a k) := by
  have h (k : K) : ∃ z, Normal (g k) z ∧ d z = pull u (P.a k) := by
    have hu := P.closed.pullback u
    exact (hu.normal k).primitive (hu.cycle k)
      ((positiveAcyclic_iff.mp (Simplex.positive_acyclic n)) (hu.normal k).pure (hu.cycle k))
  choose z hn he using h
  exact ⟨z, hn, he⟩

end Principal

end TopologyByExample.CellLike
