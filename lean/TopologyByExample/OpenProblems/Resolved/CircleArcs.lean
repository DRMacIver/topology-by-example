/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Arcs in products with the plane

Let `V` be a convex open set in the complex plane and `O` a path connected subset of a T₁ space.
Then the product of `V` and `O` is arc connected. If two points have different first coordinates,
follow a segment in `V` and a path in `O`. Otherwise follow a small circle in `V`, and stay at
either end of the path in `O` during the first and the last quarter of the time.

So the product of the plane with a T₁ space is arc connected if the space is path connected, and it
is locally arc connected if every point of the space has arbitrarily small path connected open
neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CircleArcs

variable {Y : Type*} [TopologicalSpace Y]

private noncomputable def loop (z : ℂ) (r : ℝ) (u : I) : ℂ :=
  z + r * (Complex.exp ((2 * Real.pi * (u : ℝ) : ℝ) * Complex.I) - 1)

private theorem continuous_loop (z : ℂ) (r : ℝ) : Continuous (loop z r) := by
  unfold loop
  fun_prop

private theorem loop_re (z : ℂ) (r : ℝ) (u : I) :
    (loop z r u - z).re + r = r * Real.cos (2 * Real.pi * u) := by
  simp only [loop, add_sub_cancel_left, Complex.re_ofReal_mul, Complex.sub_re,
    Complex.exp_ofReal_mul_I_re, Complex.one_re]
  ring

private theorem dist_loop (z : ℂ) {r : ℝ} (hr : 0 < r) (u : I) : dist (loop z r u) z ≤ 2 * r := by
  rw [dist_eq_norm, loop, add_sub_cancel_left, norm_mul, Complex.norm_real,
    Real.norm_of_nonneg hr.le]
  have := norm_sub_le (Complex.exp ((2 * Real.pi * (u : ℝ) : ℝ) * Complex.I)) 1
  rw [Complex.norm_exp_ofReal_mul_I, norm_one] at this
  nlinarith

private theorem loop_zero (z : ℂ) (r : ℝ) : loop z r 0 = z := by simp [loop]

private theorem loop_one (z : ℂ) (r : ℝ) : loop z r 1 = z := by
  simp [loop, Complex.exp_two_pi_mul_I]

private theorem loop_inj (z : ℂ) {r : ℝ} (hr : 0 < r) {u v : I} (h : loop z r u = loop z r v) :
    u = v ∨ u = 0 ∧ v = 1 ∨ u = 1 ∧ v = 0 := by
  have h₁ : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hr.ne'
  have h₂ := sub_left_injective (mul_left_cancel₀ h₁ (add_left_cancel h))
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1 h₂
  have h₃ : (2 * Real.pi * (u : ℝ) : ℝ) = 2 * Real.pi * v + n * (2 * Real.pi) := by
    have := congrArg Complex.im hn
    simpa using this
  have h₄ : (u : ℝ) = v + n := by
    have := Real.pi_pos
    field_simp at h₃
    linarith
  have hu := u.property
  have hv := v.property
  have h₅ : n < 2 := by
    have : (n : ℝ) < 2 := by linarith [hu.2, hv.1]
    exact_mod_cast this
  have h₆ : -2 < n := by
    have : (-2 : ℝ) < n := by linarith [hu.1, hv.2]
    exact_mod_cast this
  obtain rfl | rfl | rfl : n = -1 ∨ n = 0 ∨ n = 1 := by lia
  · refine .inr (.inl ⟨Subtype.ext ?_, Subtype.ext ?_⟩) <;> push_cast at h₄ ⊢ <;>
      linarith [hu.1, hv.2]
  · exact .inl (Subtype.ext (by simpa using h₄))
  · refine .inr (.inr ⟨Subtype.ext ?_, Subtype.ext ?_⟩) <;> push_cast at h₄ ⊢ <;>
      linarith [hu.2, hv.1]

