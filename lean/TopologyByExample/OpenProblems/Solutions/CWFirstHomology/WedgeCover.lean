/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Operators.WedgeAt

/-!
# Infinite fundamental groups of self-wedges

Suppose a T₁ space `X` has a covering with normal total space in which two different
points of a fibre can be joined by a path.
Pull the covering back along the fold map from the self-wedge to `X`. The given path in
one copy of the covering space and its reverse in the other form a loop in this pullback.
A circle-valued function detects one turn along that loop. Since projection of the
pullback induces an injection on fundamental groups, the wedge has infinite fundamental
group. The antipodal covering gives the example of the real projective plane.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.WedgeCover

variable {X E W : Type*} [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace W]

/-- A pullback of a covering projection induces an injection on based fundamental groups. -/
theorem pullback_injective {p : E → X} (hp : IsCoveringMap p) (f : C(W, X))
    (z : {w : W × E // f w.1 = p w.2}) :
    Function.Injective (FundamentalGroup.map
      ⟨fun w : {w : W × E // f w.1 = p w.2} ↦ w.val.1, continuous_subtypeVal.fst⟩ z) := by
  let P := {w : W × E // f w.1 = p w.2}
  let fst : C(P, W) := ⟨fun w ↦ w.val.1, continuous_subtypeVal.fst⟩
  let snd : C(P, E) := ⟨fun w ↦ w.val.2, continuous_subtypeVal.snd⟩
  suffices hi : Function.Injective (fun q : Path.Homotopic.Quotient z z ↦ q.map fst) by
    rintro ⟨q⟩ ⟨r⟩ h
    exact congrArg CategoryTheory.End.of (hi (congrArg CategoryTheory.End.asHom h))
  intro q r
  induction q using Path.Homotopic.Quotient.ind with
  | mk q =>
  induction r using Path.Homotopic.Quotient.ind with
  | mk r =>
  change Path.Homotopic.Quotient.mk (q.map fst.continuous) =
    Path.Homotopic.Quotient.mk (r.map fst.continuous) → _
  rw [Path.Homotopic.Quotient.eq, Path.Homotopic.Quotient.eq]
  rintro ⟨H⟩
  let G := H.compContinuousMap f
  let K := hp.liftHomotopyRel G
    (f₀' := snd.comp q.toContinuousMap) (f₁' := snd.comp r.toContinuousMap)
    ⟨0, .inl rfl, by simp⟩ (funext fun t ↦ (q t).property.symm)
      (funext fun t ↦ (r t).property.symm)
  have hK (u : I × I) : f (H u) = p (K u) := by
    exact (congr_fun (hp.liftHomotopy_lifts G.toContinuousMap (snd.comp q.toContinuousMap)
      (fun t ↦ (G.apply_zero t).trans (q t).property)) u).symm
  refine ⟨{ toContinuousMap := ⟨fun u ↦ ⟨(H u, K u), hK u⟩,
              (H.continuous.prodMk K.continuous).subtype_mk _⟩
            map_zero_left := fun t ↦ Subtype.ext (Prod.ext (H.apply_zero t) (K.apply_zero t))
            map_one_left := fun t ↦ Subtype.ext (Prod.ext (H.apply_one t) (K.apply_one t))
            prop' := fun s t ht ↦ Subtype.ext (Prod.ext (H.prop s t ht) (K.prop s t ht)) }⟩

/-- A circle-valued function which winds once on a loop rules out a finite fundamental group.
The loop here is given as two paths with compatible real lifts. -/
theorem infinite_of_winding (f : C(W, AddCircle (1 : ℝ))) {a b : W}
    (u : Path a b) (v : Path b a) (s t : C(I, ℝ))
    (hs : ∀ i, (s i : AddCircle (1 : ℝ)) = f (u i))
    (ht : ∀ i, (t i : AddCircle (1 : ℝ)) = f (v i))
    (hs₀ : s 0 = 0) (hst : s 1 = t 0) (ht₁ : t 1 = 1) :
    Infinite (FundamentalGroup W a) := by
  let c : ℝ → AddCircle (1 : ℝ) := (↑)
  let cov := AddCircle.isAddQuotientCoveringMap_coe (1 : ℝ)
  let e : c ⁻¹' {f a} := ⟨s 0, (hs 0).trans (congrArg f u.source)⟩
  let g := (cov.fundamentalGroupToMulOpposite e).comp (FundamentalGroup.map f a)
  let γ : FundamentalGroup W a := .of (.mk (u.trans v))
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := isOfFinOrder_iff_pow_eq_one.mp (isOfFinOrder_of_finite γ)
  have hzero : g γ = 1 := (isOfFinOrder_iff_eq_one _).mp
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, hn', map_one]⟩)
  have he := cov.fundamentalGroupToMulOpposite_eq_one_iff.mp hzero
  change cov.isCoveringMap.monodromy
    (.mk ((u.trans v).map f.continuous)) e = e at he
  rw [Path.map_trans, Path.Homotopic.Quotient.mk_trans,
    IsCoveringMap.monodromy_trans_apply] at he
  have hu := cov.isCoveringMap.monodromy_eq_apply_one
    (γ := u.map f.continuous) (e := e) (Γ := s) (funext hs) rfl
  have hv := cov.isCoveringMap.monodromy_eq_apply_one
    (γ := v.map f.continuous) (Γ := t) (funext ht) (hst.symm.trans hu.symm)
  rw [he, ht₁] at hv
  exact zero_ne_one (hs₀.symm.trans hv)

/-- Separate one point of a closed discrete fibre from the others, sending the whole
fibre to zero modulo one. -/
private theorem exists_height [T1Space X] [NormalSpace E] {p : E → X} (hp : IsCoveringMap p)
    {a b : E} (hne : a ≠ b) (heq : p a = p b) :
    ∃ h : C(E, ℝ), h a = 0 ∧ h b = 1 ∧
      ∀ y, p y = p a → (h y : AddCircle (1 : ℝ)) = 0 := by
  let F := p ⁻¹' {p a}
  have hd : IsDiscrete F := isDiscrete_iff_discreteTopology.mpr (hp (p a)).1
  have hc : IsClosed F := isClosed_singleton.preimage hp.continuous
  have hs : IsClosed ({a} : Set E) :=
    isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr rfl) hd hc
  have ht : IsClosed (F \ {a}) := isClosed_of_subset_discrete_closed sdiff_subset hd hc
  obtain ⟨h, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed hs ht disjoint_sdiff_self_right
  refine ⟨h, h₀ (mem_singleton a), h₁ (show b ∈ F \ {a} from ⟨heq.symm, hne.symm⟩), ?_⟩
  intro y hy
  by_cases ha : y = a
  · have hya : h y = 0 := h₀ ha
    simp [hya]
  · have hyb : h y = 1 := h₁ (show y ∈ F \ {a} from ⟨hy, ha⟩)
    rw [hyb, AddCircle.coe_period]

open WedgeAt

/-- A self-wedge has infinite fundamental group at the wedge point if a covering has two
distinct points in the fibre over it joined by a path in the total space. -/
theorem infinite_selfWedge [T1Space X] [NormalSpace E] {p : E → X} (hp : IsCoveringMap p)
    {a b : E} (hne : a ≠ b) (heq : p a = p b) (γ : Path a b) :
    Infinite (FundamentalGroup (WedgeAt X X (p a) (p a)) glue) := by
  classical
  let x := p a
  let D := WedgeAt X X x x
  let fold : C(D, X) := ⟨paste id id, continuous_paste continuous_id continuous_id rfl⟩
  let P := {w : D × E // fold w.1 = p w.2}
  let z₀ : P := ⟨(glue, a), rfl⟩
  let z₁ : P := ⟨(glue, b), heq⟩
  suffices h : Infinite (FundamentalGroup P z₀) from
    Infinite.of_injective _ (pullback_injective hp fold z₀)
  obtain ⟨h, ha, hb, hf⟩ := exists_height hp hne heq
  let π : P → D := fun z ↦ z.val.1
  have hπ : Continuous π := continuous_subtypeVal.fst
  let L := π ⁻¹' range (inl (x₀ := x) (y₀ := x))
  let R := π ⁻¹' range (inr (x₀ := x) (y₀ := x))
  let F : P → AddCircle (1 : ℝ) := fun z ↦ if z ∈ L then ↑(h z.val.2) else 0
  have hL (z : P) (hz : z ∈ L) : F z = ↑(h z.val.2) := ite_eq_left hz
  have hR (z : P) (hz : z ∈ R) : F z = 0 := by
    by_cases hz' : z ∈ L
    · have hz₀ : π z = glue := by
        have hi : π z ∈ range inl ∩ range inr := ⟨hz', hz⟩
        rwa [WedgeAt.range_inl_inter_range_inr, mem_singleton_iff] at hi
      rw [hL z hz']
      exact hf _ (z.property.symm.trans (congrArg fold hz₀))
    · exact ite_eq_right hz'
  have hF : Continuous F := by
    have hl : IsClosed L := (isClosedEmbedding_inl isClosed_singleton).isClosed_range.preimage hπ
    have hr : IsClosed R := (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage hπ
    have hLR : L ∪ R = univ := by
      dsimp only [L, R]
      rw [← preimage_union, WedgeAt.range_inl_union_range_inr, preimage_univ]
    rw [← continuousOn_univ, ← hLR, continuousOn_union_iff_of_isClosed hl hr]
    have H : Continuous (fun z : P ↦ (h z.val.2 : AddCircle (1 : ℝ))) :=
      (AddCircle.continuous_mk' (1 : ℝ)).comp (h.continuous.comp continuous_subtypeVal.snd)
    exact ⟨H.continuousOn.congr hL, continuousOn_const.congr hR⟩
  let u : Path z₀ z₁ :=
    { toFun := fun t ↦ ⟨(inl (p (γ t)), γ t), paste_inl id id _⟩
      continuous_toFun :=
        ((WedgeAt.continuous_inl.comp (hp.continuous.comp γ.continuous)).prodMk
          γ.continuous).subtype_mk _
      source' := Subtype.ext (Prod.ext (by simp [x, z₀]) γ.source)
      target' := Subtype.ext (Prod.ext (by simp [x, z₁, ← heq]) γ.target) }
  let v : Path z₁ z₀ :=
    { toFun := fun t ↦ ⟨(inr (p (γ.symm t)), γ.symm t), paste_inr id id rfl _⟩
      continuous_toFun :=
        ((WedgeAt.continuous_inr.comp (hp.continuous.comp γ.symm.continuous)).prodMk
          γ.symm.continuous).subtype_mk _
      source' := Subtype.ext (Prod.ext (by simp [x, z₁, ← heq]) γ.symm.source)
      target' := Subtype.ext (Prod.ext (by simp [x, z₀]) γ.symm.target) }
  refine infinite_of_winding ⟨F, hF⟩ u v (h.comp γ.toContinuousMap) (.const I 1)
    (fun t ↦ (hL (u t) ⟨p (γ t), rfl⟩).symm) (fun t ↦ ?_) (by simp [ha]) (by simp [hb]) rfl
  exact (AddCircle.coe_period (1 : ℝ)).trans (hR (v t) ⟨p (γ.symm t), rfl⟩).symm

/-- Wedging two real projective planes gives an infinite fundamental group. -/
theorem projectivePlane_not_finiteFundamentalGroup (x : RealProjectivePlane) :
    ¬FiniteFundamentalGroupSpace (WedgeAt RealProjectivePlane RealProjectivePlane x x) := by
  let := RealProjectivePlane.t2Space
  let : PathConnectedSpace (EuclSphere 2) := euclSphere_pathConnected 1
  obtain ⟨a, rfl⟩ := RealProjectivePlane.surjective_ofSphere x
  let b : EuclSphere 2 := ⟨-a.val, by
    simp [mem_sphere_zero_iff_norm.mp a.property]⟩
  have hne : a ≠ b := by
    intro he
    have h : a.val = -a.val := congrArg Subtype.val he
    have hz : a.val = 0 := by
      ext i
      exact neg_eq_self.mp (congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v i) h.symm)
    simpa [hz] using mem_sphere_zero_iff_norm.mp a.property
  have heq := (RealProjectivePlane.ofSphere_eq_iff a b).mpr (Or.inr (neg_neg a.val).symm)
  have hi := infinite_selfWedge isCoveringMap_ofSphere hne heq
    (PathConnectedSpace.somePath a b)
  exact fun H ↦ hi.not_finite (H.out glue)

end TopologyByExample.OpenProblems.Solutions.WedgeCover
