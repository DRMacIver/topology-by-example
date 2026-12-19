/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.MarkerTree
public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.NumberTheory.Real.Irrational
public import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Railway trees are unions of two zero-dimensional sets

Let `D` be tree data in a normed group `V` and let `φ : V → ℝ` be a Lipschitz *weight* with
`φ 0 = 0` and `‖p‖ ≤ φ p` on every piece. The weight of the subtree at `κ` of a point `x` is
`rho φ κ x = ∑_{κ ⊑ μ} φ (x μ)`; it is Lipschitz on `ℓ¹`, and two points passing `ν` differ in
their weights at an ancestor `κ` of `ν` and at `ν` by the same amount (`rho_sub_eq`).

Assume that in every piece the level sets of `φ`, together with the attachment points, are
zero-dimensional, and that at every point of irrational weight the piece has a relatively clopen
neighbourhood on which `φ` controls the distance (a *Kadec neighbourhood*). Let `B` be the set of
points of the tree some passed node of which has rational weight, and `A` the rest. Then `B` is a
countable union of closed *spheres* `{x passing κ : rho φ κ x = q}`, each zero-dimensional, so `B`
is zero-dimensional; and `A` is zero-dimensional, with clopen neighbourhoods cut out by rational
values of the weight. Hence the tree is the union of two zero-dimensional sets
(`exists_two_zeroDimensional`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open scoped lp ENNReal NNReal

namespace TopologyByExample.MarkerTree

open Data

/-! ### Zero-dimensional subsets of metric spaces -/

/-- A subset of a metric space is zero-dimensional if every point has arbitrarily small
neighbourhoods that are relatively clopen, given by an open and a closed set agreeing on it. -/
theorem zeroDimensionalSpace_of_forall {X : Type*} [PseudoMetricSpace X] {S : Set X}
    (h : ∀ z ∈ S, ∀ ε > 0, ∃ U F : Set X, IsOpen U ∧ IsClosed F ∧ U ∩ S = F ∩ S ∧ z ∈ U ∧
      F ∩ S ⊆ ball z ε) : ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro z
  refine nhds_basis_ball.to_hasBasis (fun ε hε ↦ ?_) (fun s hs ↦ ?_)
  swap
  · obtain ⟨ε, hε, hεs⟩ := Metric.isOpen_iff.1 hs.1.isOpen z hs.2
    exact ⟨ε, hε, hεs⟩
  obtain ⟨U, F, hU, hF, hUF, hzU, hFS⟩ := h z z.property ε hε
  have he : ((↑) ⁻¹' U : Set S) = (↑) ⁻¹' F := by
    ext y
    have h1 : y.val ∈ U ∩ S ↔ y.val ∈ F ∩ S := by rw [hUF]
    simpa [y.property] using h1
  refine ⟨(Subtype.val : S → X) ⁻¹' U, ⟨⟨?_, hU.preimage continuous_subtypeVal⟩, hzU⟩,
    fun y hy ↦ ?_⟩
  · rw [he]; exact hF.preimage continuous_subtypeVal
  · have hy' : y.val ∈ F ∩ S := by rw [← hUF]; exact ⟨hy, y.property⟩
    exact hFS hy'

/-- In a zero-dimensional subset of a metric space, a point has arbitrarily small relatively
clopen neighbourhoods given by an open and a closed set agreeing on the subset. -/
theorem exists_open_closed_of_zeroDimensional {X : Type*} [PseudoMetricSpace X] {P : Set X}
    [ZeroDimensionalSpace P] {p : X} (hp : p ∈ P) {ε : ℝ} (hε : 0 < ε) :
    ∃ U F : Set X, IsOpen U ∧ IsClosed F ∧ U ∩ P = F ∩ P ∧ p ∈ U ∧ F ⊆ ball p ε := by
  obtain ⟨C, ⟨hCc, hpC⟩, hCb⟩ := (nhds_basis_isClopen (⟨p, hp⟩ : P)).mem_iff.1
    (ball_mem_nhds (⟨p, hp⟩ : P) (half_pos hε))
  obtain ⟨U, hU, hUC⟩ := isOpen_induced_iff.1 hCc.isOpen
  obtain ⟨F', hF', hFC⟩ := isClosed_induced_iff.1 hCc.isClosed
  refine ⟨U, F' ∩ closedBall p (ε / 2), hU, hF'.inter isClosed_closedBall, ?_, ?_, ?_⟩
  · ext x
    constructor
    · rintro ⟨hxU, hxP⟩
      have hxC : (⟨x, hxP⟩ : P) ∈ C := by rw [← hUC]; exact hxU
      have hxF : (⟨x, hxP⟩ : P) ∈ (↑) ⁻¹' F' := by rw [hFC]; exact hxC
      exact ⟨⟨hxF, (mem_ball.1 (hCb hxC)).le⟩, hxP⟩
    · rintro ⟨⟨hxF, -⟩, hxP⟩
      have hxC : (⟨x, hxP⟩ : P) ∈ C := by rw [← hFC]; exact hxF
      have hxU : (⟨x, hxP⟩ : P) ∈ (↑) ⁻¹' U := by rw [hUC]; exact hxC
      exact ⟨hxU, hxP⟩
  · have : (⟨p, hp⟩ : P) ∈ (↑) ⁻¹' U := by rw [hUC]; exact hpC
    exact this
  · exact fun x hx ↦ closedBall_subset_ball (half_lt_self hε) hx.2

/-! ### Weights -/

variable {V : Type*} [NormedAddCommGroup V]

/-- A weight for tree data: a Lipschitz function vanishing at `0`, bounding the norm on every
piece, whose level sets in a piece together with the attachment points are zero-dimensional,
and which controls distances near points of irrational weight. -/
structure Weight (D : Data V) where
  /-- The weight function. -/
  φ : V → ℝ
  /-- A Lipschitz constant. -/
  K : ℝ≥0
  lipschitz : LipschitzWith K φ
  map_zero : φ 0 = 0
  norm_le : ∀ ν p, p ∈ D.piece ν → ‖p‖ ≤ φ p
  level : ∀ ν s, ZeroDimensionalSpace ↥({p | p ∈ D.piece ν ∧ φ p = s} ∪ range (D.att ν))
  kadec : ∀ ν p, p ∈ D.piece ν → Irrational (φ p) → ∀ η > 0, ∃ U F : Set V, IsOpen U ∧
    IsClosed F ∧ U ∩ D.piece ν = F ∩ D.piece ν ∧ p ∈ U ∧ ∃ δ > 0, ∀ q ∈ D.piece ν, q ∈ U →
      φ p - η < φ q ∧ (φ q < φ p + δ → ‖q - p‖ < η)

namespace Weight

variable {D : Data V} (w : Weight D)

theorem abs_le (v : V) : |w.φ v| ≤ w.K * ‖v‖ := by
  have h := w.lipschitz.dist_le_mul v 0
  rwa [w.map_zero, Real.dist_eq, sub_zero, dist_zero_right] at h

theorem nonneg {ν : List ℕ} {p : V} (hp : p ∈ D.piece ν) : 0 ≤ w.φ p :=
  (norm_nonneg p).trans (w.norm_le ν p hp)

/-- The weight of the subtree at `κ`. -/
def rho (κ : List ℕ) (x : ℓ¹(List ℕ, V)) : ℝ :=
  ∑' μ, {μ | κ <:+ μ}.indicator (fun μ ↦ w.φ (x μ)) μ

theorem summable_norm (x : ℓ¹(List ℕ, V)) : Summable fun μ ↦ ‖x μ‖ :=
  (hasSum_norm_one x).summable

theorem summable_term (κ : List ℕ) (x : ℓ¹(List ℕ, V)) :
    Summable fun μ ↦ {μ | κ <:+ μ}.indicator (fun μ ↦ w.φ (x μ)) μ := by
  refine Summable.of_norm_bounded ((summable_norm x).mul_left (w.K : ℝ)) fun μ ↦ ?_
  by_cases hμ : κ <:+ μ
  · rw [indicator_of_mem hμ, Real.norm_eq_abs]; exact w.abs_le _
  · rw [indicator_of_notMem hμ, norm_zero]; positivity

theorem hasSum_rho (κ : List ℕ) (x : ℓ¹(List ℕ, V)) :
    HasSum (fun μ ↦ {μ | κ <:+ μ}.indicator (fun μ ↦ w.φ (x μ)) μ) (w.rho κ x) :=
  (w.summable_term κ x).hasSum

theorem abs_rho_sub_le (κ : List ℕ) (x y : ℓ¹(List ℕ, V)) :
    |w.rho κ x - w.rho κ y| ≤ w.K * ‖x - y‖ := by
  have hs := (w.hasSum_rho κ x).sub (w.hasSum_rho κ y)
  have hb := (hasSum_norm_one (x - y)).mul_left (w.K : ℝ)
  have hpt : ∀ μ, |{μ | κ <:+ μ}.indicator (fun μ ↦ w.φ (x μ)) μ -
      {μ | κ <:+ μ}.indicator (fun μ ↦ w.φ (y μ)) μ| ≤ w.K * ‖(x - y) μ‖ := by
    intro μ
    by_cases hμ : κ <:+ μ
    · rw [indicator_of_mem hμ, indicator_of_mem hμ, lp.coeFn_sub, Pi.sub_apply, ← Real.dist_eq,
        ← dist_eq_norm]
      exact w.lipschitz.dist_le_mul _ _
    · rw [indicator_of_notMem hμ, indicator_of_notMem hμ, sub_zero, abs_zero]; positivity
  rw [_root_.abs_le]
  constructor
  · have := hasSum_le (fun μ ↦ neg_le_of_abs_le (hpt μ)) hb.neg hs
    linarith
  · exact hasSum_le (fun μ ↦ le_of_abs_le (hpt μ)) hs hb

theorem lipschitzWith_rho (κ : List ℕ) : LipschitzWith w.K (w.rho κ) :=
  LipschitzWith.of_dist_le_mul fun x y ↦ by
    rw [Real.dist_eq, dist_eq_norm]; exact w.abs_rho_sub_le κ x y

theorem continuous_rho (κ : List ℕ) : Continuous (w.rho κ) := (w.lipschitzWith_rho κ).continuous

theorem term_nonneg {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (κ μ : List ℕ) :
    0 ≤ {μ | κ <:+ μ}.indicator (fun μ ↦ w.φ (x μ)) μ := by
  by_cases hμ : κ <:+ μ
  · rw [indicator_of_mem hμ]; exact w.nonneg (hx μ).1
  · rw [indicator_of_notMem hμ]

theorem rho_nonneg {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (κ : List ℕ) : 0 ≤ w.rho κ x :=
  tsum_nonneg fun μ ↦ w.term_nonneg hx κ μ

theorem phi_le_rho {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (ν : List ℕ) :
    w.φ (x ν) ≤ w.rho ν x := by
  have h := (w.summable_term ν x).le_tsum ν (fun μ _ ↦ w.term_nonneg hx ν μ)
  rwa [indicator_of_mem (List.suffix_refl ν)] at h

/-- The weight of the subtree at `ν` of the copy of a point of the piece of `ν`. -/
theorem rho_vec (ν : List ℕ) (p : V) : w.rho ν (D.vec ν p) = w.φ p := by
  rw [rho, tsum_eq_single ν, indicator_of_mem (List.suffix_refl ν), vec_apply_self]
  intro μ hμ
  by_cases hs : ν <:+ μ
  · rw [indicator_of_mem hs, vec_apply_of_not_suffix p
      (fun h ↦ hμ (h.eq_of_length (h.length_le.antisymm hs.length_le))), w.map_zero]
  · exact indicator_of_notMem hs _

end Weight

/-! ### Coordinates of points passing a node -/

variable {D : Data V}

/-- Two points passing `ν` agree at every node that is not a descendant of `ν`. -/
theorem coord_eq_of_passes {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    {ν μ : List ℕ} (hxν : D.Passes x ν) (hyν : D.Passes y ν) (hμ : ¬ ν <:+ μ) : x μ = y μ := by
  by_cases hs : μ <:+ ν
  · obtain ⟨k, hk⟩ := exists_cons_suffix hs (fun he ↦ hμ (he ▸ List.suffix_refl _))
    rw [(hxν.of_suffix hk).2, (hyν.of_suffix hk).2]
  · have hz : ∀ z ∈ D.carrier, D.Passes z ν → z μ = 0 := by
      intro z hz hzν
      by_contra hne
      cases μ with
      | nil => exact hs List.nil_suffix
      | cons k μ' =>
        rcases suffix_or_suffix_of_passes (passes_of_ne_zero hz μ' k hne) hzν with h | h
        · exact hs h
        · exact hμ h
    rw [hz x hx hxν, hz y hy hyν]

/-- A child of `ν` is the only node of the next depth below `ν`. -/
theorem exists_eq_cons_of_suffix {ν μ : List ℕ} (h : ν <:+ μ) (hl : μ.length = ν.length + 1) :
    ∃ k, μ = k :: ν := by
  obtain ⟨l, rfl⟩ := h
  rw [List.length_append] at hl
  obtain ⟨k, rfl⟩ := List.length_eq_one_iff.1 (by omega : l.length = 1)
  exact ⟨k, rfl⟩

/-- Passing a node is a closed condition. -/
theorem isClosed_passes (κ : List ℕ) : IsClosed {x : ℓ¹(List ℕ, V) | D.Passes x κ} := by
  have : {x : ℓ¹(List ℕ, V) | D.Passes x κ} =
      ⋂ k, ⋂ ν, ⋂ (_ : k :: ν <:+ κ), {x | x ν = D.att ν k} := by
    ext x; simp [passes_iff]
  rw [this]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun ν ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_coord ν) continuous_const

/-! ### Weights along branches -/

namespace Weight

variable (w : Weight D)

/-- Two points passing `ν` have the same difference of weights at an ancestor `κ` and at `ν`. -/
theorem rho_sub_eq {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    {κ ν : List ℕ} (hxν : D.Passes x ν) (hyν : D.Passes y ν) (hκ : κ <:+ ν) :
    w.rho κ x - w.rho ν x = w.rho κ y - w.rho ν y := by
  rw [rho, rho, rho, rho, ← (w.summable_term κ x).tsum_sub (w.summable_term ν x),
    ← (w.summable_term κ y).tsum_sub (w.summable_term ν y)]
  congr 1
  funext μ
  by_cases hνμ : ν <:+ μ
  · rw [indicator_of_mem (s := {μ | κ <:+ μ}) (hκ.trans hνμ),
      indicator_of_mem (s := {μ | κ <:+ μ}) (hκ.trans hνμ),
      indicator_of_mem (s := {μ | ν <:+ μ}) hνμ, indicator_of_mem (s := {μ | ν <:+ μ}) hνμ,
      sub_self, sub_self]
  · rw [indicator_of_notMem (s := {μ | ν <:+ μ}) hνμ,
      indicator_of_notMem (s := {μ | ν <:+ μ}) hνμ]
    by_cases hκμ : κ <:+ μ
    · rw [indicator_of_mem (s := {μ | κ <:+ μ}) hκμ, indicator_of_mem (s := {μ | κ <:+ μ}) hκμ,
        coord_eq_of_passes hx hy hxν hyν hνμ]
    · rw [indicator_of_notMem (s := {μ | κ <:+ μ}) hκμ,
        indicator_of_notMem (s := {μ | κ <:+ μ}) hκμ]

/-- The distance of two points passing `ν`. -/
theorem norm_sub_le_rho {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    {ν : List ℕ} (hxν : D.Passes x ν) (hyν : D.Passes y ν) :
    ‖x - y‖ ≤ ‖x ν - y ν‖ + (w.rho ν x - w.φ (x ν)) + (w.rho ν y - w.φ (y ν)) := by
  classical
  have hg := ((w.hasSum_rho ν x).add (w.hasSum_rho ν y)).add
    (hasSum_ite_eq ν (‖x ν - y ν‖ - w.φ (x ν) - w.φ (y ν)))
  refine (hasSum_le (fun μ ↦ ?_) (hasSum_norm_one (x - y)) hg).trans_eq (by ring)
  simp only [lp.coeFn_sub, Pi.sub_apply]
  by_cases he : μ = ν
  · subst he
    rw [indicator_of_mem (List.suffix_refl μ), indicator_of_mem (List.suffix_refl μ),
      ite_eq_left_of_eq_true _ _ (eq_self μ)]
    linarith
  · rw [ite_eq_right_of_eq_false _ _ (eq_false he), add_zero]
    by_cases hνμ : ν <:+ μ
    · rw [indicator_of_mem hνμ, indicator_of_mem hνμ]
      exact (_root_.norm_sub_le _ _).trans
        (add_le_add (w.norm_le μ _ (hx μ).1) (w.norm_le μ _ (hy μ).1))
    · rw [indicator_of_notMem hνμ, indicator_of_notMem hνμ,
        coord_eq_of_passes hx hy hxν hyν hνμ, sub_self, norm_zero, add_zero]

/-- The distance of two points passing `ν` is at most the sum of their weights at `ν`. -/
theorem norm_sub_le_rho_add {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    {ν : List ℕ} (hxν : D.Passes x ν) (hyν : D.Passes y ν) :
    ‖x - y‖ ≤ w.rho ν x + w.rho ν y := by
  have h1 := w.norm_sub_le_rho hx hy hxν hyν
  have h2 := (_root_.norm_sub_le (x ν) (y ν)).trans
    (add_le_add (w.norm_le ν _ (hx ν).1) (w.norm_le ν _ (hy ν).1))
  linarith

/-- A point of nonzero weight at `ν` passes `ν`. -/
theorem passes_of_rho_ne_zero {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) {ν : List ℕ}
    (h : w.rho ν x ≠ 0) : D.Passes x ν := by
  by_contra hp
  apply h
  have hz : (fun μ ↦ {μ | ν <:+ μ}.indicator (fun μ ↦ w.φ (x μ)) μ) = 0 := by
    funext μ
    by_cases hνμ : ν <:+ μ
    · rw [indicator_of_mem hνμ, Pi.zero_apply]
      have hxμ : x μ = 0 := by
        by_contra hne
        cases μ with
        | nil => exact hp (List.suffix_nil.mp hνμ ▸ trivial)
        | cons k μ' => exact hp ((passes_of_ne_zero hx μ' k hne).of_suffix hνμ)
      rw [hxμ, w.map_zero]
    · exact indicator_of_notMem hνμ _
  rw [rho, hz, Pi.zero_def, tsum_zero]

/-- A point passing a non-root node with zero coordinate there has weight zero there. -/
theorem rho_eq_zero {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) {k : ℕ} {ν : List ℕ}
    (hp : D.Passes x (k :: ν)) (h0 : x (k :: ν) = 0) : w.rho (k :: ν) x = 0 := by
  have hna : ∀ j, x (k :: ν) ≠ D.att (k :: ν) j := fun j h ↦ D.att_ne_zero k ν j (h.symm.trans h0)
  have hv := eq_vec_of_not_att hx hp hna
  rw [hv, w.rho_vec, h0, w.map_zero]

/-- A point passing a child of a non-root node has positive weight at the node. -/
theorem rho_pos {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) {j k : ℕ} {ν : List ℕ}
    (hp : D.Passes x (j :: k :: ν)) : 0 < w.rho (k :: ν) x := by
  have hne : x (k :: ν) ≠ 0 := by rw [hp.2]; exact D.att_ne_zero k ν j
  exact (norm_pos_iff.2 hne).trans_le ((w.norm_le _ _ (hx _).1).trans (w.phi_le_rho hx _))

/-- The weight below deep nodes is small. -/
theorem exists_rho_lt (x : ℓ¹(List ℕ, V)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ ν : List ℕ, N ≤ ν.length → w.rho ν x < ε := by
  have hr : 0 < ε / (w.K + 1) := by positivity
  obtain ⟨s, hs⟩ := summable_iff_tsum_vanishing.1 (summable_norm x) _
    (ball_mem_nhds (0 : ℝ) hr)
  refine ⟨s.sup List.length + 1, fun ν hν ↦ ?_⟩
  have hdisj : Disjoint {μ | ν <:+ μ} (s : Set (List ℕ)) := by
    rw [Set.disjoint_left]
    intro μ hμ hμs
    have h1 := Finset.le_sup (f := List.length) hμs
    have h2 : ν.length ≤ μ.length := (show ν <:+ μ from hμ).length_le
    omega
  have h3 := hs _ hdisj
  rw [mem_ball, dist_zero_right, Real.norm_eq_abs] at h3
  have h4 : w.rho ν x ≤ w.K * ∑' μ : {μ | ν <:+ μ}, ‖x μ‖ := by
    have hsub : ∑' μ : {μ | ν <:+ μ}, ‖x μ‖ =
        ∑' μ, {μ | ν <:+ μ}.indicator (fun μ ↦ ‖x μ‖) μ := tsum_subtype _ (fun μ ↦ ‖x μ‖)
    rw [hsub, ← tsum_mul_left]
    refine (w.summable_term ν x).tsum_le_tsum (fun μ ↦ ?_)
      (((summable_norm x).indicator _).mul_left _)
    by_cases hμ : ν <:+ μ
    · rw [indicator_of_mem hμ, indicator_of_mem hμ]; exact (le_abs_self _).trans (w.abs_le _)
    · rw [indicator_of_notMem hμ, indicator_of_notMem hμ, mul_zero]
  calc w.rho ν x ≤ w.K * ∑' μ : {μ | ν <:+ μ}, ‖x μ‖ := h4
    _ ≤ w.K * (ε / (w.K + 1)) := by gcongr; exact (le_abs_self _).trans h3.le
    _ < ε := by
      rw [mul_div_assoc', div_lt_iff₀ (by positivity)]
      nlinarith

/-- A point passing nodes of every depth passes deep non-root nodes below any passed node, with
small weight there and a passed child. -/
theorem exists_deep {x : ℓ¹(List ℕ, V)}
    (hend : ∀ N, ∃ μ : List ℕ, μ.length = N ∧ D.Passes x μ) {κ : List ℕ} (hκ : D.Passes x κ)
    {ε : ℝ} (hε : 0 < ε) : ∃ k ν, D.Passes x (k :: ν) ∧ κ <:+ k :: ν ∧
      (∃ j, D.Passes x (j :: k :: ν)) ∧ w.rho (k :: ν) x < ε := by
  obtain ⟨N, hN⟩ := w.exists_rho_lt x hε
  obtain ⟨μ, hμl, hμ⟩ := hend (max N κ.length + 1)
  have hκμ : κ <:+ μ := by
    rcases suffix_or_suffix_of_passes hκ hμ with h | h
    · exact h
    · have := h.length_le; omega
  obtain ⟨μ', hμ'l, hμ'⟩ := hend (max N κ.length + 2)
  have hμμ' : μ <:+ μ' := by
    rcases suffix_or_suffix_of_passes hμ hμ' with h | h
    · exact h
    · have := h.length_le; omega
  obtain ⟨j, rfl⟩ := exists_eq_cons_of_suffix hμμ' (by omega)
  cases μ with
  | nil => simp at hμl
  | cons k ν =>
    exact ⟨k, ν, hμ, hκμ, ⟨j, hμ'⟩, hN _ (by simp only [List.length_cons] at hμl ⊢; omega)⟩

/-! ### Spheres -/

/-- The sphere of radius `q` about the root of the subtree at `κ`. -/
def sphere (κ : List ℕ) (q : ℝ) : Set ℓ¹(List ℕ, V) :=
  {x | x ∈ D.carrier ∧ D.Passes x κ ∧ w.rho κ x = q}

/-- Near a point of a sphere that is the copy of a point of the piece of `ν`, the sphere is cut
by relatively clopen sets of small diameter. -/
theorem sphere_stop {κ ν : List ℕ} {q : ℝ} {z : ℓ¹(List ℕ, V)} (hz : z ∈ w.sphere κ q)
    (hzν : D.Passes z ν) (hκν : κ <:+ ν) (hzv : z = D.vec ν (z ν)) (hor : ν = κ ∨ z ν ≠ 0)
    {ε : ℝ} (hε : 0 < ε) : ∃ U F : Set ℓ¹(List ℕ, V), IsOpen U ∧ IsClosed F ∧
      U ∩ w.sphere κ q = F ∩ w.sphere κ q ∧ z ∈ U ∧ F ∩ w.sphere κ q ⊆ ball z ε := by
  obtain ⟨hzc, -, hzq⟩ := hz
  have hρz : w.rho ν z = w.φ (z ν) := by
    conv_lhs => rw [hzv]
    exact w.rho_vec ν _
  have hρ : ∀ y ∈ w.sphere κ q, D.Passes y ν → w.rho ν y = w.φ (z ν) := by
    intro y hy hyν
    have := w.rho_sub_eq hy.1 hzc hyν hzν hκν
    rw [hy.2.2, hzq] at this
    linarith
  set P : Set V := {r | r ∈ D.piece ν ∧ w.φ r = w.φ (z ν)} ∪ range (D.att ν) with hPdef
  have hP : ∀ y ∈ w.sphere κ q, D.Passes y ν → y ν ∈ P := by
    intro y hy hyν
    by_cases ha : ∃ k, y ν = D.att ν k
    · obtain ⟨k, hk⟩ := ha
      exact Or.inr ⟨k, hk.symm⟩
    · push Not at ha
      refine Or.inl ⟨(hy.1 ν).1, ?_⟩
      have hyv := eq_vec_of_not_att hy.1 hyν ha
      have h1 : w.rho ν y = w.φ (y ν) := by
        conv_lhs => rw [hyv]
        exact w.rho_vec ν _
      rw [← h1, hρ y hy hyν]
  have : ZeroDimensionalSpace P := w.level ν _
  obtain ⟨η, hη, hηε, hηp⟩ : ∃ η > 0, η * (1 + w.K) < ε ∧ (z ν ≠ 0 → η < ‖z ν‖) := by
    by_cases h0 : z ν = 0
    · refine ⟨ε / (2 * (1 + w.K)), by positivity, ?_, fun h ↦ (h h0).elim⟩
      rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
      nlinarith [mul_pos hε (show (0:ℝ) < 1 + w.K by positivity)]
    · refine ⟨min (ε / (2 * (1 + w.K))) (‖z ν‖ / 2), by positivity, ?_, fun _ ↦ ?_⟩
      · calc min (ε / (2 * (1 + w.K))) (‖z ν‖ / 2) * (1 + w.K)
            ≤ ε / (2 * (1 + w.K)) * (1 + w.K) := by gcongr; exact min_le_left _ _
          _ < ε := by
            rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
            nlinarith [mul_pos hε (show (0:ℝ) < 1 + w.K by positivity)]
      · exact (min_le_right _ _).trans_lt (half_lt_self (norm_pos_iff.2 h0))
  obtain ⟨U₀, F₀, hU₀, hF₀, hUF₀, hpU₀, hF₀b⟩ :=
    exists_open_closed_of_zeroDimensional (P := P) (Or.inl ⟨(hzc ν).1, rfl⟩) hη
  set O : Set ℓ¹(List ℕ, V) := {y | y ν ≠ 0 ∨ ν = κ} with hOdef
  have hO : IsOpen O := by
    by_cases hνκ : ν = κ
    · simp only [hOdef, hνκ, or_true, ofPred_true, isOpen_univ]
    · simp only [hOdef, hνκ, or_false]
      exact isOpen_ne_fun (continuous_coord ν) continuous_const
  have hpass : ∀ y ∈ w.sphere κ q, y ∈ O → D.Passes y ν := by
    rintro y hy (hne | he)
    · cases ν with
      | nil => trivial
      | cons k ν' => exact passes_of_ne_zero hy.1 ν' k hne
    · exact he ▸ hy.2.1
  have hFO : ∀ y, y ν ∈ F₀ → y ∈ O := by
    intro y hy
    rcases hor with he | hne
    · exact Or.inr he
    · refine Or.inl fun h0 ↦ ?_
      have := hF₀b hy
      rw [h0, mem_ball, dist_comm, dist_zero_right] at this
      exact (hηp hne).not_gt this
  refine ⟨{y | y ν ∈ U₀} ∩ O, {y | y ν ∈ F₀}, (hU₀.preimage (continuous_coord ν)).inter hO,
    hF₀.preimage (continuous_coord ν), ?_, ⟨hpU₀, hor.elim Or.inr Or.inl⟩, ?_⟩
  · ext y
    constructor
    · rintro ⟨⟨hyU, hyO⟩, hy⟩
      have hyP := hP y hy (hpass y hy hyO)
      have : y ν ∈ F₀ ∩ P := by rw [← hUF₀]; exact ⟨hyU, hyP⟩
      exact ⟨this.1, hy⟩
    · rintro ⟨hyF, hy⟩
      have hyO := hFO y hyF
      have hyP := hP y hy (hpass y hy hyO)
      have : y ν ∈ U₀ ∩ P := by rw [hUF₀]; exact ⟨hyF, hyP⟩
      exact ⟨⟨this.1, hyO⟩, hy⟩
  · rintro y ⟨hyF, hy⟩
    have hyν := hpass y hy (hFO y hyF)
    have hd : ‖y ν - z ν‖ < η := by
      have := hF₀b hyF; rwa [mem_ball, dist_eq_norm] at this
    have hφ : |w.φ (z ν) - w.φ (y ν)| ≤ w.K * ‖y ν - z ν‖ := by
      rw [← Real.dist_eq, dist_comm, ← dist_eq_norm]; exact w.lipschitz.dist_le_mul _ _
    have hb := w.norm_sub_le_rho hy.1 hzc hyν hzν
    rw [hρ y hy hyν, hρz, sub_self, add_zero] at hb
    rw [mem_ball, dist_eq_norm]
    have := le_abs_self (w.φ (z ν) - w.φ (y ν))
    have hK : (w.K : ℝ) * ‖y ν - z ν‖ ≤ w.K * η := by gcongr
    nlinarith

/-- Spheres are zero-dimensional. -/
theorem zeroDimensionalSpace_sphere (κ : List ℕ) (q : ℝ) : ZeroDimensionalSpace (w.sphere κ q) := by
  apply zeroDimensionalSpace_of_forall
  intro z hz ε hε
  obtain ⟨hzc, hzκ, hzq⟩ := hz
  by_cases hend : ∀ N, ∃ μ : List ℕ, μ.length = N ∧ D.Passes z μ
  · obtain ⟨k, ν, hzν, hκν, ⟨j, hzj⟩, hsmall⟩ := w.exists_deep hend hzκ (half_pos hε)
    have hρ : ∀ y ∈ w.sphere κ q, D.Passes y (k :: ν) → w.rho (k :: ν) y = w.rho (k :: ν) z := by
      intro y hy hyν
      have := w.rho_sub_eq hy.1 hzc hyν hzν hκν
      rw [hy.2.2, hzq] at this
      linarith
    have hpos := w.rho_pos hzc hzj
    have hne : ∀ y ∈ w.sphere κ q, D.Passes y (k :: ν) → y (k :: ν) ≠ 0 := by
      intro y hy hyν h0
      have := w.rho_eq_zero hy.1 hyν h0
      rw [hρ y hy hyν] at this
      exact hpos.ne' this
    refine ⟨{y | y (k :: ν) ≠ 0}, {y | D.Passes y (k :: ν)},
      isOpen_ne_fun (continuous_coord _) continuous_const, isClosed_passes _, ?_,
      hne z ⟨hzc, hzκ, hzq⟩ hzν, ?_⟩
    · ext y
      constructor
      · rintro ⟨hy0, hy⟩; exact ⟨passes_of_ne_zero hy.1 ν k hy0, hy⟩
      · rintro ⟨hyν, hy⟩; exact ⟨hne y hy hyν, hy⟩
    · rintro y ⟨hyν, hy⟩
      have hb := w.norm_sub_le_rho_add hy.1 hzc hyν hzν
      rw [hρ y hy hyν] at hb
      rw [mem_ball, dist_eq_norm]
      linarith
  · push Not at hend
    obtain ⟨N, hN⟩ := hend
    rcases exists_deep_or_stop z N with ⟨μ, hμl, hμ⟩ | ⟨ν, hzν, hna⟩
    · exact (hN μ hμl hμ).elim
    have hκν : κ <:+ ν := by
      rcases suffix_or_suffix_of_passes hzκ hzν with h | h
      · exact h
      · by_cases he : ν = κ
        · exact he ▸ List.suffix_refl _
        · obtain ⟨k, hk⟩ := exists_cons_suffix h he
          exact (hna k (hzκ.of_suffix hk).2).elim
    have hzv := eq_vec_of_not_att hzc hzν hna
    by_cases hcase : ν = κ ∨ z ν ≠ 0
    · exact w.sphere_stop ⟨hzc, hzκ, hzq⟩ hzν hκν hzv hcase hε
    · push Not at hcase
      obtain ⟨hνκ, h0⟩ := hcase
      cases ν with
      | nil => exact (hνκ (List.suffix_nil.mp hκν).symm).elim
      | cons k ν' =>
        have hκν' : κ <:+ ν' := by
          rcases List.suffix_cons_iff.mp hκν with h | h
          · exact (hνκ h.symm).elim
          · exact h
        have hzv' : z = D.vec ν' (z ν') := by
          rw [hzν.2]
          conv_lhs => rw [hzv, h0]
          simp only [Data.vec, lp.single_zero, add_zero]
        have hor : ν' = κ ∨ z ν' ≠ 0 := by
          cases ν' with
          | nil => exact Or.inl (List.suffix_nil.mp hκν').symm
          | cons j ν'' => exact Or.inr (by rw [hzν.2]; exact D.att_ne_zero j ν'' k)
        exact w.sphere_stop ⟨hzc, hzκ, hzq⟩ hzν.1 hκν' hzv' hor hε

/-! ### The two zero-dimensional sets -/

/-- The points some passed node of which has rational weight. -/
def bset : Set ℓ¹(List ℕ, V) :=
  {x | x ∈ D.carrier ∧ ∃ κ, D.Passes x κ ∧ ∃ q : ℚ, w.rho κ x = q}

/-- The points all of whose passed nodes have irrational weight. -/
def aset : Set ℓ¹(List ℕ, V) := D.carrier \ w.bset

theorem irrational_of_mem_aset {x : ℓ¹(List ℕ, V)} (hx : x ∈ w.aset) {κ : List ℕ}
    (hκ : D.Passes x κ) : Irrational (w.rho κ x) := by
  rintro ⟨q, hq⟩
  exact hx.2 ⟨hx.1, κ, hκ, q, hq.symm⟩

/-- A point of `aset` passing a non-root node has nonzero coordinate there. -/
theorem coord_ne_zero_of_mem_aset {x : ℓ¹(List ℕ, V)} (hx : x ∈ w.aset) {k : ℕ} {ν : List ℕ}
    (hν : D.Passes x (k :: ν)) : x (k :: ν) ≠ 0 := by
  intro h0
  apply w.irrational_of_mem_aset hx hν
  exact ⟨0, by rw [w.rho_eq_zero hx.1 hν h0, Rat.cast_zero]⟩

/-- Near a point of `aset` of small weight at a passed non-root node. -/
theorem aset_small {z : ℓ¹(List ℕ, V)} (hz : z ∈ w.aset) {k : ℕ} {ν : List ℕ}
    (hzν : D.Passes z (k :: ν)) {ε : ℝ} (hsmall : w.rho (k :: ν) z < ε / 2) :
    ∃ U F : Set ℓ¹(List ℕ, V), IsOpen U ∧ IsClosed F ∧ U ∩ w.aset = F ∩ w.aset ∧ z ∈ U ∧
      F ∩ w.aset ⊆ ball z ε := by
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hsmall
  refine ⟨{y | y (k :: ν) ≠ 0} ∩ {y | w.rho (k :: ν) y < r},
    {y | D.Passes y (k :: ν)} ∩ {y | w.rho (k :: ν) y ≤ r},
    (isOpen_ne_fun (continuous_coord _) continuous_const).inter
      (isOpen_lt (w.continuous_rho _) continuous_const),
    (isClosed_passes _).inter (isClosed_le (w.continuous_rho _) continuous_const), ?_,
    ⟨w.coord_ne_zero_of_mem_aset hz hzν, hr1⟩, ?_⟩
  · ext y
    constructor
    · rintro ⟨⟨hy0, hyr⟩, hy⟩
      exact ⟨⟨passes_of_ne_zero hy.1 ν k hy0,
        (show w.rho (k :: ν) y ≤ r from le_of_lt hyr)⟩, hy⟩
    · rintro ⟨⟨hyν, hyr⟩, hy⟩
      refine ⟨⟨w.coord_ne_zero_of_mem_aset hy hyν,
        (show w.rho (k :: ν) y < r from lt_of_le_of_ne hyr fun he ↦ ?_)⟩, hy⟩
      exact w.irrational_of_mem_aset hy hyν ⟨r, he.symm⟩
  · rintro y ⟨⟨hyν, hyr⟩, hy⟩
    have hyr' : w.rho (k :: ν) y ≤ r := hyr
    have hb := w.norm_sub_le_rho_add hy.1 hz.1 hyν hzν
    rw [mem_ball, dist_eq_norm]
    linarith

/-- Near a point of `aset` that is the copy of a point of a piece. -/
theorem aset_stop {z : ℓ¹(List ℕ, V)} (hz : z ∈ w.aset) {ν : List ℕ} (hzν : D.Passes z ν)
    (hzv : z = D.vec ν (z ν)) {ε : ℝ} (hε : 0 < ε) :
    ∃ U F : Set ℓ¹(List ℕ, V), IsOpen U ∧ IsClosed F ∧ U ∩ w.aset = F ∩ w.aset ∧ z ∈ U ∧
      F ∩ w.aset ⊆ ball z ε := by
  have hρz : w.rho ν z = w.φ (z ν) := by
    conv_lhs => rw [hzv]
    exact w.rho_vec ν _
  have hirr : Irrational (w.φ (z ν)) := hρz ▸ w.irrational_of_mem_aset hz hzν
  have hpos : 0 < w.φ (z ν) := lt_of_le_of_ne (w.nonneg (hz.1 ν).1) (fun h ↦ hirr ⟨0, by
    rw [Rat.cast_zero, h]⟩)
  set η := ε / 4 with hηdef
  have hη : 0 < η := by positivity
  obtain ⟨U₀, F₀, hU₀, hF₀, hUF₀, hpU₀, δ, hδ, hK⟩ :=
    w.kadec ν (z ν) (hz.1 ν).1 hirr η hη
  obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (max_lt hpos (sub_lt_self _ hη) :
    max 0 (w.φ (z ν) - η) < w.φ (z ν))
  obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (lt_add_of_pos_right (w.φ (z ν)) (lt_min hδ hη))
  have ha0 : (0 : ℝ) < a := (le_max_left _ _).trans_lt ha1
  have hint : ∀ y ∈ w.aset, (a : ℝ) ≤ w.rho ν y → w.rho ν y ≤ b →
      D.Passes y ν ∧ (a : ℝ) < w.rho ν y ∧ w.rho ν y < b := by
    intro y hy h1 h2
    have hyν := w.passes_of_rho_ne_zero hy.1 (ha0.trans_le h1).ne'
    have hi := w.irrational_of_mem_aset hy hyν
    exact ⟨hyν, lt_of_le_of_ne h1 fun he ↦ hi ⟨a, he⟩,
      lt_of_le_of_ne h2 fun he ↦ hi ⟨b, he.symm⟩⟩
  refine ⟨{y | y ν ∈ U₀} ∩ {y | (a : ℝ) < w.rho ν y ∧ w.rho ν y < b},
    {y | y ν ∈ F₀} ∩ {y | (a : ℝ) ≤ w.rho ν y ∧ w.rho ν y ≤ b},
    (hU₀.preimage (continuous_coord ν)).inter
      ((isOpen_lt continuous_const (w.continuous_rho _)).inter
        (isOpen_lt (w.continuous_rho _) continuous_const)),
    (hF₀.preimage (continuous_coord ν)).inter
      ((isClosed_le continuous_const (w.continuous_rho _)).inter
        (isClosed_le (w.continuous_rho _) continuous_const)), ?_,
    ⟨hpU₀, by rw [hρz]; exact ha2, by rw [hρz]; exact hb1⟩, ?_⟩
  · ext y
    constructor
    · rintro ⟨⟨hyU, hy1, hy2⟩, hy⟩
      have : y ν ∈ F₀ ∩ D.piece ν := by rw [← hUF₀]; exact ⟨hyU, (hy.1 ν).1⟩
      exact ⟨⟨this.1, hy1.le, hy2.le⟩, hy⟩
    · rintro ⟨⟨hyF, hy1, hy2⟩, hy⟩
      have : y ν ∈ U₀ ∩ D.piece ν := by rw [hUF₀]; exact ⟨hyF, (hy.1 ν).1⟩
      obtain ⟨-, h1, h2⟩ := hint y hy hy1 hy2
      exact ⟨⟨this.1, h1, h2⟩, hy⟩
  · rintro y ⟨⟨hyF, hy1, hy2⟩, hy⟩
    obtain ⟨hyν, -, h2⟩ := hint y hy hy1 hy2
    have hyU : y ν ∈ U₀ := by
      have : y ν ∈ U₀ ∩ D.piece ν := by rw [hUF₀]; exact ⟨hyF, (hy.1 ν).1⟩
      exact this.1
    obtain ⟨hlow, hclose⟩ := hK (y ν) (hy.1 ν).1 hyU
    have hφy := w.phi_le_rho hy.1 ν
    have hd : ‖y ν - z ν‖ < η :=
      hclose (by linarith [min_le_left δ η])
    have hb := w.norm_sub_le_rho hy.1 hz.1 hyν hzν
    rw [hρz, sub_self, add_zero] at hb
    rw [mem_ball, dist_eq_norm]
    linarith [min_le_right δ η]

/-- The points all of whose passed nodes have irrational weight form a zero-dimensional set. -/
theorem zeroDimensionalSpace_aset : ZeroDimensionalSpace w.aset := by
  apply zeroDimensionalSpace_of_forall
  intro z hz ε hε
  by_cases hend : ∀ N, ∃ μ : List ℕ, μ.length = N ∧ D.Passes z μ
  · obtain ⟨k, ν, hzν, -, -, hsmall⟩ := w.exists_deep hend (κ := []) trivial (half_pos hε)
    exact w.aset_small hz hzν hsmall
  · push Not at hend
    obtain ⟨N, hN⟩ := hend
    rcases exists_deep_or_stop z N with ⟨μ, hμl, hμ⟩ | ⟨ν, hzν, hna⟩
    · exact (hN μ hμl hμ).elim
    exact w.aset_stop hz hzν (eq_vec_of_not_att hz.1 hzν hna) hε

/-- The points some passed node of which has rational weight form a zero-dimensional set. -/
theorem zeroDimensionalSpace_bset (hsep : IsSeparable D.carrier) :
    ZeroDimensionalSpace w.bset := by
  have : SeparableSpace w.bset := (hsep.mono fun x (hx : x ∈ w.bset) ↦ hx.1).separableSpace
  have : SecondCountableTopology w.bset := UniformSpace.secondCountable_of_separable _
  obtain ⟨e, he⟩ := exists_surjective_nat (List ℕ × ℚ)
  let C : ℕ → Set ℓ¹(List ℕ, V) := fun n ↦
    {y | D.Passes y (e n).1 ∧ w.rho (e n).1 y = (e n).2}
  refine PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union
    (fun n ↦ (Subtype.val ⁻¹' C n))
    (fun n ↦ ((isClosed_passes _).inter (isClosed_eq (w.continuous_rho _)
      continuous_const)).preimage continuous_subtypeVal) ?_ fun n ↦ ?_
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨-, κ, hκ, q, hq⟩ := y.property
    obtain ⟨n, hn⟩ := he (κ, q)
    exact mem_iUnion.2 ⟨n, show y.val ∈ C n by simp only [C, hn]; exact ⟨hκ, hq⟩⟩
  · let f : (Subtype.val ⁻¹' C n : Set w.bset) → w.sphere (e n).1 (e n).2 :=
      fun y ↦ ⟨y.val.val, y.val.property.1, y.property.1, y.property.2⟩
    have h2 : IsInducing ((Subtype.val : w.sphere (e n).1 (e n).2 → ℓ¹(List ℕ, V)) ∘ f) :=
      (IsInducing.subtypeVal (t := w.bset)).comp IsInducing.subtypeVal
    have hf : IsInducing f := IsInducing.subtypeVal.of_comp_iff.1 h2
    exact hf.hasSmallInductiveDimensionLT (w.zeroDimensionalSpace_sphere _ _)

/-- **A railway tree with a weight is the union of two zero-dimensional sets.** -/
theorem exists_two_zeroDimensional (w : Weight D) (hsep : IsSeparable D.carrier) :
    ∃ A B : Set ℓ¹(List ℕ, V), A ∪ B = D.carrier ∧ ZeroDimensionalSpace A ∧
      ZeroDimensionalSpace B :=
  ⟨w.aset, w.bset, sdiff_union_of_subset fun x (hx : x ∈ w.bset) ↦ hx.1,
    w.zeroDimensionalSpace_aset,
    w.zeroDimensionalSpace_bset hsep⟩

end Weight

end TopologyByExample.MarkerTree