/-- The product of a convex open set in the plane and a path connected subset of a T₁ space is arc
connected. -/
theorem arcConnectedSpace_prod [T1Space Y] {V : Set ℂ} (hV : IsOpen V) (hVc : Convex ℝ V)
    {O : Set Y} (hO : IsPathConnected O) : ArcConnectedSpace ↥(V ×ˢ O) := by
  refine ⟨fun ⟨⟨z, y⟩, hz, hy⟩ ⟨⟨z', y'⟩, hz', hy'⟩ hne ↦ ?_⟩
  have hj := hO.joinedIn y hy y' hy'
  let p := hj.somePath
  have hp : ∀ t, p t ∈ O := hj.somePath_mem
  by_cases hzz : z = z'
  · subst hzz
    have hyy : y ≠ y' := fun h ↦ hne (by subst h; rfl)
    obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV z hz
    let r := ε / 4
    have hr : 0 < r := by positivity
    have hl (u : I) : loop z r u ∈ V := hεV <| by
      have := dist_loop z hr u
      rw [Metric.mem_ball]
      exact this.trans_lt (by simp only [r]; linarith)
    let q (u : I) : Y := p.extend (2 * u - 1 / 2)
    have hq : Continuous q := p.continuous_extend.comp (by fun_prop)
    have hqO (u : I) : q u ∈ O := hp _
    have hq0 (u : I) (hu : (u : ℝ) ≤ 1 / 4) : q u = y := p.extend_of_le_zero (by linarith)
    have hq1 (u : I) (hu : 3 / 4 ≤ (u : ℝ)) : q u = y' := p.extend_of_one_le (by linarith)
    let f (u : I) : ↥(V ×ˢ O) := ⟨(loop z r u, q u), hl u, hqO u⟩
    have hf : Continuous f := ((continuous_loop z r).prodMk hq).subtype_mk _
    have hf0 : f 0 = ⟨(z, y), hz, hy⟩ :=
      Subtype.ext (Prod.ext (loop_zero z r) (hq0 0 (by norm_num)))
    have hf1 : f 1 = ⟨(z, y'), hz', hy'⟩ :=
      Subtype.ext (Prod.ext (loop_one z r) (hq1 1 (by norm_num)))
    have hinj : Function.Injective f := fun u v h ↦ by
      rcases loop_inj z hr (congrArg (fun w ↦ w.val.1) h) with h' | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact h'
      · exact (hyy (congrArg (fun w ↦ w.val.2) (hf0.symm.trans (h.trans hf1)))).elim
      · exact (hyy (congrArg (fun w ↦ w.val.2) (hf0.symm.trans (h.symm.trans hf1)))).elim
    have hA (x : Y) : IsOpen {w : range f | 0 < (w.val.val.1 - z).re + r ∧ w.val.val.2 ≠ x} := by
      refine IsOpen.inter (s := {w : range f | 0 < (w.val.val.1 - z).re + r})
        (t := {w : range f | w.val.val.2 ≠ x}) ?_ ?_
      · exact isOpen_lt continuous_const (by fun_prop)
      · exact isOpen_compl_singleton.preimage
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
    have hsep : Disjoint {w : range f | 0 < (w.val.val.1 - z).re + r ∧ w.val.val.2 ≠ y'}
        {w : range f | 0 < (w.val.val.1 - z).re + r ∧ w.val.val.2 ≠ y} := by
      refine disjoint_left.2 ?_
      rintro ⟨_, u, rfl⟩ ⟨h₁, h₂⟩ ⟨-, h₃⟩
      change 0 < (loop z r u - z).re + r at h₁
      rw [loop_re] at h₁
      have h₄ : 0 < Real.cos (2 * Real.pi * u) := (mul_pos_iff_of_pos_left hr).1 h₁
      refine h₄.not_ge (Real.cos_nonpos_of_pi_div_two_le_of_le ?_ ?_)
      · have : 1 / 4 < (u : ℝ) := lt_of_not_ge fun h ↦ h₃ (hq0 u h)
        nlinarith [Real.pi_pos]
      · have : (u : ℝ) < 3 / 4 := lt_of_not_ge fun h ↦ h₂ (hq1 u h)
        nlinarith [Real.pi_pos]
    have h01 : ∃ A B : Set (range f), IsOpen A ∧ IsOpen B ∧ (⟨f 0, 0, rfl⟩ : range f) ∈ A ∧
        (⟨f 1, 1, rfl⟩ : range f) ∈ B ∧ Disjoint A B := by
      refine ⟨_, _, hA y', hA y, ⟨?_, ?_⟩, ⟨?_, ?_⟩, hsep⟩
      · simpa [hf0] using hr
      · simpa [hf0] using hyy
      · simpa [hf1] using hr
      · simpa [hf1] using hyy.symm
    have : T2Space (range f) := by
      refine ⟨?_⟩
      rintro ⟨_, u, rfl⟩ ⟨_, v, rfl⟩ huv
      by_cases h : loop z r u = loop z r v
      · rcases loop_inj z hr h with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · exact (huv rfl).elim
        · exact h01
        · obtain ⟨A, B, hA, hB, h0, h1, hd⟩ := h01
          exact ⟨B, A, hB, hA, h1, h0, hd.symm⟩
      · obtain ⟨A, B, hA, hB, hu, hv, hd⟩ := t2_separation h
        have hc : Continuous fun w : range f ↦ w.val.val.1 :=
          continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
        exact ⟨_, _, hA.preimage hc, hB.preimage hc, hu, hv, hd.preimage _⟩
    have hemb : IsEmbedding f :=
      IsEmbedding.subtypeVal.comp ((hf.subtype_mk fun u ↦ mem_range_self u).isClosedEmbedding
        fun u v h ↦ hinj (congrArg Subtype.val h)).isEmbedding
    exact ⟨⟨⟨f, hf⟩, hf0, hf1⟩, hemb⟩
  · let g (u : I) : ℂ := AffineMap.lineMap z z' (u : ℝ)
    have hg : Continuous g := AffineMap.lineMap_continuous.comp continuous_subtypeVal
    have hgV (u : I) : g u ∈ V := hVc.lineMap_mem hz hz' u.property
    let f (u : I) : ↥(V ×ˢ O) := ⟨(g u, p u), hgV u, hp u⟩
    have hf : Continuous f := (hg.prodMk p.continuous).subtype_mk _
    have hinj : Function.Injective g := fun u v h ↦
      Subtype.ext (AffineMap.lineMap_injective ℝ hzz h)
    have hemb : IsEmbedding f := .of_comp hf (continuous_fst.comp continuous_subtypeVal)
      (hg.isClosedEmbedding hinj).isEmbedding
    exact ⟨⟨⟨f, hf⟩, Subtype.ext (Prod.ext (by simp [f, g]) p.source),
      Subtype.ext (Prod.ext (by simp [f, g]) p.target)⟩, hemb⟩

/-- The product of the plane and a path connected T₁ space is arc connected. -/
theorem arcConnectedSpace [T1Space Y] [PathConnectedSpace Y] : ArcConnectedSpace (ℂ × Y) := by
  have h := arcConnectedSpace_prod (Y := Y) isOpen_univ convex_univ
    (pathConnectedSpace_iff_univ.1 inferInstance)
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_arc ⟨x, mem_univ _, mem_univ _⟩ ⟨y, mem_univ _, mem_univ _⟩
    fun h' ↦ hxy (congrArg Subtype.val h')
  exact ⟨p.map continuous_subtypeVal, IsEmbedding.subtypeVal.comp hp⟩

/-- The product of the plane and a T₁ space with small path connected open neighbourhoods is
locally arc connected. -/
theorem locallyArcConnectedSpace [T1Space Y]
    (h : ∀ y : Y, ∀ U : Set Y, IsOpen U → y ∈ U → ∃ O ⊆ U, IsOpen O ∧ y ∈ O ∧ IsPathConnected O) :
    LocallyArcConnectedSpace (ℂ × Y) := by
  refine ⟨fun ⟨z, y⟩ U hU hy ↦ ?_⟩
  obtain ⟨A, B, hA, hB, hz, hyB, hAB⟩ := isOpen_prod_iff.1 hU z y hy
  obtain ⟨ε, hε, hεA⟩ := Metric.isOpen_iff.1 hA z hz
  obtain ⟨O, hOB, hO, hyO, hOp⟩ := h y B hB hyB
  exact ⟨Metric.ball z ε ×ˢ O, Metric.isOpen_ball.prod hO, ⟨Metric.mem_ball_self hε, hyO⟩,
    (prod_mono hεA hOB).trans hAB, arcConnectedSpace_prod Metric.isOpen_ball (convex_ball z ε) hOp⟩

end TopologyByExample.OpenProblems.Resolved.CircleArcs
