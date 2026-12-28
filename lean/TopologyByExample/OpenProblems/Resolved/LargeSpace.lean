/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargePoly
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.UrysohnsLemma

/-!
# The compact space of a ladder family

The space of a ladder family is the closure of the image of the cube in the product of real lines
under the map given by the members of the family. It is a compact Hausdorff space, the members of
the family are the restrictions of continuous functions, and the polynomials in these are dense in
the space of all continuous functions. Two sets of points of the cube which are near to each other
have closures with a common point. The space is connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω : Type} (g : Ω → (Ω → I) → ℝ)

/-- The compact space of the family: the closure of the image of the cube. -/
abbrev Spc : Type := closure (range fun (x : Ω → I) (i : Ω × Bool) => Fam g i x)

/-- The point of the space given by a point of the cube. -/
def pt (x : Ω → I) : Spc g := ⟨fun i => Fam g i x, subset_closure ⟨x, rfl⟩⟩

/-- The coordinate functions on the space. -/
def coord (i : Ω × Bool) : C(Spc g, ℝ) :=
  ⟨fun z => z.val i, (continuous_apply i).comp continuous_subtypeVal⟩

/-- A polynomial in the coordinate functions. -/
noncomputable def poly (p : MvPolynomial (Ω × Bool) ℝ) : C(Spc g, ℝ) :=
  MvPolynomial.aeval (coord g) p

variable {g}

theorem denseRange_pt : DenseRange (pt g) := by
  intro z
  rw [closure_subtype]
  have h : Subtype.val '' range (pt g) = range fun (x : Ω → I) (i : Ω × Bool) => Fam g i x := by
    rw [← range_comp]
    rfl
  rw [h]
  exact z.property

theorem poly_pt (p : MvPolynomial (Ω × Bool) ℝ) (x : Ω → I) : poly g p (pt g x) = val g p x := by
  unfold poly val
  induction p using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, ContinuousMap.mul_apply, hp, MvPolynomial.aeval_X, MvPolynomial.eval_X]
    rfl

theorem compactSpace_spc (hg : ∀ i x, Fam g i x ∈ Icc (0 : ℝ) 1) : CompactSpace (Spc g) := by
  refine isCompact_iff_compactSpace.mp ?_
  have h : IsCompact (univ.pi fun _ : Ω × Bool => Icc (0 : ℝ) 1) :=
    isCompact_univ_pi fun _ => isCompact_Icc
  refine h.of_isClosed_subset isClosed_closure (closure_minimal ?_ h.isClosed)
  rintro _ ⟨x, rfl⟩ i _
  exact hg i x

theorem dense_poly [CompactSpace (Spc g)] : Dense (range (poly g)) := by
  have h : (MvPolynomial.aeval (R := ℝ) (coord g)).range.topologicalClosure = ⊤ := by
    refine ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints _ ?_
    intro z w hzw
    obtain ⟨i, hi⟩ : ∃ i, z.val i ≠ w.val i := by
      by_contra h
      push Not at h
      exact hzw (Subtype.ext (funext h))
    exact ⟨_, ⟨coord g i, ⟨MvPolynomial.X i, MvPolynomial.aeval_X _ i⟩, rfl⟩, hi⟩
  intro f
  have h1 : f ∈ (MvPolynomial.aeval (R := ℝ) (coord g)).range.topologicalClosure := h ▸ trivial
  exact h1

