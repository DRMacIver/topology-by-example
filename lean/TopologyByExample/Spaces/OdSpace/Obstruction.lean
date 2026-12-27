/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Limit
public import TopologyByExample.Spaces.OdSpace.Placement
import TopologyByExample.Theorems.GraphApproxDescent
import TopologyByExample.Theorems.GraphApproxCompact
import TopologyByExample.Theorems.GraphApproxMesh
import TopologyByExample.Theorems.TinyBundle037

/-!
# A uniform obstruction to maps with small fibres

No map to a star with one fewer arm can separate all pairs which are
far apart at stage zero. Pull back arbitrarily fine star covers of the
target, descend them to a finite stage and use the diagram obstruction.
Compactness then gives an actual coincidence of values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdSpace

open Set Topology

open Function SequentialInverseLimit GraphApprox OdExpansion

variable {n : ℕ}

/-- The zero-th projection is computed from any later projection by iterating the bond. -/
theorem iterate_stage (k : ℕ) (x : Space n) :
    bond^[k] (stage n k x) = stage n 0 x := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iterate_succ_apply, bond_stage, ih]

/-- At stage zero a member of every open cover indexed by the smaller star
has oscillation at least δ in the radial coordinates. -/
theorem cover_obstruction (hn : 2 ≤ n) {δ : ℝ} (hδ : 0 < δ)
    (hd : δ ≤ 1 / 3) (he : δ ≤ 1 / (n : ℝ)) {U : Vertex n → Set (Space n)}
    (hU : StarCover U) :
    ∃ u, ∃ x ∈ U u, ∃ y ∈ U u,
      δ ≤ dist (coordinates _ (stage n 0 x)) (coordinates _ (stage n 0 y)) := by
  obtain ⟨k, hk⟩ := hU.descend (Y := fun _ ↦ Star (n + 1)) (stage n)
    (fun hij ↦ projection_eq_of_le (X := fun _ ↦ Star (n + 1)) (system n) hij)
    (fun h ↦ Subtype.ext (funext h)) (surjective_stage n)
  obtain ⟨V, hV, hs⟩ := hk k le_rfl
  obtain ⟨u, a, ha, b, hb, h⟩ := large_member hn hδ hd he k hV
  obtain ⟨x, rfl⟩ := surjective_stage n k a
  obtain ⟨y, rfl⟩ := surjective_stage n k b
  rw [iterate_stage, iterate_stage] at h
  exact ⟨u, x, hs u ha, y, hs u hb, h⟩

/-- Every map to a star with one fewer arm identifies a pair separated by
at least δ in the radial coordinates of the initial stage. -/
theorem collision (hn : 2 ≤ n) {δ : ℝ} (hδ : 0 < δ)
    (hd : δ ≤ 1 / 3) (he : δ ≤ 1 / (n : ℝ)) (q : C(Space n, Star n)) :
    ∃ x y, q x = q y ∧
      δ ≤ dist (coordinates _ (stage n 0 x)) (coordinates _ (stage n 0 y)) := by
  let f := (coordinates n).comp q
  have hz (x : Space n) (i : Fin n) (hi : 0 < f x i) : (q x).val i ≠ 0 := by
    intro h
    change 0 < coord i (q x) at hi
    simp [coord, h] at hi
  have h (ε : ℝ) (hε : 0 < ε) := star_mesh f (fun x i ↦ (coord_mem i (q x)).1)
    (fun x i j hi hj ↦ (q x).property i j (hz x i hi) (hz x j hj)) hε
  let g := (coordinates _).comp (stage n 0)
  have h' (ε : ℝ) (hε : 0 < ε) : ∃ x y, δ ≤ dist (g x) (g y) ∧ dist (f x) (f y) < ε := by
    obtain ⟨U, hU, hdia⟩ := h ε hε
    obtain ⟨u, x, hx, y, hy, hxy⟩ := cover_obstruction hn hδ hd he hU
    exact ⟨x, y, hxy, hdia u x hx y hy⟩
  obtain ⟨x, y, hf, hg⟩ := collision_of_arbitrarily_close f g h'
  refine ⟨x, y, Subtype.ext (funext fun i ↦ Subtype.ext ?_), hg⟩
  exact mul_left_cancel₀ (two_ne_zero' ℝ) (congrFun hf i)

private theorem uniform_bound {X : Type} [MetricSpace X] [CompactSpace X]
    {m : ℕ} (g : C(X, Fin m → ℝ)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ε > 0, ∀ {x y : X}, dist x y < ε → dist (g x) (g y) < δ :=
  Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) δ hδ

/-- There is a fixed positive lower bound on the largest fibre diameter of
any continuous map from the limit to the star with one fewer arm. -/
theorem large_fibre (hn : 2 ≤ n) : letI := metric n
    ∃ ε : ℝ, 0 < ε ∧ ∀ q : C(Space n, Star n), ∃ x y, q x = q y ∧ ε ≤ dist x y := by
  let := metric n
  let δ : ℝ := min (1 / 3) (1 / (n : ℝ))
  have hn' : 0 < n := by omega
  have hδ : 0 < δ := by unfold δ; positivity
  let g := (coordinates _).comp (stage n 0)
  obtain ⟨ε, hε, hg⟩ := uniform_bound g hδ
  refine ⟨ε, hε, fun q ↦ ?_⟩
  obtain ⟨x, y, hxy, hd⟩ := collision hn hδ (min_le_left _ _) (min_le_right _ _) q
  exact ⟨x, y, hxy, le_of_not_gt (fun he ↦ hd.not_gt (hg he))⟩

end TopologyByExample.OdSpace
