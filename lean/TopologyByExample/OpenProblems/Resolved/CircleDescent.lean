/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Topology.PartitionOfUnity
public import TopologyByExample.OpenProblems.Resolved.CircleRank
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCpPart02
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer014

/-!
# Circle maps through compact quotients

A partition of unity on the base averages real angles. Although the angles depend
on the local choice, their increments along connected fibres do not. This removes
openness from the descent argument of TBE-J-00056. It suffices that the particular
circle map being descended have a real angle on each fibre.

The local angle lemma adapts the proof of Descent.local_lift written by Codex
under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Opit1GeneralContinuaAlgCp

variable {X Y : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  [TopologicalSpace Y] [T2Space Y] {p : X → Y} {f : X → Circle}

/-- A continuous angle along one fibre extends as an angle on a saturated neighbourhood. -/
private theorem angle_near_fibre (hp : Continuous p) (hf : Continuous f) (y : Y)
    (hu : ∃ u : ↥(p ⁻¹' {y}) → ℝ, Continuous u ∧ ∀ z, Circle.exp (u z) = f z) :
    ∃ (V : Set Y) (A : X → ℝ), IsOpen V ∧ y ∈ V ∧
      (∀ x, p x ∈ V → ContinuousAt A x) ∧ ∀ x, Circle.exp (A x) = f x := by
  obtain ⟨u, cu, eu⟩ := hu
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq (isClosed_singleton.preimage hp)
    (⟨u, cu⟩ : C(↥(p ⁻¹' {y}), ℝ))
  let r x := f x / Circle.exp (g x)
  have hr : Continuous (fun x ↦ (r x : ℂ)) :=
    continuous_subtypeVal.comp (hf.div' (Circle.exp.continuous.comp g.continuous))
  let B := {x | (r x : ℂ) ∈ Complex.slitPlane}
  have ho : IsOpen B := Complex.isOpen_slitPlane.preimage hr
  refine ⟨(p '' Bᶜ)ᶜ, fun x ↦ Complex.arg (r x) + g x,
    (hp.isClosedMap _ ho.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, eq⟩
    have h : g x = u ⟨x, eq⟩ := DFunLike.congr_fun hg ⟨x, eq⟩
    apply hx
    change (r x : ℂ) ∈ Complex.slitPlane
    simp only [r, h, eu, div_self', Circle.coe_one]
    exact Complex.one_mem_slitPlane
  · intro x hx
    have hb : x ∈ B := by
      by_contra h
      exact hx ⟨x, h, rfl⟩
    exact ((Complex.continuousAt_arg hb).comp (f := fun x ↦ (r x : ℂ))
      hr.continuousAt).add g.continuous.continuousAt
  · intro x
    rw [Circle.exp_add, Circle.exp_arg]
    exact div_mul_cancel _ _

/-- Descent modulo exponentials along any surjection of compact Hausdorff spaces
with connected fibres, provided that the given map lifts on each fibre. -/
theorem descend_of_fibre_angles (hp : Continuous p) (hs : Surjective p)
    (hc : ∀ y, ConnectedSpace ↥(p ⁻¹' {y})) (hf : Continuous f)
    (hl : ∀ y, ∃ u : ↥(p ⁻¹' {y}) → ℝ, Continuous u ∧ ∀ z, Circle.exp (u z) = f z) :
    ∃ (g : Y → Circle) (F : X → ℝ), Continuous g ∧ Continuous F ∧
      ∀ x, f x = g (p x) * Circle.exp (F x) := by
  classical
  have : CompactSpace Y := ⟨by simpa only [image_univ, hs.range_eq] using
    (isCompact_univ.image hp)⟩
  choose V A hv hy ha he using fun y ↦ angle_near_fibre hp hf y (hl y)
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover V hv
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩)
  let W : T → Set Y := fun i ↦ V i.val
  have hW : univ ⊆ ⋃ i : T, W i := by
    intro y h
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hT h)
    exact mem_iUnion.mpr ⟨⟨z, hz⟩, hyz⟩
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ W (fun i ↦ hv i) hW
  let F x := ∑ i : T, ρ i (p x) * A i.val x
  have hF : Continuous F := by
    refine continuous_finsetSum _ fun i _ ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases h : p x ∈ tsupport (ρ i)
    · exact ((ρ i).continuous.comp hp).continuousAt.mul (ha _ x (hρ i h))
    · apply (continuousAt_const (y := (0 : ℝ))).congr
      filter_upwards [hp.continuousAt.eventually (notMem_tsupport_iff_eventuallyEq.mp h)]
        with z hz
      rw [show ρ i (p z) = 0 from hz, zero_mul]
  choose s hs' using (show ∀ y, ∃ x, p x = y from hs)
  have inc (x : X) : F x - F (s (p x)) = A (p x) x - A (p x) (s (p x)) := by
    have hsum : ∑ i : T, ρ i (p x) = 1 := by
      simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one (mem_univ (p x))
    unfold F
    rw [hs', ← Finset.sum_sub_distrib, ← one_mul (A _ x - _), ← hsum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [← mul_sub]
    by_cases hi : ρ i (p x) = 0
    · rw [hi, zero_mul, zero_mul]
    have hxi : p x ∈ V i.val := hρ i (subset_tsupport _ hi)
    have hn := Descent.normalized hp hs (hc (p x)) (A := A i.val) (B := A (p x))
      (fun w hw ↦ ha _ w (hw.symm ▸ hxi)) (fun w hw ↦ ha _ w (hw.symm ▸ hy (p x)))
      (fun w ↦ (he _ w).trans (he _ w).symm)
    exact congrArg (ρ i (p x) * ·) (by linarith [hn x rfl, hn _ (hs' (p x))])
  let g y := f (s y) / Circle.exp (F (s y))
  have eq (x : X) : g (p x) = f x / Circle.exp (F x) := by
    have h := congrArg Circle.exp (inc x)
    simp only [Circle.exp_sub, he] at h
    unfold g
    exact div_eq_div_iff_mul_eq_mul.mpr (by
      simpa [mul_comm] using div_eq_div_iff_mul_eq_mul.mp h)
  refine ⟨g, F, (hp.isClosedMap.isQuotientMap hp hs).continuous_iff.mpr ?_, hF,
    fun x ↦ by rw [eq, div_mul_cancel]⟩
  rw [show g ∘ p = fun x ↦ f x / Circle.exp (F x) from funext eq]
  exact hf.div' (Circle.exp.continuous.comp hF)

/-- Tree-like fibres suffice for descent without openness. -/
theorem descend_tree_like (hp : Continuous p) (hs : Surjective p)
    (ht : ∀ y, IsTreeLikeContinuum ↥(p ⁻¹' {y})) (f : X → Circle) (hf : Continuous f) :
    ∃ (g : Y → Circle) (F : X → ℝ), Continuous g ∧ Continuous F ∧
      ∀ x, f x = g (p x) * Circle.exp (F x) :=
  descend_of_fibre_angles hp hs (fun y ↦ (ht y).1.1.2.2.1) hf fun y ↦
    tree_cover_lift _ (ht y) _ (hf.comp continuous_subtypeVal)

/-- Independent circle maps exclude all surjections onto solenoids with tree-like fibres. -/
theorem no_solenoid_quotient (hx : ¬ DependentPairs X) (hy : PearlTopologyProceedings1.IsSolenoid Y)
    (hp : Continuous p) (hs : Surjective p)
    (ht : ∀ y, IsTreeLikeContinuum ↥(p ⁻¹' {y})) : False :=
  hx (dependent_of_pullback p hp (descend_tree_like hp hs ht) (dependent_of_solenoid hy))

omit [T2Space X] in
/-- Pullback along a compact Hausdorff quotient with connected fibres reflects the
existence of a continuous argument. Each lift is constant along each fibre. -/
theorem angle_of_pullback (hp : Continuous p) (hs : Surjective p)
    (hc : ∀ y, ConnectedSpace ↥(p ⁻¹' {y})) (g : Y → Circle) (A : X → ℝ)
    (ha : Continuous A) (he : ∀ x, Circle.exp (A x) = g (p x)) :
    ∃ B : Y → ℝ, Continuous B ∧ ∀ y, Circle.exp (B y) = g y := by
  choose s h using (show ∀ y, ∃ x, p x = y from hs)
  refine ⟨A ∘ s, (hp.isClosedMap.isQuotientMap hp hs).continuous_iff.mpr ?_,
    fun y ↦ by simp only [comp_apply, he, h]⟩
  suffices A ∘ s ∘ p = A by rwa [Function.comp_assoc, this]
  funext x
  let S := p ⁻¹' {p x}
  have : ConnectedSpace ↥S := hc (p x)
  have eq := Circle.isCoveringMap_exp.eq_of_comp_eq
    (ha.comp (continuous_subtypeVal (p := fun z ↦ z ∈ S))) (continuous_const (y := A x))
    (by
      funext z
      simp only [Function.comp_apply, he, show p z.val = p x from z.property])
    ⟨x, rfl⟩ rfl
  exact congrFun eq ⟨s (p x), h _⟩

namespace CircleRank

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- Precomposition of circle maps. -/
noncomputable def precompose (q : C(A, B)) :
    Additive C(B, Circle) →ₗ[ℤ] Additive C(A, Circle) :=
  AddMonoidHom.toIntLinearMap {
    toFun := fun g ↦ Additive.ofMul (g.toMul.comp q)
    map_add' := by intros; rfl
    map_zero' := rfl }

/-- The pullback on circle classes induced by a continuous map. -/
noncomputable def pullback (q : C(A, B)) : Classes B →ₗ[ℤ] Classes A :=
  (liftable B).mapQ (liftable A) (precompose q) (by
    rintro g ⟨u, hu, he⟩
    exact ⟨u ∘ q, hu.comp q.continuous, fun x ↦ he (q x)⟩)

omit [T2Space X] in
/-- Surjections with connected fibres induce injections on circle classes. -/
theorem injective_pullback (q : C(X, Y)) (hs : Surjective q)
    (hc : ∀ y, ConnectedSpace ↥(q ⁻¹' {y})) : Injective (pullback q) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro a
  obtain ⟨g, rfl⟩ := Submodule.Quotient.mk_surjective (liftable Y) a
  intro h
  obtain ⟨u, hu, he⟩ := (Submodule.Quotient.mk_eq_zero (liftable X)
    (x := precompose q g)).mp h
  exact (Submodule.Quotient.mk_eq_zero _).mpr
    (angle_of_pullback q.continuous hs hc g.toMul u hu he)

/-- Pullback identifies the groups of circle classes if the fibres are connected
and all their circle maps admit real angles. -/
noncomputable def pullbackEquiv (q : C(X, Y)) (hs : Surjective q)
    (hc : ∀ y, ConnectedSpace ↥(q ⁻¹' {y}))
    (hl : ∀ y, ∀ f : ↥(q ⁻¹' {y}) → Circle, Continuous f →
      ∃ u : ↥(q ⁻¹' {y}) → ℝ, Continuous u ∧ ∀ z, Circle.exp (u z) = f z) :
    Classes Y ≃ₗ[ℤ] Classes X := by
  refine LinearEquiv.ofBijective (pullback q) ⟨injective_pullback q hs hc, ?_⟩
  intro b
  obtain ⟨f, rfl⟩ := Submodule.Quotient.mk_surjective (liftable X) b
  obtain ⟨g, u, hg, hu, he⟩ := descend_of_fibre_angles q.continuous hs hc f.toMul.continuous
    (fun y ↦ hl y _ (f.toMul.continuous.comp continuous_subtypeVal))
  let a := Additive.ofMul (⟨g, hg⟩ : C(Y, Circle))
  refine ⟨(liftable Y).mkQ a, Eq.symm ((Submodule.Quotient.eq (liftable X)
    (x := f) (y := precompose q a)).mpr ⟨u, hu, ?_⟩)⟩
  intro x
  change Circle.exp (u x) = f.toMul x / g (q x)
  rw [he, mul_div_cancel_left]

/-- Quotienting by tree-like fibres preserves integral circle rank. -/
theorem rank_tree_like (hp : Continuous p) (hs : Surjective p)
    (ht : ∀ y, IsTreeLikeContinuum ↥(p ⁻¹' {y})) :
    Module.rank ℤ (Classes Y) = Module.rank ℤ (Classes X) :=
  (pullbackEquiv ⟨p, hp⟩ hs (fun y ↦ (ht y).1.1.2.2.1)
    (fun y ↦ tree_cover_lift _ (ht y))).rank_eq

open Cardinal

/-- Every Hausdorff quotient of the generic curve by tree-like fibres has
countably infinite circle rank, ruling out all finite-rank targets. -/
theorem quotient_rank {T : Tower} (C : CoverTower T) (hT : T.Generic)
    (h0 : Subsingleton (T.obj 0).V)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z)
    (q : C.seq.Space ht → Y) (hq : Continuous q) (hs : Surjective q)
    (hf : ∀ y, IsTreeLikeContinuum ↥(q ⁻¹' {y})) :
    Module.rank ℤ (Classes Y) = ℵ₀ :=
  (rank_tree_like hq hs hf).trans (tower_rank C hT h0 ht)

end CircleRank

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
