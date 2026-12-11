/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.GaugeRescale
public import Mathlib.Geometry.Convex.ConvexSpace.CompactSpaceStdSimplex
public import TopologyByExample.Slices.FiniteT0.Aspherical.SphereExtension

/-!
# A standard simplex and its boundary as a ball and sphere

Omit the first barycentric coordinate to obtain a full-dimensional convex set.
The ambient homeomorphism for bounded convex bodies sends this set and its
frontier to the closed ball and sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Metric Topology Convexity
open scoped BigOperators

namespace TopologyByExample

namespace SimplexGeometry

private abbrev E (n : ℕ) := EuclideanSpace ℝ (Fin (n + 1))

private def total (n : ℕ) (p : E n) : ℝ := ∑ i, p i

private theorem continuous_total (n : ℕ) : Continuous (total n) :=
  continuous_finsetSum _ fun _ _ ↦ PiLp.continuous_apply _ _ _

private def chartSet (n : ℕ) : Set (E n) := {p | (∀ i, 0 ≤ p i) ∧ total n p ≤ 1}

private def chartPositive (n : ℕ) : Set (E n) := {p | (∀ i, 0 < p i) ∧ total n p < 1}

private def tail (n : ℕ) (s : StdSimplex ℝ (Fin (n + 2))) : E n :=
  WithLp.toLp 2 (fun i ↦ s.weights i.succ)

private theorem continuous_tail (n : ℕ) : Continuous (tail n) :=
  (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i ↦
    StdSimplex.continuous_weights_apply ℝ i.succ)

private theorem total_tail (n : ℕ) (s : StdSimplex ℝ (Fin (n + 2))) :
    total n (tail n s) = 1 - s.weights 0 := by
  have hs := s.total_of_fintype
  rw [Fin.sum_univ_succ] at hs
  change (∑ i : Fin (n + 1), s.weights i.succ) = _
  linarith

private def omitted (n : ℕ) (p : E n) : Fin (n + 2) → ℝ :=
  Fin.cases (1 - total n p) fun i ↦ p i

private theorem sum_omitted (n : ℕ) (p : E n) : ∑ i, omitted n p i = 1 := by
  rw [Fin.sum_univ_succ]
  change 1 - total n p + total n p = 1
  ring

private def ofChart (n : ℕ) (p : chartSet n) : StdSimplex ℝ (Fin (n + 2)) where
  weights := Finsupp.equivFunOnFinite.symm (omitted n p)
  nonneg i := by
    change 0 ≤ omitted n p i
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · exact sub_nonneg.mpr p.property.2
    · exact p.property.1 j
  total := by
    simpa [Finsupp.sum_fintype] using sum_omitted n p

private theorem ofChart_weights (n : ℕ) (p : chartSet n) (i : Fin (n + 2)) :
    (ofChart n p).weights i = omitted n p i := rfl

private def chart (n : ℕ) : StdSimplex ℝ (Fin (n + 2)) ≃ₜ chartSet n where
  toFun := fun s ↦ ⟨tail n s, fun i ↦ s.weights_nonneg i.succ, by
    rw [total_tail]
    exact sub_le_self _ (s.weights_nonneg 0)⟩
  invFun := ofChart n
  left_inv s := by
    apply StdSimplex.ext
    ext i
    rw [ofChart_weights]
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · change 1 - total n (tail n s) = s.weights 0
      rw [total_tail, sub_sub_cancel]
    · rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_tail n).subtype_mk _
  continuous_invFun := by
    rw [(StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (n + 2))).continuous_iff]
    apply continuous_pi
    intro i
    change Continuous (fun p : chartSet n ↦ omitted n p i)
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · exact continuous_const.sub ((continuous_total n).comp continuous_subtypeVal)
    · exact (PiLp.continuous_apply _ _ _).comp continuous_subtypeVal

private theorem chartSet_closed (n : ℕ) : IsClosed (chartSet n) := by
  have he : chartSet n = (⋂ i, {p : E n | 0 ≤ p i}) ∩ {p : E n | total n p ≤ 1} := by
    ext p
    simp [chartSet]
  rw [he]
  exact (isClosed_iInter fun i ↦ isClosed_le continuous_const
    (PiLp.continuous_apply _ _ i)).inter (isClosed_le (continuous_total n) continuous_const)

