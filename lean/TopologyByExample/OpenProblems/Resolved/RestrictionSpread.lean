/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.Theorems.Consolidated.TbeOp0442

/-!
# The spread of `C_p(Y)` and of the space of restrictions `C_p(Y | X)`

For a subspace `Y` of a Tychonoff space `X`, the spread of `C_p(Y)` can be larger than the spread of
its subspace of all restrictions of continuous functions on `X`. The space `X` is the union of
`ω₂` copies of the plane in a product of planes that was built from a coloring of pairs in
the answer to the question on squares (TBE-OP-0442); the hereditary Lindelöf degree of `C_p(X)` is
at most `ℵ₁`. The space `Y` consists of three points on each copy, the images of the vertices of a
triangle. Its coordinates take countably many values, so a function on `Y` can be prescribed near
the vertices of one triangle. The images of a triangle in the other coordinates are collinear, and
this makes a set of `ℵ₂` functions on `Y` discrete.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RestrictionSpread

open DowkerAlephTwo TkachukCpOpenProblems Solutions.TbeOp0442

/-- The vertices of a triangle. -/
private def vertex (k : Fin 3) : Plane := (if k = 1 then 1 else 0, if k = 2 then 1 else 0)

/-- Points near the vertices are not collinear. -/
private theorem not_onLine {u : Plane → Plane} (hu : OnLine u) {r : ℝ} (hr : r ≤ 1 / 10)
    (h : ∀ k, dist (u (vertex k)) (vertex k) < r) : False := by
  obtain ⟨v, w, hu⟩ := hu
  choose t ht using hu
  have h1 (k : Fin 3) (x y : ℝ) (hx : (vertex k).1 = x) (hy : (vertex k).2 = y) :
      |(u (vertex k)).1 - x| < 1 / 10 ∧ |(u (vertex k)).2 - y| < 1 / 10 := by
    rw [← hx, ← hy]
    have h2 := (h k).trans_le hr
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at h2
    exact h2
  have h3 (k : Fin 3) : (u (vertex k)).1 = v.1 + t (vertex k) * (w.1 - v.1) ∧
      (u (vertex k)).2 = v.2 + t (vertex k) * (w.2 - v.2) := by
    rw [ht (vertex k)]
    exact ⟨rfl, rfl⟩
  obtain ⟨h01, h02⟩ := h1 0 0 0 (by simp [vertex]) (by simp [vertex])
  obtain ⟨h11, h12⟩ := h1 1 1 0 (by simp [vertex]) (by simp [vertex])
  obtain ⟨h21, h22⟩ := h1 2 0 1 (by simp [vertex]) (by simp [vertex])
  obtain ⟨e01, e02⟩ := h3 0
  obtain ⟨e11, e12⟩ := h3 1
  obtain ⟨e21, e22⟩ := h3 2
  set a0 := (u (vertex 0)).1
  set b0 := (u (vertex 0)).2
  set a1 := (u (vertex 1)).1
  set b1 := (u (vertex 1)).2
  set a2 := (u (vertex 2)).1
  set b2 := (u (vertex 2)).2
  rw [abs_lt] at h01 h02 h11 h12 h21 h22
  have hdet : (a1 - a0) * (b2 - b0) = (a2 - a0) * (b1 - b0) := by
    rw [e01, e02, e11, e12, e21, e22]
    ring
  have h4 : (8 / 10 : ℝ) * (8 / 10) ≤ (a1 - a0) * (b2 - b0) :=
    mul_le_mul (by linarith) (by linarith) (by norm_num) (by linarith)
  have h5 : |(a2 - a0) * (b1 - b0)| ≤ (2 / 10) * (2 / 10) := by
    rw [abs_mul]
    exact mul_le_mul (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩)
      (abs_nonneg _) (by norm_num)
  have h6 := (abs_le.1 h5).2
  linarith

section Construction

variable (c : Omega2 → Omega2 → ℕ)

/-- Three points on each copy of the plane. -/
private noncomputable def triples : Set (carrier c) := {x | ∃ i k, x = point c i (vertex k)}

private noncomputable def corner (i : Omega2) (k : Fin 3) : triples c :=
  ⟨point c i (vertex k), i, k, rfl⟩

/-- The possible values of the coordinates. -/
private noncomputable def values : Set Plane :=
  (range vertex ∪ range fun p : ℕ × Fin 3 ↦ (sample p.1).val (vertex p.2)) ∪ {0}

private theorem countable_values : values.Countable :=
  ((countable_range _).union (countable_range _)).union (countable_singleton _)

private theorem coord_mem_values (y : triples c) (j : Omega2) : y.val.val j ∈ values := by
  obtain ⟨_, i, k, rfl⟩ := y
  change coord c i j (vertex k) ∈ values
  rcases lt_trichotomy i j with h | rfl | h
  · rw [coord_above c h]
    exact .inl (.inr ⟨(c i j, k), rfl⟩)
  · rw [coord_self]
    exact .inl (.inl ⟨k, rfl⟩)
  · rw [coord_below c h]
    exact .inr rfl

