/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.OpenProblems.Resolved.BallExtension
import TopologyByExample.OpenProblems.Resolved.FiniteZeros
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Topology.Compactification.OnePoint.Sphere
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Maps of compacta with connected complement to the sphere

Let `X` be a compact subset of a finite-dimensional normed space `E` with connected complement.
Then every continuous map from `X` to the space of nonzero vectors of `E` is homotopic to a
constant map. The map is close to the restriction of a map `g` of `E` to itself which has only
finitely many zeros, none of them in `X`. By `exists_continuousOn` the restriction of `g` to `X`
extends to a map without zeros on a ball. In particular, all maps from a compact subset of the
three-dimensional space with connected complement to the two-dimensional sphere are inessential.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

variable {T : Type*} [TopologicalSpace T]

/-- Maps to the nonzero vectors which are close to each other are homotopic. -/
theorem homotopic_of_close {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f g : C(T, {x : E // x ≠ 0})) (h : ∀ t, ‖(g t : E) - f t‖ < ‖(f t : E)‖) :
    f.Homotopic g := by
  have hne : ∀ p : unitInterval × T, (f p.2 : E) + (p.1 : ℝ) • ((g p.2 : E) - f p.2) ≠ 0 :=
    fun p hp ↦ by
      have h1 : ‖(f p.2 : E)‖ = ‖(p.1 : ℝ) • ((g p.2 : E) - f p.2)‖ := by
        rw [← norm_neg, ← eq_neg_of_add_eq_zero_right hp]
      rw [norm_smul, Real.norm_of_nonneg p.1.property.1] at h1
      have h2 := mul_le_of_le_one_left (norm_nonneg ((g p.2 : E) - f p.2)) p.1.property.2
      linarith [h p.2]
  exact ⟨{ toFun := fun p ↦ ⟨_, hne p⟩
           continuous_toFun := by fun_prop
           map_zero_left := fun t ↦ Subtype.ext (by simp)
           map_one_left := fun t ↦ Subtype.ext (by simp) }⟩

/-- The restriction to `T` of a map which is continuous on a ball is homotopic to a constant. -/
theorem nullhomotopic_of_ball {E Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace Y] {j : T → E} (hj : Continuous j) {R : ℝ} (hR : ∀ t, ‖j t‖ ≤ R)
    {h : E → Y} (hh : ContinuousOn h (closedBall 0 R)) (f : C(T, Y)) (hf : ∀ t, f t = h (j t)) :
    f.Nullhomotopic := by
  refine ⟨h 0, ⟨{ toFun := fun p ↦ h ((1 - (p.1 : ℝ)) • j p.2)
                  continuous_toFun := hh.comp_continuous (by fun_prop) fun p ↦ ?_
                  map_zero_left := fun t ↦ by simp [hf]
                  map_one_left := fun t ↦ by simp }⟩⟩
  rw [mem_closedBall_zero_iff, norm_smul, Real.norm_of_nonneg (by linarith [p.1.property.2])]
  exact (mul_le_of_le_one_left (norm_nonneg _) (by linarith [p.1.property.1])).trans (hR p.2)

/-- Maps from a compact set with connected complement to the nonzero vectors are homotopic to
constant maps. -/
theorem nullhomotopic {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [Nontrivial E] [CompactSpace T] {j : T → E} (hj : IsClosedEmbedding j)
    (hc : IsPreconnected (range j)ᶜ) (f : C(T, {x : E // x ≠ 0})) : f.Nullhomotopic := by
  classical
  obtain ⟨e, he⟩ := exists_ne (0 : E)
  rcases isEmpty_or_nonempty T with hT | hT
  · exact ⟨⟨e, he⟩, by rw [show f = .const T ⟨e, he⟩ from ContinuousMap.ext fun t ↦ hT.elim t]⟩
  obtain ⟨t₀, -, ht₀⟩ := isCompact_univ.exists_isMinOn (univ_nonempty (α := T))
    (f := fun t ↦ ‖(f t : E)‖) (by fun_prop)
  have hm : ∀ t, ‖(f t₀ : E)‖ ≤ ‖(f t : E)‖ := fun t ↦ ht₀ (mem_univ t)
  have hm0 : 0 < ‖(f t₀ : E)‖ := norm_pos_iff.2 (f t₀).property
  have : TietzeExtension E := TietzeExtension.of_tvs ℝ
  have := FiniteDimensional.proper ℝ E
  obtain ⟨F₀, hF₀⟩ := ContinuousMap.exists_extension' hj
    (⟨fun t ↦ (f t : E), by fun_prop⟩ : C(T, E))
  have hF₀ : ∀ t, F₀ (j t) = f t := fun t ↦ congrFun hF₀ t
  obtain ⟨R, hR0, hR⟩ := (isCompact_range hj.continuous).isBounded.subset_ball_lt 0 0
  have hjR : ∀ t, ‖j t‖ < R := fun t ↦ mem_ball_zero_iff.1 (hR (mem_range_self t))
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_le continuous_const continuous_norm : IsClosed {x : E | R ≤ ‖x‖}) hj.isClosed_range
    (disjoint_left.2 fun x hx hxj ↦ by
      obtain ⟨t, rfl⟩ := hxj
      exact not_le.2 (hjR t) hx)
  obtain ⟨g, hg, hgF, hfin⟩ := exists_finite_zeros (f := fun x ↦ φ x • F₀ x + (1 - φ x) • e)
    (by fun_prop) (lt_min hm0 (norm_pos_iff.2 he)) (isCompact_closedBall (0 : E) R)
  have hzero : ∀ x, g x = 0 → x ∈ hfin.toFinset := fun x hx ↦ by
    rw [Finite.mem_toFinset]
    refine ⟨mem_closedBall_zero_iff.2 ?_, hx⟩
    by_contra! hxR
    have h1 := (hgF x).trans_le (min_le_right _ _)
    rw [hx, show φ x = 0 from hφ0 hxR.le] at h1
    simp at h1
  have hgj : ∀ t, ‖g (j t) - f t‖ < ‖(f t : E)‖ := fun t ↦ by
    have h1 := (hgF (j t)).trans_le (min_le_left _ _)
    rw [show φ (j t) = 1 from hφ1 (mem_range_self t), hF₀] at h1
    simp only [one_smul, sub_self, zero_smul, add_zero] at h1
    exact h1.trans_le (hm t)
  have hgj0 : ∀ t, g (j t) ≠ 0 := fun t h ↦ by
    have := hgj t
    rw [h, zero_sub, norm_neg] at this
    exact lt_irrefl _ this
  let g' : E → {x : E // x ≠ 0} := fun x ↦ if h : g x = 0 then ⟨e, he⟩ else ⟨g x, h⟩
  have hg'v : ∀ x, g x ≠ 0 → (g' x : E) = g x := fun x hx ↦ by simp [g', hx]
  have hg' : ContinuousOn g' (hfin.toFinset : Set E)ᶜ := by
    rw [IsEmbedding.subtypeVal.continuousOn_iff]
    exact hg.continuousOn.congr fun x hx ↦ hg'v x fun h ↦ hx (hzero x h)
  obtain ⟨q, hq⟩ := exists_norm_eq E (show (0 : ℝ) ≤ R + 1 by linarith)
  obtain ⟨h, hh, hhg⟩ := exists_continuousOn (B := closedBall (0 : E) R) hj.isClosed_range hc
    (q := q) (by rintro ⟨t, rfl⟩; linarith [hjR t]) (fun hqB ↦ by
      rw [mem_closedBall_zero_iff] at hqB
      linarith) (g := g') (P := hfin.toFinset) (by
        rintro _ hp ⟨t, rfl⟩
        rw [Finite.mem_toFinset] at hp
        exact hgj0 t hp.2) hg'
  let k : C(T, {x : E // x ≠ 0}) := ⟨fun t ↦ ⟨g (j t), hgj0 t⟩,
    (hg.comp hj.continuous).subtype_mk _⟩
  obtain ⟨y, hy⟩ := nullhomotopic_of_ball hj.continuous (fun t ↦ (hjR t).le) hh k fun t ↦ by
    rw [hhg (mem_range_self t)]
    exact Subtype.ext (hg'v _ (hgj0 t)).symm
  exact ⟨y, (homotopic_of_close f k hgj).trans hy⟩

/-- Every map from a compact subset of the space with connected complement to the two-dimensional
sphere is homotopic to a constant map. -/
theorem exists_homotopy [CompactSpace T] {j : T → EuclideanSpace ℝ (Fin 3)}
    (hj : IsClosedEmbedding j) (hc : IsPreconnected (range j)ᶜ) {f : T → OnePoint (Fin 2 → ℝ)}
    (hf : Continuous f) : ∃ H : T × unitInterval → OnePoint (Fin 2 → ℝ), Continuous H ∧
      (∀ x, H (x, 0) = f x) ∧ ∀ x₁ x₂, H (x₁, 1) = H (x₂, 1) := by
  let e : OnePoint (Fin 2 → ℝ) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 :=
    onePointEquivSphereOfFinrankEq (by simp)
  have h0 : ∀ s : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1, (s : EuclideanSpace ℝ (Fin 3)) ≠ 0 :=
    fun s ↦ ne_zero_of_mem_unit_sphere s
  let r : {x : EuclideanSpace ℝ (Fin 3) // x ≠ 0} → sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 :=
    fun x ↦ ⟨‖x.val‖⁻¹ • x.val, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.2 x.property)]⟩
  have hr : Continuous r := ((continuous_subtypeVal.norm.inv₀ fun x ↦
    norm_ne_zero_iff.2 x.property).smul continuous_subtypeVal).subtype_mk _
  have hr' : ∀ s : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1, r ⟨s, h0 s⟩ = s :=
    fun s ↦ Subtype.ext (by simp [r])
  obtain ⟨y, ⟨H⟩⟩ := nullhomotopic hj hc ⟨fun t ↦ ⟨e (f t), h0 _⟩,
    (continuous_subtypeVal.comp (e.continuous.comp hf)).subtype_mk _⟩
  refine ⟨fun p ↦ e.symm (r (H (p.2, p.1))), e.symm.continuous.comp (hr.comp (by fun_prop)),
    fun x ↦ ?_, fun x₁ x₂ ↦ ?_⟩
  · simp [hr']
  · simp

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