theorem exists_poly_near [CompactSpace (Spc g)] (f : C(Spc g, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ p, ∀ z, |poly g p z - f z| < ε := by
  obtain ⟨_, ⟨p, rfl⟩, hp⟩ := dense_poly.exists_dist_lt f hε
  refine ⟨p, fun z => ?_⟩
  rw [← Real.dist_eq, dist_comm]
  exact (ContinuousMap.dist_apply_le_dist z).trans_lt hp

/-- The sets on which a polynomial is positive form a base. -/
theorem exists_poly_pos [CompactSpace (Spc g)] {U : Set (Spc g)} (hU : IsOpen U) {z : Spc g}
    (hz : z ∈ U) : ∃ q, 0 < poly g q z ∧ ∀ w, 0 < poly g q w → w ∈ U := by
  obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl
    (isClosed_singleton (x := z)) (disjoint_singleton_right.mpr fun h => h hz)
  obtain ⟨p, hp⟩ := exists_poly_near f (ε := 1 / 4) (by norm_num)
  have hq (w : Spc g) : poly g (p - MvPolynomial.C (1 / 2)) w = poly g p w - 1 / 2 := by
    unfold poly
    rw [map_sub, ContinuousMap.sub_apply, MvPolynomial.aeval_C]
    rfl
  refine ⟨p - MvPolynomial.C (1 / 2), ?_, fun w hw => ?_⟩
  · have h2 := abs_lt.mp (hp z)
    rw [h1 rfl, Pi.one_apply] at h2
    rw [hq]
    linarith [h2.1]
  · by_contra hwU
    have h2 := abs_lt.mp (hp w)
    rw [h0 hwU, Pi.zero_apply] at h2
    rw [hq] at hw
    linarith [h2.2]

/-- The closures of two sets of points of the cube which are near to each other meet. -/
theorem Near.closure_inter [CompactSpace (Spc g)] {P Q : Set (Ω → I)} (h : Near g univ P Q) :
    (closure (pt g '' P) ∩ closure (pt g '' Q)).Nonempty := by
  classical
  choose x hx y hy hxy using fun i : Finset (Ω × Bool) × ℕ =>
    h i.1 (fun _ _ => mem_univ _) (1 / ((i.2 : ℝ) + 1)) Nat.one_div_pos_of_nat
  let u : Ultrafilter (Finset (Ω × Bool) × ℕ) := Ultrafilter.of atTop
  have hu : (u : Filter (Finset (Ω × Bool) × ℕ)) ≤ atTop := Ultrafilter.of_le _
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (u.map fun i => pt g (x i)) (by simp)
  obtain ⟨w, -, hw⟩ := isCompact_univ.ultrafilter_le_nhds (u.map fun i => pt g (y i)) (by simp)
  have hz' : Tendsto (fun i => pt g (x i)) u (𝓝 z) := hz
  have hw' : Tendsto (fun i => pt g (y i)) u (𝓝 w) := hw
  have hzw : z = w := by
    refine Subtype.ext (funext fun j => ?_)
    have h1 : Tendsto (fun i => coord g j (pt g (x i)) - coord g j (pt g (y i))) u
        (𝓝 (coord g j z - coord g j w)) :=
      (((coord g j).continuous.tendsto z).comp hz').sub
        (((coord g j).continuous.tendsto w).comp hw')
    have hsnd : Tendsto (Prod.snd : Finset (Ω × Bool) × ℕ → ℕ) atTop atTop := by
      rw [← prod_atTop_atTop_eq]
      exact tendsto_snd
    have h2 : Tendsto (fun i : Finset (Ω × Bool) × ℕ => 1 / ((i.2 : ℝ) + 1)) u (𝓝 0) :=
      (tendsto_one_div_add_atTop_nhds_zero_nat.comp hsnd).mono_left hu
    have h3 : Tendsto (fun i => coord g j (pt g (x i)) - coord g j (pt g (y i))) u (𝓝 0) := by
      refine squeeze_zero_norm' ?_ h2
      filter_upwards [hu (mem_atTop (({j}, 0) : Finset (Ω × Bool) × ℕ))] with i hi
      exact (hxy i j (hi.1 (Finset.mem_singleton_self j))).le
    exact sub_eq_zero.mp (tendsto_nhds_unique h1 h3)
  exact ⟨z, mem_closure_of_tendsto hz' (.of_forall fun i => ⟨x i, hx i, rfl⟩),
    hzw ▸ mem_closure_of_tendsto hw' (.of_forall fun i => ⟨y i, hy i, rfl⟩)⟩

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