/-- A radius which is not a distance of a possible value from a vertex. -/
private theorem exists_radius : ∃ r : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ q ∈ values, ∀ k,
    dist q (vertex k) ≠ r := by
  have h : (⋃ k, (fun q ↦ dist q (vertex k)) '' values).Countable :=
    countable_iUnion fun k ↦ countable_values.image _
  obtain ⟨r, hr, hr'⟩ : ((Ioo (0 : ℝ) (1 / 10)) \
      ⋃ k, (fun q ↦ dist q (vertex k)) '' values).Nonempty := by
    rw [sdiff_nonempty]
    intro hs
    have h1 : (Ioo (0 : ℝ) (1 / 10)).Countable := h.mono hs
    exact absurd h1 (Cardinal.Real.Ioo_countable_iff.not.2 (by norm_num))
  exact ⟨r, hr.1, hr.2.le, fun q hq k h ↦ hr' (mem_iUnion.2 ⟨k, q, hq, h⟩)⟩

private noncomputable def radius : ℝ := exists_radius.choose

open Classical in
/-- The function which takes the value `k + 1` near the `k`-th vertex in the coordinate `j`. -/
private noncomputable def test (j : Omega2) : CpSpace (triples c) :=
  ⟨fun y ↦ ∑ k : Fin 3, if dist (y.val.val j) (vertex k) < radius then (k : ℝ) + 1 else 0, by
    refine continuous_finsetSum _ fun k _ ↦ ?_
    have hc : Continuous fun y : triples c ↦ dist (y.val.val j) (vertex k) :=
      ((continuous_apply j).comp (continuous_subtypeVal.comp continuous_subtypeVal)).dist
        continuous_const
    have hcl : IsClopen {y : triples c | dist (y.val.val j) (vertex k) < radius} := by
      refine ⟨?_, isOpen_lt hc continuous_const⟩
      have h : {y : triples c | dist (y.val.val j) (vertex k) < radius} =
          {y : triples c | dist (y.val.val j) (vertex k) ≤ radius} := by
        ext y
        simp only [mem_ofPred_eq]
        exact ⟨le_of_lt, fun h ↦ lt_of_le_of_ne h
          (exists_radius.choose_spec.2.2 _ (coord_mem_values c y j) k)⟩
      rw [h]
      exact isClosed_le hc continuous_const
    exact continuous_const.if (fun y hy ↦ by
      rw [hcl.frontier_eq] at hy
      exact hy.elim) continuous_const⟩

open Classical in
private theorem test_apply (j : Omega2) (y : triples c) : (test c j).val y =
    ∑ k : Fin 3, if dist (y.val.val j) (vertex k) < radius then (k : ℝ) + 1 else 0 := rfl

private theorem dist_vertex_ge {k l : Fin 3} (h : k ≠ l) : 1 ≤ dist (vertex k) (vertex l) := by
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  fin_cases k <;> fin_cases l <;> simp_all [vertex]

