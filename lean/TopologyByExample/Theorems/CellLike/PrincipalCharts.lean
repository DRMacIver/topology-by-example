/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Trivialization
public import TopologyByExample.Theorems.CellLike.Transgressive

/-!
# Charts and transgressions of principal extensions

Choose primitives over each simplex independently. Since all positive
degree primitives vanish on vertices, the restrictions to every fibre
chart agree without compatibility assumptions on the choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Classifier

variable {B E : SSet.{0}} {K : Type} {g : K → ℕ} {f : E ⟶ B} {n : ℕ}

namespace Principal

variable (P : Principal f g)

/-- Chosen product coordinates over a simplex. -/
def onSimplex (x : B _⦋n⦌) : P.Trivialization (SSet.yonedaEquiv.symm x) := by
  let e := P.exists_primitive (SSet.yonedaEquiv.symm x)
  exact (P.trivialize _ e.choose e.choose_spec.1 e.choose_spec.2).choose

/-- Charts of the principal extension. -/
def charts : Charts f (EM g) where
  chart x := (P.onSimplex x.val).map
  over x := (P.onSimplex x.val).over
  fiber x u y h := (P.onSimplex x.val).fiber u y h

theorem trace (k : K) (hk : 0 < g k) : Trace P.charts (P.b k) (cocycle g k) :=
  fun _ x i ↦ (P.onSimplex x.val).trace _ k hk i

/-- The primary family of transgressions. -/
def primary (h : ∀ k, 0 < g k) : Transgressive P.charts K where
  deg := g
  positive := h
  a := P.a
  b := P.b
  v := cocycle g
  norm_a := P.closed.normal
  norm_b := P.normal
  pure_v k := (Classifier.normal g True k).pure
  cycle_a := P.closed.cycle
  cycle_v := Classifier.cycle g
  trace k := P.trace k (h k)
  differential := P.boundary

end Principal

namespace Classifier

/-- The array of fundamental cohomology classes. -/
def fundamental (g : K → ℕ) : Family (EM g) K :=
  ⟨g, fun k ↦ cl (cocycle g k), fun k ↦ (normal g True k).pure.on_cl⟩

theorem path_base (h : ∀ k, 0 < g k) :
    ((Principal.path g).primary h).base = fundamental (raise g) := rfl

theorem path_fibre (h : ∀ k, 0 < g k) :
    ((Principal.path g).primary h).fibre = fundamental g := rfl

end Classifier

end TopologyByExample.CellLike
