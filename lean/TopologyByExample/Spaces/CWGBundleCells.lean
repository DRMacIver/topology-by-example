/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGBundleLift
import all TopologyByExample.Spaces.CWDihedralCells

/-!
# Lifting finite decompositions of the fibre to a sphere bundle

For each fibre cell take a copy over the collapsed point of the base sphere
and a second cell given by multiplying the lifted characteristic map by
the characteristic map of the fibre cell. The only extra attachment condition
concerns points over the boundary of the base cube. It is automatic when all
fibre cells have dimension less than that of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWGBundle

open Set Metric Topology Function CWManifolds

private structure Cells (X ι : Type) [TopologicalSpace X] where
  dim : ι → ℕ
  chart : (i : ι) → Box (dim i) → X
  cont : ∀ i, ContinuousOn (chart i) (closedBall 0 1)
  inj : ∀ i, InjOn (chart i) (ball 0 1)
  same : ∀ i j x y, x ∈ ball 0 1 → y ∈ ball 0 1 → chart i x = chart j y → i = j
  onto : ∀ z, ∃ i x, x ∈ ball 0 1 ∧ chart i x = z
  lower : ∀ i j x y, x ∈ sphere 0 1 → y ∈ ball 0 1 → chart i x = chart j y → dim j < dim i

variable {ι X : Type} [TopologicalSpace X]

@[instance_reducible]
private def Cells.cw [T2Space X] [Finite ι] (c : Cells X ι) : CWComplex (univ : Set X) :=
  CWDihedral.assemble c.dim c.chart c.cont c.inj c.same c.onto c.lower

private abbrev threeDim : Bool → ℕ
  | false => 0
  | true => 3

private def threeChart (e : X ≃ₜ EuclSphere 3) :
    (i : Bool) → Box (threeDim i) → X
  | false => fun _ ↦ e.symm (euclSphereSouthPole 3)
  | true => e.symm ∘ euclSphereCellMap 3

private def threeCells (e : X ≃ₜ EuclSphere 3) : Cells X Bool := by
  have hi : MapsTo (euclSphereCellMap 3) (ball 0 1) {euclSphereSouthPole 3}ᶜ :=
    (euclSphereCellPartialEquiv 3).mapsTo
  refine ⟨threeDim, threeChart e, ?_, ?_, ?_, ?_, ?_⟩
  · rintro (_ | _)
    · exact continuousOn_const
    · exact e.symm.continuous.comp_continuousOn (continuousOn_euclSphereCellMap 3)
  · rintro (_ | _) x hx y hy he
    · exact Subsingleton.elim _ _
    · exact (euclSphereCellPartialEquiv 3).injOn hx hy (e.symm.injective he)
  · rintro (_ | _) (_ | _) x y hx hy he
    · rfl
    · exact (hi hy (e.symm.injective he.symm)).elim
    · exact (hi hx (e.symm.injective he)).elim
    · rfl
  · intro z
    by_cases h : e z = euclSphereSouthPole 3
    · exact ⟨false, 0, mem_ball_self zero_lt_one, e.symm_apply_eq.mpr h.symm⟩
    · obtain ⟨x, hx, he⟩ := (euclSphereCellPartialEquiv 3).surjOn h
      exact ⟨true, x, hx, e.symm_apply_eq.mpr he⟩
  · rintro (_ | _) j x y hx hy he
    · rw [Subsingleton.elim x 0, mem_sphere, dist_self] at hx
      exact (zero_ne_one hx).elim
    · cases j with
      | false => exact Nat.zero_lt_succ _
      | true =>
        exact (hi hy ((e.symm.injective he.symm).trans
          (euclSphereCellMap_eq_southPole_of_mem_sphere hx))).elim

namespace Data

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E) {n : ℕ}

private def anchor : G := d.south (-d.pole)

private theorem proj_anchor : d.proj d.anchor = -d.pole := d.south_spec _ d.neg_pole_ne

private theorem fibre {g x : G} (h : d.proj g = d.proj x) : ∃ y : d.H, x * y.val = g :=
  ⟨⟨x⁻¹ * g, by rw [MulAction.mem_stabilizer_iff, mul_smul, inv_smul_eq_iff]; exact h⟩,
    mul_inv_cancel_left _ _⟩

namespace Lift

variable {d} (l : d.Lift n) (c : Cells (↥d.H) ι)

