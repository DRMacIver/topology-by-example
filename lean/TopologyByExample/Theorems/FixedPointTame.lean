/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointTameBoxes
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Positivity

/-!
# Arbitrarily fine disjoint boxes for one coincidence set

At every scale the condition of fitting into disjoint open boxes is open
and dense. Apply Baire's theorem in the complete metric of isotopies to
enforce this at every scale for each of countably many comparison maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X]
local notation "V" => Fin m → ℝ

/-- The set admits finite covers by disjoint open chart boxes with arbitrarily
small diameters. -/
@[expose] def HasSmallChartBoxes (m : ℕ) (K : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → InChartBoxes m ε K

theorem HasSmallChartBoxes.isTotallySeparated {K : Set X} (h : HasSmallChartBoxes m K) :
    IsTotallySeparated K := by
  intro x hx y hy hxy
  obtain ⟨n, e, he, hd, hb, hc⟩ := h _ (dist_pos.mpr hxy)
  let W (i) := e i '' ball 0 1
  have hw (i) : IsOpen (W i) := (he i).isOpenMap _ isOpen_ball
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc hy)
  have hji : j ≠ i := fun h ↦ (hb i x hi y (h ▸ hj)).false
  refine ⟨W i, ⋃ k ∈ ({i} : Set (Fin n))ᶜ, W k, hw i, isOpen_biUnion fun k _ ↦ hw k,
    hi, mem_iUnion₂.mpr ⟨j, hji, hj⟩, fun z hz ↦ ?_, disjoint_left.mpr ?_⟩
  · obtain ⟨k, hk⟩ := mem_iUnion.mp (hc hz)
    by_cases hki : k = i
    · exact Or.inl (hki ▸ hk)
    · exact Or.inr (mem_iUnion₂.mpr ⟨k, hki, hk⟩)
  · intro z hz hz'
    obtain ⟨k, hk, hzk⟩ := mem_iUnion₂.mp hz'
    exact disjoint_left.mp (hd k i hk) hzk hz

variable [CompactSpace X] [NeZero m]

/-- For each continuous comparison map, a residual set of isotopies has endpoint
coincidences covered by disjoint chart boxes at every scale. -/
theorem residual_small_chart_boxes (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {f : X → X} (hf : Continuous f) :
    ∀ᶠ F in residual (Isotopy X), HasSmallChartBoxes m (F.coincidences f) := by
  have h : ∀ᶠ F in residual (Isotopy X), ∀ n : ℕ, InChartBoxes m (1 / (n + 1 : ℝ))
      (F.coincidences f) := by
    exact eventually_countable_forall.mpr fun _ ↦ residual_of_dense_open
      (isOpen_coincidences_inChartBoxes _ _ hf) (dense_coincidences_inChartBoxes hc hf
        (by positivity))
  filter_upwards [h] with H hH ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact (hH n).mono hn.le

/-- Simultaneous fine disjoint covers of the endpoint coincidences for countably
many continuous maps hold on a dense set of isotopies. -/
theorem dense_small_chart_boxes (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {ι : Type*} [Countable ι] {f : ι → X → X} (hf : ∀ i, Continuous (f i)) :
    Dense {F : Isotopy X | ∀ i, HasSmallChartBoxes m (F.coincidences (f i))} :=
  dense_of_mem_residual
    (eventually_countable_forall.mpr fun i ↦ residual_small_chart_boxes hc (hf i))

/-- One arbitrarily small isotopy suffices for every mesh size in a disjoint
chart box cover of its endpoint fixed set. -/
theorem small_isotopy_tame (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      HasSmallChartBoxes m {x | H.map 1 x = x} := by
  have hd : Dense {F : Isotopy X | HasSmallChartBoxes m (F.coincidences id)} :=
    dense_of_mem_residual (residual_small_chart_boxes hc continuous_id)
  obtain ⟨H, hH, ht⟩ := Metric.dense_iff.mp hd (.refl X) _ hε
  exact ⟨H, ((Isotopy.dist_lt_iff hε).mp (mem_ball.mp hH)).1, ht⟩

assert_standard_axioms dense_small_chart_boxes
assert_standard_axioms small_isotopy_tame

end TopologyByExample.FixedPointIndex
