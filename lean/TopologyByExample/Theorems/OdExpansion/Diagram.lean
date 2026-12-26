/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphApproxProfile

/-!
# Diagrams of radial traversals and their expansions

Each edge runs from an origin to a marked point of a ray. The expansion
of an edge first visits ray zero, then each remaining ray once and finally
returns to ray zero. The parameter on the last visit keeps the radius at
the old endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

open WordThree

/-- A connected diagram of marked, oriented edges on a star with n+1 arms.
Connectivity is expressed by constancy of binary functions constant on edges. -/
structure Diagram (n : ℕ) where
  /-- Vertices. -/
  V : Type
  /-- Oriented edges. -/
  E : Type
  /-- The origin end of each edge. -/
  lo : E → V
  /-- The nonzero end of each edge. -/
  hi : E → V
  /-- Arm and radial parameter, absent at an origin. -/
  mark : V → Mark
  /-- The arm of the nonzero end. -/
  arm : E → Fin (n + 1)
  /-- The parameter above unit height. -/
  radius : E → ℝ
  /-- Initial ends have no colour. -/
  lower : ∀ e, mark (lo e) = none
  /-- Terminal ends carry their arm and radial parameter. -/
  upper : ∀ e, mark (hi e) = some ((arm e).val, radius e)
  /-- All radial parameters lie in the unit interval. -/
  valid : ∀ x i t, mark x = some (i, t) → 0 ≤ t ∧ t ≤ 1
  /-- Binary functions cannot jump between components. -/
  connected : ∀ g : V → Bool, (∀ e, g (lo e) = g (hi e)) → ∀ x y, g x = g y

variable {n : ℕ}

namespace Diagram

variable (G : Diagram n)

/-- Undirected adjacency in a diagram. -/
def edge (x y : G.V) : Prop :=
  ∃ e, (x = G.lo e ∧ y = G.hi e) ∨ (y = G.lo e ∧ x = G.hi e)

/-- The colour of a vertex, disregarding the radius. -/
def colour (x : G.V) : Option ℕ := (G.mark x).map Prod.fst

/-- Each edge witnesses adjacency. -/
theorem adjacent (e : G.E) : G.edge (G.lo e) (G.hi e) := ⟨e, Or.inl ⟨rfl, rfl⟩⟩

/-- Adjacency does not depend on orientation. -/
theorem symm {x y} (h : G.edge x y) : G.edge y x := by
  obtain ⟨e, he⟩ := h
  exact ⟨e, he.symm⟩

/-- Every edge joins precisely one origin to a nonzero mark. -/
theorem incidence (x y : G.V) (h : G.edge x y) :
    (G.mark x = none ∧ G.mark y ≠ none) ∨ (G.mark y = none ∧ G.mark x ≠ none) := by
  obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := h <;> simp [G.lower, G.upper]

/-- The radial bounds on a traversal. -/
theorem bounds (e : G.E) : 0 ≤ G.radius e ∧ G.radius e ≤ 1 :=
  G.valid _ _ _ (G.upper e)

/-- The parameter after folding an old vertex onto arm zero. -/
def folded (x : G.V) : ℝ := ((G.mark x).map Prod.snd).getD 1

/-- The combinatorial cover conditions for the diagram. -/
abbrev Cover (δ : ℝ) := CombinatorialCover n G.edge G.mark δ

end Diagram

/-- The radial parameter at an internal peak of a traversal starting on arm i. -/
def peak (i : Fin (n + 1)) : ℝ := 1 - (i.val : ℝ) / n

/-- Expansion data as in Hoehn and Maldonado-Garcia, Definitions 6.2 and 7.2.
Only the inserted walks and their marks are needed. -/
structure Expansion (G H : Diagram n) where
  /-- Old vertices retained in the new diagram. -/
  old : G.V → H.V
  /-- The consecutive vertices of the subdivided edge. -/
  word : G.E → ℕ → H.V
  /-- The initial vertex is retained. -/
  first : ∀ e, word e 0 = old (G.lo e)
  /-- The last vertex is retained. -/
  last : ∀ e, word e (2 * n + 2) = old (G.hi e)
  /-- Every old vertex now has colour zero. -/
  kept : ∀ x, H.mark (old x) = some (0, G.folded x)
  /-- Consecutive indices are adjacent. -/
  step : ∀ e p, p < 2 * n + 2 → H.edge (word e p) (word e (p + 1))
  /-- An odd position is an origin. -/
  odd : ∀ e j, j ≤ n → H.mark (word e (2 * j + 1)) = none
  /-- The internal even positions encode the old arm. -/
  even : ∀ e j, 0 < j → j ≤ n → H.mark (word e (2 * j)) = some (j, peak (G.arm e))

namespace Diagram

variable {G : Diagram n} {δ : ℝ}

/-- Read the radial condition at a straight noncentral passage. -/
theorem radial_bound (F : G.Cover δ) {x y z v : G.V} {b : ℕ} {s t : ℝ}
    (hx : G.edge x y) (hz : G.edge y z) (hne : F.vertex x ≠ F.vertex z)
    (he : F.vertex v = F.vertex y) (hcent : F.vertex y ≠ none)
    (hy : G.mark y = some (b, s)) (hv : G.mark v = some (b, t)) (hlt : s < t) :
    t - s < δ := by
  have h₁ := ((G.incidence _ _ hx).resolve_right (by simp [hy])).1
  have h₂ := ((G.incidence _ _ hz).resolve_left (by simp [hy])).1
  have hvy : v ≠ y := by
    rintro rfl
    exact hlt.ne (Prod.mk.inj (Option.some.inj (hy.symm.trans hv))).2
  exact F.radial x y z v hx hz (fun h ↦ hne (congrArg _ h))
    (fun h ↦ by rw [h, h₁] at hv; contradiction) hvy
    (fun h ↦ by rw [h, h₂] at hv; contradiction) hne he hcent _ _ _
    (G.valid _ _ _ hy).1 hlt (G.valid _ _ _ hv).2 hy hv

end Diagram

end TopologyByExample.OdExpansion
