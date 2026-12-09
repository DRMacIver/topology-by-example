/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TreeGraph

/-!
# Points on the legs of a chain of stars

For a chain of stars `D : StarChainData C` (with finitely many cells), the point
`D.tmLegPt m c s` of the realization of `D.graph` runs along the leg `c` of lap `m`: from its base
vertex to its middle vertex for `s ∈ [0, 1/2]`, and from the middle vertex to the centre of the
star for `s ∈ [1/2, 1]`. We show that these points lie in the realization, depend continuously on
`s`, cover the realization, and we describe exactly when two of them coincide: the parameter `s`
is read off linearly from the point (`tmReadS_tmLegPt`), and then the point is determined by its
base vertex (for `s = 0`), its middle vertex (for `0 < s < 1`) or its centre (for `s = 1`).

These are the leg parametrisations of the tree maps, which follow P. Minc, *A weakly chainable
tree-like continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a
simplified form; the simplification is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.TreeLike.PeriodicPointFree

namespace StarChainData

variable {C : Type*} (D : StarChainData C)

/-! ### Identifications implied by equal middle vertices -/

variable {D} in
/-- Equal middle vertices have equal base vertices. -/
theorem tm_legBase_eq_of_legMid_eq {m m' : Fin (2 * D.Nh)} {c c' : C}
    (h : D.legMid m c = D.legMid m' c') : D.legBase m c = D.legBase m' c' := by
  obtain ⟨rfl, h | ⟨t, ht, hm⟩⟩ := legMid_eq_legMid_iff.mp h
  · rw [h]
  · exact legBase_eq_legBase_iff.mpr <| Or.inr
      ⟨rfl, t, (D.merged_bounds t ht).1.trans' (by norm_num), hm, Or.inl ht⟩

variable {D} in
/-- Equal middle vertices have equal centres. -/
theorem tm_center_eq_of_legMid_eq {m m' : Fin (2 * D.Nh)} {c c' : C}
    (h : D.legMid m c = D.legMid m' c') : D.center m = D.center m' := by
  obtain ⟨-, h | ⟨t, ht, hm⟩⟩ := legMid_eq_legMid_iff.mp h
  · rw [h]
  · have := D.merged_bounds t ht
    refine center_eq_center_iff.mpr (Or.inr ⟨t, ht, ?_⟩)
    rcases hm with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨by omega, by omega⟩
    · exact Or.inr ⟨by omega, by omega⟩

/-! ### Leg points -/

variable [DecidableEq C]

/-- The point at parameter `s` of the leg `c` of lap `m`: base to middle vertex on `[0, 1/2]`,
middle vertex to centre on `[1/2, 1]`. -/
def tmLegPt (m : Fin (2 * D.Nh)) (c : C) (s : ℝ) : D.Vert → ℝ :=
  if s ≤ 1 / 2 then segPoint (D.legBase m c) (D.legMid m c) (2 * s)
  else segPoint (D.legMid m c) (D.center m) (2 * s - 1)

variable {D}

/-- Leg points on the first half. -/
theorem tmLegPt_of_le {m : Fin (2 * D.Nh)} {c : C} {s : ℝ} (hs : s ≤ 1 / 2) :
    D.tmLegPt m c s = segPoint (D.legBase m c) (D.legMid m c) (2 * s) := ite_eq_left hs

/-- Leg points on the second half. -/
theorem tmLegPt_of_gt {m : Fin (2 * D.Nh)} {c : C} {s : ℝ} (hs : 1 / 2 < s) :
    D.tmLegPt m c s = segPoint (D.legMid m c) (D.center m) (2 * s - 1) :=
  ite_eq_right (not_le.mpr hs)

/-- At `s = 0` the leg point is the base vertex. -/
theorem tmLegPt_zero (m : Fin (2 * D.Nh)) (c : C) :
    D.tmLegPt m c 0 = Pi.single (D.legBase m c) 1 := by
  rw [tmLegPt_of_le (by norm_num), mul_zero, segPoint_zero]

/-- At `s = 1/2` the leg point is the middle vertex. -/
theorem tmLegPt_half (m : Fin (2 * D.Nh)) (c : C) :
    D.tmLegPt m c (1 / 2) = Pi.single (D.legMid m c) 1 := by
  rw [tmLegPt_of_le le_rfl, show (2 : ℝ) * (1 / 2) = 1 by norm_num, segPoint_one]

/-- At `s = 1` the leg point is the centre. -/
theorem tmLegPt_one (m : Fin (2 * D.Nh)) (c : C) :
    D.tmLegPt m c 1 = Pi.single (D.center m) 1 := by
  rw [tmLegPt_of_gt (by norm_num), show (2 : ℝ) * 1 - 1 = 1 by norm_num, segPoint_one]

variable [Fintype C]