private def size (c : Cells (↥d.H) ι) (n : ℕ) : Bool × ι → ℕ
  | (false, i) => c.dim i
  | (true, i) => n + c.dim i

private def pair (c : Cells (↥d.H) ι) (n : ℕ) (i : ι) :
    Box (n + c.dim i) ≃ᵢ Box n × Box (c.dim i) := (Fin.appendIsometry n _).symm

private theorem pair_ball (i : ι) (x : Box (n + c.dim i)) :
    x ∈ ball 0 1 ↔ (pair c n i x).1 ∈ ball 0 1 ∧ (pair c n i x).2 ∈ ball 0 1 := by
  rw [mem_ball, ← (pair c n i).dist_eq, Prod.dist_eq, max_lt_iff]
  rfl

private theorem pair_closed (i : ι) (x : Box (n + c.dim i)) :
    x ∈ closedBall 0 1 ↔ (pair c n i x).1 ∈ closedBall 0 1 ∧
      (pair c n i x).2 ∈ closedBall 0 1 := by
  rw [mem_closedBall, ← (pair c n i).dist_eq, Prod.dist_eq, max_le_iff]
  rfl

private def param : (k : Bool × ι) → Box (size c n k) → G
  | (false, i) => fun x ↦ d.anchor * (c.chart i x).val
  | (true, i) => fun x ↦ l.map (pair c n i x).1 * (c.chart i (pair c n i x).2).val

private theorem param_cont [IsTopologicalGroup G] (k : Bool × ι) :
    ContinuousOn (l.param c k) (closedBall 0 1) := by
  rcases k with ⟨_ | _, i⟩
  · exact continuousOn_const.mul (continuous_subtypeVal.comp_continuousOn (c.cont i))
  · have h := (pair c n i).continuous
    exact (l.cont.comp h.fst.continuousOn (fun x hx ↦ ((pair_closed c i x).mp hx).1)).mul
      (continuous_subtypeVal.comp_continuousOn
        ((c.cont i).comp h.snd.continuousOn fun x hx ↦ ((pair_closed c i x).mp hx).2))

private theorem upper_ne_lower {x : Box n} (hx : x ∈ ball 0 1) (u y : d.H) :
    l.map x * u.val ≠ d.anchor * y.val := by
  intro h
  have he := congrArg d.proj h
  rw [d.proj_mul, d.proj_mul, d.proj_anchor] at he
  exact l.interior.mapsTo hx he

private theorem upper_eq {x y : Box n} (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1)
    {u w : d.H} (h : l.map x * u.val = l.map y * w.val) : x = y ∧ u = w := by
  have he := congrArg d.proj h
  rw [d.proj_mul, d.proj_mul] at he
  obtain rfl := l.interior.injOn hx hy he
  exact ⟨rfl, Subtype.ext (mul_left_cancel h)⟩

