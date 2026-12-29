/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Bounded
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Scalar approximation with zeros on finitely many coordinate hyperplanes

On a compact set approximate a function by a finite minimum of cones in
the maximum norm. Each zero belongs to a level sphere of one of the cones,
hence to one of finitely many coordinate hyperplanes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {ι : Type*}

/-- The set is contained in a finite union of coordinate hyperplanes. -/
@[expose] def OnFaces (K : Set (ι → ℝ)) : Prop :=
  ∃ s : Finset (ι × ℝ), ∀ x ∈ K, ∃ p ∈ s, x p.1 = p.2

theorem OnFaces.mono {A B : Set (ι → ℝ)} (h : OnFaces B) (ha : A ⊆ B) : OnFaces A := by
  obtain ⟨s, hs⟩ := h
  exact ⟨s, fun x hx ↦ hs x (ha hx)⟩

variable [Fintype ι]

/-- A sphere in the maximum norm lies on finitely many coordinate hyperplanes. -/
theorem onFaces_sphere [Nonempty ι] (x : ι → ℝ) (r : ℝ) : OnFaces (sphere x r) := by
  classical
  let a := fun i ↦ (i, x i + r)
  let b := fun i ↦ (i, x i - r)
  refine ⟨Finset.univ.image a ∪ Finset.univ.image b, fun y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := (IsGreatest.pi_norm (y - x)).1
  rw [mem_sphere, dist_eq_norm] at hy
  change ‖y i - x i‖ = ‖y - x‖ at hi
  rw [Real.norm_eq_abs, hy] at hi
  rcases le_total (x i) (y i) with h | h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)] at hi
    exact ⟨a i, Finset.mem_union_left _ (Finset.mem_image_of_mem a (Finset.mem_univ i)),
      show y i = x i + r by linarith⟩
  · rw [abs_of_nonpos (sub_nonpos.mpr h)] at hi
    exact ⟨b i, Finset.mem_union_right _ (Finset.mem_image_of_mem b (Finset.mem_univ i)),
      show y i = x i - r by linarith⟩

private theorem cone_min_zero [Nonempty ι] {J : Type*} (s : Finset J) (hs : s.Nonempty)
    (x : J → ι → ℝ) (a : J → ℝ) {L : ℝ} (hL : 0 < L) :
    OnFaces {y | s.inf' hs (fun i ↦ a i + L * dist y (x i)) = 0} := by
  classical
  choose u hu using fun i ↦ onFaces_sphere (x i) (-a i / L)
  refine ⟨s.biUnion u, fun y hy ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := Finset.exists_mem_eq_inf' hs fun j ↦ a j + L * dist y (x j)
  have h₀ : a i + L * dist y (x i) = 0 := h.symm.trans hy
  have h₁ : y ∈ sphere (x i) (-a i / L) := by
    rw [mem_sphere, eq_div_iff hL.ne', mul_comm]
    linarith
  obtain ⟨p, hp, hp'⟩ := hu i y h₁
  exact ⟨p, Finset.mem_biUnion.mpr ⟨i, hi, hp⟩, hp'⟩

omit [Fintype ι] in
/-- Uniformly approximate a real-valued function on a compact set by one
whose zero set lies on finitely many coordinate hyperplanes. -/
theorem approximate_onFaces [Finite ι] {K : Set (ι → ℝ)} (hK : IsCompact K)
    {a : (ι → ℝ) → ℝ} (ha : Continuous a) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : (ι → ℝ) → ℝ, Continuous p ∧ (∀ y ∈ K, |a y - p y| < ε) ∧
      OnFaces {y | p y = 0} := by
  classical
  let := Fintype.ofFinite ι
  rcases K.eq_empty_or_nonempty with rfl | ⟨o, ho⟩
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ h ↦ h.elim, ∅, fun _ h ↦ (one_ne_zero h).elim⟩
  cases isEmpty_or_nonempty ι with
  | inl h =>
    by_cases h₀ : a o = 0
    · refine ⟨fun _ ↦ ε / 2, continuous_const, fun y _ ↦ ?_,
        ∅, fun _ h ↦ ((half_pos hε).ne' h).elim⟩
      rw [Subsingleton.elim y o, h₀, zero_sub, abs_neg, abs_of_pos (half_pos hε)]
      exact half_lt_self hε
    · refine ⟨fun _ ↦ a o, continuous_const, fun y _ ↦ ?_, ∅, fun _ h ↦ (h₀ h).elim⟩
      rwa [Subsingleton.elim y o, sub_self, abs_zero]
  | inr h =>
    obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn ha.continuousOn
    have hm := (norm_nonneg _).trans (hM o ho)
    obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuousOn_iff.mp
      (hK.uniformContinuousOn_of_continuous ha.continuousOn) ε hε
    let L := (2 * M + 1) / δ
    have hL : 0 < L := by unfold L; positivity
    let q (z : K) (y : ι → ℝ) := a z + L * dist y z
    have hq (z : K) : Continuous (q z) := by unfold q; fun_prop
    let U (z : K) := {y | q z y < a y + ε}
    obtain ⟨s, hs⟩ := hK.elim_finite_subcover U
      (fun z ↦ isOpen_lt (hq z) (ha.add continuous_const)) (fun y hy ↦ by
        refine mem_iUnion.mpr ⟨⟨y, hy⟩, ?_⟩
        change a y + L * dist y y < a y + ε
        rwa [dist_self, mul_zero, add_lt_add_iff_left])
    obtain ⟨z, hz, -⟩ := mem_iUnion₂.mp (hs ho)
    have hs' : s.Nonempty := ⟨z, hz⟩
    let p := fun y ↦ s.inf' hs' (fun i ↦ q i y)
    refine ⟨p, Continuous.finset_inf'_apply (f := q) hs' (fun i _ ↦ hq i), ?_,
      cone_min_zero s hs' Subtype.val (fun i ↦ a i) hL⟩
    intro y hy
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hs hy)
    have hp : p y < a y + ε := (Finset.inf'_le (fun z ↦ q z y) hi).trans_lt h
    obtain ⟨j, _, hj⟩ := Finset.exists_mem_eq_inf' hs' fun w ↦ q w y
    change p y = a j + L * dist y j at hj
    rw [abs_lt]
    refine ⟨by linarith only [hp], ?_⟩
    rcases lt_or_ge (dist y j) δ with h | h
    · have hd := hu y hy j j.property h
      rw [Real.dist_eq, abs_lt] at hd
      linarith only [hj, hd.2, mul_nonneg hL.le (dist_nonneg (x := y) (y := j.val))]
    have hd := mul_le_mul_of_nonneg_left h hL.le
    have he : L * δ = 2 * M + 1 := div_mul_cancel₀ _ hδ.ne'
    have hu₁ := hM y hy
    have hu₂ := hM j j.property
    rw [Real.norm_eq_abs, abs_le] at hu₁ hu₂
    linarith only [hj, hd, he, hu₁.2, hu₂.1, hε]

end TopologyByExample.FixedPointIndex
