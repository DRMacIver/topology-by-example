/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWDihedralBase
import Mathlib.Topology.CWComplex.Classical.Finite

/-!
# Cells for the projective bundle with interchange monodromy

Use the three standard projective plane cells in each coordinate, lifting the first
characteristic map to the sphere before applying the orbit projection. Each open cell
of the base has a preferred lift, so the last two factors have a well-defined order
there. On the boundary they may interchange, which preserves their total dimension.

The inverse continuity argument is adapted from the suspension cells in `SparseTwin034`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWDihedral

open Set Metric Topology CWManifolds

/-! ## Assembling cells indexed by a finite set -/

private abbrev Box (n : ℕ) := Fin n → ℝ

@[instance_reducible]
private def assemble {X ι : Type} [TopologicalSpace X] [T2Space X] [Finite ι]
    (d : ι → ℕ) (f : (i : ι) → Box (d i) → X)
    (cont : ∀ i, ContinuousOn (f i) (closedBall 0 1))
    (inj : ∀ i, InjOn (f i) (ball 0 1))
    (same : ∀ i j v w, v ∈ ball 0 1 → w ∈ ball 0 1 → f i v = f j w → i = j)
    (onto : ∀ x, ∃ i v, v ∈ ball 0 1 ∧ f i v = x)
    (lower : ∀ i j v w, v ∈ sphere 0 1 → w ∈ ball 0 1 → f i v = f j w → d j < d i) :
    CWComplex (univ : Set X) := by
  let e (i : ι) := (inj i).toPartialEquiv _ _
  have inv (i : ι) : ContinuousOn (e i).symm (e i).target := by
    rw [continuousOn_iff_isClosed]
    intro A hA
    refine ⟨e i '' (closedBall 0 1 ∩ A),
      (((isCompact_closedBall _ _).inter_right hA).image_of_continuousOn
        ((cont i).mono inter_subset_left)).isClosed, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, ht⟩
      exact ⟨⟨_, ⟨ball_subset_closedBall ((e i).map_target ht), hz⟩,
        (e i).right_inv ht⟩, ht⟩
    · rintro ⟨⟨v, ⟨hv, ha⟩, rfl⟩, ht⟩
      have hv' : v ∈ ball 0 1 := by
        rcases (mem_closedBall.mp hv).lt_or_eq with h | h
        · exact h
        obtain ⟨w, hw, he⟩ := (show e i v ∈ f i '' ball 0 1 from ht)
        exact (lt_irrefl _ (lower i i v w h hw he.symm)).elim
      exact ⟨by simpa only [mem_preimage, (e i).left_inv hv'] using ha, ht⟩
  let cell (n : ℕ) := {i // d i = n}
  let chart (n : ℕ) (i : cell n) : PartialEquiv (Box n) X := i.property ▸ e i.val
  refine CWComplex.mkFinite _ cell chart ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · obtain ⟨N, hN⟩ := (finite_range d).bddAbove
    refine Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ ⟨fun i ↦ ?_⟩⟩
    exact Nat.not_le_of_lt hn (i.property ▸ hN (mem_range_self i.val))
  · intro n
    exact inferInstanceAs (Finite {i // d i = n})
  · rintro _ ⟨i, rfl⟩
    rfl
  · rintro _ ⟨i, rfl⟩
    exact cont i
  · rintro _ ⟨i, rfl⟩
    exact inv i
  · rintro ⟨_, i, rfl⟩ _ ⟨_, j, rfl⟩ _ h
    apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    obtain rfl := same i j v w hv hw he.symm
    exact h rfl
  · rintro _ ⟨i, rfl⟩ v hv
    obtain ⟨j, w, hw, he⟩ := onto (f i v)
    exact mem_iUnion₂.mpr ⟨d j, lower i j v w hv hw he.symm,
      mem_iUnion.mpr ⟨⟨j, rfl⟩, w, ball_subset_closedBall hw, he⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, v, hv, he⟩ := onto x
    exact mem_iUnion₂.mpr ⟨d i, ⟨i, rfl⟩, v, ball_subset_closedBall hv, he⟩

/-! ## Lifted projective cells -/

open RealProjectivePlane RelCWComplex

local instance : T2Space R := RealProjectivePlane.t2Space

private def hemi (i : Fin 3) : Box i → S := projHemi 2 i (by omega)

private def plane (i : Fin 3) : Box i → R := ofSphere ∘ hemi i

local instance projective : CWComplex (univ : Set R) :=
  cwComplexOfAntipodalQuotient (n := 2) ofSphere continuous_ofSphere surjective_ofSphere
    ofSphere_eq_iff

private def index (i : Fin 3) : cell (univ : Set R) i := PLift.up (show i.val ≤ 2 by omega)

private theorem plane_inj (i : Fin 3) : InjOn (plane i) (ball 0 1) :=
  (RelCWComplex.map i (index i)).injOn

private theorem plane_same (i j : Fin 3) {v : Box i} {w : Box j}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : plane i v = plane j w) : i = j := by
  have h : (⟨i.val, index i⟩ : Σ n, cell (univ : Set R) n) = ⟨j.val, index j⟩ :=
    eq_of_not_disjoint_openCell (not_disjoint_iff.mpr
      ⟨plane j w, ⟨v, hv, he⟩, ⟨w, hw, rfl⟩⟩)
  exact Fin.ext (congrArg Sigma.fst h)

private theorem plane_onto (p : R) : ∃ (i : Fin 3) (v : Box i), v ∈ ball 0 1 ∧ plane i v = p := by
  obtain ⟨n, i, v, hv, he⟩ := mem_iUnion₂.mp
    (show p ∈ ⋃ n, ⋃ i : cell (univ : Set R) n, openCell n i by
      rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
  change PLift (n ≤ 2) at i
  exact ⟨⟨n, Nat.lt_succ_of_le i.down⟩, v, hv, he⟩

private theorem plane_dim (i j : Fin 3) {v : Box i} {w : Box j}
    (hv : v ∈ closedBall 0 1) (hw : w ∈ ball 0 1) (he : plane i v = plane j w) :
    j.val ≤ i.val ∧ (j.val = i.val → v ∈ ball 0 1) := by
  rcases (mem_closedBall.mp hv).lt_or_eq with h | h
  · exact ⟨(congrArg Fin.val (plane_same i j h hw he)).symm.le, fun _ ↦ h⟩
  have hs := cellFrontier_subset_skeletonLT i (index i) ⟨v, h, rfl⟩
  obtain ⟨m, hm, a, u, hu, ha⟩ := CWComplex.mem_skeletonLT_iff.mp hs
  change PLift (m ≤ 2) at a
  have he' : (⟨m, Nat.lt_succ_of_le a.down⟩ : Fin 3) = j :=
    plane_same _ j hu hw (ha.trans he)
  have hlt : j.val < i.val := by rw [← he']; exact_mod_cast hm
  exact ⟨hlt.le, fun h ↦ (hlt.ne h).elim⟩

private theorem hemi_ne (i j : Fin 3) {v : Box i} {w : Box j}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) : hemi i v ≠ antipode (hemi j w) := by
  intro h
  have he : plane i v = plane j w :=
    (ofSphere_eq_iff _ _).mpr (.inr (congrArg Subtype.val h))
  obtain rfl := plane_same i j hv hw he
  obtain rfl := plane_inj i hv hw he
  exact antipode_ne _ h.symm

/-! ## Product coordinates and the characteristic maps -/

private abbrev Triple := Fin 3 × Fin 3 × Fin 3

private abbrev dim (i : Triple) : ℕ := i.1.val + (i.2.1.val + i.2.2.val)

private def bisect (m n : ℕ) : Box (m + n) ≃ᵢ Box m × Box n := (Fin.appendIsometry m n).symm

private def coords (i : Triple) : Box (dim i) ≃ₜ Box i.1 × Box i.2.1 × Box i.2.2 :=
  (bisect i.1 (i.2.1.val + i.2.2.val)).toHomeomorph.trans
    ((Homeomorph.refl _).prodCongr (bisect i.2.1 i.2.2).toHomeomorph)

private theorem coord_dist (i : Triple) (v : Box (dim i)) :
    dist v 0 = max (dist (coords i v).1 0)
      (max (dist (coords i v).2.1 0) (dist (coords i v).2.2 0)) := by
  rw [← (bisect i.1 (i.2.1.val + i.2.2.val)).dist_eq v 0, Prod.dist_eq,
    ← (bisect i.2.1 i.2.2).dist_eq]
  rfl

private theorem interior_coords (i : Triple) (v : Box (dim i)) :
    v ∈ ball 0 1 ↔ (coords i v).1 ∈ ball 0 1 ∧ (coords i v).2.1 ∈ ball 0 1 ∧
      (coords i v).2.2 ∈ ball 0 1 := by
  simp only [mem_ball, coord_dist i v, max_lt_iff]

private theorem closed_coords (i : Triple) (v : Box (dim i)) :
    v ∈ closedBall 0 1 ↔ (coords i v).1 ∈ closedBall 0 1 ∧ (coords i v).2.1 ∈ closedBall 0 1 ∧
      (coords i v).2.2 ∈ closedBall 0 1 := by
  simp only [mem_closedBall, coord_dist i v, max_le_iff]

private def liftCell (i : Triple) (v : Box (dim i)) : E :=
  (hemi i.1 (coords i v).1, plane i.2.1 (coords i v).2.1, plane i.2.2 (coords i v).2.2)

private def param (i : Triple) : Box (dim i) → B := q ∘ liftCell i

private theorem param_cont (i : Triple) : ContinuousOn (param i) (closedBall 0 1) := by
  have h (j : Fin 3) : ContinuousOn (hemi j) (closedBall 0 1) :=
    continuousOn_projHemi _ _ _
  have hp (j : Fin 3) : ContinuousOn (plane j) (closedBall 0 1) :=
    continuous_ofSphere.comp_continuousOn (h j)
  have hc := (coords i).continuous
  refine continuous_q.comp_continuousOn (ContinuousOn.prodMk ?_ (ContinuousOn.prodMk ?_ ?_))
  · exact (h i.1).comp hc.fst.continuousOn fun v hv ↦ ((closed_coords i v).mp hv).1
  · exact (hp i.2.1).comp hc.snd.fst.continuousOn fun v hv ↦ ((closed_coords i v).mp hv).2.1
  · exact (hp i.2.2).comp hc.snd.snd.continuousOn fun v hv ↦ ((closed_coords i v).mp hv).2.2

private theorem lift_eq {i j : Triple} {v : Box (dim i)} {w : Box (dim j)}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) :
    liftCell i v = liftCell j w := by
  refine ((q_eq _ _).mp he).resolve_right fun h ↦ ?_
  exact hemi_ne i.1 j.1 ((interior_coords i v).mp hv).1
    ((interior_coords j w).mp hw).1 (congrArg Prod.fst h)

private theorem param_same (i j : Triple) (v : Box (dim i)) (w : Box (dim j))
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) : i = j := by
  have h := lift_eq hv hw he
  obtain ⟨a, b, c⟩ := (interior_coords i v).mp hv
  obtain ⟨a', b', c'⟩ := (interior_coords j w).mp hw
  exact Prod.ext (plane_same _ _ a a' (congrArg ofSphere (congrArg Prod.fst h)))
    (Prod.ext (plane_same _ _ b b' (congrArg (·.2.1) h))
      (plane_same _ _ c c' (congrArg (·.2.2) h)))

private theorem param_inj (i : Triple) : InjOn (param i) (ball 0 1) := by
  intro v hv w hw he
  have h := lift_eq hv hw he
  obtain ⟨a, b, c⟩ := (interior_coords i v).mp hv
  obtain ⟨a', b', c'⟩ := (interior_coords i w).mp hw
  apply (coords i).injective
  exact Prod.ext (plane_inj _ a a' (congrArg ofSphere (congrArg Prod.fst h)))
    (Prod.ext (plane_inj _ b b' (congrArg (·.2.1) h))
      (plane_inj _ c c' (congrArg (·.2.2) h)))

private theorem param_onto (p : B) : ∃ i v, v ∈ ball 0 1 ∧ param i v = p := by
  obtain ⟨⟨s, x, y⟩, rfl⟩ := cover.surjective p
  obtain ⟨i, u, hu, hs⟩ := plane_onto (ofSphere s)
  obtain ⟨j, v, hv, rfl⟩ := plane_onto x
  obtain ⟨k, w, hw, rfl⟩ := plane_onto y
  rcases (ofSphere_eq_iff (hemi i u) s).mp hs with h | h
  · refine ⟨(i, j, k), (coords (i, j, k)).symm (u, v, w), ?_, ?_⟩
    · rw [interior_coords, Homeomorph.apply_symm_apply]
      exact ⟨hu, hv, hw⟩
    · simp only [param, Function.comp_apply, liftCell, Homeomorph.apply_symm_apply, h]
  · refine ⟨(i, k, j), (coords (i, k, j)).symm (u, w, v), ?_, ?_⟩
    · rw [interior_coords, Homeomorph.apply_symm_apply]
      exact ⟨hu, hw, hv⟩
    · simp only [param, Function.comp_apply, liftCell, Homeomorph.apply_symm_apply]
      exact (q_eq _ _).mpr (.inr (Prod.ext (Subtype.ext h) rfl))

private theorem param_lower (i j : Triple) (v : Box (dim i)) (w : Box (dim j))
    (hv : v ∈ sphere 0 1) (hw : w ∈ ball 0 1) (he : param i v = param j w) : dim j < dim i := by
  obtain ⟨a, b, c⟩ := (closed_coords i v).mp (sphere_subset_closedBall hv)
  obtain ⟨a', b', c'⟩ := (interior_coords j w).mp hw
  have out : v ∉ ball 0 1 := fun h ↦ (mem_ball.mp h).ne (mem_sphere.mp hv)
  unfold dim
  by_contra! h
  apply out
  rw [interior_coords]
  rcases (q_eq _ _).mp he with e | e
  · have ha := plane_dim _ _ a a' (congrArg ofSphere (congrArg Prod.fst e))
    have hb := plane_dim _ _ b b' (congrArg (·.2.1) e)
    have hc := plane_dim _ _ c c' (congrArg (·.2.2) e)
    exact ⟨ha.2 (by omega), hb.2 (by omega), hc.2 (by omega)⟩
  · have ha := plane_dim _ _ a a'
      ((ofSphere_eq_iff _ _).mpr (.inr (congrArg Subtype.val (congrArg Prod.fst e))))
    have hb := plane_dim _ _ b c' (congrArg (·.2.1) e)
    have hc := plane_dim _ _ c b' (congrArg (·.2.2) e)
    exact ⟨ha.2 (by omega), hb.2 (by omega), hc.2 (by omega)⟩

/-- The quotient admits a CW structure with one cell for each triple of projective cells. -/
public theorem cw : CWComplexSpace B := by
  have := t2
  exact ⟨inferInstance, ⟨assemble dim param param_cont param_inj param_same param_onto param_lower⟩⟩

end TopologyByExample.CWDihedral
