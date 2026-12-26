/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareBase
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Set.Finite.Lattice

/-!
# Choosing locally finite cells at one precision

A cell is good if the old input has small oscillation at its samples and
the desired residual can be approximated across the cell by one available
value. Each point of F lies inside a good plateau. At scale k we only need
to control the cells meeting points still waiting for their first good
plateau. These active cells are locally finite even across the scales.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CpSquare.Grid

variable {X : Type} [MetricSpace X] {F : Set X} {I : ℕ → Type}
    (d : Grid X F I) (n : ℕ) (g : CpSpace X)

public theorem eventual_diff (x : X) :
    ∀ᶠ k in atTop, ∀ i, x ∈ d.B k i → |d.diff n k i g| < 1 := by
  obtain ⟨ε, he, hε⟩ := Metric.continuousAt_iff.mp (g.property.continuousAt (x := x))
    (δ n / 2) (half_pos (δ_pos n))
  filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
    (gt_mem_nhds he)] with k hk i hi
  have hp := hε ((d.diam _ _ _ (d.hp n k i) _ hi).trans hk)
  have hq := hε ((d.diam _ _ _ (d.hq n k i) _ hi).trans hk)
  rw [diff, abs_div, abs_of_pos (δ_pos n), div_lt_one (δ_pos n), ← Real.dist_eq]
  exact (dist_triangle_right _ _ _).trans_lt ((add_lt_add hp hq).trans_eq (add_halves _))

variable (r : F → E)

/-- A cell where the current reading can encode one approximation to the whole residual. -/
@[expose] public def Good (k : ℕ) (i : I k) : Prop :=
  |d.diff n k i g| ≤ 1 ∧ ∃ z : E, ‖z‖ ≤ scale n k ∧
    ∀ y : F, y.val ∈ d.B k i → ‖r y - z‖ ≤ δ (n+1)

/-- A good cell at this scale has a plateau containing a neighbourhood of the point. -/
@[expose] public def Stops (x : X) (k : ℕ) : Prop :=
  ∃ i, d.Good n g r k i ∧ ∀ᶠ y in 𝓝 x, d.ρ k i y = 1

/-- Indices of cells meeting a point with no earlier good plateau. -/
public abbrev Live :=
  {a : (Σ k, I k) // ∃ x ∈ F, x ∈ d.B a.1 a.2 ∧ ∀ j < a.1, ¬ d.Stops n g r x j}

public theorem stops (hr : Continuous r) (hb : n ≠ 0 → ∀ y, ‖r y‖ ≤ δ n) (x : F) :
    ∃ k, d.Stops n g r x.val k := by
  obtain ⟨ε, he, hε⟩ := Metric.continuousAt_iff.mp (hr.continuousAt (x := x))
    (δ (n+1)) (δ_pos _)
  have hz : ∀ᶠ k in atTop, ‖r x‖ ≤ scale n k := by
    by_cases h : n = 0
    · obtain ⟨m, hm⟩ := exists_nat_gt ‖r x‖
      filter_upwards [eventually_ge_atTop m] with k hk
      rw [scale, ite_eq_left h]
      have hm' : (m : ℝ) ≤ k := by exact_mod_cast hk
      linarith
    · exact Eventually.of_forall fun k ↦ by rw [scale, ite_eq_right h]; exact hb h x
  obtain ⟨k, hk, hd, hk'⟩ := (hz.and ((d.eventual_diff n g x.val).and
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds he)))).exists
  obtain ⟨i, hi⟩ := d.plateau k x.val x.property
  have hx : x.val ∈ d.B k i := d.support k i (hi.self_of_nhds.trans_ne one_ne_zero)
  refine ⟨k, i, ⟨(hd i hx).le, r x, hk, ?_⟩, hi⟩
  intro y hy
  rw [← dist_eq_norm]
  exact (hε ((d.diam k i _ hy _ hx).trans hk')).le

private theorem cleared (hf : IsClosed F) (hr : Continuous r)
    (hb : n ≠ 0 → ∀ y, ‖r y‖ ≤ δ n) (x : X) :
    ∃ W ∈ 𝓝 x, ∃ j, ∀ y ∈ W, y ∈ F → d.Stops n g r y j := by
  by_cases hx : x ∈ F
  · obtain ⟨j, i, hg, hi⟩ := d.stops n g r hr hb ⟨x, hx⟩
    exact ⟨{y | ∀ᶠ z in 𝓝 y, d.ρ j i z = 1}, eventually_eventually_nhds.mpr hi,
      j, fun _ h _ ↦ ⟨i, hg, h⟩⟩
  · exact ⟨Fᶜ, hf.isOpen_compl.mem_nhds hx, 0, fun _ hy h ↦ (hy h).elim⟩

public theorem live_lf (hf : IsClosed F) (hr : Continuous r)
    (hb : n ≠ 0 → ∀ y, ‖r y‖ ≤ δ n) :
    LocallyFinite (fun a : d.Live n g r ↦ d.B a.val.1 a.val.2) := by
  intro x
  obtain ⟨W, hw, j, hj⟩ := d.cleared n g r hf hr hb x
  obtain ⟨ε, he, hε⟩ := Metric.mem_nhds_iff.mp hw
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds (half_pos he)))
  choose U hu ht using fun k ↦ d.lf k x
  let R := Iic (max j N)
  have hR : R.Finite := finite_Iic _
  let V := Metric.ball x (ε/2) ∩ ⋂ k ∈ R, U k
  have hv : V ∈ 𝓝 x := inter_mem (Metric.ball_mem_nhds _ (half_pos he))
    ((biInter_mem hR).mpr fun k _ ↦ hu k)
  let T := ⋃ k ∈ R, (Sigma.mk k : I k → Σ l, I l) '' {i | (d.B k i ∩ U k).Nonempty}
  have hT : T.Finite := hR.biUnion fun k _ ↦ (ht k).image _
  refine ⟨V, hv, (hT.preimage (Subtype.val_injective (p := fun a : Σ k, I k ↦
    ∃ y ∈ F, y ∈ d.B a.1 a.2 ∧ ∀ l < a.1, ¬ d.Stops n g r y l)).injOn).subset ?_⟩
  rintro ⟨⟨k, i⟩, y, hy, hyb, hy'⟩ ⟨z, hz, hzv⟩
  have hk : k ∈ R := by
    change k ≤ max j N
    by_contra! hl
    have hkn : N ≤ k := (le_max_right _ _).trans hl.le
    have hd : dist y z < ε / 2 := (d.diam k i y hyb z hz).trans (hN k hkn)
    have hxz : dist z x < ε / 2 := Metric.mem_ball.mp hzv.1
    have hyw : y ∈ W := hε (Metric.mem_ball.mpr ((dist_triangle y z x).trans_lt
      ((add_lt_add hd hxz).trans_eq (add_halves _))))
    exact hy' j ((le_max_left _ _).trans_lt hl) (hj y hyw hy)
  exact mem_iUnion₂.mpr ⟨k, hk, i, ⟨z, hz, mem_iInter₂.mp hzv.2 k hk⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CpSquare.Grid
