/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedDisk.Fibres

/-!
# Connected neighbourhoods in the twisted disk

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TwistedDisk

open FilippovDiskConstructions

namespace Plan

/-- A closed map that separates one point from all the others determines a basis there. -/
private theorem ball_basis {X Y : Type} [TopologicalSpace X] [MetricSpace Y]
    {f : X → Y} (hf : IsClosedMap f) (x : X) (hx : ∀ y, f y = f x → y = x)
    {V : Set X} (hV : V ∈ 𝓝 x) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ y, dist (f y) (f x) < ε → y ∈ V := by
  obtain ⟨U, hU, ho, hxU⟩ := mem_nhds_iff.mp hV
  have hn : f x ∉ f '' Uᶜ := by
    rintro ⟨y, hy, he⟩
    exact hy (hx y he ▸ hxU)
  obtain ⟨ε, hp, hε⟩ := Metric.isOpen_iff.mp (hf _ ho.isClosed_compl).isOpen_compl _ hn
  exact ⟨ε, hp, fun y hy ↦ hU (by_contra fun h ↦ hε hy ⟨y, h, rfl⟩)⟩

variable {P : Plan}

private theorem centre_basis (i : Request) (x : P.Space) (hx : pos x = P.p i)
    {V : Set P.Space} (hV : V ∈ 𝓝 x) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ y : P.Space, dist (pos y) (P.p i) < ε →
      dist (coord i y) (coord i x) < ε → y ∈ V := by
  obtain ⟨ε, hp, hε⟩ := ball_basis (continuous_pos.prodMk (continuous_coord i)).isClosedMap
    x (fun y h ↦ ext_centre i ((congrArg Prod.fst h).trans hx) hx (congrArg Prod.snd h)) hV
  refine ⟨ε, hp, fun y hy ha ↦ hε y ?_⟩
  exact max_lt (hx.symm ▸ hy : dist (pos y) (pos x) < ε) ha

variable (P) (i : Request)

private def ray (z : ℝ × Circle) : ℂ :=
  P.p i + (z.1 : ℂ) * (((P.u i z.1)⁻¹ * z.2 : Circle) : ℂ)

private theorem ray_dist (t : ℝ) (a : Circle) (ht : 0 < t) :
    dist (P.ray i (t, a)) (P.p i) = t := by
  simp only [ray, dist_eq_norm, add_sub_cancel_left, norm_mul, Complex.norm_real,
    Real.norm_of_nonneg ht.le, Circle.norm_coe, mul_one]

private theorem ray_coord (t : ℝ) (a : Circle) (ht : 0 < t) (x : P.Space)
    (hx : pos x = P.ray i (t, a)) : coord i x = a := by
  obtain ⟨hne, he⟩ := unitDir_add_smul_pos (P.p i) ((P.u i t)⁻¹ * a) ht
  rw [coord_eq x i (hx ▸ hne), hx, dir, P.ray_dist i t a ht]
  have hr : radial (P.p i) (P.ray i (t, a)) = (P.u i t)⁻¹ * a :=
    (show radial (P.p i) (P.ray i (t, a)) = unitDir _ _ hne from dite_eq_left hne).trans he
  rw [hr, mul_inv_cancel_left]

private theorem ray_cont (r : ℝ) (A : Set Circle) :
    ContinuousOn (P.ray i) (Ioo 0 r ×ˢ A) := by
  have hu : ContinuousOn (fun z : ℝ × Circle ↦ P.u i z.1) (Ioo 0 r ×ˢ A) :=
    (P.cont i).comp continuous_fst.continuousOn (fun _ h ↦ h.1.1)
  have hc : Continuous ((↑) : Circle → ℂ) := continuous_subtypeVal
  exact continuousOn_const.add ((Complex.continuous_ofReal.comp continuous_fst).continuousOn.mul
    (hc.comp_continuousOn (hu.inv.mul continuous_snd.continuousOn)))

private theorem ray_recover (x : P.Space) (hx : pos x ≠ P.p i) :
    P.ray i (dist (pos x) (P.p i), coord i x) = pos x := by
  rw [coord_eq x i hx]
  simp only [ray, dir, inv_mul_cancel_left]
  have hr : radial (P.p i) (pos x) = unitDir (P.p i) (pos x) hx := dite_eq_left hx
  rw [hr, dist_eq_norm]
  change P.p i + _ * (unitDir _ _ hx).val = _
  rw [norm_mul_unitDir, add_sub_cancel]