/-- Leg points lie in the realization. -/
theorem tmLegPt_mem (m : Fin (2 * D.Nh)) (c : C) {s : ℝ} (hs : s ∈ unitInterval) :
    D.tmLegPt m c s ∈ realization D.graph := by
  by_cases h : s ≤ 1 / 2
  · rw [tmLegPt_of_le h]
    exact segPoint_mem_realization (adj_base_mid m c) (by linarith [hs.1]) (by linarith)
  · rw [tmLegPt_of_gt (not_le.mp h)]
    exact segPoint_mem_realization (adj_mid_center m c) (by linarith) (by linarith [hs.2])

/-- Segment points depend continuously on the parameter. -/
theorem tm_continuous_segPoint {V : Type*} [DecidableEq V] (a b : V) :
    Continuous (segPoint a b : ℝ → V → ℝ) := by
  unfold segPoint
  fun_prop

omit [Fintype C] in
/-- Leg points depend continuously on the parameter. -/
theorem tm_continuous_tmLegPt (m : Fin (2 * D.Nh)) (c : C) : Continuous (D.tmLegPt m c) := by
  unfold tmLegPt
  refine Continuous.if_le ((tm_continuous_segPoint _ _).comp (continuous_const.mul continuous_id))
    ((tm_continuous_segPoint _ _).comp ((continuous_const.mul continuous_id).sub continuous_const))
    continuous_id continuous_const fun s hs ↦ ?_
  simp only [hs]
  rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self, segPoint_one, segPoint_zero]

/-! ### Reading off the parameter -/

variable (D) in
/-- The weight of a vertex: `1` for centres, `1/2` for middle vertices, `0` for base vertices. -/
def tmWeight : D.Vert → ℝ := Sum.elim (fun _ ↦ 1) (Sum.elim (fun _ ↦ 1 / 2) (fun _ ↦ 0))

variable (D) in
/-- The weighted sum of the coordinates of a point; on a leg point it is the parameter. -/
def tmReadS (x : D.Vert → ℝ) : ℝ := ∑ v, D.tmWeight v * x v

omit [DecidableEq C] [Fintype C] in
/-- The weight of a centre. -/
theorem tmWeight_center (m : Fin (2 * D.Nh)) : D.tmWeight (D.center m) = 1 := rfl

omit [DecidableEq C] [Fintype C] in
/-- The weight of a middle vertex. -/
theorem tmWeight_legMid (m : Fin (2 * D.Nh)) (c : C) : D.tmWeight (D.legMid m c) = 1 / 2 := rfl

omit [DecidableEq C] [Fintype C] in
/-- The weight of a base vertex. -/
theorem tmWeight_legBase (m : Fin (2 * D.Nh)) (c : C) : D.tmWeight (D.legBase m c) = 0 := rfl

/-- The weighted sum of a segment point. -/
theorem tmReadS_segPoint (a b : D.Vert) (t : ℝ) :
    D.tmReadS (segPoint a b t) = (1 - t) * D.tmWeight a + t * D.tmWeight b := by
  simp only [tmReadS, segPoint, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add,
    Finset.sum_add_distrib]
  simp [Pi.single_apply, mul_comm]

/-- The weighted sum of a leg point is its parameter. -/
theorem tmReadS_tmLegPt (m : Fin (2 * D.Nh)) (c : C) (s : ℝ) : D.tmReadS (D.tmLegPt m c s) = s := by
  by_cases h : s ≤ 1 / 2
  · rw [tmLegPt_of_le h, tmReadS_segPoint, tmWeight_legBase, tmWeight_legMid]
    ring
  · rw [tmLegPt_of_gt (not_le.mp h), tmReadS_segPoint, tmWeight_legMid, tmWeight_center]
    ring

/-! ### When two leg points coincide -/

omit [Fintype C] in
/-- A positive coordinate of a segment point at its second endpoint. -/
private theorem segPoint_pos_right {a b : D.Vert} (hab : a ≠ b) {t : ℝ} (ht : 0 < t) :
    0 < segPoint a b t b := by
  rwa [segPoint_apply_right hab]

omit [Fintype C] in
/-- A positive coordinate of a segment point at its first endpoint. -/
private theorem segPoint_pos_left {a b : D.Vert} (hab : a ≠ b) {t : ℝ} (ht : t < 1) :
    0 < segPoint a b t a := by
  rw [segPoint_apply_left hab]
  linarith

