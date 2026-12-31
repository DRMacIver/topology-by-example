/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLocalCoordinate
import Mathlib.Tactic.Linarith

/-!
# Coordinate changes preserving stationary germs

For a protected compact set in a graph, a coordinate displacement vanishing
near that set can be realized by an ambient motion which is the identity
on a full neighbourhood of each protected point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- Cut off the extended height change near the protected projected set. -/
private theorem cut_height {Y : Type*} [MetricSpace Y] {z : X → Y}
    (hz : Continuous z) (hi : Function.Injective z) {S : Set X} (hS : IsCompact S)
    {w : X → ℝ} (hw : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, w y = 0)
    {v : Y → ℝ} (hv : Continuous v) (he : ∀ x, v (z x) = w x) :
    ∃ d : Y → ℝ, Continuous d ∧ (∀ y, |d y| ≤ |v y|) ∧
      (∀ x, d (z x) = w x) ∧ ∀ x ∈ S, ∀ᶠ y in 𝓝 (z x), d y = 0 := by
  let C := closure {x | w x ≠ 0}
  have hd : Disjoint (z '' S) (z '' C) := by
    apply disjoint_image_of_injective hi
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨y, hy', hy''⟩ := mem_closure_iff_nhds.mp hy _ (hw x hx)
    exact hy'' hy'
  have hC : IsCompact C := isClosed_closure.isCompact
  obtain ⟨U, hu, hsub, hc⟩ := normal_exists_closure_subset
    (hS.image hz).isClosed (hC.image hz).isClosed.isOpen_compl
    (disjoint_left.mp hd)
  obtain ⟨β, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_closure (s := U))
    (hC.image hz).isClosed (disjoint_left.mpr fun _ hh ↦ hc hh)
  refine ⟨fun y ↦ β y * v y, β.continuous.mul hv, fun y ↦ ?_, fun x ↦ ?_, fun x hx ↦ ?_⟩
  · rw [abs_mul, abs_of_nonneg (hr y).1]
    exact mul_le_of_le_one_left (abs_nonneg _) (hr y).2
  · dsimp only
    by_cases hm : w x = 0
    · rw [he, hm, mul_zero]
    have : z x ∈ z '' C := mem_image_of_mem _ (subset_closure hm)
    rw [show β (z x) = 1 from h₁ this, one_mul, he]
  filter_upwards [hu.mem_nhds (hsub (mem_image_of_mem _ hx))] with y hy
  rw [show β y = 0 from h₀ (subset_closure hy), zero_mul]

variable {ι : Type*} [Fintype ι]
local notation "V" => (ι → ℝ)

/-- Shift one coordinate on the graph, fixing the protected germs. -/
theorem coordinate (i : ι) {u : X → V} {w : X → ℝ} (hu : Continuous u)
    (hw : Continuous w) (hi : ∀ x y, (∀ j, j ≠ i → u x j = u y j) → x = y)
    {A : ℝ} (hA : 0 < A) (hb : ∀ x, |w x| ≤ A)
    {S : Set X} (hS : IsCompact S) (hs : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, w y = 0) :
    ∃ g : V ≃ₜ V, (∀ y, dist (g y) y ≤ A) ∧
      (∀ y, (∀ x, 3 * A ≤ dist y (u x)) → g y = y) ∧
      (∀ x ∈ S, ∀ᶠ y in 𝓝 (u x), g y = y) ∧ (∀ y j, j ≠ i → g y j = y j) ∧
      ∀ x, g (u x) i = u x i + w x := by
  classical
  let e := Homeomorph.funSplitAt ℝ i
  let z (x : X) := (e (u x)).2
  have hz : Continuous z := (e.continuous.comp hu).snd
  have hzi : Function.Injective z := fun x y h ↦ hi x y fun j hj ↦ congrFun h ⟨j, hj⟩
  let U := ⋃ x, ball (e (u x)) A
  have hsub (x) : (u x i, z x) ∈ U := mem_iUnion.mpr ⟨x, mem_ball_self hA⟩
  obtain ⟨s, v, hs', hv, hv', hv₀, he⟩ := local_graph_values hz hzi
    (continuous_pi_iff.mp hu i) hw hA.le hb (isOpen_iUnion fun _ ↦ isOpen_ball) hsub
  obtain ⟨d, hd, hd', hdw, hdf⟩ := cut_height hz hzi hS hs hv (fun x ↦ (he x).2)
  obtain ⟨G, hg, hdist, ho, hp⟩ := local_graph_shift hA hs' hd fun x ↦ (hd' x).trans (hv' x)
  let g := (e.trans (G.map 1)).trans e.symm
  have heq (y) : e (g y) = G.map 1 (e y) := e.apply_symm_apply _
  have he' (x y : V) : dist x y ≤ dist (e x) (e y) := by
    rw [dist_pi_le_iff dist_nonneg, Prod.dist_eq]
    intro j
    by_cases h : j = i
    · subst j
      exact le_max_left _ _
    exact (dist_le_pi_dist (e x).2 (e y).2 ⟨j, h⟩).trans (le_max_right _ _)
  refine ⟨g, fun y ↦ (he' _ _).trans ?_, fun y hy ↦ ?_, fun x hx ↦ ?_, fun y j hj ↦ ?_,
    fun x ↦ ?_⟩
  · rw [heq, Prod.dist_eq, hg, dist_self]
    exact max_le (hdist _ _) hA.le
  · apply e.injective
    rw [heq]
    apply ho
    refine or_iff_not_imp_left.mpr fun h ↦ abs_nonpos_iff.mp ((hd' _).trans ?_)
    rw [hv₀ _ (fun h' ↦ ?_), abs_zero]
    obtain ⟨x, hx⟩ := mem_iUnion.mp h'
    let p := (s (e y).2, (e y).2)
    have h₁ : dist (e y) p < 2 * A := by
      rw [Prod.dist_eq, max_lt_iff]
      exact ⟨lt_of_not_ge h, (dist_self _).trans_lt (by positivity)⟩
    have h₂ : dist p (e (u x)) < A := hx
    have h₃ := (hy x).trans (he' _ _)
    linarith only [dist_triangle (e y) p (e (u x)), h₁, h₂, h₃]
  · have hn : Tendsto (fun y ↦ (e y).2) (𝓝 (u x)) (𝓝 (z x)) :=
      e.continuous.snd.continuousAt
    filter_upwards [hn.eventually (hdf x hx)] with y hy
    exact e.injective ((heq y).trans (ho _ _ (.inr hy)))
  · have h : (e (g y)).2 = (e y).2 := by rw [heq, hg]
    exact congrFun h ⟨j, hj⟩
  · have h : e (g (u x)) = (u x i + w x, z x) := by
      rw [heq]
      have h' := hp (z x)
      rw [(he x).1, hdw x] at h'
      exact h'
    exact congrArg Prod.fst h

end TopologyByExample.FixedPointIndex.Cancellation
