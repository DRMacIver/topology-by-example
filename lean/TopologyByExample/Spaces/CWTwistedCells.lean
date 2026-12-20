/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTwistedBase
import all TopologyByExample.Spaces.CWDihedralCells
import TopologyByExample.Theorems.SparseTwin030

/-!
# Cells of the twisted sphere bundle

The projective line is a circle under the squaring map. Lift each of its cells
in both ways to the covering circle, and use the preferred lift of each projective
plane cell on the sphere. Simultaneous antipodes then give twelve cells on the
quotient, two each in dimensions zero and three and four each in dimensions one
and two. The construction adapts the projective charts of `CWDihedralCells`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWTwisted

open Set Metric Topology CWManifolds
open CWDihedral (Box assemble bisect hemi plane plane_inj plane_onto plane_dim plane_same
  hemi_ne antipode)

private theorem assemble_zero {X ι : Type} [TopologicalSpace X] [T2Space X] [Fintype ι]
    (d : ι → ℕ) (f : (i : ι) → Box (d i) → X)
    (cont : ∀ i, ContinuousOn (f i) (closedBall 0 1))
    (inj : ∀ i, InjOn (f i) (ball 0 1))
    (same : ∀ i j v w, v ∈ ball 0 1 → w ∈ ball 0 1 → f i v = f j w → i = j)
    (onto : ∀ x, ∃ i v, v ∈ ball 0 1 ∧ f i v = x)
    (lower : ∀ i j v w, v ∈ sphere 0 1 → w ∈ ball 0 1 → f i v = f j w → d j < d i)
    (hz : ∑ i, (-1 : ℤ) ^ d i = 0) : CWComplexSpace X ∧ EulerCharacteristicZeroSpace X := by
  let c := assemble d f cont inj same onto lower
  let e : ι ≃ (Σ n, c.cell n) := (Equiv.sigmaFiberEquiv d).symm
  let : Fintype (Σ n, c.cell n) := Fintype.ofEquiv _ e
  have h := @CWComplexes.cw_euler_cell_count X _ _ c ‹Fintype (Σ n, c.cell n)›
  have hs : (∑ j : Σ n, c.cell n, (-1 : ℤ) ^ j.1) = 0 := by
    rw [← Equiv.sum_comp e (fun j ↦ (-1 : ℤ) ^ j.1)]
    exact hz
  rw [hs] at h
  exact ⟨⟨inferInstance, ⟨c⟩⟩, h.euler_zero⟩

/-! ## The circle as projective line -/

private theorem square_eq (z w : Circle) : z ^ 2 = w ^ 2 ↔ z = w ∨ z = -w := by
  calc
    _ ↔ (z : ℂ) ^ 2 = (w : ℂ) ^ 2 := Subtype.ext_iff
    _ ↔ (z : ℂ) = w ∨ (z : ℂ) = -(w : ℂ) := sq_eq_sq_iff_eq_or_eq_neg
    _ ↔ _ := or_congr Subtype.coe_inj ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩

private def square (x : EuclSphere 1) : Circle := circleHomeomorphEuclSphereOne.symm x ^ 2

private theorem square_eq_iff (x y : EuclSphere 1) :
    square x = square y ↔ x = y ∨ x.val = -y.val := by
  let z : EuclSphere 1 := ⟨-y.val, by simp [mem_sphere_zero_iff_norm.mp y.property]⟩
  have hz : -circleHomeomorphEuclSphereOne.symm y = circleHomeomorphEuclSphereOne.symm z := rfl
  rw [square, square, square_eq, hz, circleHomeomorphEuclSphereOne.symm.injective.eq_iff,
    circleHomeomorphEuclSphereOne.symm.injective.eq_iff]
  exact or_congr_right Subtype.ext_iff

private theorem square_onto : Function.Surjective square := by
  intro z
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  refine ⟨circleHomeomorphEuclSphereOne (Circle.exp (t / 2)), ?_⟩
  rw [square, Homeomorph.symm_apply_apply, sq, ← Circle.exp_add, add_halves]

private def arc (i : Fin 2) (v : Box i) : Circle :=
  circleHomeomorphEuclSphereOne.symm (projHemi 1 i (by omega) v)

private def line (i : Fin 2) (v : Box i) : Circle := arc i v ^ 2

open RelCWComplex

local instance projectiveLine : CWComplex (univ : Set Circle) :=
  cwComplexOfAntipodalQuotient (n := 1) square
    (circleHomeomorphEuclSphereOne.symm.continuous.pow 2) square_onto square_eq_iff

private def index (i : Fin 2) : cell (univ : Set Circle) i := PLift.up (show i.val ≤ 1 by omega)

private theorem line_inj (i : Fin 2) : InjOn (line i) (ball 0 1) :=
  (RelCWComplex.map i (index i)).injOn

private theorem line_same (i j : Fin 2) {v : Box i} {w : Box j}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : line i v = line j w) : i = j := by
  have h : (⟨i.val, index i⟩ : Σ n, cell (univ : Set Circle) n) = ⟨j.val, index j⟩ :=
    eq_of_not_disjoint_openCell (not_disjoint_iff.mpr
      ⟨line j w, ⟨v, hv, he⟩, ⟨w, hw, rfl⟩⟩)
  exact Fin.ext (congrArg Sigma.fst h)