omit [Fintype C] in
/-- Two leg points coincide iff their parameters agree and, according to the parameter, their
base vertices (`s = 0`), middle vertices (`0 < s < 1`) or centres (`s = 1`) agree. -/
theorem tmLegPt_eq_iff [Finite C] {m m' : Fin (2 * D.Nh)} {c c' : C} {s s' : ℝ}
    (hs : s ∈ unitInterval) :
    D.tmLegPt m c s = D.tmLegPt m' c' s' ↔ s = s' ∧ (s = 0 → D.legBase m c = D.legBase m' c') ∧
      (0 < s → s < 1 → D.legMid m c = D.legMid m' c') ∧ (s = 1 → D.center m = D.center m') := by
  have hBM : ∀ m c, D.legBase m c ≠ D.legMid m c := fun m c h ↦ legMid_ne_legBase _ _ _ _ h.symm
  have hMC : ∀ m c, D.legMid m c ≠ D.center m := fun m c h ↦ center_ne_legMid _ _ _ h.symm
  have one_ne : (1 : ℝ) ≠ 0 := one_ne_zero
  constructor
  · intro h
    have hss : s = s' := by
      have := Fintype.ofFinite C
      have := congrArg D.tmReadS h
      rwa [tmReadS_tmLegPt, tmReadS_tmLegPt] at this
    subst hss
    refine ⟨rfl, fun h0 ↦ ?_, fun h0 h1 ↦ ?_, fun h1 ↦ ?_⟩
    · subst h0
      rw [tmLegPt_zero, tmLegPt_zero] at h
      exact (Pi.single_left_inj one_ne).mp h
    · rcases lt_trichotomy s (1 / 2) with hlt | heq | hgt
      · rw [tmLegPt_of_le hlt.le, tmLegPt_of_le hlt.le] at h
        have hpos := segPoint_pos_right (hBM m c) (t := 2 * s) (by linarith)
        rw [h] at hpos
        rcases eq_or_eq_of_segPoint_pos hpos with h' | h'
        · exact absurd h' (legMid_ne_legBase _ _ _ _)
        · exact h'
      · subst heq
        rw [tmLegPt_half, tmLegPt_half] at h
        exact (Pi.single_left_inj one_ne).mp h
      · rw [tmLegPt_of_gt hgt, tmLegPt_of_gt hgt] at h
        have hpos := segPoint_pos_left (hMC m c) (t := 2 * s - 1) (by linarith)
        rw [h] at hpos
        rcases eq_or_eq_of_segPoint_pos hpos with h' | h'
        · exact h'
        · exact absurd h'.symm (center_ne_legMid _ _ _)
    · subst h1
      rw [tmLegPt_one, tmLegPt_one] at h
      exact (Pi.single_left_inj one_ne).mp h
  · rintro ⟨rfl, hB, hM, hC⟩
    rcases hs.1.eq_or_lt with h0 | h0
    · subst h0
      rw [tmLegPt_zero, tmLegPt_zero, hB rfl]
    rcases hs.2.lt_or_eq with h1 | h1
    · have hm := hM h0 h1
      by_cases hle : s ≤ 1 / 2
      · rw [tmLegPt_of_le hle, tmLegPt_of_le hle, hm, tm_legBase_eq_of_legMid_eq hm]
      · rw [tmLegPt_of_gt (not_le.mp hle), tmLegPt_of_gt (not_le.mp hle), hm,
          tm_center_eq_of_legMid_eq hm]
    · subst h1
      rw [tmLegPt_one, tmLegPt_one, hC rfl]

/-! ### Every point is a leg point -/

/-- Every point of the realization of `D.graph` is a leg point. -/
theorem exists_tmLegPt [Nonempty C] {x : D.Vert → ℝ} (hx : x ∈ realization D.graph) :
    ∃ m c, ∃ s ∈ unitInterval, x = D.tmLegPt m c s := by
  rcases eq_single_or_segPoint hx with ⟨v, rfl⟩ | ⟨u, v, huv, h0, h1, hx'⟩
  · rcases vert_cases v with ⟨m, rfl⟩ | ⟨m, c, rfl⟩ | ⟨m, c, rfl⟩
    · exact ⟨m, Classical.arbitrary C, 1, ⟨zero_le_one, le_rfl⟩, (tmLegPt_one _ _).symm⟩
    · exact ⟨m, c, 1 / 2, ⟨by norm_num, by norm_num⟩, (tmLegPt_half _ _).symm⟩
    · exact ⟨m, c, 0, ⟨le_rfl, zero_le_one⟩, (tmLegPt_zero _ _).symm⟩
  · rw [hx']
    set t := x v
    clear_value t
    obtain ⟨m, c, hcases⟩ := adj_iff.mp huv
    refine ⟨m, c, ?_⟩
    rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · refine ⟨t / 2, ⟨by linarith, by linarith⟩, ?_⟩
      rw [tmLegPt_of_le (by linarith), show 2 * (t / 2) = t by ring]
    · refine ⟨(1 - t) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      rw [tmLegPt_of_le (by linarith), show 2 * ((1 - t) / 2) = 1 - t by ring, segPoint_comm]
    · rcases h0.eq_or_lt with ht | ht
      · subst ht
        refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        rw [tmLegPt_half, segPoint_zero]
      · refine ⟨(1 + t) / 2, ⟨by linarith, by linarith⟩, ?_⟩
        rw [tmLegPt_of_gt (by linarith), show 2 * ((1 + t) / 2) - 1 = t by ring]
    · rcases h1.lt_or_eq with ht | ht
      · refine ⟨1 - t / 2, ⟨by linarith, by linarith⟩, ?_⟩
        rw [tmLegPt_of_gt (by linarith), show 2 * (1 - t / 2) - 1 = 1 - t by ring, segPoint_comm]
      · subst ht
        refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        rw [tmLegPt_half, segPoint_one]

end StarChainData

end TopologyByExample.TreeLike.PeriodicPointFree
