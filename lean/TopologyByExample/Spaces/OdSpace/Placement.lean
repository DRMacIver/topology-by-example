/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Drawing
public import TopologyByExample.Theorems.GraphApproxMarked

/-!
# Star covers of the coordinate model

A drawing furnishes the path and height data for a geometric placement.
Consequently no open cover indexed by the smaller star can have small
oscillation in all coordinates of a fixed iterate of the bonding map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

open Set Topology TopologyByExample.OdSpace

open GraphApprox unitInterval

variable {n : ℕ} {Y : Type} [TopologicalSpace Y]

/-- Radial coordinates, extended by zero beyond the last arm. -/
def height (x : OdSpace.Star n) (i : ℕ) : ℝ :=
  if h : i < n then coord ⟨i, h⟩ x else 0

theorem height_leg (i : Fin n) {r : ℝ} (hr : r ∈ Icc 0 2) :
    height (leg i r) = spoke i.val r := by
  funext j
  by_cases h : j = i.val
  · subst j
    simp [height, spoke, coord_leg i hr]
  rw [height, spoke, ite_eq_right h]
  split
  · exact coord_leg_of_ne (fun e ↦ h (congrArg Fin.val e)) _
  · rfl

namespace Drawing

variable {G : Diagram n} {p : Y → OdSpace.Star (n + 1)} (D : Drawing G p)

theorem profile (e : G.E) {r : ℝ} (hr : r ∈ Icc 0 (1 + G.radius e)) :
    height (p (D.path e r)) = spoke (G.arm e).val r := by
  rw [D.along e r hr, height_leg _ ⟨hr.1, by linarith [hr.2, (G.bounds e).2]⟩]

/-- A drawing of a diagram with no isolated vertices is a geometric placement
for the marked-cover argument. -/
def placement (hs : G.Supported) : Placement Y G.edge G.mark where
  point := D.point
  height x := height (p x)
  valid := G.valid
  incidence := G.incidence
  origin x hx i := by
    obtain ⟨e, rfl | rfl⟩ := hs x
    · rw [← D.start, D.profile _ ⟨le_rfl, by linarith [(G.bounds e).1]⟩]
      simp [spoke]
    · simp [G.upper] at hx
  branch x b t hx := by
    obtain ⟨e, rfl | rfl⟩ := hs x
    · simp [G.lower] at hx
    · rw [G.upper, Option.some.injEq, Prod.mk.injEq] at hx
      obtain ⟨rfl, rfl⟩ := hx
      rw [← D.finish, D.profile _ ⟨by linarith [(G.bounds e).1], le_rfl⟩]
  along x y b t he hx hy := by
    obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := he.elim id G.symm
    · rw [G.upper, Option.some.injEq, Prod.mk.injEq] at hy
      obtain ⟨rfl, rfl⟩ := hy
      refine ⟨⟨⟨fun s ↦ D.path e (s.val * (1 + G.radius e)), by fun_prop⟩,
        by simp [D.start], by simp [D.finish]⟩, fun s ↦ D.profile _ ?_⟩
      have h : 0 ≤ 1 + G.radius e := by linarith [(G.bounds e).1]
      exact ⟨mul_nonneg s.property.1 h, mul_le_of_le_one_left h s.property.2⟩
    · simp [G.upper] at hx

end Drawing

/-- The simultaneous radial coordinates on the star. -/
def coordinates (n : ℕ) : C(OdSpace.Star n, Fin n → ℝ) :=
  ⟨fun x i ↦ coord i x, continuous_pi continuous_coord⟩

/-- Every cover indexed by the smaller star has a member on which the
image under the k-th iterate of the bonding map has large diameter. -/
theorem large_member (hn : 2 ≤ n) {δ : ℝ} (hδ : 0 < δ) (hd : δ ≤ 1 / 3)
    (he : δ ≤ 1 / (n : ℝ)) (k : ℕ) {U : Vertex n → Set (OdSpace.Star (n + 1))}
    (hU : StarCover U) :
    ∃ u, ∃ x ∈ U u, ∃ y ∈ U u,
      δ ≤ dist (coordinates _ (bond^[k] x)) (coordinates _ (bond^[k] y)) := by
  obtain ⟨D⟩ := Drawing.iter n k
  let P := D.placement (Diagram.supported n k)
  have h : ¬ P.Small U δ := fun hs ↦
    Diagram.obstruction hn he k (P.combinatorial_cover hU hδ hd hs)
  unfold Placement.Small at h
  push Not at h
  obtain ⟨u, x, hx, y, hy, b, hb⟩ := h
  change δ ≤ height (bond^[k] x) b - height (bond^[k] y) b at hb
  have hlt : b < n + 1 := by
    by_contra hge
    simp only [height, hge, ↓reduceDIte, sub_zero] at hb
    exact hδ.not_ge hb
  let i : Fin (n + 1) := ⟨b, hlt⟩
  refine ⟨u, x, hx, y, hy, le_trans ?_ (dist_le_pi_dist _ _ i)⟩
  rw [Real.dist_eq]
  simp only [height, hlt, ↓reduceDIte] at hb
  exact hb.trans (le_abs_self _)

end TopologyByExample.OdExpansion