private theorem chartPositive_open (n : ℕ) : IsOpen (chartPositive n) := by
  have he : chartPositive n = (⋂ i, {p : E n | 0 < p i}) ∩ {p : E n | total n p < 1} := by
    ext p
    simp [chartPositive]
  rw [he]
  exact (isOpen_iInter_of_finite fun i ↦ isOpen_lt continuous_const
    (PiLp.continuous_apply _ _ i)).inter (isOpen_lt (continuous_total n) continuous_const)

private theorem chartSet_convex (n : ℕ) : Convex ℝ (chartSet n) := by
  intro p hp q hq a b ha hb hab
  refine ⟨fun i ↦ add_nonneg (mul_nonneg ha (hp.1 i)) (mul_nonneg hb (hq.1 i)), ?_⟩
  change (∑ i, (a * p i + b * q i)) ≤ 1
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
  calc
    a * total n p + b * total n q ≤ a * 1 + b * 1 :=
      add_le_add (mul_le_mul_of_nonneg_left hp.2 ha) (mul_le_mul_of_nonneg_left hq.2 hb)
    _ = 1 := by simpa using hab

private theorem chartSet_isBounded (n : ℕ) : Bornology.IsBounded (chartSet n) := by
  have hr : range (fun s ↦ ((chart n) s : E n)) = chartSet n := by
    change range (Subtype.val ∘ chart n) = _
    rw [range_comp, (chart n).surjective.range_eq, image_univ, Subtype.range_coe]
  rw [← hr]
  exact (isCompact_range (continuous_subtypeVal.comp (chart n).continuous)).isBounded

private theorem chartPositive_nonempty (n : ℕ) : (chartPositive n).Nonempty := by
  let c : ℝ := (n + 2 : ℝ)⁻¹
  refine ⟨WithLp.toLp 2 (fun _ ↦ c), fun _ ↦ by positivity, ?_⟩
  change (∑ _ : Fin (n + 1), c) < 1
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  dsimp [c]
  push_cast
  rw [← div_eq_mul_inv, div_lt_one (by positivity)]
  linarith

private theorem pts_gt_zero_near_zero {U : Set ℝ} (hU : IsOpen U) (h0 : 0 ∈ U) :
    ∃ e ∈ U, 0 < e := by
  have hcl : (0 : ℝ) ∈ closure (Ioi 0) := by rw [closure_Ioi]; exact le_rfl
  obtain ⟨e, heU, he⟩ := mem_closure_iff.mp hcl U hU h0
  exact ⟨e, heU, he⟩

private theorem adjoint_interior (n : ℕ) : interior (chartSet n) = chartPositive n := by
  have hsubset : chartPositive n ⊆ chartSet n :=
    fun _ hp ↦ ⟨fun i ↦ (hp.1 i).le, hp.2.le⟩
  apply Subset.antisymm ?_ ((chartPositive_open n).subset_interior_iff.mpr hsubset)
  intro p hp
  have h0 : p ∈ chartSet n := interior_subset hp
  have localTest {dir : E n} :
      ∃ ε : ℝ, p + ε • dir ∈ chartSet n ∧ 0 < ε := by
    let l : ℝ → E n := fun ε ↦ p + ε • dir
    have hl : Continuous l := by dsimp [l]; fun_prop
    obtain ⟨ε, hε, hpos⟩ := pts_gt_zero_near_zero (isOpen_interior.preimage hl)
      (by change p + (0 : ℝ) • dir ∈ interior (chartSet n); simpa using hp)
    exact ⟨ε, interior_subset hε, hpos⟩
  refine ⟨fun i ↦ ?_, ?_⟩
  · by_contra! hi
    let dir : E n := -EuclideanSpace.single i 1
    obtain ⟨ε, hε, hpos⟩ := localTest (dir := dir)
    have hb := hε.1 i
    change 0 ≤ p i + ε * (-EuclideanSpace.single i 1 : E n) i at hb
    simp [EuclideanSpace.single] at hb
    linarith
  · by_contra! hh
    let dir : E n := EuclideanSpace.single 0 1
    obtain ⟨ε, hε, hpos⟩ := localTest (dir := dir)
    have hb := hε.2
    change ∑ i, (p i + ε * dir i) ≤ 1 at hb
    have hd : ∑ i, dir i = 1 := by simp [dir, EuclideanSpace.single, PiLp.single_apply]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, hd, mul_one] at hb
    exact (not_lt_of_ge hb) (by change 1 ≤ ∑ i, p i at hh; linarith)