private theorem test_near {j : Omega2} {y : triples c} {k : Fin 3}
    (h : dist (y.val.val j) (vertex k) < radius) : (test c j).val y = k + 1 := by
  have hr : radius ≤ 1 / 10 := exists_radius.choose_spec.2.1
  rw [test_apply, Finset.sum_eq_single k (fun l _ hl ↦ ite_eq_right fun hl' ↦ ?_)
    (fun h ↦ (h (Finset.mem_univ k)).elim), ite_eq_left h]
  have h1 := dist_vertex_ge hl
  have h2 := dist_triangle_left (vertex l) (vertex k) (y.val.val j)
  linarith

private theorem near_of_test {j : Omega2} {y : triples c} {k : Fin 3}
    (h : (test c j).val y = k + 1) : dist (y.val.val j) (vertex k) < radius := by
  by_cases hl : ∃ l, dist (y.val.val j) (vertex l) < radius
  · obtain ⟨l, hl⟩ := hl
    rw [test_near c hl, add_left_inj, Nat.cast_inj, Fin.val_inj] at h
    exact h ▸ hl
  · push Not at hl
    have h1 : (test c j).val y = 0 := by
      rw [test_apply]
      exact Finset.sum_eq_zero fun l _ ↦ ite_eq_right (hl l).not_gt
    have h2 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    linarith

private theorem test_corner (j : Omega2) (k : Fin 3) : (test c j).val (corner c j k) = k + 1 := by
  refine test_near c ?_
  change dist (coord c j j (vertex k)) (vertex k) < radius
  rw [coord_self, id, dist_self]
  exact exists_radius.choose_spec.1

private theorem eq_of_test {i j : Omega2} (h : ∀ k, (test c j).val (corner c i k) = k + 1) :
    i = j := by
  by_contra hij
  exact not_onLine (coord_onLine c hij) exists_radius.choose_spec.2.1
    fun k ↦ near_of_test c (h k)

/-- A value `k + 1` is recognized by an open condition. -/
private theorem test_eq_of_abs {j : Omega2} {y : triples c} {k : Fin 3}
    (h : |(test c j).val y - (k + 1)| < 1 / 2) : (test c j).val y = k + 1 := by
  obtain ⟨n, hn⟩ : ∃ n : ℕ, (test c j).val y = n := by
    by_cases hl : ∃ l, dist (y.val.val j) (vertex l) < radius
    · obtain ⟨l, hl⟩ := hl
      exact ⟨l + 1, by rw [test_near c hl]; push_cast; rfl⟩
    · push Not at hl
      exact ⟨0, by
        rw [Nat.cast_zero, test_apply]
        exact Finset.sum_eq_zero fun l _ ↦ ite_eq_right (hl l).not_gt⟩
  rw [hn] at h ⊢
  have h1 : |((n : ℤ) - ((k : ℕ) + 1 : ℤ) : ℤ)| < 1 := by
    have : ((|((n : ℤ) - ((k : ℕ) + 1 : ℤ) : ℤ)| : ℤ) : ℝ) < 1 := by
      push_cast
      linarith
    exact_mod_cast this
  have h2 := Int.abs_lt_one_iff.1 h1
  have h3 : (n : ℤ) = (k : ℕ) + 1 := by omega
  exact_mod_cast h3

private theorem spread_triples : ℵ₁ < topSpread (CpSpace (triples c)) := by
  let O (i : Omega2) : Set (CpSpace (triples c)) :=
    {f | ∀ k : Fin 3, |f.val (corner c i k) - (k + 1)| < 1 / 2}
  have hO (i : Omega2) : IsOpen (O i) := by
    simp only [O, ofPred_forall]
    refine isOpen_iInter_of_finite fun k ↦ isOpen_lt ?_ continuous_const
    exact (((continuous_apply (corner c i k)).comp continuous_subtypeVal).sub
      continuous_const).abs
  have hmem (i j : Omega2) : test c j ∈ O i ↔ i = j := by
    refine ⟨fun h ↦ eq_of_test c fun k ↦ test_eq_of_abs c (h k), ?_⟩
    rintro rfl k
    rw [test_corner, sub_self, abs_zero]
    norm_num
  have hi : Function.Injective (test c) := fun i j h ↦ (hmem i j).1 (h ▸ (hmem i i).2 rfl)
  have hd : IsDiscrete (range (test c)) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨i, rfl⟩
    refine ⟨O i, hO i, eq_singleton_iff_unique_mem.2
      ⟨⟨(hmem i i).2 rfl, mem_range_self _⟩, ?_⟩⟩
    rintro _ ⟨h, j, rfl⟩
    exact congrArg (test c) ((hmem i j).1 h).symm
  refine lt_of_lt_of_le ?_ (le_spread _ hd)
  have he := mk_range_eq_of_injective hi
  rw [lift_id, lift_id, mk_omega2] at he
  exact he.symm ▸ Order.lt_succ _

end Construction

/-- Spread does not increase under continuous surjections. -/
private theorem spread_le_of_surjective {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : Continuous f) (hs : Function.Surjective f) : topSpread Z ≤ topSpread Y := by
  refine csSup_le' ?_
  rintro κ ⟨D, hD, rfl⟩
  have hg := Function.rightInverse_surjInv hs
  have hi : InjOn (Function.surjInv hs) D := (Function.injective_surjInv hs).injOn
  have hd : IsDiscrete (Function.surjInv hs '' D) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨U, hU, h⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hD z hz
    refine ⟨f ⁻¹' U, hU.preimage hf, eq_singleton_iff_unique_mem.2 ⟨⟨?_, z, hz, rfl⟩, ?_⟩⟩
    · rw [mem_preimage, hg z]
      exact (h ▸ mem_singleton z : z ∈ U ∩ D).1
    · rintro _ ⟨h1, z', hz', rfl⟩
      rw [mem_preimage, hg z'] at h1
      have h2 : z' ∈ U ∩ D := ⟨h1, hz'⟩
      rw [h] at h2
      rw [h2]
  rw [← mk_image_eq_of_injOn _ _ hi]
  exact le_spread _ hd

/-- **TBE-OP-1472**, negative answer. -/
theorem op1472 : ¬ RestrictionCpSpreadEqualsFullCpSpread := fun h ↦ by
  obtain ⟨c, hc⟩ := exists_matrixColor
  have h1 := h (carrier c) (triples c) inferInstance
  have h2 : topSpread ↥(cpRestrictionSet (triples c)) ≤ ℵ₁ :=
    (spread_le_of_surjective (f := rangeFactorization _) (Continuous.subtype_mk
      (Continuous.subtype_mk (continuous_pi fun y ↦
        (continuous_apply y.val).comp continuous_subtypeVal) _) _)
      rangeFactorization_surjective).trans (spread_le_hL.trans (hL_le_of_hit (hit_of_matrix hc)))
  rw [← h1] at h2
  exact (spread_triples c).not_ge h2

end TopologyByExample.OpenProblems.Resolved.RestrictionSpread

end
