/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFlatBase
import all TopologyByExample.Spaces.CWDihedralCells
import all TopologyByExample.Spaces.CWTwistedCells

/-!
# Cells of the mapping torus of a cyclic permutation

Use a vertex and an edge in the base and each of the three fibre circles.
At the top of the fundamental strip, the time coordinate returns to the vertex
while the permutation preserves the sum of the three fibre cell dimensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWFlat

open Set Metric Topology
open CWDihedral (Box bisect)
open CWTwisted (assemble_zero line line_cont line_same line_inj line_onto line_dim)

/-! ## The interval coordinate -/

private def time : (i : Fin 2) → Box i → ℝ
  | 0, _ => 0
  | 1, v => ((show Box 1 from v) 0 + 1) / 2

private theorem time_cont (i : Fin 2) : Continuous (time i) := by
  fin_cases i
  · exact continuous_const
  · change Continuous (fun v : Box 1 ↦ (v 0 + 1) / 2)
    fun_prop

private theorem interval (v : Box 1) : v ∈ ball 0 1 ↔ -1 < v 0 ∧ v 0 < 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs,
    abs_lt, Fin.forall_fin_one]

private theorem time_pos (v : Box 1) (hv : v ∈ ball 0 1) : 0 < time 1 v ∧ time 1 v < 1 := by
  obtain ⟨a, b⟩ := (interval v).mp hv
  change 0 < (v 0 + 1) / 2 ∧ (v 0 + 1) / 2 < 1
  constructor <;> linarith

private theorem time_mem (i : Fin 2) {v : Box i} (hv : v ∈ ball 0 1) :
    time i v ∈ Ico (0 : ℝ) 1 := by
  fin_cases i
  · exact ⟨le_rfl, zero_lt_one⟩
  · exact ⟨(time_pos v hv).1.le, (time_pos v hv).2⟩

