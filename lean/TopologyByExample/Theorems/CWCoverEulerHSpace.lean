/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCoverEulerTransfer
public import TopologyByExample.Theorems.CWTorsionCover
public import TopologyByExample.Theorems.CWAbelian

/-!
# A rationally acyclic compact CW H-space is simply connected

Lift a family of left multiplications along a path joining two points over the
unit. The unit homotopies identify the endpoints of the lifted family up to
homotopy with the identity and a deck transformation. The transfer and Euler
characteristic then force a finite universal covering to have one sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped HSpaces unitInterval

namespace TopologyByExample.CWComplexes

universe u

variable {E X : Type u} [TopologicalSpace E] [TopologicalSpace X] {q : E → X}

private lemma lift_unit (hp : IsCoveringMap q) {x : X} {f : C(X, X)}
    (H : f.HomotopyRel (ContinuousMap.id X) {x}) :
    ∃ A : C(E, E), A.Homotopic (ContinuousMap.id E) ∧
      (∀ y, q (A y) = f (q y)) ∧ ∀ y, q y = x → A y = y := by
  let F : C(I × E, X) := ⟨fun p ↦ H.symm (p.1, q p.2),
    H.symm.continuous.comp (continuous_fst.prodMk (hp.continuous.comp continuous_snd))⟩
  have h0 (y : E) : F (0, y) = q (ContinuousMap.id E y) :=
    H.symm.toHomotopy.map_zero_left _
  let L := hp.liftHomotopy F (ContinuousMap.id E) h0
  have hl (t : I) (y : E) : q (L (t, y)) = H.symm (t, q y) :=
    congrFun (hp.liftHomotopy_lifts F _ h0) (t, y)
  refine ⟨⟨fun y ↦ L (1, y), by fun_prop⟩, ContinuousMap.Homotopic.symm ⟨{
    toContinuousMap := L
    map_zero_left := hp.liftHomotopy_zero F _ h0
    map_one_left := fun _ ↦ rfl }⟩,
    fun y ↦ (hl 1 y).trans (H.symm.toHomotopy.map_one_left _), fun y hy ↦ ?_⟩
  have hh : (fun t : I ↦ L (t, y)) = fun _ ↦ y := by
    refine hp.eq_of_comp_eq (by fun_prop) continuous_const (funext fun t ↦ ?_) 0
      (hp.liftHomotopy_zero F _ h0 y)
    exact (hl t y).trans (H.symm.eq_fst t hy)
  exact congrFun hh 1

/-- A deck transformation of a path-connected covering of an H-space is
homotopic to the identity. -/
theorem hSpace_deck_homotopic [HSpace X] [PathConnectedSpace E] (hp : IsCoveringMap q)
    (a : E) (ha : q a = HSpace.e) (d : C(E, E)) (hd : ∀ y, q (d y) = q y) :
    d.Homotopic (ContinuousMap.id E) := by
  obtain ⟨A, hA, hqA, hfixA⟩ := lift_unit hp HSpace.eHmul
  obtain ⟨D, _, hqD, hfixD⟩ := lift_unit hp HSpace.hmulE
  let γ := PathConnectedSpace.somePath a (d a)
  let F : C(I × E, X) := ⟨fun p ↦ q (γ p.1) ⋀ q p.2,
    HSpace.hmul.continuous.comp ((hp.continuous.comp (γ.continuous.comp continuous_fst)).prodMk
      (hp.continuous.comp continuous_snd))⟩
  have h0 (y : E) : F (0, y) = q (A y) := by
    change (q (γ 0) ⋀ q y) = _
    rw [γ.source, ha, hqA]
    rfl
  let L := hp.liftHomotopy F A h0
  have hl (t : I) (y : E) : q (L (t, y)) = q (γ t) ⋀ q y :=
    congrFun (hp.liftHomotopy_lifts F _ h0) (t, y)
  have he : (fun t : I ↦ L (t, a)) = fun t ↦ D (γ t) := by
    refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun t ↦ ?_) 0 ?_
    · simp only [Function.comp_apply, hl, ha, hqD]
      rfl
    · rw [γ.source]
      exact (hp.liftHomotopy_zero F _ h0 a).trans ((hfixA a ha).trans (hfixD a ha).symm)
  have hend : (fun y ↦ L (1, y)) = d.comp A := by
    refine hp.eq_of_comp_eq (by fun_prop) (d.comp A).continuous (funext fun y ↦ ?_) a ?_
    · simp only [Function.comp_apply, hl, γ.target, ContinuousMap.comp_apply, hd, ha, hqA]
      rfl
    · rw [congrFun he 1, γ.target, hfixD (d a) ((hd a).trans ha), ContinuousMap.comp_apply,
        hfixA a ha]
  have hh : A.Homotopic (d.comp A) := ⟨{
    toContinuousMap := L
    map_zero_left := hp.liftHomotopy_zero F _ h0
    map_one_left := congrFun hend }⟩
  exact (ContinuousMap.Homotopic.comp (.refl d) hA.symm).trans (hh.symm.trans hA)

/-- Every path-connected finite regular cover of a compact rationally acyclic
CW H-space has trivial deck group. -/
theorem hSpace_cover_subsingleton [HSpace X] [CWComplexSpace X] [CompactSpace X]
    [RationallyAcyclicSpace X] [PathConnectedSpace E] {G : Type u} [Group G] [Finite G]
    [MulAction G E] (hq : IsQuotientCoveringMap q G) : Subsingleton G := by
  classical
  let := Fintype.ofFinite G
  have := hq.toContinuousConstSMul
  obtain ⟨a, ha⟩ := hq.surjective HSpace.e
  have : RationallyAcyclicSpace E := CoverTransfer.acyclic hq fun g ↦
    hSpace_deck_homotopic hq.isCoveringMap a ha _ (fun _ ↦ hq.map_smul g)
  have he : Fintype.card G = 1 := by
    apply covering_acyclic_card_one hq.isCoveringMap
    intro x
    obtain ⟨y, hy⟩ := hq.surjective x
    exact ⟨(hq.fiberEquivGroup ⟨y, hy⟩).trans (Fintype.equivFin G)⟩
  exact Fintype.card_le_one_iff_subsingleton.mp he.le

/-- A rationally acyclic compact CW complex admitting an H-space structure
is simply connected. -/
theorem cw_rationallyAcyclic_hSpace_simplyConnected [CWComplexSpace X] [CompactSpace X]
    [h : RationallyAcyclicSpace X] [hH : AdmitsHSpaceStructure X] : SimplyConnectedSpace X := by
  have := h.pathConnected
  have := cw_locallyPathConnected (X := X)
  have := cw_compact_finitelyGeneratedHomology (X := X)
  have := pathConnected_admitsHSpaceStructure_abelianFundamentalGroup (X := X)
  have hf := rationallyAcyclic_fgHomology_abelian_finiteFundamentalGroup (X := X)
  obtain ⟨hs⟩ := hH.out
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have := hf.out x
  have : Finite (FundamentalGroup X x)ᵐᵒᵖ := Finite.of_equiv _ MulOpposite.opEquiv
  have := hSpace_cover_subsingleton
    (PathCover.quotientCover (x := x) cw_compact_semilocallySimple)
  have : Subsingleton (FundamentalGroup X x) := MulOpposite.opEquiv.subsingleton
  have he : (.of ⟦γ⟧ : FundamentalGroup X x) = (1 : FundamentalGroup X x) := Subsingleton.elim _ _
  exact Quotient.exact (congrArg CategoryTheory.End.asHom he)

end TopologyByExample.CWComplexes
