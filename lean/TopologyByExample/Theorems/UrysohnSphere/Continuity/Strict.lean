/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Gluing
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Tactic.Linarith

/-!
# Copies in strict position

Relative to a fixed finite set, copies of a finite metric space with strict mixed triangle
inequalities form a dense open set. To get density we increase the cross distances towards
one by a common factor. Baire's theorem supplies a translate in strict position from any
countably left syndetic subset of the isometry group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Urysohn

variable {U I J : Type} [MetricSpace U]

/-- Strict mixed triangle inequalities, with two points from the first configuration.
The first inequality also separates the two configurations by taking `i = k`. -/
def StrictMixed (a : I → U) (b : J → U) : Prop :=
  ∀ i k j, dist (a i) (a k) < dist (a i) (b j) + dist (a k) (b j) ∧
    (i ≠ k → dist (a i) (b j) < dist (a i) (a k) + dist (a k) (b j))

private noncomputable def blend (r d : ℝ) := r + (1 - r) * d

private theorem blend_lt {r d x y : ℝ} (hr : 0 < r) (hr' : r ≤ 1)
    (hd : 0 < d) (h : x ≤ d + y) : blend r x < d + blend r y := by
  unfold blend
  linarith only [mul_pos hr hd, mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hr')]

private theorem lt_blend_add {r d x y : ℝ} (hr : 0 < r) (hr' : r ≤ 1)
    (hd : d ≤ 1) (h : d ≤ x + y) : d < blend r x + blend r y := by
  unfold blend
  linarith only [hr, mul_le_mul_of_nonneg_left hd hr.le,
    mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hr')]

private theorem blend_le {r d x y : ℝ} (hr : 0 < r) (hr' : r ≤ 1)
    (hd : 0 ≤ d) (h : x ≤ d + y) : blend r x ≤ d + blend r y := by
  unfold blend
  linarith only [mul_nonneg hr.le hd, mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hr')]

private theorem blend_cross (h : Sphere U) {r : ℝ} (hr : 0 < r) (hr' : r ≤ 1)
    (a : I → U) (b : J → U) :
    CrossDistances a b (fun i j ↦ blend r (dist (a i) (b j))) where
  bound i j := by
    unfold blend
    linarith only [mul_le_mul_of_nonneg_left (h.2.2.1 (a i) (b j)) (sub_nonneg.mpr hr')]
  left i k j := blend_le hr hr' dist_nonneg (dist_triangle _ _ _)
  right i j k := blend_le hr hr' dist_nonneg (by
    rw [dist_comm (a i) (b j)]
    exact dist_triangle_right (b j) (a i) (b k))
  left_sum i k j := (lt_blend_add hr hr' (h.2.2.1 _ _) (dist_triangle_right _ _ _)).le
  right_sum i j k := (lt_blend_add hr hr' (h.2.2.1 _ _) (dist_triangle_left _ _ _)).le

private def copies (a : I → U) : Set (I → U) :=
  {b | ∀ i j, dist (a i) (a j) = dist (b i) (b j)}

private theorem closed_copies (a : I → U) : IsClosed (copies a) := by
  simp only [copies, Set.ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦
    isClosed_eq continuous_const ((continuous_apply i).dist (continuous_apply j))

private theorem open_strict [Finite I] (a c : I → U) :
    IsOpen {b : copies a | StrictMixed c b.val} := by
  have hd (i j : I) : Continuous (fun b : copies a ↦ dist (c i) (b.val j)) :=
    continuous_const.dist ((continuous_apply j).comp continuous_subtypeVal)
  simp only [StrictMixed, Set.ofPred_forall, Set.ofPred_and]
  refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun k ↦
    isOpen_iInter_of_finite fun j ↦ IsOpen.inter ?_ ?_
  · exact isOpen_lt continuous_const ((hd i j).add (hd k j))
  · exact isOpen_iInter_of_finite fun _ ↦ isOpen_lt (hd i j) (continuous_const.add (hd k j))

private theorem dense_strict [Finite I] (h : Sphere U) (a c : I → U)
    (hc : Function.Injective c) : Dense {b : copies a | StrictMixed c b.val} := by
  let := Fintype.ofFinite I
  apply Metric.dense_iff.mpr
  intro b ε hε
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hε zero_lt_one)
  obtain ⟨hre, hr1⟩ := lt_min_iff.mp hr'
  obtain ⟨t, ht⟩ := h.glue (blend_cross h hr hr1.le (Sum.elim c b.val) b.val)
  let d : copies a := ⟨fun j ↦ t (b.val j), fun i j ↦
    (b.property i j).trans (t.dist_eq _ _).symm⟩
  refine ⟨d, Metric.mem_ball.mpr ?_, ?_⟩
  · rw [dist_comm]
    refine (dist_pi_lt_iff (f := b.val) (g := d.val) hε).mpr fun i ↦ ?_
    change dist (b.val i) (t (b.val i)) < ε
    have he := ht (.inr i) i
    simp only [Sum.elim_inr, dist_self, blend, mul_zero, add_zero] at he
    exact he.trans_lt hre
  · intro i k j
    change dist (c i) (c k) < dist (c i) (t (b.val j)) + dist (c k) (t (b.val j)) ∧
      (i ≠ k → dist (c i) (t (b.val j)) < dist (c i) (c k) + dist (c k) (t (b.val j)))
    have he (u : I) : dist (c u) (t (b.val j)) = blend r (dist (c u) (b.val j)) :=
      ht (.inl u) j
    rw [he, he]
    exact ⟨lt_blend_add hr hr1.le (h.2.2.1 _ _) (dist_triangle_right _ _ _),
      fun hik ↦ blend_lt hr hr1.le (dist_pos.mpr (hc.ne hik)) (dist_triangle _ _ _)⟩

/-- A countably left syndetic set contains an element moving the given finite set
to a copy in strict position relative to the original set. -/
theorem Sphere.exists_strict [Finite I] (h : Sphere U) {W : Set (U ≃ᵢ U)}
    {l : ℕ → (U ≃ᵢ U)} (hc : ∀ g, ∃ n, (l n)⁻¹ * g ∈ W)
    {a : I → U} (ha : Function.Injective a) :
    ∃ w ∈ W, StrictMixed a (fun i ↦ w (a i)) := by
  have := h.1
  have : CompleteSpace (copies a) := (closed_copies a).isComplete.completeSpace_coe
  have : Nonempty (copies a) := ⟨⟨a, fun _ _ ↦ rfl⟩⟩
  let c := fun n i ↦ l n (a i)
  obtain ⟨b, hb⟩ := (dense_iInter_of_isOpen_nat (fun n ↦ open_strict a (c n))
    (fun n ↦ dense_strict h a _ ((l n).injective.comp ha))).nonempty
  obtain ⟨g, hg⟩ := h.match_tuple b.property
  obtain ⟨n, hn⟩ := hc g
  refine ⟨_, hn, fun i k j ↦ ?_⟩
  have hm (u : I) : dist (a u) (((l n)⁻¹ * g) (a j)) = dist (c n u) (b.val j) := by
    rw [← (l n).dist_eq, IsometryEquiv.mul_apply, IsometryEquiv.apply_inv_self, hg]
  rw [hm, hm, ← (l n).dist_eq (a i) (a k)]
  exact Set.mem_iInter.mp hb n i k j

end TopologyByExample.Urysohn