private theorem chart_boundary_iff (n : ℕ) (s : StdSimplex ℝ (Fin (n + 2))) :
    s ∈ simplexBoundary (n + 1) ↔ ((chart n s : chartSet n) : E n) ∈ frontier (chartSet n) := by
  rw [frontier, (chartSet_closed n).closure_eq, adjoint_interior]
  have hs := (chart n s).property
  rw [mem_sdiff, and_iff_right hs]
  change (∃ i, s.weights i = 0) ↔ ¬ ((∀ i : Fin (n + 1), 0 < s.weights i.succ) ∧
    total n (tail n s) < 1)
  rw [total_tail]
  constructor
  · rintro ⟨i, hi⟩ ⟨ht, hs⟩
    refine Fin.cases ?_ (fun j ↦ ?_) i hi
    · intro hz
      linarith
    · intro hz
      exact (ht j).ne' hz
  · contrapose!
    intro hh
    exact ⟨fun i ↦ lt_of_le_of_ne (s.weights_nonneg i.succ) (hh i.succ).symm,
      by have := lt_of_le_of_ne (s.weights_nonneg 0) (hh 0).symm; linarith⟩

/-- A simplex is homeomorphic to the closed unit ball in its dimension, with
the homeomorphism sending the boundary to the unit sphere. -/
theorem exists_ball_homeomorph (n : ℕ) :
    ∃ e : StdSimplex ℝ (Fin (n + 2)) ≃ₜ closedBall (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
      ∀ s, s ∈ simplexBoundary (n + 1) ↔ (e s).val ∈ sphere 0 1 := by
  obtain ⟨h, _, hball, hsphere⟩ :=
    exists_homeomorph_image_interior_closure_frontier_eq_unitBall (chartSet_convex n)
      (by rw [adjoint_interior]; exact chartPositive_nonempty n) (chartSet_isBounded n)
  rw [(chartSet_closed n).closure_eq] at hball
  let e := (chart n).trans
    (h.sets (s := chartSet n) (t := closedBall 0 1)
      (by rw [← hball, preimage_image_eq _ h.injective]))
  refine ⟨e, fun s ↦ (chart_boundary_iff n s).trans ?_⟩
  change _ ↔ h ((chart n s : chartSet n) : E n) ∈ sphere 0 1
  rw [← hsphere, h.injective.mem_set_image]

/-- Asphericity and simple connectivity let every map on a positive-dimensional
simplex boundary extend across its simplex. -/
theorem simplexBoundaryExtension_of_subsingleton_homotopyGroup {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x)) :
    SimplexBoundaryExtension X := by
  rintro (_ | n) f
  · exact exists_restrict_simplexBoundary_one f
  · obtain ⟨e, he⟩ := exists_ball_homeomorph (n + 1)
    let inc := SphereExtension.inclusion (E := E (n + 1))
    let b : simplexBoundary (n + 2) ≃ₜ sphere (0 : E (n + 1)) 1 :=
      { toFun := fun s ↦ ⟨(e s.val).val, (he s.val).mp s.property⟩
        invFun := fun z ↦ ⟨e.symm (inc z), (he _).mpr (by
          rw [e.apply_symm_apply]
          exact z.property)⟩
        left_inv := fun s ↦ Subtype.ext (by
          change e.symm ⟨(e s.val).val, _⟩ = s.val
          exact e.symm_apply_apply _)
        right_inv := fun z ↦ Subtype.ext (by
          change (e (e.symm (inc z))).val = z.val
          rw [e.apply_symm_apply]
          rfl)
        continuous_toFun :=
          (continuous_subtypeVal.comp (e.continuous.comp continuous_subtypeVal)).subtype_mk _
        continuous_invFun := (e.symm.continuous.comp inc.continuous).subtype_mk _ }
    obtain ⟨F, hF⟩ := SphereExtension.exists_extension (f.comp b.symm.toContinuousMap)
      (fun x ↦ h x (n + 1) (Nat.succ_pos _))
    refine ⟨F.comp e.toContinuousMap, ?_⟩
    ext s
    have hEq : inc (b s) = e s.val := rfl
    have hh := DFunLike.congr_fun hF (b s)
    change F (inc (b s)) = f (b.symm (b s)) at hh
    change F (e s.val) = f s
    simpa only [hEq, b.symm_apply_apply] using hh

end SimplexGeometry

end TopologyByExample
