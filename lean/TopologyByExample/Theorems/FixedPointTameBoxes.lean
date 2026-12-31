/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointIsotopyRegion
import TopologyByExample.Theorems.FixedPointFaceChart
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas

/-!
# Confining coincidences to disjoint open chart boxes

Enclose the coincidences in a union of grid cubes, then perturb the isotopy
a second time. All remaining coincidences lie in the open cubes. Having a
cover of this kind is an open dense condition at each prescribed scale.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => Fin m → ℝ

/-- A finite cover by pairwise disjoint open chart boxes with all distances
inside each box strictly below the given bound. -/
@[expose] def InChartBoxes (m : ℕ) (ε : ℝ) (K : Set X) : Prop :=
  ∃ (n : ℕ) (e : Fin n → (Fin m → ℝ) → X),
    (∀ i, IsOpenEmbedding (e i)) ∧
    (∀ i j, i ≠ j → Disjoint (e i '' ball 0 1) (e j '' ball 0 1)) ∧
    (∀ i, ∀ x ∈ e i '' ball 0 1, ∀ y ∈ e i '' ball 0 1, dist x y < ε) ∧
    K ⊆ ⋃ i, e i '' ball 0 1

theorem InChartBoxes.mono {δ ε : ℝ} {K : Set X} (h : InChartBoxes m δ K) (hδε : δ ≤ ε) :
    InChartBoxes m ε K := by
  obtain ⟨n, e, he, hd, hsmall, hs⟩ := h
  exact ⟨n, e, he, hd, fun i x hx y hy ↦ (hsmall i x hx y hy).trans_le hδε, hs⟩

/-- Every open coordinate cube of positive radius can be used as the unit
cube of a reparametrised chart. -/
theorem unit_chart_box {e : V → X} (he : IsOpenEmbedding e) (p : V) {r : ℝ} (hr : 0 < r) :
    ∃ g : (V) → X, IsOpenEmbedding g ∧ g 0 = e p ∧ g '' ball 0 1 = e '' ball p r := by
  let d : (V) ≃ₜ (V) :=
    (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight p)
  refine ⟨e ∘ d, he.comp d.isOpenEmbedding, ?_, ?_⟩
  · change e (r • (0 : V) + p) = e p
    rw [smul_zero, zero_add]
  rw [image_comp]
  apply congrArg (fun S ↦ e '' S)
  ext x
  obtain ⟨y, rfl⟩ := d.surjective x
  rw [d.injective.mem_set_image, mem_ball_zero_iff, mem_ball]
  change ‖y‖ < 1 ↔ dist (r • y + p) p < r
  rw [dist_eq_norm, add_sub_cancel_right, norm_smul, Real.norm_of_nonneg hr.le,
    mul_lt_iff_lt_one_right hr]

variable [CompactSpace X] {f : X → X}

theorem isOpen_coincidences_inChartBoxes (m : ℕ) (ε : ℝ) (hf : Continuous f) :
    IsOpen {F : Isotopy X | InChartBoxes m ε (F.coincidences f)} := by
  refine isOpen_iff_mem_nhds.mpr fun F hF ↦ ?_
  obtain ⟨n, e, he, hd, hb, hc⟩ := hF
  exact Filter.mem_of_superset ((Isotopy.isOpen_coincidences_subset hf
    (isOpen_iUnion fun i ↦ (he i).isOpenMap _ isOpen_ball)).mem_nhds hc)
    (fun _ h ↦ ⟨n, e, he, hd, hb, h⟩)

theorem dense_coincidences_inChartBoxes [NeZero m] (hc : ∀ x : X, ∃ e : (V) → X,
    IsOpenEmbedding e ∧ e 0 = x) (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    Dense {F : Isotopy X | InChartBoxes m ε (F.coincidences f)} := by
  refine dense_iff_inter_open.mpr fun A hA hn ↦ ?_
  obtain ⟨F, hF, n, e, p, r, hr, hsmall, hdis, hsub⟩ :=
    exists_coincidence_grid hc hf hA hn hε
  let U := interior (⋃ i, e i '' closedBall (p i) (r i))
  have hU : IsOpen {G : Isotopy X | G.coincidences f ⊆ U} :=
    Isotopy.isOpen_coincidences_subset hf isOpen_interior
  let K (i) := e i '' sphere (p i) (r i)
  have hk (i) : IsCompact (K i) := (isCompact_sphere _ _).image (hr i).1.continuous
  have ha (i) : IsotopyAvoidable (K i) :=
    avoid_onFaces_chart (hr i).1 (isCompact_sphere _ _) (onFaces_sphere _ _)
      (sphere_subset_closedBall.trans
        ((hr i).2.2.trans (ball_subset_ball (half_lt_self one_pos).le)))
  have h := IsotopyAvoidable.biUnion Finset.univ (fun i _ ↦ hk i) (fun i _ ↦ ha i)
  obtain ⟨G, ⟨hg, hg'⟩, hno⟩ := (h.dense hf).inter_open_nonempty _ (hA.inter hU)
    ⟨F, hF, hsub⟩
  choose b hb _ heq using fun i ↦ unit_chart_box (hr i).1 (p i) (hr i).2.1
  refine ⟨G, hg, n, b, hb, fun i j hij ↦ ?_, fun i ↦ ?_, fun x hx ↦ ?_⟩
  · rw [heq, heq]
    exact hdis i j hij
  · rw [heq]
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact hsmall i x (ball_subset_closedBall hx) y (ball_subset_closedBall hy)
  · obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp (interior_subset (hg' hx))
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rw [heq]
    refine mem_image_of_mem _ (mem_ball.mpr ((mem_closedBall.mp hy).lt_of_ne fun he ↦ ?_))
    exact hno _ (mem_iUnion₂.mpr ⟨i, Finset.mem_univ _, y, mem_sphere.mpr he, rfl⟩) hx

end TopologyByExample.FixedPointIndex
