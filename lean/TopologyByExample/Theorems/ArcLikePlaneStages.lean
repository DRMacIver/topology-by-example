/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikePlaneCharts
public import TopologyByExample.Theorems.ArcLikeRepresentation

/-!
# Recursive plane-arc approximations preserving separation

Exact compatible interval coordinates with shrinking fibers determine plane
maps through ambient charts. Each successive chart is chosen close enough to
preserve every earlier separation bound after taking the uniform limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.ArcLike

/-- Compose an interval coordinate with the central arc of an ambient chart. -/
def planeMap {X : Type*} [TopologicalSpace X] (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ))
    (g : C(X, I)) : C(X, ℝ × ℝ) where
  toFun x := H ((g x : ℝ), 0)
  continuous_toFun := H.continuous.comp
    ((continuous_subtypeVal.comp g.continuous).prodMk continuous_const)

/-- An ambient chart does not enlarge the fibers of an interval coordinate. -/
theorem hasSmallFibers_planeMap {X : Type*} [MetricSpace X] (H : (ℝ × ℝ) ≃ₜ (ℝ × ℝ))
    (g : C(X, I)) {ε : ℝ} (hg : HasSmallFibers g ε) : HasSmallFibers (planeMap H g) ε := by
  intro x y he
  exact hg x y (Subtype.ext (congrArg Prod.fst (H.injective he)))

/-- A plane stage stores an actual ambient chart and the earlier separation radii. -/
structure PlaneStage {X : Type*} [MetricSpace X] (g : ℕ → C(X, I)) (n : ℕ) where
  /-- The ambient homeomorphism defining the current arc. -/
  chart : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)
  /-- Stored separation radii. -/
  radius : ℕ → ℝ
  /-- Every stored radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Points far apart in X remain quantitatively separated in the current plane map. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (planeMap chart (g n) x) (planeMap chart (g n) y)

variable {X : Type*} [MetricSpace X] [CompactSpace X]
variable (g : ℕ → C(X, I)) (hg : ∀ n, HasSmallFibers (g n) (1 / ((n : ℝ) + 1)))

include hg in
/-- The identity chart supplies the initial separating plane stage. -/
theorem exists_initial_planeStage : Nonempty (PlaneStage g 0) := by
  let H := Homeomorph.refl (ℝ × ℝ)
  obtain ⟨r, hr, _, hsep⟩ := (hasSmallFibers_planeMap H (g 0) (hg 0)).exists_separation_radius
  exact ⟨{ chart := H
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           separates := hsep }⟩

include hg in
/-- Extend a plane stage by an actual nearby ambient chart with all earlier tail bounds. -/
theorem exists_next_planeStage (f : ℕ → C(I, I))
    (hbond : ∀ n x, f n (g (n + 1) x) = g n x) (n : ℕ) (P : PlaneStage g n) :
    ∃ Q : PlaneStage g (n + 1), (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      ∀ i, i ≤ n → ∀ x, dist (planeMap P.chart (g n) x)
        (planeMap Q.chart (g (n + 1)) x) ≤ P.radius i / 2 / 2 ^ n := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨G, hG⟩ := exists_approximating_plane_chart P.chart (f n) hη
  obtain ⟨r, hr, _, hsep⟩ :=
    (hasSmallFibers_planeMap G (g (n + 1)) (hg (n + 1))).exists_separation_radius
  let Q : PlaneStage g (n + 1) :=
    { chart := G
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_⟩
  intro i hi x
  have hnear := hG (g (n + 1) x)
  rw [hbond n x, dist_comm] at hnear
  exact hnear.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))

end TopologyByExample.ArcLike