private theorem sector (r : ℝ) (hr : 0 < r) (hr' : r ≤ 1 - ‖P.p i‖)
    (A : Set Circle) (ha : IsPreconnected A) :
    IsPreconnected {x : P.Space | dist (pos x) (P.p i) < r ∧ coord i x ∈ A} := by
  let S := P.ray i '' (Ioo 0 r ×ˢ A)
  have hs : IsPreconnected S := (isPreconnected_Ioo.prod ha).image _ (P.ray_cont i r A)
  have hsub : S ⊆ range (pos (P := P)) := by
    rw [P.range_pos]
    rintro _ ⟨⟨t, a⟩, ⟨⟨ht, ht'⟩, _⟩, rfl⟩
    apply Metric.mem_closedBall.mpr
    refine (dist_triangle _ (P.p i) _).trans ?_
    rw [P.ray_dist i t a ht, dist_zero_right]
    exact (le_sub_iff_add_le.mp (ht'.le.trans hr'))
  apply (isPreconnected_preimage_of_connectedFibers continuous_pos.isClosedMap
    P.pos_connected hs hsub).subset_closure
  · rintro x ⟨⟨t, a⟩, ⟨⟨ht, ht'⟩, ha'⟩, hx⟩
    exact ⟨by rw [← hx, P.ray_dist i t a ht]; exact ht',
      (P.ray_coord i t a ht x hx.symm).symm ▸ ha'⟩
  rintro x ⟨hx, ha'⟩
  by_cases he : pos x = P.p i
  · apply mem_closure_iff_nhds.mpr
    intro V hV
    obtain ⟨δ, hδ, h⟩ := centre_basis i x he hV
    obtain ⟨t, ht, ht'⟩ := exists_between (lt_min hr hδ)
    have hs' : P.ray i (t, coord i x) ∈ S :=
      ⟨_, ⟨⟨ht, (lt_min_iff.mp ht').1⟩, ha'⟩, rfl⟩
    obtain ⟨y, hy⟩ := hsub hs'
    refine ⟨y, h y ?_ ?_, show pos y ∈ S from hy.symm ▸ hs'⟩
    · rw [hy, P.ray_dist i t _ ht]
      exact (lt_min_iff.mp ht').2
    · rw [P.ray_coord i t _ ht y hy, dist_self]
      exact hδ
  exact subset_closure (show pos x ∈ S from
    ⟨_, ⟨⟨dist_pos.mpr he, hx⟩, ha'⟩, P.ray_recover i x he⟩)

instance : LocallyConnectedSpace P.Space := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x V hV
  by_cases h : ∃ i, pos x = P.p i
  · obtain ⟨j, hj⟩ := h
    obtain ⟨ε, hε, h⟩ := centre_basis j x hj hV
    let r := min ε (1 - ‖P.p j‖)
    have hr : 0 < r := lt_min hε (sub_pos.mpr (P.inside j))
    obtain ⟨A, ho, hx, ha, hc⟩ := exists_open_pathConnected_arc
      (u := coord j x) (Metric.isOpen_ball (x := coord j x) (ε := ε))
      (Metric.mem_ball_self hε)
    refine ⟨_, ?_, P.sector j r hr (min_le_right _ _) A hc.isConnected.isPreconnected,
      fun y hy ↦ h y (hy.1.trans_le (min_le_left _ _)) (ha hy.2)⟩
    exact inter_mem ((Metric.isOpen_ball.preimage continuous_pos).mem_nhds
      (show pos x ∈ Metric.ball (P.p j) r from hj.symm ▸ Metric.mem_ball_self hr))
      ((ho.preimage (continuous_coord j)).mem_nhds hx)
  obtain ⟨ε, hε, hsub⟩ := ball_basis continuous_pos.isClosedMap x
    (fun y hy ↦ ext hy fun j he ↦ (h ⟨j, hy.symm.trans he⟩).elim) hV
  let S := Metric.ball (pos x) ε ∩ range (pos (P := P))
  have hs : IsPreconnected S := by
    unfold S
    rw [P.range_pos]
    exact ((convex_ball (pos x) ε).inter (convex_closedBall 0 1)).isPreconnected
  refine ⟨_, ?_, isPreconnected_preimage_of_connectedFibers continuous_pos.isClosedMap
    P.pos_connected hs inter_subset_right, fun y hy ↦ hsub y hy.1⟩
  exact mem_of_superset (continuous_pos.continuousAt (Metric.ball_mem_nhds (pos x) hε))
    fun y hy ↦ ⟨hy, mem_range_self _⟩

end Plan

end TopologyByExample.TwistedDisk
