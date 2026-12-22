/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Corner
import Mathlib.Topology.UrysohnsLemma

/-!
# A transverse obstruction for the modified cubes

An elementary Brouwer argument replaces winding numbers. On a small ball,
vary the time of a homotopy continuously, using the starting time at the
boundary and the final time wherever the homotopy could hit the specified
line in the transverse plane. After extending by the identity, Brouwer
forces the resulting map to hit the line on that plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Metric Function
open scoped unitInterval

namespace TopologyByExample.PilotCorner

/-- The line at which every coordinate other than the indicated one is fixed. -/
def axis (i : Fin 3) (y : Cube) := {x : Cube | ∀ j, j ≠ i → x j = y j}

/-- Each coordinate line is ordinarily closed. -/
theorem isClosed_axis (i : Fin 3) (y : Cube) : IsClosed (axis i y) := by
  simp only [axis, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply j) continuous_const

/-- A line missing the opposite corner is closed under every rule. -/
theorem closed_axis {r : Rule} {i : Fin 3} {y : Cube} (hy : 1 ∉ axis i y) :
    IsClosed (down (r := r) ⁻¹' axis i y) := by
  refine closed_down (isClosed_axis _ _) ⟨?_, ?_⟩
  · refine ⟨range y, finite_range _, ∅, countable_empty, ?_⟩
    intro x hx _ j k hjk
    by_cases h : j = i
    · exact Or.inr ⟨k, (hx k (hjk.symm.trans_eq h)).symm⟩
    exact Or.inl ⟨j, (hx j h).symm⟩
  · refine fun _ ↦ ⟨_, (isClosed_axis i y).isOpen_compl, hy, ?_⟩
    simp

/-- All but finitely many transverse slices of a thin set are countable. -/
theorem Thin.plane {S : Set Cube} (h : Thin S) (i : Fin 3) :
    ∃ D : Set I, D.Finite ∧ ∀ u ∉ D, (S ∩ {x : Cube | x i = u}).Countable := by
  obtain ⟨D, hd, C, hc, hh⟩ := h
  refine ⟨D, hd, fun u hu ↦ ?_⟩
  have hk : {x : Cube | ∀ j, x j ∈ insert u D}.Countable :=
    countable_pi (s := fun _ ↦ insert u D) (fun _ ↦ hd.countable.insert u)
  refine (hc.union hk).mono ?_
  rintro x ⟨hx, hxu : x i = u⟩
  by_cases hc' : x ∈ C
  · exact Or.inl hc'
  right
  intro j
  rcases eq_or_ne i j with rfl | hne
  · exact Or.inl hxu
  exact Or.inr ((hh x hx hc' i j hne).resolve_left (hxu ▸ hu))

private theorem proj_eq {a b c : I} (ha : 0 < a ∧ a < 1)
    (h : projIcc (0 : ℝ) 1 zero_le_one (a + b - c) = a) : c = b := by
  have h₀ : 0 < (a : ℝ) := ha.1
  have h₁ : (a : ℝ) < 1 := ha.2
  have he := congrArg Subtype.val h
  rw [coe_projIcc] at he
  apply Subtype.ext
  rcases le_total ((a : ℝ) + b - c) 0 with h | h
  · rw [max_eq_left ((min_le_right _ _).trans h)] at he
    exact (h₀.ne he).elim
  rw [max_eq_right (le_min zero_le_one h)] at he
  rcases le_total 1 ((a : ℝ) + b - c) with h | h
  · rw [min_eq_left h] at he
    exact (h₁.ne' he).elim
  rw [min_eq_right h] at he
  linarith

/-- If a cube map is the identity outside an interior set containing the
target, it hits the target's axis in the transverse plane through the target. -/
theorem exists_axis_hit {S : Set Cube} (hS : ∀ x ∈ S, ∀ j, 0 < x j ∧ x j < 1)
    {y : Cube} (hy : y ∈ S) (i : Fin 3) {f : Cube → Cube}
    (hf : Continuous f) (hout : ∀ x ∉ S, f x = x) :
    ∃ x ∈ S, x i = y i ∧ f x ∈ axis i y := by
  let g (x : Cube) (j : Fin 3) : I :=
    if j = i then y i else projIcc (0 : ℝ) 1 zero_le_one (x j + y j - f x j)
  have hg : Continuous g := by
    refine continuous_pi fun j ↦ ?_
    by_cases h : j = i
    · simp only [g, ite_eq_left h]
      exact continuous_const
    simp only [g, ite_eq_right h]
    exact continuous_projIcc.comp (by fun_prop)
  obtain ⟨x, hx⟩ := (fixedPoint_cube (Fin 3)).out g hg
  have hxi : x i = y i := by simpa [g] using (congrFun hx i).symm
  have hxs : x ∈ S := by
    by_contra hs
    have he : y = x := by
      funext j
      rcases eq_or_ne j i with rfl | h
      · exact hxi.symm
      have e := congrFun hx j
      simp only [g, ite_eq_right h, hout x hs, add_sub_cancel_left] at e
      rwa [projIcc_val] at e
    exact hs (he ▸ hy)
  refine ⟨x, hxs, hxi, ?_⟩
  intro j h
  apply proj_eq (hS x hxs j)
  simpa only [g, ite_eq_right h] using congrFun hx j

private theorem exists_radius {B S : Set Cube} {y : Cube} (hB : B ∈ 𝓝 y)
    (hs : S.Countable) :
    ∃ ρ > 0, closedBall y ρ ⊆ B ∧ Disjoint (sphere y ρ) S := by
  obtain ⟨δ, hd, hsub⟩ := nhds_basis_closedBall.mem_iff.mp hB
  have hnc : ¬(Ioo (0 : ℝ) δ).Countable := by
    intro hc
    have hcard := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    rw [Cardinal.mk_Ioo_real hd] at hcard
    exact Cardinal.aleph0_lt_continuum.not_ge hcard
  obtain ⟨ρ, hr, hn⟩ := not_subset.mp
    (fun h ↦ hnc ((hs.image (fun x ↦ dist x y)).mono h))
  exact ⟨ρ, hr.1, (closedBall_subset_closedBall hr.2.le).trans hsub,
    disjoint_left.mpr fun x hx hs ↦ hn ⟨x, hs, hx⟩⟩

/-- A homotopy starting at the inclusion hits the axis at its final time when
the transverse part of its swept preimage is contained in a countable closed set. -/
theorem hit_axis_final {B S : Set Cube} (hB : ∀ x ∈ B, ∀ j, 0 < x j ∧ x j < 1)
    {y : Cube} (hy : B ∈ 𝓝 y) (i : Fin 3) {G : I × Cube → Cube}
    (hg : ContinuousOn G (univ ×ˢ B)) (h₀ : ∀ x ∈ B, G (0, x) = x)
    (hsc : IsClosed S) (hs : S.Countable)
    (hsweep : ∀ t, ∀ x ∈ B, x i = y i → G (t, x) ∈ axis i y → x ∈ S) :
    ∃ x ∈ B, G (1, x) ∈ axis i y := by
  classical
  obtain ⟨ρ, hr, hsub, hd⟩ := exists_radius hy hs
  let K := closedBall y ρ
  obtain ⟨u, hu₀, hu₁, hu⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_sphere (x := y) (ε := ρ)) hsc hd
  let τ (x : Cube) : I := ⟨u x, hu x⟩
  have hτ : Continuous τ := u.continuous.subtype_mk _
  let f (x : Cube) := G (τ x, x)
  have hf : Continuous (K.piecewise f id) := by
    refine continuous_piecewise ?_ ?_ continuous_id.continuousOn
    · intro x hx
      have ht : τ x = 0 := Subtype.ext (hu₀ (frontier_closedBall_subset_sphere hx))
      exact (congrArg (fun t ↦ G (t, x)) ht).trans
        (h₀ x (hsub (isClosed_closedBall.frontier_subset hx)))
    · rw [(show IsClosed K from isClosed_closedBall).closure_eq]
      exact hg.comp (hτ.prodMk continuous_id).continuousOn fun _ h ↦ ⟨trivial, hsub h⟩
  obtain ⟨x, hx, hxi, hgx⟩ := exists_axis_hit (S := K)
    (fun x hx ↦ hB x (hsub hx)) (mem_closedBall_self hr.le) i hf
    (fun _ h ↦ by simp [Set.piecewise, h])
  simp only [Set.piecewise, ite_eq_left hx] at hgx
  have hxs := hsweep (τ x) x (hsub hx) hxi hgx
  have ht : τ x = 1 := Subtype.ext (hu₁ hxs)
  exact ⟨x, hsub hx, ht ▸ (show G (τ x, x) ∈ axis i y from hgx)⟩

/-- A thin swept preimage suffices to keep the whole interior axis on itself. -/
theorem preserve_axis {B S : Set Cube} (hB : IsOpen B)
    (hint : ∀ x ∈ B, ∀ j, 0 < x j ∧ x j < 1)
    {y : Cube} (hy : y ∈ B) (i : Fin 3) {G : I × Cube → Cube}
    (hg : ContinuousOn G (univ ×ˢ B)) (h₀ : ∀ x ∈ B, G (0, x) = x)
    (hsc : IsClosed S) (hs : Thin S)
    (hsweep : ∀ t, ∀ x ∈ B, G (t, x) ∈ axis i y → x ∈ S) :
    G (1, y) ∈ axis i y := by
  by_contra h
  let V := B ∩ (fun x ↦ G (1, x)) ⁻¹' (axis i y)ᶜ
  have hv : IsOpen V := by
    have he : ContinuousOn (fun x ↦ G (1, x)) B :=
      hg.comp (continuous_const.prodMk continuous_id).continuousOn fun _ h ↦ ⟨trivial, h⟩
    exact he.isOpen_inter_preimage hB (isClosed_axis i y).isOpen_compl
  obtain ⟨D, hd, hslice⟩ := hs.plane i
  obtain ⟨a, ha, hV⟩ := vary_coordinate (s := V) (x := y) ⟨hy, h⟩ hv i hd.countable
  have heq : axis i (update y i a) = axis i y := by
    ext x
    simp only [axis, mem_ofPred_eq]
    exact forall_congr' fun j ↦ forall_congr' fun h ↦ by rw [update_of_ne h]
  have hcl : IsClosed (S ∩ {x : Cube | x i = a}) :=
    hsc.inter (isClosed_eq (continuous_apply i) continuous_const)
  obtain ⟨x, hx, hhit⟩ := hit_axis_final (B := V) (G := G)
    (fun x hx ↦ hint x hx.1) (hv.mem_nhds hV) i
    (hg.mono fun _ h ↦ ⟨trivial, h.2.1⟩) (fun x hx ↦ h₀ x hx.1) hcl (hslice a ha)
    (fun t x hx hxi hm ↦ ⟨hsweep t x hx.1 (heq ▸ hm), hxi.trans (update_self ..)⟩)
  exact hx.2 (heq ▸ hhit)

end TopologyByExample.PilotCorner
