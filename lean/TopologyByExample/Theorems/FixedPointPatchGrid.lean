/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPatchRegions
public import TopologyByExample.Theorems.FixedPointTame
import TopologyByExample.Theorems.FixedPointBoxCompression
import TopologyByExample.Theorems.FixedPointChartGrid
import TopologyByExample.Theorems.FixedPointFaceChart
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Positivity

/-!
# Detecting disjoint chart box covers by a sequence of grids

Exhaust the open regions between the initial chart boundaries by
compacta. Inside each region choose grids of decreasing mesh. Every
compact set missing all the selected boundaries eventually lies in
these grids, hence admits arbitrarily fine disjoint box covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} [NeZero m] {X : Type} [MetricSpace X] {K O : Set X}
local notation "V" => (Fin m → ℝ)

private theorem patch_grid_step {n : ℕ} {W : Fin n → Set X} {e : Fin n → V → X}
    (he : ∀ i, IsOpenEmbedding (e i)) (heO : ∀ i, e i '' ball 0 1 ⊆ O)
    (hw : ∀ i, IsOpen (W i) ∧ W i ⊆ e i '' ball 0 (1 / 2))
    (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (hk : IsCompact K) (hs : K ⊆ ⋃ i, W i) {ε : ℝ} (hε : 0 < ε) :
    ∃ B : Set X, IsCompact B ∧ IsotopyAvoidable B ∧ B ⊆ O ∧
      ∀ L ⊆ K, Disjoint L B → InChartBoxes m ε L := by
  obtain ⟨k, u, p, r, hr, hsmall, hdis, hcov⟩ := chart_grid e he hw hd
    (fun x hx ↦ mem_iUnion.mp (hs hx))
    (compact_piece_of_disjoint_cover hk (fun i ↦ (hw i).1) hd hs) hε
  let B i := e (u i) '' sphere (p i) (r i)
  have hb i : IsCompact (B i) := (isCompact_sphere _ _).image (he _).continuous
  have hbu i : sphere (p i) (r i) ⊆ ball 0 1 :=
    sphere_subset_closedBall.trans ((hr i).2.trans (ball_subset_ball (half_lt_self one_pos).le))
  have ha i : IsotopyAvoidable (B i) :=
    avoid_onFaces_chart (he _) (isCompact_sphere _ _) (onFaces_sphere _ _) (hbu i)
  choose b hbe _ heq using fun i ↦ unit_chart_box (he (u i)) (p i) (hr i).1
  refine ⟨⋃ i ∈ Finset.univ, B i, Finset.univ.finite_toSet.isCompact_biUnion (fun i _ ↦ hb i),
    IsotopyAvoidable.biUnion Finset.univ (fun i _ ↦ hb i) (fun i _ ↦ ha i),
    iUnion₂_subset (fun i _ ↦ (image_mono (hbu i)).trans (heO _)), fun L hL hl ↦
    ⟨k, b, hbe, fun i j hij ↦ ?_, fun i ↦ ?_, fun x hx ↦ ?_⟩⟩
  · rw [heq, heq]
    exact hdis i j hij
  · rw [heq]
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact hsmall i x (ball_subset_closedBall hx) y (ball_subset_closedBall hy)
  obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp (interior_subset (hcov (hL hx)))
  refine mem_iUnion.mpr ⟨i, ?_⟩
  rw [heq]
  refine mem_image_of_mem _ (mem_ball.mpr ((mem_closedBall.mp hy).lt_of_ne fun h ↦ ?_))
  exact disjoint_left.mp hl hx (mem_iUnion₂.mpr ⟨i, Finset.mem_univ _, y, mem_sphere.mpr h, rfl⟩)

/-- A sequence of avoidable compact sets in a patch detects compact
subsets of K admitting disjoint chart box covers at every scale. -/
theorem patch_grid [CompactSpace X]
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    (hk : IsCompact K) (ho : IsOpen O) (hs : K ⊆ O) :
    ∃ B : ℕ → Set X, (∀ n, IsCompact (B n) ∧ IsotopyAvoidable (B n) ∧ B n ⊆ O) ∧
      ∀ L ⊆ K, IsCompact L → (∀ n, Disjoint L (B n)) → HasSmallChartBoxes m L := by
  obtain ⟨n, e, W, A, he, heO, hw, hd, ha, ha', hau, hcov⟩ := patch_regions hc hk ho hs
  let U := ⋃ i, W i
  let δ (j : ℕ) := 1 / ((j : ℝ) + 1)
  have hδ j : 0 < δ j := by unfold δ; positivity
  let T j := (thickening (δ j) Uᶜ)ᶜ
  have ht j : IsCompact (T j) := isOpen_thickening.isClosed_compl.isCompact
  have hsu j : T j ⊆ U := fun _ h ↦ by_contra fun hx ↦
    h (self_subset_thickening (hδ j) Uᶜ hx)
  choose B hb hb' hbu hres using fun j ↦
    patch_grid_step he heO hw hd (ht j) (hsu j) (hδ j)
  refine ⟨fun j ↦ A ∪ B j, fun j ↦ ⟨ha.union (hb j), ha'.union (hb' j) ha,
    union_subset hau (hbu j)⟩, fun L hl hl' hmiss ε hε ↦ ?_⟩
  have hL : L ⊆ U := fun x hx ↦ hcov ⟨hl hx, fun h ↦
    disjoint_left.mp (hmiss 0) hx (Or.inl h)⟩
  have hu : IsOpen U := isOpen_iUnion fun i ↦ (hw i).1
  obtain ⟨r, hr, hsep⟩ := hL.disjoint_compl_right.exists_thickenings hl' hu.isClosed_compl
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (lt_min hr hε)
  have hlj : L ⊆ T j := fun x hx h ↦ disjoint_left.mp hsep
    (self_subset_thickening hr L hx) (thickening_mono (lt_min_iff.mp hj).1.le Uᶜ h)
  exact (hres j L hlj ((hmiss j).mono_right subset_union_right)).mono (lt_min_iff.mp hj).2.le

end TopologyByExample.FixedPointIndex
