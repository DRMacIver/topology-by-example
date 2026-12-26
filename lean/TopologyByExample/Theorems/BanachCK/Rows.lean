/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# Currying functions vanishing at infinity

A compact witness to smallness at infinity on a product projects
to compact witnesses uniform in either variable. The tube lemma
on one of these projections gives continuity in the supremum norm.
Neither domain needs to be locally compact or Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Metric Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y] [NormedAddCommGroup E]

/-- Outside a compact set the norm is uniformly small. -/
theorem exists_compact_norm_lt (f : C₀(X, E)) {ε : ℝ} (hε : 0 < ε) :
    ∃ s : Set X, IsCompact s ∧ ∀ x ∉ s, ‖f x‖ < ε := by
  obtain ⟨s, hs, h⟩ := mem_cocompact.mp (Metric.tendsto_nhds.mp (zero_at_infty f) ε hε)
  exact ⟨s, hs, fun x hx ↦ by simpa only [dist_zero_right] using
    (show dist (f x) 0 < ε from h hx)⟩

/-- A row of a function on the product still vanishes at infinity. -/
def productRow (f : C₀(X × Y, E)) (x : X) : C₀(Y, E) where
  toFun y := f (x, y)
  continuous_toFun := (map_continuous f).comp (continuous_const.prodMk continuous_id)
  zero_at_infty' := by
    intro s hs
    obtain ⟨k, hk, h⟩ := mem_cocompact.mp (zero_at_infty f hs)
    refine mem_cocompact.mpr ⟨_, hk.image continuous_snd, fun y hy ↦ ?_⟩
    exact h (show (x, y) ∉ k from fun hx ↦ hy ⟨_, hx, rfl⟩)

/-- Evaluating a row is evaluating the original function. -/
@[simp] theorem productRow_apply (f : C₀(X × Y, E)) (x : X) (y : Y) :
    productRow f x y = f (x, y) := rfl

/-- The rows vary continuously in the supremum norm. -/
theorem continuous_productRow (f : C₀(X × Y, E)) : Continuous (productRow f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨k, hk, h⟩ := exists_compact_norm_lt f (half_pos (half_pos hε))
  let s := Prod.snd '' k
  let W := {p : X × Y | dist (f p) (f (x, p.2)) < ε / 2}
  have ho : IsOpen W := isOpen_lt ((map_continuous f).dist
    ((map_continuous f).comp (continuous_const.prodMk continuous_snd))) continuous_const
  have hw : {x} ×ˢ s ⊆ W := by
    rintro ⟨z, y⟩ ⟨hz, -⟩
    change z = x at hz
    subst z
    exact (dist_self _).trans_lt (half_pos hε)
  obtain ⟨u, v, hu, -, hx, hv, huv⟩ := generalized_tube_lemma isCompact_singleton
    (hk.image continuous_snd) ho hw
  filter_upwards [hu.mem_nhds (singleton_subset_iff.mp hx)] with z hz
  refine lt_of_le_of_lt ?_ (half_lt_self hε)
  rw [dist_eq_norm]
  refine (norm_le (half_pos hε).le).mpr fun y ↦ ?_
  change ‖f (z, y) - f (x, y)‖ ≤ _
  by_cases hy : y ∈ s
  · rw [← dist_eq_norm]
    exact (show dist (f (z, y)) (f (x, y)) < ε / 2 from huv ⟨hz, hv hy⟩).le
  have hb (a : X) := h (a, y) (fun ha ↦ hy ⟨_, ha, rfl⟩)
  exact (norm_sub_le _ _).trans ((add_le_add (hb z).le (hb x).le).trans_eq (add_halves _))

/-- Currying in the category of functions vanishing at infinity. -/
def curry (f : C₀(X × Y, E)) : C₀(X, C₀(Y, E)) where
  toFun := productRow f
  continuous_toFun := continuous_productRow f
  zero_at_infty' := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨k, hk, h⟩ := exists_compact_norm_lt f (half_pos hε)
    refine mem_cocompact.mpr ⟨_, hk.image continuous_fst, fun x hx ↦ ?_⟩
    change dist (productRow f x) 0 < ε
    rw [dist_zero_right]
    exact ((norm_le (half_pos hε).le).mpr fun y ↦
      (h (x, y) (fun hy ↦ hx ⟨_, hy, rfl⟩)).le).trans_lt (half_lt_self hε)

/-- The curried function has the original pointwise values. -/
@[simp] theorem curry_apply (f : C₀(X × Y, E)) (x : X) (y : Y) :
    curry f x y = f (x, y) := rfl

end TopologyByExample.BanachCK.C0
