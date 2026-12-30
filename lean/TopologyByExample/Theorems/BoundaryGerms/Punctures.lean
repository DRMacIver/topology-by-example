/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountablePunctures
import Mathlib.Tactic.TypeStar
import Mathlib.Tactic.Linarith

/-!
# Moving open fibres off a countable set

A continuous surjection to a metrizable space can miss a
prescribed countable set with dense complement if each of its
fibres over this set is open. Move their values by distances
tending to zero and retain all other values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

theorem shift {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]
    {f : X → Y} (hc : Continuous f) (hs : Surjective f) {D : Set Y}
    (hd : D.Countable) (ho : ∀ y ∈ D, IsOpen (f ⁻¹' {y})) (ha : Dense Dᶜ) :
    ∃ g : X → ↥Dᶜ, Continuous g ∧ Surjective g ∧ ∀ x, f x ∉ D → (g x).val = f x := by
  classical
  have := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  choose b hb using fun d : D ↦ ha.denseRange_subtypeVal.exists_dist_lt d.val
    (show 0 < 1 / ((e d : ℝ) + 1) from one_div_pos.mpr (by positivity))
  let r (y : Y) : ↥Dᶜ := if h : y ∈ D then b ⟨y, h⟩ else ⟨y, h⟩
  have eq (y : Y) (h : y ∉ D) : (r y).val = y := by simp [r, h]
  have hr : Surjective r := fun y ↦ ⟨y.val, Subtype.ext (eq y.val y.property)⟩
  refine ⟨r ∘ f, ?_, hr.comp hs, fun x ↦ eq (f x)⟩
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : f x ∈ D
  · refine (continuousAt_const (y := r (f x))).congr ?_
    filter_upwards [(ho _ hx).mem_nhds (show x ∈ f ⁻¹' {f x} from rfl)] with z hz
    exact congrArg r (show f z = f x from hz).symm
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  let S := Subtype.val '' (e ⁻¹' Iio n)
  have hf : S.Finite := ((finite_Iio n).preimage he.injOn).image _
  have hm : f x ∈ Sᶜ := fun ⟨d, _, he⟩ ↦ hx (he ▸ d.property)
  filter_upwards [hc.tendsto x (hf.isClosed.isOpen_compl.mem_nhds hm),
    Metric.tendsto_nhds.mp (hc.tendsto x) (ε / 2) (half_pos hε)] with z hz hu
  change dist (r (f z)).val (r (f x)).val < ε
  rw [eq _ hx]
  by_cases ht : f z ∈ D
  · let d : D := ⟨f z, ht⟩
    have ht' : n ≤ e d := le_of_not_gt fun h ↦ hz ⟨d, h, rfl⟩
    have hb' : dist (f z) (r (f z)).val < 1 / ((e d : ℝ) + 1) := by
      simp only [r, dite_eq_left ht]
      exact hb d
    have hle : 1 / ((e d : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right ht' 1)
    rw [dist_comm] at hb'
    exact lt_of_le_of_lt (dist_triangle _ (f z) _) (by linarith)
  rw [eq _ ht]
  linarith

/-- Open fibres over a dense subset of a perfect Polish image rule
out the projective Menger property. -/
theorem punctures {X : Type*} {Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PolishSpace Y] [PerfectSpace Y] [Nonempty Y] {f : X → Y}
    (hc : Continuous f) (hs : Surjective f) (ho : Dense {y : Y | IsOpen (f ⁻¹' {y})}) :
    ¬ ProjectivelyMenger X := by
  obtain ⟨D, hd, hm, hi⟩ := ho.exists_countable_dense_subset
  let := metrizableSpaceMetric Y
  obtain ⟨g, hg, ht, -⟩ := shift hc hs hm (fun _ ↦ @hd _)
    (dense_compl_of_countable_of_baireSpace hm)
  exact fun h ↦ CountablePunctures.not_menger hm hi (h _ g hg ht)

end TopologyByExample.BoundaryGerms