private theorem time_closed (i : Fin 2) {v : Box i} (hv : v ∈ closedBall 0 1) :
    time i v ∈ Icc (0 : ℝ) 1 := by
  fin_cases i
  · exact ⟨le_rfl, zero_le_one⟩
  · change (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1
    have hb : ‖v‖ ≤ 1 := by simpa only [mem_closedBall, dist_zero_right] using hv
    have ha := abs_le.mp ((norm_le_pi_norm v 0).trans hb)
    constructor <;> linarith

private theorem time_inj (i : Fin 2) : Function.Injective (time i) := by
  fin_cases i
  · exact Function.injective_of_subsingleton _
  · intro v w h
    change (v 0 + 1) / 2 = (w 0 + 1) / 2 at h
    funext k
    rw [Subsingleton.elim k 0]
    linarith

private theorem time_same (i j : Fin 2) {v : Box i} {w : Box j}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (h : time i v = time j w) : i = j := by
  fin_cases i <;> fin_cases j
  · rfl
  · exact ((time_pos w hw).1.ne h).elim
  · exact ((time_pos v hv).1.ne' h).elim
  · rfl

private theorem time_onto (r : ℝ) (hr : r ∈ Ico (0 : ℝ) 1) :
    ∃ (i : Fin 2) (v : Box i), v ∈ ball 0 1 ∧ time i v = r := by
  rcases hr.1.eq_or_lt with h | h
  · exact ⟨0, 0, mem_ball_self zero_lt_one, h⟩
  · refine ⟨1, fun _ ↦ 2 * r - 1, (interval _).mpr ?_, ?_⟩
    · constructor <;> linarith [hr.2]
    · change (2 * r - 1 + 1) / 2 = r
      ring

private theorem time_dim (i j : Fin 2) {v : Box i} {w : Box j}
    (hw : w ∈ ball 0 1) (h : time i v = time j w ∨ time i v = 1 ∧ time j w = 0) :
    j.val ≤ i.val ∧ (j.val = i.val → v ∈ ball 0 1) := by
  fin_cases i <;> fin_cases j
  · exact ⟨le_rfl, fun _ ↦ (time_inj 0 (h.resolve_right fun e ↦ zero_ne_one e.1)).symm ▸ hw⟩
  · exact ((time_pos w hw).1.ne (h.resolve_right fun e ↦ zero_ne_one e.1)).elim
  · exact ⟨by decide, fun h ↦ (Nat.zero_ne_one h).elim⟩
  · have he := h.resolve_right fun e ↦ (time_pos w hw).1.ne' e.2
    exact ⟨le_rfl, fun _ ↦ (time_inj 1 he).symm ▸ hw⟩

/-! ## Products with three standard circle cells -/

private abbrev Index := Fin 2 × Fin 2 × Fin 2 × Fin 2

private abbrev dim (i : Index) := i.1.val + (i.2.1.val + (i.2.2.1.val + i.2.2.2.val))

private def fibre (i : Index) : CWDihedral.Triple :=
  (i.2.1.castSucc, i.2.2.1.castSucc, i.2.2.2.castSucc)

private def coords (i : Index) :
    Box (dim i) ≃ₜ Box i.1 × Box i.2.1 × Box i.2.2.1 × Box i.2.2.2 :=
  (bisect i.1 (CWDihedral.dim (fibre i))).toHomeomorph.trans
    ((Homeomorph.refl _).prodCongr (CWDihedral.coords (fibre i)))

private theorem coord_dist (i : Index) (v : Box (dim i)) :
    dist v 0 = max (dist (coords i v).1 0) (max (dist (coords i v).2.1 0)
      (max (dist (coords i v).2.2.1 0) (dist (coords i v).2.2.2 0))) := by
  let e := bisect i.1 (CWDihedral.dim (fibre i))
  calc
    _ = max (dist (e v).1 0) (dist (e v).2 0) := (e.dist_eq v 0).symm
    _ = _ := congrArg (max (dist (e v).1 0)) (CWDihedral.coord_dist (fibre i) (e v).2)

private theorem interior_coords (i : Index) (v : Box (dim i)) :
    v ∈ ball 0 1 ↔ (coords i v).1 ∈ ball 0 1 ∧ (coords i v).2.1 ∈ ball 0 1 ∧
      (coords i v).2.2.1 ∈ ball 0 1 ∧ (coords i v).2.2.2 ∈ ball 0 1 := by
  simp only [mem_ball, coord_dist i v, max_lt_iff]

private theorem closed_coords (i : Index) (v : Box (dim i)) :
    v ∈ closedBall 0 1 ↔ (coords i v).1 ∈ closedBall 0 1 ∧ (coords i v).2.1 ∈ closedBall 0 1 ∧
      (coords i v).2.2.1 ∈ closedBall 0 1 ∧ (coords i v).2.2.2 ∈ closedBall 0 1 := by
  simp only [mem_closedBall, coord_dist i v, max_le_iff]

private def liftCell (i : Index) (v : Box (dim i)) : E :=
  (time i.1 (coords i v).1, line i.2.1 (coords i v).2.1, line i.2.2.1 (coords i v).2.2.1,
    line i.2.2.2 (coords i v).2.2.2)

private def param (i : Index) : Box (dim i) → Space := q ∘ liftCell i

private theorem param_cont (i : Index) : ContinuousOn (param i) (closedBall 0 1) := by
  have hc := (coords i).continuous
  refine continuous_q.comp_continuousOn (ContinuousOn.prodMk ?_
    (ContinuousOn.prodMk ?_ (ContinuousOn.prodMk ?_ ?_)))
  · exact ((time_cont i.1).comp hc.fst).continuousOn
  · exact (line_cont _).comp hc.snd.fst.continuousOn fun v hv ↦ ((closed_coords i v).mp hv).2.1
  · exact (line_cont _).comp hc.snd.snd.fst.continuousOn fun v hv ↦
      ((closed_coords i v).mp hv).2.2.1
  · exact (line_cont _).comp hc.snd.snd.snd.continuousOn fun v hv ↦
      ((closed_coords i v).mp hv).2.2.2

private theorem lift_mem (i : Index) {v : Box (dim i)} (hv : v ∈ ball 0 1) :
    liftCell i v ∈ Ico (0 : ℝ) 1 ×ˢ (univ : Set T) :=
  ⟨time_mem _ ((interior_coords i v).mp hv).1, mem_univ _⟩

private theorem param_same (i j : Index) (v : Box (dim i)) (w : Box (dim j))
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) : i = j := by
  have h := inj (lift_mem i hv) (lift_mem j hw) he
  obtain ⟨a, b, c, d⟩ := (interior_coords i v).mp hv
  obtain ⟨a', b', c', d'⟩ := (interior_coords j w).mp hw
  exact Prod.ext (time_same _ _ a a' (congrArg Prod.fst h))
    (Prod.ext (line_same _ _ b b' (congrArg (·.2.1) h))
      (Prod.ext (line_same _ _ c c' (congrArg (·.2.2.1) h))
        (line_same _ _ d d' (congrArg (·.2.2.2) h))))

private theorem param_inj (i : Index) : InjOn (param i) (ball 0 1) := by
  intro v hv w hw he
  have h := inj (lift_mem i hv) (lift_mem i hw) he
  obtain ⟨_, b, c, d⟩ := (interior_coords i v).mp hv
  obtain ⟨_, b', c', d'⟩ := (interior_coords i w).mp hw
  apply (coords i).injective
  exact Prod.ext (time_inj _ (congrArg Prod.fst h))
    (Prod.ext (line_inj _ b b' (congrArg (·.2.1) h))
      (Prod.ext (line_inj _ c c' (congrArg (·.2.2.1) h))
        (line_inj _ d d' (congrArg (·.2.2.2) h))))

private theorem param_onto (p : Space) : ∃ i v, v ∈ ball 0 1 ∧ param i v = p := by
  obtain ⟨⟨t, x, y, z⟩, ht, rfl⟩ := surj p
  obtain ⟨i, u, hu, et⟩ := time_onto t ht.1
  obtain ⟨j, v, hv, ex⟩ := line_onto x
  obtain ⟨k, w, hw, ey⟩ := line_onto y
  obtain ⟨l, r, hr, ez⟩ := line_onto z
  refine ⟨(i, j, k, l), (coords (i, j, k, l)).symm (u, v, w, r), ?_, ?_⟩
  · rw [interior_coords, Homeomorph.apply_symm_apply]
    exact ⟨hu, hv, hw, hr⟩
  · simp only [param, Function.comp_apply, liftCell, Homeomorph.apply_symm_apply, et, ex, ey, ez]

private theorem seam_or_eq {x y : E} (hx : x.1 ∈ Icc (0 : ℝ) 1)
    (hy : y ∈ Ico (0 : ℝ) 1 ×ˢ (univ : Set T)) (he : q x = q y) :
    x = y ∨ x.1 = 1 ∧ (0, cycle.symm x.2) = y := by
  rcases hx.2.lt_or_eq with h | h
  · exact .inl (inj ⟨⟨hx.1, h⟩, mem_univ _⟩ hy he)
  · refine .inr ⟨h, inj ⟨⟨le_rfl, zero_lt_one⟩, mem_univ _⟩ hy ?_⟩
    rw [← seam, ← h, Prod.mk.eta, he]

private theorem param_lower (i j : Index) (v : Box (dim i)) (w : Box (dim j))
    (hv : v ∈ sphere 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) : dim j < dim i := by
  obtain ⟨a, b, c, d⟩ := (closed_coords i v).mp (sphere_subset_closedBall hv)
  obtain ⟨a', b', c', d'⟩ := (interior_coords j w).mp hw
  have out : v ∉ ball 0 1 := fun h ↦ (mem_ball.mp h).ne (mem_sphere.mp hv)
  unfold dim
  by_contra! h
  apply out
  rw [interior_coords]
  have hx : (liftCell i v).1 ∈ Icc (0 : ℝ) 1 := time_closed _ a
  rcases seam_or_eq hx (lift_mem j hw) he with e | ⟨ht, e⟩
  · have ha := time_dim i.1 j.1 a' (Or.inl (congrArg Prod.fst e))
    have hb := line_dim _ _ b b' (congrArg (·.2.1) e)
    have hc := line_dim _ _ c c' (congrArg (·.2.2.1) e)
    have hd := line_dim _ _ d d' (congrArg (·.2.2.2) e)
    exact ⟨ha.2 (by omega), hb.2 (by omega), hc.2 (by omega), hd.2 (by omega)⟩
  · have ha := time_dim i.1 j.1 a' (Or.inr ⟨ht, (congrArg Prod.fst e).symm⟩)
    have hb := line_dim _ _ b c' (congrArg (·.2.2.1) e)
    have hc := line_dim _ _ c d' (congrArg (·.2.2.2) e)
    have hd := line_dim _ _ d b' (congrArg (·.2.1) e)
    exact ⟨ha.2 (by omega), hb.2 (by omega), hc.2 (by omega), hd.2 (by omega)⟩

private theorem cells : CWComplexSpace Space ∧ EulerCharacteristicZeroSpace Space := by
  have := t2
  apply assemble_zero dim param param_cont param_inj param_same param_onto param_lower
  norm_num [Index, dim, Fintype.sum_prod_type, Fin.sum_univ_two]

/-- The mapping torus of the cyclic permutation has a finite CW structure. -/
public theorem cw : CWComplexSpace Space := cells.1

/-- Its sixteen cells have alternating sum zero. -/
public theorem euler : EulerCharacteristicZeroSpace Space := cells.2

end TopologyByExample.CWFlat
