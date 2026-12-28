/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Classifier
public import TopologyByExample.Theorems.CellLike.ZeroClass

/-!
# Universal cocycles and the differential map

The universal coordinates satisfy the normalization and cocycle conditions
on every simplex. The coboundaries of the coordinates on the space of
arbitrary cochains therefore define a map into the next cocycle space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {K : Type} {X Y : SSet.{0}} {g : K → ℕ} {P : Prop} {n : ℕ}

/-- Raise the degrees by one. -/
def raise (g : K → ℕ) (k : K) := g k + 1

namespace Classifier

theorem normal (g : K → ℕ) (P : Prop) (k : K) : Normal (g k) (universal g P k) := by
  constructor
  · intro x hx
    exact (x.simplex.property.normal k).pure (Op.top x.dim) hx
  · intro x hx
    obtain ⟨m, hm, u, y, he⟩ := hx
    rw [universal, ← he]
    let t := (Op.top x.dim).map (SSet.stdSimplex.map u)
    exact (y.property.normal k).nrm t (Simplex.high_degenerate t hm)

theorem admissible (g : K → ℕ) (P : Prop) : Admissible g P (universal g P) := by
  intro k
  refine ⟨normal g P k, fun hp ↦ ?_⟩
  funext x
  rw [← pull_top (d (universal g P k)) x, ← d_pull, on_simplex,
    (x.simplex.property k).2 hp, Pi.zero_apply, Pi.zero_apply]

theorem cycle (g : K → ℕ) (k : K) : d (universal g True k) = 0 :=
  (admissible g True).cycle k

theorem zero_map (g : K → ℕ) (P : Prop) (X : SSet.{0}) :
    ∃ f : X ⟶ classifier g P, ∀ k, pull f (universal g P k) = 0 :=
  ⟨classify (Admissible.zero X g P), fun k ↦ pull_classify _ k⟩

/-- The zero simplex in any dimension. -/
def origin (g : K → ℕ) (P : Prop) (n : ℕ) : classifier g P _⦋n⦌ :=
  ⟨_, Admissible.zero (Simplex n) g P⟩

theorem unique_simplex (h : ∀ k, n < g k) (x : classifier g P _⦋n⦌) : x = origin g P n := by
  refine Subtype.ext (funext fun k ↦ ?_)
  exact Simplex.high_zero (x.property.normal k).pure (x.property.normal k).nrm (h k)

theorem scalar (h : ∀ k, 0 < g k) (P : Prop) : ScalarZero (classifier g P) :=
  scalarZero_of_one_vertex (origin g P _) (unique_simplex h)

/-- Universal normalized cochains for the path object. -/
abbrev coord (g : K → ℕ) : K → Co (Paths g) := universal g False

/-- Universal normalized cocycles. -/
abbrev cocycle (g : K → ℕ) : K → Co (EM g) := universal g True

theorem admissible_differential (g : K → ℕ) :
    Admissible (raise g) True (fun k ↦ d (coord g k)) :=
  fun k ↦ ⟨(normal g False k).diff, fun _ ↦ d_d _⟩

/-- The differential from arbitrary normalized cochains to cocycles. -/
def differential (g : K → ℕ) : Paths g ⟶ EM (raise g) :=
  classify (admissible_differential g)

theorem pull_differential (g : K → ℕ) (k : K) :
    pull (differential g) (cocycle (raise g) k) = d (coord g k) :=
  pull_classify _ _

/-- The universal inclusion of closed cochains into all cochains. -/
def incl (g : K → ℕ) : EM g ⟶ Paths g :=
  classify (a := cocycle g) (g := g) (fun k ↦ ⟨normal g True k, False.elim⟩)

theorem pull_incl (g : K → ℕ) (k : K) : pull (incl g) (coord g k) = cocycle g k :=
  pull_classify _ _

theorem ext_em {f f' : X ⟶ EM g}
    (h : ∀ k, pull f (cocycle g k) = pull f' (cocycle g k)) : f = f' := ext h

theorem ext_paths {f f' : X ⟶ Paths g}
    (h : ∀ k, pull f (coord g k) = pull f' (coord g k)) : f = f' := ext h

end Classifier

end TopologyByExample.CellLike