private theorem line_onto (p : Circle) :
    ∃ (i : Fin 2) (v : Box i), v ∈ ball 0 1 ∧ line i v = p := by
  obtain ⟨n, i, v, hv, he⟩ := mem_iUnion₂.mp
    (show p ∈ ⋃ n, ⋃ i : cell (univ : Set Circle) n, openCell n i by
      rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
  change PLift (n ≤ 1) at i
  exact ⟨⟨n, Nat.lt_succ_of_le i.down⟩, v, hv, he⟩

private theorem line_dim (i j : Fin 2) {v : Box i} {w : Box j}
    (hv : v ∈ closedBall 0 1) (hw : w ∈ ball 0 1) (he : line i v = line j w) :
    j.val ≤ i.val ∧ (j.val = i.val → v ∈ ball 0 1) := by
  rcases (mem_closedBall.mp hv).lt_or_eq with h | h
  · exact ⟨(congrArg Fin.val (line_same i j h hw he)).symm.le, fun _ ↦ h⟩
  have hs := cellFrontier_subset_skeletonLT i (index i) ⟨v, h, rfl⟩
  obtain ⟨m, hm, a, u, hu, ha⟩ := CWComplex.mem_skeletonLT_iff.mp hs
  change PLift (m ≤ 1) at a
  have he' : (⟨m, Nat.lt_succ_of_le a.down⟩ : Fin 2) = j :=
    line_same _ j hu hw (ha.trans he)
  have hlt : j.val < i.val := by rw [← he']; exact_mod_cast hm
  exact ⟨hlt.le, fun h ↦ (hlt.ne h).elim⟩

private theorem arc_cont (i : Fin 2) : ContinuousOn (arc i) (closedBall 0 1) :=
  circleHomeomorphEuclSphereOne.symm.continuous.comp_continuousOn
    (continuousOn_projHemi 1 i (by omega))

private theorem line_cont (i : Fin 2) : ContinuousOn (line i) (closedBall 0 1) :=
  (arc_cont i).pow 2

/-! ## Cells of the quotient -/

private def orient (s : Bool) (z : Circle) := if s then -z else z

private theorem orient_cont (s : Bool) : Continuous (orient s) := by
  cases s
  · exact continuous_id
  · exact continuous_id.neg

private theorem orient_sq (s : Bool) (z : Circle) : orient s z ^ 2 = z ^ 2 := by
  cases s
  · rfl
  · exact (square_eq _ _).mpr (.inr rfl)

private theorem orient_same (s t : Bool) {i j : Fin 2} {v : Box i} {w : Box j}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1)
    (he : orient s (arc i v) = orient t (arc j w)) : s = t := by
  have h : line i v = line j w := (orient_sq s _).symm.trans (he ▸ orient_sq t _)
  obtain rfl := line_same i j hv hw h
  obtain rfl := line_inj i hv hw h
  cases s <;> cases t
  · rfl
  · exact (Circle.neg_ne_self _ he.symm).elim
  · exact (Circle.neg_ne_self _ he).elim
  · rfl

private theorem orient_onto (z : Circle) :
    ∃ (i : Fin 2) (s : Bool) (v : Box i), v ∈ ball 0 1 ∧ orient s (arc i v) = z := by
  obtain ⟨i, v, hv, h⟩ := line_onto (z ^ 2)
  rcases (square_eq (arc i v) z).mp h with h | h
  · exact ⟨i, false, v, hv, h⟩
  · exact ⟨i, true, v, hv, (congrArg Neg.neg h).trans (neg_neg z)⟩

private abbrev Index := Fin 2 × Fin 3 × Bool

private abbrev dim (i : Index) := i.1.val + i.2.1.val

private def coords (i : Index) : Box (dim i) ≃ᵢ Box i.1 × Box i.2.1 := bisect i.1 i.2.1

private theorem coord_dist (i : Index) (v : Box (dim i)) :
    dist v 0 = max (dist (coords i v).1 0) (dist (coords i v).2 0) :=
  ((coords i).dist_eq v 0).symm

private theorem interior_coords (i : Index) (v : Box (dim i)) :
    v ∈ ball 0 1 ↔ (coords i v).1 ∈ ball 0 1 ∧ (coords i v).2 ∈ ball 0 1 := by
  simp only [mem_ball, coord_dist i v, max_lt_iff]

private theorem closed_coords (i : Index) (v : Box (dim i)) :
    v ∈ closedBall 0 1 ↔ (coords i v).1 ∈ closedBall 0 1 ∧ (coords i v).2 ∈ closedBall 0 1 := by
  simp only [mem_closedBall, coord_dist i v, max_le_iff]

private def liftCell (i : Index) (v : Box (dim i)) : E :=
  (orient i.2.2 (arc i.1 (coords i v).1), hemi i.2.1 (coords i v).2)

private def param (i : Index) : Box (dim i) → B := q ∘ liftCell i

private theorem param_cont (i : Index) : ContinuousOn (param i) (closedBall 0 1) := by
  have h (j : Fin 3) : ContinuousOn (hemi j) (closedBall 0 1) :=
    continuousOn_projHemi _ _ _
  have hc := (coords i).continuous
  refine continuous_q.comp_continuousOn (ContinuousOn.prodMk ?_ ?_)
  · exact (orient_cont _).comp_continuousOn ((arc_cont i.1).comp hc.fst.continuousOn
      fun v hv ↦ ((closed_coords i v).mp hv).1)
  · exact (h i.2.1).comp hc.snd.continuousOn fun v hv ↦ ((closed_coords i v).mp hv).2

private theorem projections {i j : Index} {v : Box (dim i)} {w : Box (dim j)}
    (he : param i v = param j w) :
    line i.1 (coords i v).1 = line j.1 (coords j w).1 ∧
      plane i.2.1 (coords i v).2 = plane j.2.1 (coords j w).2 := by
  constructor
  · unfold line
    rw [← orient_sq i.2.2, ← orient_sq j.2.2 (arc j.1 _), square_eq]
    exact ((q_eq _ _).mp he).imp (congrArg Prod.fst) (congrArg Prod.fst)
  · apply (RealProjectivePlane.ofSphere_eq_iff _ _).mpr
    exact ((q_eq _ _).mp he).imp (congrArg Prod.snd)
      (fun h ↦ congrArg Subtype.val (congrArg Prod.snd h))

private theorem param_same (i j : Index) (v : Box (dim i)) (w : Box (dim j))
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) : i = j := by
  obtain ⟨a, b⟩ := (interior_coords i v).mp hv
  obtain ⟨a', b'⟩ := (interior_coords j w).mp hw
  obtain ⟨h, k⟩ := projections he
  have l := ((q_eq _ _).mp he).resolve_right fun e ↦ hemi_ne _ _ b b' (congrArg Prod.snd e)
  exact Prod.ext (line_same _ _ a a' h) (Prod.ext (plane_same _ _ b b' k)
    (orient_same _ _ a a' (congrArg Prod.fst l)))

private theorem param_inj (i : Index) : InjOn (param i) (ball 0 1) := by
  intro v hv w hw he
  obtain ⟨a, b⟩ := (interior_coords i v).mp hv
  obtain ⟨a', b'⟩ := (interior_coords i w).mp hw
  obtain ⟨h, k⟩ := projections he
  exact (coords i).injective (Prod.ext (line_inj _ a a' h) (plane_inj _ b b' k))

private theorem param_onto (p : B) : ∃ i v, v ∈ ball 0 1 ∧ param i v = p := by
  obtain ⟨⟨z, x⟩, rfl⟩ := cover.surjective p
  obtain ⟨j, w, hw, hx⟩ := plane_onto (RealProjectivePlane.ofSphere x)
  rcases (RealProjectivePlane.ofSphere_eq_iff (hemi j w) x).mp hx with h | h
  · obtain ⟨i, s, v, hv, hz⟩ := orient_onto z
    refine ⟨(i, j, s), (coords (i, j, s)).symm (v, w), ?_, ?_⟩
    · rw [interior_coords, IsometryEquiv.apply_symm_apply]
      exact ⟨hv, hw⟩
    · simp only [param, Function.comp_apply, liftCell, IsometryEquiv.apply_symm_apply, h, hz]
  · obtain ⟨i, s, v, hv, hz⟩ := orient_onto (-z)
    refine ⟨(i, j, s), (coords (i, j, s)).symm (v, w), ?_, ?_⟩
    · rw [interior_coords, IsometryEquiv.apply_symm_apply]
      exact ⟨hv, hw⟩
    · simp only [param, Function.comp_apply, liftCell, IsometryEquiv.apply_symm_apply, hz]
      exact (q_eq _ _).mpr (.inr (Prod.ext rfl (Subtype.ext h)))

private theorem param_lower (i j : Index) (v : Box (dim i)) (w : Box (dim j))
    (hv : v ∈ sphere 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) : dim j < dim i := by
  obtain ⟨a, b⟩ := (closed_coords i v).mp (sphere_subset_closedBall hv)
  obtain ⟨a', b'⟩ := (interior_coords j w).mp hw
  obtain ⟨h, k⟩ := projections he
  have ha := line_dim _ _ a a' h
  have hb := plane_dim _ _ b b' k
  unfold dim
  by_contra! h
  have he' := (interior_coords i v).mpr ⟨ha.2 (by omega), hb.2 (by omega)⟩
  exact (mem_ball.mp he').ne (mem_sphere.mp hv)

private theorem cells : CWComplexSpace B ∧ EulerCharacteristicZeroSpace B := by
  have := t2
  apply assemble_zero dim param param_cont param_inj param_same param_onto param_lower
  norm_num [Index, dim, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.sum_univ_three,
    Fintype.sum_bool]

/-- The twisted sphere bundle admits a finite CW decomposition. -/
public theorem cw : CWComplexSpace B := cells.1

/-- Its alternating sum of cell counts is zero. -/
public theorem euler : EulerCharacteristicZeroSpace B := cells.2

end TopologyByExample.CWTwisted
