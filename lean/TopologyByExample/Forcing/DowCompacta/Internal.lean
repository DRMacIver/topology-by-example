/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Model.Sections

/-!
# Systems of compact neighbourhoods in a transitive model

The rows of a binary relation are the proposed neighbourhoods.
Each row is countable and has its largest point as index. A test
against one other row has a constant answer near the index. We
ask for a countable colouring only on bounded initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- A point belongs to one of the rows indexed by a member of `F`. -/
def Hit (H F x : ZFSet.{u}) : Prop := ∃ y ∈ F, ZFSet.pair y x ∈ H

/-- Removing the rows in `F` from the row of `x` makes the row of `y` constant. -/
def Agreement (d H x y F : ZFSet.{u}) : Prop :=
  ∀ t ∈ d, ZFSet.pair x t ∈ H → ¬ Hit H F t → (ZFSet.pair y t ∈ H ↔ ZFSet.pair y x ∈ H)

/-- The local conditions on the system up to the ordinal `d`. -/
def Rows (V : Set ZFSet.{u}) (d H : ZFSet.{u}) : Prop :=
  ∀ x ∈ d, ZFSet.pair x x ∈ H ∧
    (∀ t ∈ d, ZFSet.pair x t ∈ H → t = x ∨ t ∈ x) ∧
    (∃ K ∈ V, IsCountableIn V K ∧ ∀ t ∈ d, ZFSet.pair x t ∈ H → t ∈ K) ∧
    ∀ y ∈ d, ∃ F ∈ V, IsFiniteIn V F ∧ F ⊆ x ∧
      (∀ z ∈ F, ZFSet.pair x z ∈ H) ∧ Agreement d H x y F

/-- A code assigning the colour `n` to the nonincidence `(x,y)`. -/
def mark (x y n : ZFSet.{u}) := ZFSet.pair (ZFSet.pair x y) n

/-- Equal colours forbid cross incidences. -/
def Safe (d H c : ZFSet.{u}) : Prop :=
  ∀ x ∈ d, ∀ y ∈ d, ∀ a ∈ d, ∀ b ∈ d, ∀ n ∈ ZFSet.omega,
    mark x y n ∈ c → mark a b n ∈ c → ZFSet.pair b x ∉ H

/-- A countable family of rectangles covering the complement of the relation. -/
def Special (d H c : ZFSet.{u}) : Prop :=
  Safe d H c ∧ ∀ x ∈ d, ∀ y ∈ d, ZFSet.pair y x ∉ H → ∃ n ∈ ZFSet.omega, mark x y n ∈ c

/-- Some row meets `D` infinitely often. -/
def Captured (V : Set ZFSet.{u}) (d H D : ZFSet.{u}) : Prop :=
  ∃ y ∈ d, ∀ F ∈ V, IsFiniteIn V F → ∃ t ∈ D, ZFSet.pair y t ∈ H ∧ t ∉ F

/-- The requirements for the completed system. -/
def Complete (V : Set ZFSet.{u}) (d H : ZFSet.{u}) : Prop :=
  Rows V d H ∧ (∀ b ∈ d, ∃ c ∈ V, Special b H c) ∧
    ∀ D ∈ V, D ⊆ d → IsCountableIn V D → ¬ IsFiniteIn V D → Captured V d H D

/-- The model contains a compact neighbourhood system of length `ω₂`. -/
def PrincipleIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ H ∈ V, Complete V (aleph2In V) H

variable {V : Set ZFSet.{u}} {d H x t : ZFSet.{u}}

theorem Rows.self (h : Rows V d H) (hx : x ∈ d) : ZFSet.pair x x ∈ H := (h x hx).1

theorem Rows.lower (h : Rows V d H) (hx : x ∈ d) (ht : t ∈ d) (hxt : ZFSet.pair x t ∈ H) :
    t = x ∨ t ∈ x := (h x hx).2.1 t ht hxt

theorem Rows.small (h : Rows V d H) (hx : x ∈ d) :
    ∃ K ∈ V, IsCountableIn V K ∧ ∀ t ∈ d, ZFSet.pair x t ∈ H → t ∈ K :=
  (h x hx).2.2.1

theorem Rows.agree (h : Rows V d H) (hx : x ∈ d) {y : ZFSet.{u}} (hy : y ∈ d) :
    ∃ F ∈ V, IsFiniteIn V F ∧ F ⊆ x ∧ (∀ z ∈ F, ZFSet.pair x z ∈ H) ∧
      Agreement d H x y F := (h x hx).2.2.2 y hy

end TopologyByExample.Forcing.DowCompacta