private theorem param_inj (k : Bool × ι) : InjOn (l.param c k) (ball 0 1) := by
  rintro x hx y hy h
  rcases k with ⟨_ | _, i⟩
  · exact c.inj i hx hy (Subtype.ext (mul_left_cancel h))
  · obtain ⟨a, b⟩ := (pair_ball c i x).mp hx
    obtain ⟨a', b'⟩ := (pair_ball c i y).mp hy
    obtain ⟨hu, hv⟩ := l.upper_eq a a' h
    exact (pair c n i).injective (Prod.ext hu (c.inj _ b b' hv))

private theorem param_same (k j : Bool × ι) (x : Box (size c n k)) (y : Box (size c n j))
    (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) (h : l.param c k x = l.param c j y) : k = j := by
  rcases k with ⟨_ | _, i⟩ <;> rcases j with ⟨_ | _, j⟩
  · exact Prod.ext rfl (c.same i j x y hx hy (Subtype.ext (mul_left_cancel h)))
  · exact (l.upper_ne_lower ((pair_ball c j y).mp hy).1 _ _ h.symm).elim
  · exact (l.upper_ne_lower ((pair_ball c i x).mp hx).1 _ _ h).elim
  · obtain ⟨a, b⟩ := (pair_ball c i x).mp hx
    obtain ⟨a', b'⟩ := (pair_ball c j y).mp hy
    exact Prod.ext rfl (c.same _ _ _ _ b b' (l.upper_eq a a' h).2)

private theorem param_onto (g : G) : ∃ k x, x ∈ ball 0 1 ∧ l.param c k x = g := by
  by_cases h : d.proj g = -d.pole
  · obtain ⟨u, hu⟩ := d.fibre (h.trans d.proj_anchor.symm)
    obtain ⟨i, x, hx, rfl⟩ := c.onto u
    exact ⟨(false, i), x, hx, hu⟩
  · obtain ⟨x, hx, he⟩ := l.interior.surjOn h
    obtain ⟨u, hu⟩ := d.fibre he.symm
    obtain ⟨i, y, hy, rfl⟩ := c.onto u
    refine ⟨(true, i), (pair c n i).symm (x, y), ?_, ?_⟩
    · exact (pair_ball c i _).mpr (by rw [IsometryEquiv.apply_symm_apply]; exact ⟨hx, hy⟩)
    · simpa only [param, IsometryEquiv.apply_symm_apply] using hu

/-! The base boundary is the only place where the lift, and hence the
attaching map, needs to be chosen carefully. -/

private def Attaches : Prop :=
  ∀ i (x : Box n), x ∈ sphere 0 1 → ∀ z ∈ closedBall 0 1,
    ∀ j w, w ∈ ball 0 1 → l.map x * (c.chart i z).val = d.anchor * (c.chart j w).val →
      c.dim j < n + c.dim i

private theorem param_lower (ok : l.Attaches c) (k j : Bool × ι)
    (x : Box (size c n k)) (y : Box (size c n j))
    (hx : x ∈ sphere 0 1) (hy : y ∈ ball 0 1) (h : l.param c k x = l.param c j y) :
    size c n j < size c n k := by
  rcases k with ⟨_ | _, i⟩
  · rcases j with ⟨_ | _, j⟩
    · exact c.lower i j x y hx hy (Subtype.ext (mul_left_cancel h))
    · exact (l.upper_ne_lower ((pair_ball c j y).mp hy).1 _ _ h.symm).elim
  obtain ⟨a, b⟩ := (pair_closed c i x).mp (sphere_subset_closedBall hx)
  rcases (mem_closedBall.mp a).lt_or_eq with ha | ha
  · have hb : (pair c n i x).2 ∈ sphere 0 1 := by
      rcases (mem_closedBall.mp b).lt_or_eq with hb | hb
      · have hg := (pair_ball c i x).mpr ⟨ha, hb⟩
        exact ((mem_ball.mp hg).ne (mem_sphere.mp hx)).elim
      · exact hb
    rcases j with ⟨_ | _, j⟩
    · exact (l.upper_ne_lower ha _ _ h).elim
    · obtain ⟨a', b'⟩ := (pair_ball c j y).mp hy
      exact Nat.add_lt_add_left (c.lower i j _ _ hb b' (l.upper_eq ha a' h).2) _
  · rcases j with ⟨_ | _, j⟩
    · exact ok i _ ha _ b j y hy h
    · have he := congrArg d.proj h
      simp only [param, d.proj_mul, l.boundary _ ha] at he
      exact (l.interior.mapsTo ((pair_ball c j y).mp hy).1 he.symm).elim

private def cells [IsTopologicalGroup G] (ok : l.Attaches c) : Cells G (Bool × ι) :=
  ⟨size c n, l.param c, l.param_cont c, l.param_inj c, l.param_same c,
    l.param_onto c, l.param_lower c ok⟩

end Lift

variable [IsTopologicalGroup G] [ContinuousSMul G (S E)] [FiniteDimensional ℝ E]

private def fiveCells (h : Module.finrank ℝ E = 5 + 1) (e : d.H ≃ₜ EuclSphere 3) :
    Cells G (Bool × Bool) :=
  (d.lift_exists h).some.cells (threeCells e) (by
    intro i _ _ _ _ j _ _ _
    change threeDim j < 5 + threeDim i
    cases i <;> cases j <;> decide)

/-- An orbit bundle over the five-sphere with fibre a three-sphere has
a CW decomposition in dimensions zero, three, five and eight. -/
public theorem cw_five [T2Space G] (h : Module.finrank ℝ E = 5 + 1)
    (e : d.H ≃ₜ EuclSphere 3) : CWComplexSpace G :=
  ⟨inferInstance, ⟨(d.fiveCells h e).cw⟩⟩

end Data
end TopologyByExample.CWGBundle
