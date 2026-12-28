/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Charts

/-!
# Patching relative cochains over a single layer

A cochain relative to the base boundary in each chart gives one
cochain on the whole space. No compatibility on neighboring charts
is needed, by uniqueness of nondegenerate expression.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Charts

variable {B E X : SSet.{0}} {f : E ⟶ B} {p n : ℕ} (C : Charts f X)

/-- A simplex in a chart over the complement of the base boundary. -/
structure Position (B X : SSet.{0}) (p n : ℕ) where
  /-- The base cell. -/
  x : B.nonDegenerate p
  /-- The simplex in product coordinates. -/
  z : (Simplex p ⊗ X) _⦋n⦌
  interior : z.1 ∉ (SSet.boundary p).obj _

/-- Map a chart coordinate to the total space. -/
def locate (u : Position B X p n) : E _⦋n⦌ := (C.chart u.x).app _ u.z

theorem locate_inj : Function.Injective (C.locate (p := p) (n := n)) := by
  rintro ⟨x, u, hu⟩ ⟨y, v, _⟩ h
  obtain ⟨rfl, rfl⟩ := C.chart_unique x y u v hu h
  rfl

/-- Patch the local values on the open cells, using zero elsewhere. -/
def patch (v : B.nonDegenerate p → Co (Simplex p ⊗ X)) : Co E :=
  fun t ↦ Function.extend (C.locate (p := p)) (fun u ↦ v u.x (.mk u.z)) 0 t.simplex

theorem patch_weight (v : B.nonDegenerate p → Co (Simplex p ⊗ X)) : W f p (C.patch v) := by
  refine W.mk fun n x hx ↦ ?_
  have he : ¬∃ u : Position B X p n, C.locate u = x := by
    rintro ⟨u, rfl⟩
    exact u.interior ((C.skeleton_iff_boundary _ _).mp hx)
  exact Function.extend_apply' _ _ _ he

theorem patch_chart {v : B.nonDegenerate p → Co (Simplex p ⊗ X)}
    (x : B.nonDegenerate p) (hv : Rel (Cell.wall p ⊥) (v x)) :
    pull (C.chart x) (C.patch v) = v x := by
  funext z
  by_cases h : z.simplex.1 ∈ (SSet.boundary p).obj _
  · have he : z.simplex ∈ (Cell.wall p (⊥ : X.Subcomplex)).obj _ :=
      Or.inr ⟨h, Set.mem_univ _⟩
    rw [rel_iff.mp (C.chart_wall x (C.patch_weight v)) z he, rel_iff.mp hv z he]
  · exact C.locate_inj.extend_apply (fun u ↦ v u.x (.mk u.z)) 0 ⟨x, z.simplex, h⟩

theorem patch_boundary {a : Co E} (h : W f p a)
    (hs : ∀ x : B.nonDegenerate p, ∃ v, Rel (Cell.wall p ⊥) v ∧ pull (C.chart x) a = d v) :
    ∃ u, W f p u ∧ W f (p + 1) (a + d u) := by
  choose v hv he using hs
  refine ⟨_, C.patch_weight v, C.successor (h.add (C.patch_weight v).on_d) ?_⟩
  intro x
  rw [map_add, ← d_pull, C.patch_chart x (hv x), he x, twice_zero]

theorem chart_closed {a : Co E} (x : B.nonDegenerate p) (h : W f (p + 1) (d a)) :
    d (pull (C.chart x) a) = 0 := by
  rw [d_pull, C.chart_zero x h]

theorem chart_decomposition {a : Co E} (x : B.nonDegenerate p)
    (h : W f p a) (hd : W f (p + 1) (d a)) :
    ∃ b, d b = 0 ∧ ∃ u, Rel (Cell.wall p ⊥) u ∧
      pull (C.chart x) a = cross (Cell.fund p) b + d u := by
  obtain ⟨b, -, hb, u, hu, e⟩ := Cell.decompose (C.chart_wall x h) (C.chart_closed x hd)
  exact ⟨b, hb, u, hu, e⟩

end Charts

end TopologyByExample.CellLike
