/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle053
import TopologyByExample.Theorems.CompactBumps
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# A height controlling the topology of a space with unique arcs

Fix a root. For each of a countable family of functions separating compact sets from
closed sets, take its maximum on the arc from the root. These maxima are continuous
by local connectedness. Their geometrically weighted sum increases strictly along
each rooted arc. Moreover, for any neighbourhood of a rooted arc, leaving the
neighbourhood costs a fixed positive increase from any common predecessor.
This last estimate also works when bounded closed sets need not be compact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set TopologicalSpace Topology

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] (r : X)

private def peak (g : X → ℝ) (y : X) : ℝ := sSup (g '' arcHull r y)

private lemma le_peak {g : X → ℝ} (hg : ∀ x, g x ∈ Icc 0 1)
    {x y : X} (hx : x ∈ arcHull r y) : g x ≤ peak r g y :=
  le_csSup ⟨1, by rintro _ ⟨z, _, rfl⟩; exact (hg z).2⟩ ⟨x, hx, rfl⟩

private lemma peak_le {g : X → ℝ} {y : X} {a : ℝ}
    (h : ∀ x ∈ arcHull r y, g x ≤ a) : peak r g y ≤ a :=
  csSup_le ⟨g r, r, left_mem_arcHull r y, rfl⟩ (by rintro _ ⟨z, hz, rfl⟩; exact h z hz)

variable [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
  (hX : NoSimpleClosedCurve X)

include hX in
private lemma continuous_peak [LocallyConnectedSpace X] {g : X → ℝ} (hc : Continuous g)
    (hg : ∀ x, g x ∈ Icc 0 1) : Continuous (peak r g) := by
  rw [Metric.continuous_iff]
  intro x ε hε
  obtain ⟨V, ⟨hVo, hx, hVc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
      (hc.continuousAt.preimage_mem_nhds
        (Metric.ball_mem_nhds (g x) (show 0 < ε / 3 by positivity)))
  obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.mp hVo x hx
  refine ⟨δ, hδ, fun y hy ↦ ?_⟩
  have hyV := hsub hy
  have close (z) (hz : z ∈ V) : |g z - g x| < ε / 3 := by
    rw [← Real.dist_eq]
    exact hs hz
  have bound (a b : X) (ha : a ∈ V) (hb : b ∈ V) :
      peak r g a ≤ peak r g b + 2 * (ε / 3) := by
    apply peak_le
    intro z hz
    rcases arcHull_triangle_subset hX r b a hz with h | h
    · linarith [le_peak r hg h]
    · have hzV := arcHull_subset hVc.isPreconnected hb ha h
      linarith [(abs_lt.mp (close z hzV)).2, (abs_lt.mp (close b hb)).1,
        le_peak r hg (right_mem_arcHull r b)]
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [bound x y hx hyV, bound y x hyV hx]

include hX in
/-- A continuous height with a uniform positive increase on leaving a neighbourhood of a
rooted arc. The estimate measures the increase from any point shared by the two rooted arcs. -/
theorem exists_arc_height [SecondCountableTopology X] [LocallyConnectedSpace X] :
    ∃ h : X → ℝ, Continuous h ∧ ∀ (x : X) (U : Set X), IsOpen U → arcHull r x ⊆ U →
      ∃ δ : ℝ, 0 < δ ∧ ∀ (w y : X), w ∈ arcHull r x → w ∈ arcHull r y →
        y ∉ U → δ ≤ h y - h w := by
  obtain ⟨g, hc, hg, sep⟩ := exists_compact_bumps X
  let f (n : ℕ) (x : X) := (1 / 2 : ℝ) ^ n * peak r (g n) x
  have hbd (n : ℕ) (x : X) : ‖f n x‖ ≤ (1 / 2 : ℝ) ^ n := by
    have hn : 0 ≤ peak r (g n) x :=
      (hg n r).1.trans (le_peak r (hg n) (left_mem_arcHull r x))
    rw [Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ f n x from mul_nonneg (by positivity) hn)]
    exact mul_le_of_le_one_right (by positivity) (peak_le r fun z _ ↦ (hg n z).2)
  have hs (x : X) : Summable fun n ↦ f n x :=
    Summable.of_norm_bounded summable_geometric_two (fun n ↦ hbd n x)
  refine ⟨fun x ↦ ∑' n, f n x, continuous_tsum (f := f)
    (fun n ↦ continuous_const.mul (continuous_peak r hX (hc n) (hg n)))
      summable_geometric_two hbd, ?_⟩
  intro x U hU hsub
  obtain ⟨n, hzero, hone⟩ := sep _ U (isCompact_arcHull hX r x) hU hsub
  refine ⟨(1 / 2 : ℝ) ^ n, by positivity, ?_⟩
  intro w y hw hwy hy
  have hle (i : ℕ) : f i w ≤ f i y := by
    refine mul_le_mul_of_nonneg_left (peak_le r fun z hz ↦ ?_) (by positivity)
    exact le_peak r (hg i) (arcHull_subset_arcHull hX (left_mem_arcHull r y) hwy hz)
  rw [← (hs y).tsum_sub (hs w)]
  refine le_trans ?_ (((hs y).sub (hs w)).le_tsum n (fun i _ ↦ sub_nonneg.mpr (hle i)))
  have h₀ : peak r (g n) w ≤ 0 := peak_le r fun z hz ↦
    (hzero z (arcHull_subset_arcHull hX (left_mem_arcHull r x) hw hz)).le
  have h₁ := le_peak r (hg n) (right_mem_arcHull r y)
  rw [hone y hy] at h₁
  change _ ≤ f n y - f n w
  simp only [f, ← mul_sub]
  exact le_mul_of_one_le_right (by positivity) (by linarith)

end TopologyByExample.DendriteTheory
