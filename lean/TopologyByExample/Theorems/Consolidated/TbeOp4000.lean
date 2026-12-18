/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Geometry.Euclidean.Inversion.Basic
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.MeasureTheory.Integral.CircleIntegral
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.MetricSpace.Closeds
public import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Tactic.Basify
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Echelon.Zsqrtd
import Mathlib.Tactic.Inclusion.Extension.Core.Core
import Mathlib.Tactic.Inclusion.Extension.Interval.BinarySplit
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Exp
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Log
import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Sqrt
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Basic
import Mathlib.Tactic.Inclusion.Extension.IntervalInt.Hypotheses
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.ReduceModChar
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp4000`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4000/Angles.lean
section _Consolidated_001

/-!
# Angle lifts for paths in the plane

Argument lifts measure the turning of an edge relative to a point. The changes
along opposite sides of a parameter square satisfy an additive identity whenever
the two paths defining the square are disjoint.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Function Topology Real
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private theorem angle_cover : IsCoveringMap (fun x : ℝ => (x : Real.Angle)) :=
  AddCircle.isCoveringMap_coe (2 * π)

private def arg_map {B : Type} [TopologicalSpace B] (f : B → ℂ) (hf : Continuous f)
    (hn : ∀ b, f b ≠ 0) : C(B, Real.Angle) :=
  ⟨fun b => (f b).arg, continuous_iff_continuousAt.2 fun b =>
    (Complex.continuousAt_arg_coe_angle (hn b)).comp (hf.continuousAt)⟩

private theorem path_arg (f : I → ℂ) (hf : Continuous f) (hn : ∀ t, f t ≠ 0) :
    ∃ a : C(I, ℝ), ∀ t, (a t : Real.Angle) = (f t).arg := by
  let g := arg_map f hf hn
  obtain ⟨a, ha, -⟩ := angle_cover.exists_path_lifts g (f 0).arg rfl
  exact ⟨a, fun t => congrFun ha t⟩

private theorem square_arg (f : I × I → ℂ) (hf : Continuous f) (hn : ∀ t, f t ≠ 0) :
    ∃ a : C(I × I, ℝ), ∀ t, (a t : Real.Angle) = (f t).arg := by
  obtain ⟨a, ha⟩ := path_arg (fun t => f (0, t))
    (hf.comp (continuous_const.prodMk continuous_id)) (fun t => hn (0, t))
  let g := arg_map f hf hn
  have h : ∀ t, g (0, t) = (a t : Real.Angle) := fun t => (ha t).symm
  exact ⟨angle_cover.liftHomotopy g a h, fun t => congrFun
    (angle_cover.liftHomotopy_lifts g a h) t⟩

private theorem same_increment {f g : I → ℝ} (hf : Continuous f) (hg : Continuous g)
    {c : Real.Angle} (h : ∀ t, (f t : Real.Angle) = g t + c) :
    f 1 - f 0 = g 1 - g 0 := by
  have he : ∀ t : I, ((f t - f 0 : ℝ) : Real.Angle) = ((g t - g 0 : ℝ) : Real.Angle) := by
    intro t
    rw [Angle.coe_sub, Angle.coe_sub, h t, h 0]
    abel
  have := angle_cover.eq_of_comp_eq (hf.sub continuous_const) (hg.sub continuous_const)
    (funext he) 0 (by simp)
  exact congrFun this 1

/-- A continuous argument of an edge relative to a vertex outside the edge. -/
theorem exists_argument {a b k : ℂ} (e : Path a b) (h : ∀ t, e t ≠ k) :
    ∃ g : C(I, ℝ), ∀ t, (g t : Real.Angle) = (e t - k).arg :=
  path_arg (fun t => e t - k) (e.continuous.sub continuous_const) (fun t => sub_ne_zero.mpr (h t))

/-- The four changes of argument at the endpoints of two disjoint edges sum to zero
around their parameter square. -/
theorem square_increment {a b c d : ℂ} (e : Path a b) (f : Path c d)
    (h : ∀ s t, e s ≠ f t) (g₀ g₁ k₀ k₁ : C(I, ℝ))
    (hg₀ : ∀ t, (g₀ t : Real.Angle) = (e t - c).arg)
    (hg₁ : ∀ t, (g₁ t : Real.Angle) = (e t - d).arg)
    (hk₀ : ∀ t, (k₀ t : Real.Angle) = (f t - a).arg)
    (hk₁ : ∀ t, (k₁ t : Real.Angle) = (f t - b).arg) :
    (g₀ 1 - g₀ 0) - (g₁ 1 - g₁ 0) + (k₁ 1 - k₁ 0) - (k₀ 1 - k₀ 0) = 0 := by
  obtain ⟨u, hu⟩ := square_arg (fun p => e p.1 - f p.2)
    ((e.continuous.comp continuous_fst).sub (f.continuous.comp continuous_snd))
    (fun p => sub_ne_zero.mpr (h p.1 p.2))
  have h₀ := same_increment (f := fun s => u (s, 0)) (g := g₀)
    (u.continuous.comp (continuous_id.prodMk continuous_const)) g₀.continuous
    (c := 0) (fun t => by simp [hu, hg₀])
  have h₁ := same_increment (f := fun s => u (s, 1)) (g := g₁)
    (u.continuous.comp (continuous_id.prodMk continuous_const)) g₁.continuous
    (c := 0) (fun t => by simp [hu, hg₁])
  have hk (v : I) (k : C(I, ℝ)) (hK : ∀ t, (k t : Real.Angle) = (f t - e v).arg) :
      u (v, 1) - u (v, 0) = k 1 - k 0 := by
    apply same_increment (u.continuous.comp (continuous_const.prodMk continuous_id)) k.continuous
      (c := (π : Real.Angle))
    intro t
    change (u (v, t) : Real.Angle) = k t + (π : Real.Angle)
    rw [hu, hK]
    exact (congrArg (fun z : ℂ => (z.arg : Real.Angle)) (neg_sub (f t) (e v))).symm.trans
      (Complex.arg_neg_coe_angle (sub_ne_zero.mpr (h v t).symm))
  have h₂ := hk 1 k₁ (by simpa using hk₁)
  have h₃ := hk 0 k₀ (by simpa using hk₀)
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_001

-- Source: TbeOp4000/BernsteinExtension.lean
section _Consolidated_002

/-!
# Extending a continuous map on a dense subspace to a Gδ domain

This is the zero-oscillation construction for complete metric codomains.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A continuous map into a complete metric space extends to a Gδ set containing
its original dense domain. -/
theorem extend_dense_to_gdelta {A B : Type} [TopologicalSpace A] [MetricSpace B]
    [CompleteSpace B] {X : Set A} (hX : Dense X) (f : X → B) (hf : Continuous f) :
    ∃ (S : Set A) (_ : IsGδ S) (hXS : X ⊆ S) (g : S → B), Continuous g ∧
      ∀ x : X, g ⟨x.val, hXS x.property⟩ = f x := by
  let r (n : ℕ) := (1 : ℝ) / (n + 1)
  let U (n : ℕ) : Set A := {u | ∃ W : Set A, IsOpen W ∧ u ∈ W ∧
    ∀ a b : X, a.val ∈ W → b.val ∈ W → dist (f a) (f b) < r n}
  have hU n : IsOpen (U n) := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro u ⟨W, hW, hu, H⟩
    exact ⟨W, fun z hz ↦ ⟨W, hW, hz, H⟩, hW, hu⟩
  let S := ⋂ n, U n
  have hXS : X ⊆ S := by
    intro x hx
    apply mem_iInter.mpr
    intro n
    let x' : X := ⟨x, hx⟩
    have hr : 0 < r n := by dsimp [r]; positivity
    obtain ⟨W, hW, he⟩ := isOpen_induced_iff.mp ((isOpen_ball (x := f x')
      (ε := r n / 2)).preimage hf)
    have hmem : x' ∈ Subtype.val ⁻¹' W := he.symm ▸ (mem_ball_self (half_pos hr))
    refine ⟨W, hW, hmem, fun a b ha hb ↦ ?_⟩
    have ha' : f a ∈ ball (f x') (r n / 2) := (Set.ext_iff.mp he a).mp ha
    have hb' : f b ∈ ball (f x') (r n / 2) := (Set.ext_iff.mp he b).mp hb
    linarith [dist_triangle_right (f a) (f b) (f x'), mem_ball.mp ha', mem_ball.mp hb']
  let i := inclusion hXS
  have hi : IsDenseInducing i := ⟨(Topology.IsEmbedding.inclusion hXS).isInducing,
    (denseRange_inclusion_iff hXS).mpr (by rw [hX.closure_eq]; exact subset_univ _)⟩
  refine ⟨S, IsGδ.iInter_of_isOpen hU, hXS, hi.extend f, hi.continuous_extend ?_, hi.extend_eq hf⟩
  intro s
  apply CompleteSpace.complete
  apply Metric.cauchy_iff.mpr
  refine ⟨Filter.NeBot.map (hi.comap_nhds_neBot s) _, fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨W, hW, hs, H⟩ := mem_iInter.mp s.property n
  let V : Set X := Subtype.val ⁻¹' W
  have hV : V ∈ comap i (𝓝 s) := by
    apply preimage_mem_comap (t := (Subtype.val : S → A) ⁻¹' W)
    exact (hW.preimage continuous_subtypeVal).mem_nhds hs
  refine ⟨f '' V, image_mem_map hV, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  exact (H a b ha hb).trans hn

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_002

-- Source: TbeOp4000/BernsteinSelection.lean
section _Consolidated_003

/-!
# A Bernstein selection with a condition on pairs

The selection includes both coordinates of a point in every compact relation which has
an edge outside each set of fewer than continuum many vertices. It also leaves out a
point of each compact set of size continuum.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private abbrev P := ℝ × ℝ
private abbrev Idx := BernsteinRecursion.Index
private abbrev Targets := NonemptyCompacts (P × P) × NonemptyCompacts P

/-- A relation has an edge avoiding each forbidden set of fewer than continuum many vertices. -/
def HasFreshPair {A : Type} (R : Set (A × A)) : Prop :=
  ∀ D : Set A, #D < continuum → ∃ p ∈ R, p.1 ∉ D ∧ p.2 ∉ D

private theorem large_univ : #(univ : Set P) = continuum := by
  simp only [mk_univ, mk_prod, lift_eq_id, mk_real, id_eq, continuum_mul_self]

private theorem exists_new {D T : Set P} (hc : continuum ≤ #T) (hD : #D < continuum) :
    ∃ x ∈ T, x ∉ D := by
  by_contra! hn
  exact hD.not_ge (hc.trans (mk_le_mk_of_subset hn))

private theorem small_insert {D : Set P} (x : P) (hD : #D < continuum) :
    #(insert x D : Set P) < continuum :=
  mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le hD)

private theorem select_stage (e : Idx → Targets) (a : Idx)
    (old : ∀ b, b < a → (P × P) × P) :
    ∃ z : (P × P) × P,
      (HasFreshPair ((e a).1 : Set (P × P)) → z.1 ∈ (e a).1) ∧
      (continuum ≤ #((e a).2 : Set P) → z.2 ∈ (e a).2) ∧
      z.1.1 ≠ z.2 ∧ z.1.2 ≠ z.2 ∧ ∀ b (hb : b < a),
        z.1.1 ≠ (old b hb).2 ∧ z.1.2 ≠ (old b hb).2 ∧
          z.2 ≠ (old b hb).1.1 ∧ z.2 ≠ (old b hb).1.2 := by
  classical
  let V (b : Iio a) := old b b.property
  let D := range fun b ↦ (V b).2
  have hd : #D < continuum := mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a)
  obtain ⟨p, hp, h₁, h₂⟩ : ∃ p : P × P,
      (HasFreshPair ((e a).1 : Set (P × P)) → p ∈ (e a).1) ∧ p.1 ∉ D ∧ p.2 ∉ D := by
    by_cases H : HasFreshPair ((e a).1 : Set (P × P))
    · obtain ⟨p, hp, h₁, h₂⟩ := H D hd
      exact ⟨p, fun _ ↦ hp, h₁, h₂⟩
    · obtain ⟨x, _, hx⟩ := exists_new large_univ.ge hd
      exact ⟨(x, x), fun h ↦ (H h).elim, hx, hx⟩
  let E := range (fun b ↦ (V b).1.1) ∪ range (fun b ↦ (V b).1.2)
  have hE : #E < continuum := (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a))
    (mk_range_le.trans_lt (BernsteinRecursion.cardinal_initial a)))
  let G := insert p.1 (insert p.2 E)
  have hG : #G < continuum := small_insert _ (small_insert _ hE)
  obtain ⟨w, hw, hwe⟩ : ∃ w : P, (continuum ≤ #((e a).2 : Set P) → w ∈ (e a).2) ∧
      w ∉ G := by
    by_cases H : continuum ≤ #((e a).2 : Set P)
    · obtain ⟨w, hw, hwe⟩ := exists_new H hG
      exact ⟨w, fun _ ↦ hw, hwe⟩
    · obtain ⟨w, _, hwe⟩ := exists_new large_univ.ge hG
      exact ⟨w, fun h ↦ (H h).elim, hwe⟩
  refine ⟨(p, w), hp, hw, fun h ↦ hwe (Or.inl h.symm),
    fun h ↦ hwe (Or.inr (Or.inl h.symm)), fun b hb ↦ ?_⟩
  exact ⟨fun h ↦ h₁ ⟨⟨b, hb⟩, h.symm⟩, fun h ↦ h₂ ⟨⟨b, hb⟩, h.symm⟩,
    fun h ↦ hwe (Or.inr (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩))),
    fun h ↦ hwe (Or.inr (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)))⟩

/-- There is a planar subset whose square hits every compact relation with plentiful fresh
pairs and whose complement hits every compact set of size continuum. -/
theorem exists_pair_selection : ∃ X : Set (ℝ × ℝ),
    (∀ R : NonemptyCompacts ((ℝ × ℝ) × (ℝ × ℝ)),
      HasFreshPair (R : Set ((ℝ × ℝ) × (ℝ × ℝ))) →
      ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∈ X) ∧
    ∀ K : NonemptyCompacts (ℝ × ℝ), continuum ≤ #(K : Set (ℝ × ℝ)) → ∃ x ∈ K, x ∉ X := by
  classical
  have hcard : #Targets ≤ #Idx := by
    rw [BernsteinRecursion.cardinal_index]
    exact cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨emb⟩ := hcard
  let e := Function.invFun emb
  have hsur : Surjective e := (leftInverse_invFun emb.injective).surjective
  let v : Idx → (P × P) × P := wellFounded_lt.fix fun a old ↦ (select_stage e a old).choose
  have hv (a : Idx) : (HasFreshPair ((e a).1 : Set (P × P)) → (v a).1 ∈ (e a).1) ∧
      (continuum ≤ #((e a).2 : Set P) → (v a).2 ∈ (e a).2) ∧
      (v a).1.1 ≠ (v a).2 ∧ (v a).1.2 ≠ (v a).2 ∧ ∀ b < a,
        (v a).1.1 ≠ (v b).2 ∧ (v a).1.2 ≠ (v b).2 ∧
        (v a).2 ≠ (v b).1.1 ∧ (v a).2 ≠ (v b).1.2 := by
    have he : v a = (select_stage e a (fun b _ ↦ v b)).choose := by
      dsimp only [v]
      rw [WellFounded.fix_eq]
    simpa only [← he] using (select_stage e a (fun b _ ↦ v b)).choose_spec
  let X := range (fun a ↦ (v a).1.1) ∪ range (fun a ↦ (v a).1.2)
  have havoid (a) : (v a).2 ∉ X := by
    rintro (⟨b, hb⟩ | ⟨b, hb⟩)
    · rcases lt_trichotomy b a with h | rfl | h
      · exact ((hv a).2.2.2.2 b h).2.2.1 hb.symm
      · exact (hv b).2.2.1 hb
      · exact ((hv b).2.2.2.2 a h).1 hb
    · rcases lt_trichotomy b a with h | rfl | h
      · exact ((hv a).2.2.2.2 b h).2.2.2 hb.symm
      · exact (hv b).2.2.2.1 hb
      · exact ((hv b).2.2.2.2 a h).2.1 hb
  refine ⟨X, fun R hR ↦ ?_, fun K hK ↦ ?_⟩
  · obtain ⟨a, ha⟩ := hsur (R, {0})
    have hr : (e a).1 = R := congrArg Prod.fst ha
    exact ⟨(v a).1, hr ▸ (hv a).1 (hr ▸ hR), Or.inl ⟨a, rfl⟩, Or.inr ⟨a, rfl⟩⟩
  · obtain ⟨a, ha⟩ := hsur ({0}, K)
    have hk : (e a).2 = K := congrArg Prod.snd ha
    exact ⟨(v a).2, hk ▸ (hv a).2.1 (hk ▸ hK), havoid a⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_003

-- Source: TbeOp4000/PuncturedPlane.lean
section _Consolidated_004

/-!
# Paths around countably many omitted plane points

A ball and the exterior of its boundary circle remain path connected after a countable set is
removed. All but countably many rays from a fixed center miss the deleted points away from
that center.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Function Topology Complex Real EuclideanGeometry

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A disk with countably many points removed is path connected. -/
theorem countable_ball_paths {S : Set ℂ} (hS : Sᶜ.Countable) (c : ℂ) {r : ℝ} (hr : 0 < r) :
    IsPathConnected (ball c r ∩ S) := by
  let h := OpenPartialHomeomorph.univBall c r
  have src : h.source = univ := OpenPartialHomeomorph.univBall_source ..
  have tgt : h.target = ball c r := OpenPartialHomeomorph.univBall_target c hr
  have hi : Injective h := injOn_univ.mp (src ▸ h.injOn)
  have hc : (h ⁻¹' S)ᶜ.Countable := hS.preimage hi
  have rank : 1 < Module.rank ℝ ℂ := by
    rw [Complex.rank_real_complex]
    exact Nat.one_lt_ofNat
  have hp := hc.isPathConnected_compl_of_one_lt_rank rank
  rw [compl_compl] at hp
  convert hp.image (OpenPartialHomeomorph.continuous_univBall c r) using 1
  change ball c r ∩ S = h '' (h ⁻¹' S)
  ext z
  constructor
  · rintro ⟨hz, hs⟩
    have he := h.right_inv (tgt.symm ▸ hz)
    exact ⟨h.symm z, (by simpa only [mem_preimage, he] using hs), he⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨tgt ▸ h.map_source (src.symm ▸ mem_univ a), ha⟩

/-- Outside a circle, deleting countably many points preserves path connectivity. -/
theorem countable_exterior_paths {S : Set ℂ} (hS : Sᶜ.Countable) (c : ℂ) {r : ℝ} (hr : 0 < r) :
    IsPathConnected ({z : ℂ | r < dist z c} ∩ S) := by
  let f := inversion c r
  let T := (f ⁻¹' S) \ {c}
  have hT : Tᶜ.Countable := by
    rw [show Tᶜ = (f ⁻¹' Sᶜ) ∪ {c} by ext z; simp [T]; tauto]
    exact (hS.preimage (inversion_injective c hr.ne')).union (countable_singleton _)
  have hc : ContinuousOn f (ball c r ∩ T) :=
    continuousOn_const.inversion continuousOn_const continuousOn_id fun z hz => hz.2.2
  have flip {z : ℂ} (hz : z ≠ c) :
      (r < dist (f z) c ↔ dist z c < r) := by
    rw [dist_inversion_center, lt_div_iff₀ (dist_pos.mpr hz)]
    rw [sq, mul_lt_mul_iff_right₀ hr]
  convert (countable_ball_paths hT c hr).image' hc using 1
  ext z
  constructor
  · rintro ⟨hz, hzs⟩
    have hn : z ≠ c := dist_pos.mp (hr.trans hz)
    have hn' : f z ≠ c := (inversion_eq_center hr.ne').not.mpr hn
    have hff : f (f z) = z := inversion_inversion c hr.ne' z
    refine ⟨f z, ⟨(flip hn').mp (by rwa [hff]), ?_, hn'⟩, hff⟩
    simpa only [mem_preimage, hff] using hzs
  · rintro ⟨a, ⟨ha, hs, hn⟩, rfl⟩
    exact ⟨(flip hn).mpr ha, hs⟩

/-- Every real interval of directions contains a ray avoiding the omitted set, apart from
its center. -/
theorem exists_safe_angle {S : Set ℂ} (hS : Sᶜ.Countable) (c : ℂ) {a b : ℝ} (hab : a < b) :
    ∃ θ ∈ Ioo a b, ∀ s : ℝ, 0 < s → circleMap c s θ ∈ S := by
  let dir (z : ℂ) := (‖z - c‖ : ℂ)⁻¹ * (z - c)
  let A := circleMap 0 1 ⁻¹' (dir '' Sᶜ)
  have hA : A.Countable := (hS.image dir).preimage_circleMap 0 one_ne_zero
  obtain ⟨θ, hsafe, hθ⟩ := (hA.dense_compl ℝ).exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hab)
  refine ⟨θ, hθ, fun s hs => ?_⟩
  by_contra hf
  apply hsafe
  refine ⟨circleMap c s θ, hf, ?_⟩
  dsimp only [dir]
  rw [circleMap_sub_center, norm_circleMap_zero, abs_of_pos hs]
  simp only [circleMap_zero, ne_eq, ofReal_eq_zero, hs.ne', not_false_eq_true,
      inv_mul_cancel_left₀, ofReal_one, one_mul]

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_004

-- Source: TbeOp4000/KFive.lean
section _Consolidated_005

/-!
# Five points and ten paths in the plane

An almost embedding of the complete graph on five vertices would send independent
edges to disjoint paths. Angle lifts along the edges give integer equations, one per
independent pair. Their sum contradicts parity.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Real Function
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private abbrev V := Fin 5

private def orderSign (i j : V) : ℤ := if i < j then -1 else 1

private def anchor (p : V → ℂ) (i k : V) : ℝ :=
  if i < k then (p i - p k).arg else (p k - p i).arg + π

private theorem anchor_coe (p : V → ℂ) (hp : Injective p) {i k : V} (hik : i ≠ k) :
    (anchor p i k : Real.Angle) = (p i - p k).arg := by
  by_cases h : i < k
  · simp only [anchor, h, ↓reduceIte]
  · rw [anchor, ite_eq_right h, Angle.coe_add]
    simpa only [neg_sub] using (Complex.arg_neg_coe_angle (sub_ne_zero.mpr (hp.ne hik.symm))).symm

private theorem anchor_swap (p : V → ℂ) {i k : V} (hik : i ≠ k) :
    anchor p i k - anchor p k i = (orderSign i k : ℝ) * π := by
  rcases lt_or_gt_of_ne hik with h | h <;>
    simp [anchor, orderSign, h, h.not_gt]

private theorem integer_step (p : V → ℂ) (hp : Injective p) {i j k : V}
    (hik : i ≠ k) (hjk : j ≠ k) (e : Path (p i) (p j)) (g : C(I, ℝ))
    (h : ∀ t, (g t : Real.Angle) = (e t - p k).arg) :
    ∃ n : ℤ, g 1 - g 0 = anchor p j k - anchor p i k + n * (2 * π) := by
  have he : ((g 1 - g 0 - (anchor p j k - anchor p i k) : ℝ) : Real.Angle) = 0 := by
    simp only [Angle.coe_sub, anchor_coe p hp hjk, anchor_coe p hp hik, h, Path.target,
      Path.source, sub_self]
  obtain ⟨n, hn⟩ := Angle.coe_eq_zero_iff.mp he
  rw [zsmul_eq_mul] at hn
  exact ⟨n, by linarith⟩

private def independent (i j k l : V) : Prop :=
  i < j ∧ k < l ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l

private instance (i j k l : V) : Decidable (independent i j k l) := by
  unfold independent
  infer_instance

private theorem parity (n : V → V → V → ℤ)
    (h : ∀ i j k l, independent i j k l →
      2 * (n i j k - n i j l + n k l j - n k l i) +
        (orderSign j k - orderSign i k - orderSign j l + orderSign i l) = 0) : False := by
  have h0123 := h 0 1 2 3 (by decide)
  have h0213 := h 0 2 1 3 (by decide)
  have h0312 := h 0 3 1 2 (by decide)
  have h0124 := h 0 1 2 4 (by decide)
  have h0214 := h 0 2 1 4 (by decide)
  have h0412 := h 0 4 1 2 (by decide)
  have h0134 := h 0 1 3 4 (by decide)
  have h0314 := h 0 3 1 4 (by decide)
  have h0413 := h 0 4 1 3 (by decide)
  have h0234 := h 0 2 3 4 (by decide)
  have h0324 := h 0 3 2 4 (by decide)
  have h0423 := h 0 4 2 3 (by decide)
  have h1234 := h 1 2 3 4 (by decide)
  have h1324 := h 1 3 2 4 (by decide)
  have h1423 := h 1 4 2 3 (by decide)
  norm_num [orderSign] at h0123 h0213 h0312 h0124 h0214 h0412 h0134
  norm_num [orderSign] at h0314 h0413 h0234 h0324 h0423 h1234 h1324 h1423
  have he : 4 * (n 0 1 2 - n 0 1 4 + n 0 2 1 - n 0 2 4
      + n 0 3 1 - n 0 3 4 + n 0 4 1 - n 0 4 3
      - n 1 2 0 + n 1 2 3 - n 1 3 0 + n 1 3 2 - n 1 4 0 + n 1 4 2
      - n 2 3 0 + n 2 3 4 - n 2 4 0 + n 2 4 3 - n 3 4 0 + n 3 4 2) + 10 = 0 := by
    linear_combination 2 * h0123 + h0213 + 2 * h0312 + 2 * h0124 + h0214 +
      2 * h0412 + 2 * h0134 + h0314 + 2 * h0413 + 2 * h0234 +
      h0324 + 2 * h0423 + 2 * h1234 + h1324 + 2 * h1423
  omega

private theorem spare : ∀ i j k : V, ∃ l : V, i ≠ l ∧ j ≠ l ∧ k ≠ l := by decide

/-- In a drawing of the complete graph on five distinct vertices in the plane, some
two independent edges intersect. -/
theorem no_kFive_almost_embedding (p : Fin 5 → ℂ) (edge : ∀ i j, Path (p i) (p j))
    (hinj : Injective p)
    (hdis : ∀ i j k l : Fin 5, i < j → k < l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
      ∀ s t : I, edge i j s ≠ edge k l t) : False := by
  classical
  have avoid (i j k : V) (hij : i < j) (hik : i ≠ k) (hjk : j ≠ k) :
      ∀ s, edge i j s ≠ p k := by
    obtain ⟨l, hil, hjl, hkl⟩ := spare i j k
    rcases lt_or_gt_of_ne hkl with h | h
    · simpa only [ne_eq, Subtype.forall, Set.mem_Icc, forall_and_index,
        Path.source] using (fun s => hdis i j k l hij h hik hil hjk hjl s 0)
    · simpa only [ne_eq, Subtype.forall, Set.mem_Icc, forall_and_index,
        Path.target] using (fun s => hdis i j l k hij h hil hik hjl hjk s 1)
  have hg (i j k : V) : ∃ g : C(I, ℝ), i < j → i ≠ k → j ≠ k →
      ∀ t, (g t : Real.Angle) = (edge i j t - p k).arg := by
    by_cases h : i < j ∧ i ≠ k ∧ j ≠ k
    · obtain ⟨g, hg⟩ := exists_argument (edge i j) (avoid i j k h.1 h.2.1 h.2.2)
      exact ⟨g, fun _ _ _ => hg⟩
    · exact ⟨0, fun hij hik hjk => (h ⟨hij, hik, hjk⟩).elim⟩
  choose g hg using hg
  have hn (i j k : V) : ∃ n : ℤ, i < j → i ≠ k → j ≠ k →
      g i j k 1 - g i j k 0 = anchor p j k - anchor p i k + n * (2 * π) := by
    by_cases h : i < j ∧ i ≠ k ∧ j ≠ k
    · obtain ⟨n, hn⟩ := integer_step p hinj h.2.1 h.2.2 (edge i j) (g i j k)
        (hg i j k h.1 h.2.1 h.2.2)
      exact ⟨n, fun _ _ _ => hn⟩
    · exact ⟨0, fun hij hik hjk => (h ⟨hij, hik, hjk⟩).elim⟩
  choose n hn using hn
  apply parity n
  rintro i j k l ⟨hij, hkl, hik, hil, hjk, hjl⟩
  have he := square_increment (edge i j) (edge k l) (hdis i j k l hij hkl hik hil hjk hjl)
    _ _ _ _ (hg i j k hij hik hjk) (hg i j l hij hil hjl) (hg k l i hkl hik.symm hil.symm)
    (hg k l j hkl hjk.symm hjl.symm)
  rw [hn i j k hij hik hjk, hn i j l hij hil hjl, hn k l j hkl hjk.symm hjl.symm,
    hn k l i hkl hik.symm hil.symm] at he
  have hz : ((2 * (n i j k - n i j l + n k l j - n k l i) +
      (orderSign j k - orderSign i k - orderSign j l + orderSign i l) : ℤ) : ℝ) * π = 0 := by
    push_cast
    linear_combination he - anchor_swap p hjk + anchor_swap p hik + anchor_swap p hjl -
      anchor_swap p hil
  exact_mod_cast (mul_eq_zero.mp hz).resolve_right pi_ne_zero

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_005

-- Source: TbeOp4000/BernsteinCompact.lean
section _Consolidated_006

/-!
# Compact witnesses in uncountable Polish spaces

Countable-to-one coordinate projections ensure that a relation of size continuum has an
edge avoiding any set of fewer than continuum many vertices.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- A set intersects every compact subset of cardinality continuum or larger. -/
@[expose] def HitsCompact {A : Type} [TopologicalSpace A] (X : Set A) : Prop :=
  ∀ K : NonemptyCompacts A, continuum ≤ #(K : Set A) → (X ∩ K).Nonempty

/-- Every continuous injection of an uncountable Polish space into a metric space has a
compact set of size continuum in its range. -/
theorem compact_of_uncountable {A Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    [MetricSpace A] {j : Z → A} (hj : Continuous j) (hi : Injective j) (h : ¬Countable Z) :
    ∃ K : NonemptyCompacts A, (K : Set A) ⊆ range j ∧ continuum ≤ #(K : Set A) := by
  have hn : ¬(univ : Set Z).Countable := fun H ↦ h (countable_univ_iff.mp H)
  obtain ⟨e, _, he, hei⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  let k := j ∘ e
  refine ⟨⟨⟨range k, isCompact_range (hj.comp he)⟩, range_nonempty k⟩,
    range_comp_subset_range _ _, ?_⟩
  change continuum ≤ #(range k)
  have hc : #(range k) = #(ℕ → Bool) := by
    simpa only [Cardinal.lift_id] using (mk_range_eq_of_injective (hi.comp hei))
  rw [hc]
  simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const, lift_eq_id, id_eq,
      mk_eq_aleph0, two_power_aleph0, Std.le_refl]

/-- If the inverse image of a Bernstein hitting set under a continuous injection of a
Polish space is countable, then so is the entire domain. -/
theorem countable_of_hitsCompact {A Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    [MetricSpace A] {X : Set A} (hX : HitsCompact X) {j : Z → A} (hj : Continuous j)
    (hi : Injective j) (hc : (j ⁻¹' X).Countable) : Countable Z := by
  by_contra hn
  let T := (j ⁻¹' X)ᶜ
  have ht : ¬Countable T := by
    intro H
    have hh : (j ⁻¹' X ∪ T).Countable := hc.union H
    rw [← countable_univ_iff] at hn
    exact hn (by simpa [T] using hh)
  let : PolishSpace T := hc.isGδ_compl.polishSpace
  obtain ⟨K, hs, hk⟩ := compact_of_uncountable
    (hj.comp (continuous_subtypeVal (p := (· ∈ T)))) (hi.comp Subtype.val_injective) ht
  obtain ⟨u, hu, huk⟩ := hX K hk
  obtain ⟨t, rfl⟩ := hs huk
  exact t.property hu

/-- Hitting all compact relations with fresh pairs implies hitting all compacta of size
continuum, by applying the pair condition to a diagonal relation. -/
theorem hitsCompact_of_pairs {A : Type} [MetricSpace A] {X : Set A}
    (hX : ∀ R : NonemptyCompacts (A × A), HasFreshPair (R : Set (A × A)) →
      ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∈ X) : HitsCompact X := by
  intro K hK
  let Δ (x : A) := (x, x)
  let R := K.map Δ (continuous_id.prodMk continuous_id)
  have hr : HasFreshPair (R : Set (A × A)) := by
    intro D hd
    obtain ⟨x, hx, hxD⟩ : ∃ x ∈ K, x ∉ D := by
      by_contra! H
      exact hd.not_ge (hK.trans (mk_le_mk_of_subset H))
    exact ⟨(x, x), ⟨x, hx, rfl⟩, hxD, hxD⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hxX, _⟩ := hX R hr
  exact ⟨x, hxX, hx⟩

private theorem small_preimage {A B : Type} {f : A → B}
    (hc : ∀ b, (f ⁻¹' {b}).Countable) (D : Set B) (hD : #D < continuum) :
    #(f ⁻¹' D) < continuum := by
  let g (x : f ⁻¹' D) : D := ⟨f x.val, x.property⟩
  have hb (b : D) : #(g ⁻¹' {b}) ≤ aleph0 := by
    apply le_aleph0_iff_set_countable.mpr
    apply ((hc b.val).preimage Subtype.val_injective).mono
    intro x hx
    exact congrArg Subtype.val (show g x = b from hx)
  exact (mk_le_mk_mul_of_mk_preimage_le g hb).trans_lt
    (mul_lt_of_lt aleph0_lt_continuum.le hD aleph0_lt_continuum)

/-- A relation of size continuum with countable vertical and horizontal sections has an
edge disjoint from every vertex set of smaller cardinality. -/
theorem freshPair_of_countable_sections {A : Type} {R : Set (A × A)}
    (hR : continuum ≤ #R) (h₁ : ∀ x, {p ∈ R | p.1 = x}.Countable)
    (h₂ : ∀ x, {p ∈ R | p.2 = x}.Countable) : HasFreshPair R := by
  intro D hd
  let f (z : R) := z.val.1
  let g (z : R) := z.val.2
  have hf x : (f ⁻¹' {x}).Countable := by
    have H : (Subtype.val ⁻¹' {p ∈ R | p.1 = x} : Set R).Countable :=
      (h₁ x).preimage Subtype.val_injective
    apply H.mono
    intro z hz
    change z.val ∈ R ∧ z.val.1 = x
    exact ⟨z.property, hz⟩
  have hg x : (g ⁻¹' {x}).Countable := by
    have H : (Subtype.val ⁻¹' {p ∈ R | p.2 = x} : Set R).Countable :=
      (h₂ x).preimage Subtype.val_injective
    apply H.mono
    intro z hz
    change z.val ∈ R ∧ z.val.2 = x
    exact ⟨z.property, hz⟩
  have hA := small_preimage hf D hd
  have hB := small_preimage hg D hd
  have he : #((f ⁻¹' D) ∪ (g ⁻¹' D) : Set R) < continuum :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le hA hB)
  by_contra! h
  have hall : ((f ⁻¹' D) ∪ (g ⁻¹' D) : Set R) = Set.univ := eq_univ_of_forall fun z ↦ by
    by_cases hz : z.val.1 ∈ D
    · exact Or.inl hz
    · exact Or.inr (h z.val z.property hz)
  rw [hall, mk_univ] at he
  exact he.not_ge hR

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_006

-- Source: TbeOp4000/WheelPaths.lean
section _Consolidated_007

/-!
# A double wheel avoiding a countable subset of the plane

Three marked points on a circle can be joined through its interior to its center, and through
its exterior to any prescribed exterior point. The circle arcs avoid the opposite marked point.
The construction avoids every deleted point.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Function Topology Complex Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private theorem arc_avoiding {c : ℂ} {r a b k : ℝ} (hr : 0 < r)
    (ha : a ∈ Ioo 0 π) (hb : b ∈ Ioo 0 π) (hk : k ∈ Ioo 0 π) (h₁ : a ≠ k) (h₂ : b ≠ k) :
    JoinedIn (sphere c r \ {circleMap c r k}) (circleMap c r a) (circleMap c r b) := by
  let F := circleMap c r
  let U := Ioo k (k + 2 * π)
  have hp : IsPathConnected U := (convex_Ioo ..).isPathConnected
    (nonempty_Ioo.mpr (by linarith [pi_pos]))
  have lift {v : ℝ} (hv : v ∈ Ioo 0 π) (hne : v ≠ k) : F v ∈ F '' U := by
    rcases hne.lt_or_gt with h | h
    · exact ⟨v + 2 * π, ⟨by linarith [hk.2, hv.1, pi_pos], by linarith⟩,
        periodic_circleMap c r v⟩
    · exact ⟨v, ⟨h, by linarith [hv.2, hk.1, pi_pos]⟩, rfl⟩
  apply ((hp.image (continuous_circleMap c r)).joinedIn _ (lift ha h₁) _ (lift hb h₂)).mono
  rintro _ ⟨v, hv, rfl⟩
  refine ⟨circleMap_mem_sphere c hr.le v, fun he => ?_⟩
  have he' : F v = F k := he
  have := eq_of_circleMap_eq hr.ne' (show |v - k| < 2 * π by
    rw [abs_of_pos (sub_pos.mpr hv.1)]
    linarith [hv.2]) he'
  exact hv.1.ne' this

private theorem radial_join {S : Set ℂ} {c : ℂ} {θ a b : ℝ}
    (hab : a ≤ b) (h : ∀ s ∈ Icc a b, circleMap c s θ ∈ S) :
    JoinedIn S (circleMap c a θ) (circleMap c b θ) := by
  have hp := (convex_Icc a b).isPathConnected (nonempty_Icc.mpr hab)
  have hf : Continuous (fun s : ℝ => circleMap c s θ) := by unfold circleMap; fun_prop
  apply ((hp.image hf).joinedIn _ (mem_image_of_mem _ (left_mem_Icc.mpr hab)) _
    (mem_image_of_mem _ (right_mem_Icc.mpr hab))).mono
  rintro _ ⟨s, hs, rfl⟩
  exact h s hs

/-- The planar drawing of a double wheel, with one pole at the center and a second outside. -/
theorem wheel_paths {S : Set ℂ} (hS : Sᶜ.Countable) {c y : ℂ} (hc : c ∈ S) (hy : y ∈ S)
    {r : ℝ} (hr : 0 < r) (hd : r < dist y c) :
    ∃ m : Fin 3 → ℂ, Injective m ∧ (∀ i, m i ∈ sphere c r) ∧
      (∀ i, JoinedIn ((ball c r ∪ {m i}) ∩ S) c (m i)) ∧
      (∀ i, JoinedIn (({z : ℂ | r < dist z c} ∪ {m i}) ∩ S) y (m i)) ∧
      ∀ i j k, i ≠ k → j ≠ k → JoinedIn (sphere c r \ {m k}) (m i) (m j) := by
  have ex (i : Fin 3) := exists_safe_angle hS c
    (show (i.val : ℝ) < (i.val : ℝ) + 1 by linarith)
  choose θ bounds safe using ex
  let m (i : Fin 3) := circleMap c r (θ i)
  have hθ (i : Fin 3) : θ i ∈ Ioo 0 π := by
    have hi : (i.val : ℝ) ≤ 2 := by exact_mod_cast (show i.val ≤ 2 by omega)
    exact ⟨(Nat.cast_nonneg i.val).trans_lt (bounds i).1, by linarith [(bounds i).2, pi_gt_three]⟩
  have injθ : Injective θ := by
    intro i j he
    apply Fin.ext
    by_contra h
    rcases lt_or_gt_of_ne h with h | h
    · have hi : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast h
      linarith [(bounds i).2, (bounds j).1]
    · have hi : (j.val : ℝ) + 1 ≤ i.val := by exact_mod_cast h
      linarith [(bounds j).2, (bounds i).1]
  refine ⟨m, fun i j he => injθ (eq_of_circleMap_eq hr.ne' ?_ he),
    fun i => circleMap_mem_sphere c hr.le _, ?_, ?_, ?_⟩
  · rw [abs_lt]
    constructor <;> linarith [(hθ i).1, (hθ j).1, (hθ i).2, (hθ j).2, pi_pos]
  · intro i
    nth_rw 2 [← show circleMap c 0 (θ i) = c by simp]
    apply radial_join hr.le
    intro s hs
    have hm : dist (circleMap c s (θ i)) c = s := circleMap_mem_sphere c hs.1 _
    refine ⟨?_, ?_⟩
    · rcases hs.2.eq_or_lt with rfl | h
      · exact Or.inr rfl
      · exact Or.inl (hm.trans_lt h)
    · rcases hs.1.eq_or_lt with rfl | h
      · simpa only [circleMap_zero_radius, const_apply] using hc
      · exact safe i s h
  · intro i
    let e := {z : ℂ | r < dist z c}
    have hh : circleMap c (2 * r) (θ i) ∈ e := by
      change r < dist _ c
      rw [show dist (circleMap c (2 * r) (θ i)) c = 2 * r from
        circleMap_mem_sphere c (by positivity) _]
      linarith
    have p := (countable_exterior_paths hS c hr).joinedIn y ⟨hd, hy⟩ _
      ⟨hh, safe i _ (by positivity)⟩
    apply (p.mono (inter_subset_inter_left _ subset_union_left)).trans
    apply JoinedIn.symm
    apply radial_join (show r ≤ 2 * r by linarith)
    intro s hs
    refine ⟨?_, safe i s (hr.trans_le hs.1)⟩
    rcases hs.1.eq_or_lt with rfl | h
    · exact Or.inr rfl
    · exact Or.inl (h.trans_eq <| (show dist (circleMap c s (θ i)) c = s from
        circleMap_mem_sphere c (hr.trans h).le _).symm)
  · intro i j k hi hj
    exact arc_avoiding hr (hθ i) (hθ j) (hθ k) (injθ.ne hi) (injθ.ne hj)

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_007

-- Source: TbeOp4000/Theta.lean
section _Consolidated_008

/-!
# The graph of two three-armed stars and a triangle

Two stars on opposite sides of a marked curve, its three arcs, and a short path between
the stars' centers would form a drawing of the complete graph on five vertices.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Function Set
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private def three {P : Fin 3 → Sort*} (a : P 0) (b : P 1) (c : P 2) :
    (i : Fin 3) → P i :=
  Fin.cases a (Fin.cases b (Fin.cases c (fun i => Fin.elim0 i)))

private theorem pairs_list : ∀ i j k l : Fin 5, i < j → k < l → i < k → i ≠ l →
    j ≠ k → j ≠ l → (i, j, k, l) ∈
      [(0, 1, 2, 3), (0, 2, 1, 3), (0, 3, 1, 2), (0, 1, 2, 4),
       (0, 2, 1, 4), (0, 4, 1, 2), (0, 1, 3, 4), (0, 3, 1, 4),
       (0, 4, 1, 3), (0, 2, 3, 4), (0, 3, 2, 4), (0, 4, 2, 3),
       (1, 2, 3, 4), (1, 3, 2, 4), (1, 4, 2, 3)] := by decide

/-- A path between the centers of two three-armed stars must meet their enclosing triangle
if its three edges avoid the opposite arms and the opposite pairs of arms are disjoint. -/
theorem theta_obstruction {x y : ℂ} (m : Fin 3 → ℂ) (hxy : x ≠ y)
    (hx : ∀ i, x ≠ m i) (hy : ∀ i, y ≠ m i) (hm : Injective m)
    (short : Path x y) (inner : ∀ i, Path x (m i)) (outer : ∀ i, Path y (m i))
    (arc : ∀ i : Fin 3, Path (m (i + 1)) (m (i + 2)))
    (harc : ∀ i, Disjoint (range short) (range (arc i)))
    (hin : ∀ i, Disjoint (range (inner i)) (range (arc i)))
    (hout : ∀ i, Disjoint (range (outer i)) (range (arc i)))
    (hpair : ∀ i j, i ≠ j → Disjoint (range (inner i)) (range (outer j))) : False := by
  let tri : (i j : Fin 3) → Path (m i) (m j) := three
    (three (Path.refl _) (arc 2) (arc 1).symm)
    (three (arc 2).symm (Path.refl _) (arc 0))
    (three (arc 1) (arc 0).symm (Path.refl _))
  let p : Fin 5 → ℂ := Fin.cases x (Fin.cases y m)
  let edge : (i j : Fin 5) → Path (p i) (p j) := fun i => Fin.cases
    (Fin.cases (Path.refl x) (Fin.cases short inner))
    (Fin.cases
      (Fin.cases short.symm (Fin.cases (Path.refl y) outer))
      (fun k => Fin.cases (inner k).symm (Fin.cases (outer k).symm (tri k)))) i
  apply no_kFive_almost_embedding p edge
  · intro i j he
    by_contra hij
    fin_cases i <;> fin_cases j <;> first
      | exact hij rfl | exact hxy he | exact hxy he.symm | exact hx _ he | exact hx _ he.symm
      | exact hy _ he | exact hy _ he.symm
      | exact (hm.ne (by decide)) he
  · intro i j k l hij hkl hik hil hjk hjl s t
    have hd {a b c d : ℂ} {f : Path a b} {g : Path c d}
        (h : Disjoint (range f) (range g)) : f s ≠ g t :=
      fun e => Set.disjoint_left.mp h (mem_range_self s) (e ▸ mem_range_self t)
    have checked (i j k l : Fin 5) (hij : i < j) (hkl : k < l) (hik : i < k)
        (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
        Disjoint (range (edge i j)) (range (edge k l)) := by
      have h := pairs_list i j k l hij hkl hik hil hjk hjl
      simp only [List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq] at h
      rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h <;>
        obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      · exact harc 2
      · exact hpair 0 1 (by decide)
      · exact hpair 1 0 (by decide)
      · change Disjoint (range short) (range (arc 1).symm)
        simpa only [Path.symm_range] using harc 1
      · exact hpair 0 2 (by decide)
      · exact hpair 2 0 (by decide)
      · exact harc 0
      · exact hpair 1 2 (by decide)
      · exact hpair 2 1 (by decide)
      · exact hin 0
      · change Disjoint (range (inner 1)) (range (arc 1).symm)
        simpa only [Path.symm_range] using hin 1
      · exact hin 2
      · exact hout 0
      · change Disjoint (range (outer 1)) (range (arc 1).symm)
        simpa only [Path.symm_range] using hout 1
      · exact hout 2
    rcases lt_or_gt_of_ne hik with h | h
    · exact hd (checked i j k l hij hkl h hil hjk hjl)
    · exact hd (checked k l i j hkl hij h hjk.symm hil.symm hjl.symm).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_008

-- Source: TbeOp4000/BarrierTopology.lean
section _Consolidated_009

/-!
# A neighborhood criterion from circle barriers

A compact circle separating the image of its center from images of exterior points yields
a neighborhood in the range on which the inverse of the map is small.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Filter Function Topology Complex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

/-- If arbitrarily small intact circles separate the images of their centers from the images
of exterior points, a continuous injection on a co-countable set is an embedding. -/
theorem isEmbedding_of_circle_barriers {S : Set ℂ} (hS : Sᶜ.Countable) {f : ℂ → ℂ}
    (hf : ContinuousOn f S) (hi : InjOn f S)
    (hb : ∀ c ∈ S, ∀ y ∈ S, ∀ r : ℝ, 0 < r → sphere c r ⊆ S → r < dist y c →
      ¬ JoinedIn (f '' sphere c r)ᶜ (f c) (f y)) :
    IsEmbedding (S.domRestrict f) := by
  refine IsEmbedding.mk' _ (fun a b he => Subtype.ext (hi a.prop b.prop he)) fun x => ?_
  apply le_antisymm _ hf.domRestrict.continuousAt.tendsto.le_comap
  intro U hU
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hU
  have hrad := hS.image (fun z => dist z x.val)
  obtain ⟨r, hclear, hr⟩ := (hrad.dense_compl ℝ).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr hε)
  have hC : sphere x.val r ⊆ S := by
    intro z hz
    by_contra h
    exact hclear ⟨z, h, hz⟩
  have hclosed := ((isCompact_sphere x.val r).image_of_continuousOn (hf.mono hC)).isClosed
  have hx : f x.val ∉ f '' sphere x.val r := by
    rintro ⟨z, hz, he⟩
    have heq := hi (hC hz) x.prop he
    exact hr.1.ne (by simpa [heq] using hz)
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp (hclosed.isOpen_compl.mem_nhds hx)
  apply mem_comap.mpr
  refine ⟨ball (f x.val) δ, ball_mem_nhds _ hδ, ?_⟩
  intro y hy
  apply hsub
  change dist y.val x.val < ε
  by_contra! hn
  apply hb x.val x.prop y.val y.prop r hr.1 hC (hr.2.trans_le hn)
  exact ((Metric.isPathConnected_ball hδ).joinedIn _ (mem_ball_self hδ) _ hy).mono hball

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_009

-- Source: TbeOp4000/Geometry.lean
section _Consolidated_010

/-!
# A plane with countably many points removed

An injective continuous map of a co-countable planar subspace into the plane is an embedding.
Around each point choose arbitrarily small circles missing the deleted set. A path across the
image of such a circle, together with a double wheel, would almost embed the complete graph
on five vertices into the plane.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Function Topology Complex
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private theorem disjoint_mapped_paths {S A B : Set ℂ} {f : ℂ → ℂ} (hi : InjOn f S)
    (ha : A ⊆ S) (hb : B ⊆ S) (hd : Disjoint A B)
    {a b c d : ℂ} (e : JoinedIn (f '' A) a b) (g : JoinedIn (f '' B) c d) :
    Disjoint (range e.somePath) (range g.somePath) := by
  apply disjoint_left.mpr
  rintro _ ⟨s, rfl⟩ ⟨t, ht⟩
  obtain ⟨z, hz, he⟩ := e.somePath_mem s
  obtain ⟨w, hw, hg⟩ := g.somePath_mem t
  have eq := hi (ha hz) (hb hw) (he.trans (ht.symm.trans hg.symm))
  exact disjoint_left.mp hd hz (eq ▸ hw)

private theorem circle_barrier {S : Set ℂ} (hS : Sᶜ.Countable) {f : ℂ → ℂ}
    (hf : ContinuousOn f S) (hi : InjOn f S) {x y : ℂ} (hx : x ∈ S) (hy : y ∈ S)
    {r : ℝ} (hr : 0 < r) (hC : sphere x r ⊆ S) (hxy : r < dist y x) :
    ¬ JoinedIn (f '' sphere x r)ᶜ (f x) (f y) := by
  intro short
  obtain ⟨m, hm, hmark, inner, outer, arc⟩ := wheel_paths hS hx hy hr hxy
  let A (i : Fin 3) := (ball x r ∪ {m i}) ∩ S
  let B (i : Fin 3) := ({z : ℂ | r < dist z x} ∪ {m i}) ∩ S
  let C (i : Fin 3) := sphere x r \ {m i}
  have hci (i : Fin 3) : C i ⊆ S := fun _ hz => hC hz.1
  have hmS (i : Fin 3) := hC (hmark i)
  have hmD (i : Fin 3) : dist (m i) x = r := hmark i
  have a (i : Fin 3) : JoinedIn (f '' A i) (f x) (f (m i)) :=
    (inner i).map (hf.mono inter_subset_right)
  have b (i : Fin 3) : JoinedIn (f '' B i) (f y) (f (m i)) :=
    (outer i).map (hf.mono inter_subset_right)
  have c (i : Fin 3) : JoinedIn (f '' C i) (f (m (i + 1))) (f (m (i + 2))) :=
    (arc (i + 1) (i + 2) i (by omega) (by omega)).map (hf.mono (hci i))
  refine theta_obstruction (f ∘ m) ?_ ?_ ?_ ?_ short.somePath (fun i => (a i).somePath)
    (fun i => (b i).somePath) (fun i => (c i).somePath) ?_ ?_ ?_ ?_
  · exact fun h => (dist_pos.mp (hr.trans hxy)).symm (hi hx hy h)
  · intro i h
    have e := hi hx (hmS i) h
    exact hr.ne (by simpa [← e] using hmD i)
  · intro i h
    have e := hi hy (hmS i) h
    exact hxy.ne' (by simpa [← e] using hmD i)
  · exact fun i j he => hm (hi (hmS i) (hmS j) he)
  · intro i
    apply disjoint_left.mpr
    rintro _ ⟨s, rfl⟩ ⟨t, he⟩
    have hz := (c i).somePath_mem t
    apply short.somePath_mem s
    exact he ▸ image_mono sdiff_subset hz
  · intro i
    apply disjoint_mapped_paths hi inter_subset_right (hci i) _ (a i) (c i)
    apply disjoint_left.mpr
    rintro z ⟨hz | he, _⟩ ⟨hs, hn⟩
    · exact (show dist z x < r from hz).ne (show dist z x = r from hs)
    · exact hn he
  · intro i
    apply disjoint_mapped_paths hi inter_subset_right (hci i) _ (b i) (c i)
    apply disjoint_left.mpr
    rintro z ⟨hz | he, _⟩ ⟨hs, hn⟩
    · exact (show r < dist z x from hz).ne' (show dist z x = r from hs)
    · exact hn he
  · intro i j h
    apply disjoint_mapped_paths hi inter_subset_right inter_subset_right _ (a i) (b j)
    apply disjoint_left.mpr
    rintro z ⟨hz | he, _⟩ ⟨hw | he', _⟩
    · exact (show dist z x < r from hz).asymm hw
    · exact (show dist z x < r from hz).ne ((show z = m j from he') ▸ hmD j)
    · exact (show r < dist z x from hw).ne' ((show z = m i from he) ▸ hmD i)
    · exact h (hm ((show z = m i from he).symm.trans he'))

private theorem complex_embedding {S : Set ℂ} (hS : Sᶜ.Countable)
    (g : S → ℂ) (hg : Continuous g) (hi : Injective g) : IsEmbedding g := by
  classical
  let f (z : ℂ) := if h : z ∈ S then g ⟨z, h⟩ else 0
  have he : S.domRestrict f = g := funext fun z => dite_eq_left z.prop
  have cf : ContinuousOn f S := continuousOn_iff_continuous_domRestrict.mpr (he ▸ hg)
  have fi : InjOn f S := by
    intro a ha b hb eq
    exact congrArg Subtype.val (hi (show g ⟨a, ha⟩ = g ⟨b, hb⟩ by simpa [f, ha, hb] using eq))
  rw [← he]
  apply isEmbedding_of_circle_barriers hS cf fi
  exact fun _ hx _ hy _ hr hC hxy => circle_barrier hS cf fi hx hy hr hC hxy

/-- Every continuous injection of a co-countable planar subspace into the plane is an
embedding. -/
theorem isEmbedding_of_cocountable {S : Set (ℝ × ℝ)} (hS : Sᶜ.Countable)
    (g : S → ℝ × ℝ) (hg : Continuous g) (hinj : Injective g) : IsEmbedding g := by
  let e := Complex.equivRealProdCLM.toHomeomorph
  let h : (e ⁻¹' S : Set ℂ) ≃ₜ S := e.sets rfl
  have H := complex_embedding (S := e ⁻¹' S) (hS.preimage e.injective) (e.symm ∘ g ∘ h)
    (e.symm.continuous.comp (hg.comp h.continuous)) (e.symm.injective.comp (hinj.comp h.injective))
  have E := e.isEmbedding.comp (H.comp h.symm.isEmbedding)
  convert E using 1
  funext a
  simp only [comp_apply, Homeomorph.apply_symm_apply]

end TopologyByExample.OpenProblems.Solutions.TbeOp4000

end
end _Consolidated_010
