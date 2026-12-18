/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneCircle
public import TopologyByExample.Theorems.DendriteDetection
import all TopologyByExample.Theorems.DendriteDetection
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import TopologyByExample.Theorems.PeanoRecognitionPinch
import TopologyByExample.Spaces.Circle
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Small circles in monotone images

A monotone Hausdorff quotient of a compact locally path connected space
with finitely generated fundamental groups has no arbitrarily small circles
if the quotient has dimension at most one. Use the winding numbers on the
source to find a common neighbourhood, and descend real arguments there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.PolishSpaces

universe u

variable {A Y : Type u} [TopologicalSpace A] [TopologicalSpace Y]

/-- Detect the image of a loop by an integral linear form on the abelianization. -/
private theorem winding_form (a : A) (r : C(A, Circle)) :
    ∃ φ : Additive (Group.Abelianization (FundamentalGroup A a)) →ₗ[ℤ] ℤ,
      ∀ g, φ (.ofMul (Group.Abelianization.of g)) = 0 ↔ FundamentalGroup.map r a g = 1 := by
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (r a)
  let f := e.toMonoidHom.comp (FundamentalGroup.map r a)
  let l := Group.Abelianization.lift f
  refine ⟨(MonoidHom.toAdditiveLeft l).toIntLinearMap, fun g ↦ ?_⟩
  change (l (Group.Abelianization.of g)).toAdd = 0 ↔ _
  rw [show l (Group.Abelianization.of g) = f g from Group.Abelianization.lift_apply_of f g]
  change (e (FundamentalGroup.map r a g)).toAdd = (1 : Multiplicative ℤ).toAdd ↔ _
  rw [Multiplicative.toAdd.injective.eq_iff, map_eq_one_iff e e.injective]

private theorem common_winding (p : C(A, Y)) (a : A) [Group.FG (FundamentalGroup A a)] :
    ∃ U ∈ 𝓝 (p a), ∀ g : FundamentalGroup A a,
      (∀ r : C(Y, Circle), (∀ y ∈ U, r y = 1) → FundamentalGroup.map (r.comp p) a g = 1) →
      ∀ r : C(Y, Circle), (∀ᶠ y in 𝓝 (p a), r y = 1) →
        FundamentalGroup.map (r.comp p) a g = 1 := by
  have : Group.FG (Group.Abelianization (FundamentalGroup A a)) :=
    Group.fg_of_surjective (Group.Abelianization.surjective_of _)
  have : Module.Finite ℤ (Additive (Group.Abelianization (FundamentalGroup A a))) :=
    Module.Finite.iff_addGroup_fg.mpr (GroupFG.iff_add_fg.mp this)
  choose φ hφ using fun r : C(Y, Circle) ↦ winding_form a (r.comp p)
  obtain ⟨U, hu, hU⟩ := common_region (p a) φ
  exact ⟨U, hu, fun g hg r hr ↦ (hφ r g).mp
    (hU _ (fun s hs ↦ (hφ s g).mpr (hg s hs)) r hr)⟩

/-- A circle-valued map killing all based loops has a real argument. -/
private theorem real_lift [PathConnectedSpace A] [LocallyPathConnectedSpace A]
    (f : C(A, Circle)) (a : A) (hf : ∀ g, FundamentalGroup.map f a g = 1) :
    ∃ l : C(A, ℝ), ∀ b, Circle.exp (l b) = f b := by
  obtain ⟨t, ht⟩ := Circle.exp_surjective (f a)
  obtain ⟨l, ⟨-, hl⟩, -⟩ :=
    Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts_of_range_le
      (f := f) (a₀ := a) ht (by
        rintro _ ⟨g, rfl⟩
        rw [hf]
        exact Subgroup.one_mem _)
  exact ⟨l, congrFun hl⟩

variable [CompactSpace A] [LocallyPathConnectedSpace A] [T2Space Y]

private theorem local_lift (p : C(A, Y)) (hp : Surjective p) (hc : HasConnectedFibers p)
    {U : Set Y} (ho : IsOpen U) (hu : IsPreconnected U) (a : A) (ha : p a ∈ U)
    (r : C(Y, Circle))
    (hr : ∀ g : FundamentalGroup (p ⁻¹' U) ⟨a, ha⟩,
      FundamentalGroup.map (r.comp p) a
        (FundamentalGroup.map (ContinuousMap.subtypeVal (p ⁻¹' U)) ⟨a, ha⟩ g) = 1) :
    ∃ l : C(U, ℝ), ∀ y, Circle.exp (l y) = r y := by
  let q : C(↥(p ⁻¹' U), U) := ⟨_, p.continuous.restrictPreimage⟩
  have hq : IsQuotientMap q :=
    (IsQuotientMap.of_surjective_continuous hp p.continuous).restrictPreimage_isOpen ho
  have hf (y : U) : IsPreconnected (q ⁻¹' {y}) := by
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    convert hc y using 1
    ext a
    exact ⟨fun ⟨z, hz, he⟩ ↦ he ▸ congrArg Subtype.val (show q z = y from hz),
      fun h ↦ ⟨⟨a, show p a ∈ U from (show p a = y from h).symm ▸ y.property⟩, Subtype.ext h, rfl⟩⟩
  have hv := ho.preimage p.continuous
  have : LocallyPathConnectedSpace (p ⁻¹' U) := hv.locallyPathConnectedSpace
  have : PathConnectedSpace (p ⁻¹' U) :=
    isPathConnected_iff_pathConnectedSpace.mp (hv.isConnected_iff_isPathConnected.mp
      ⟨⟨a, ha⟩, isPreconnected_preimage_of_connectedFibers p.continuous.isClosedMap hc hu
        (fun y _ ↦ hp y)⟩)
  let i := ContinuousMap.subtypeVal (p ⁻¹' U)
  obtain ⟨g, hg⟩ := real_lift ((r.comp p).comp i) ⟨a, ha⟩ fun γ ↦
    (map_comp (r.comp p) i ⟨a, ha⟩ γ).trans (hr γ)
  exact MonotoneLight.lift_of_monotone Circle.isCoveringMap_exp hq hf
    (r.comp (ContinuousMap.subtypeVal U)) g hg

/-- Monotone images of compact locally path connected spaces with finitely
generated fundamental groups have no small circles in dimension at most one. -/
theorem monotone_locally_no_circle [h : FinitelyGeneratedFundamentalGroupSpace A]
    [DimAtMostOneSpace Y] (p : C(A, Y)) (hp : Surjective p) (hc : HasConnectedFibers p)
    (y : Y) : ∃ U ∈ 𝓝 y, NoSimpleClosedCurve U := by
  obtain ⟨a, rfl⟩ := hp y
  have := h.out a
  have : CompactSpace Y := hp.compactSpace p.continuous
  have : LocallyConnectedSpace Y :=
    (IsQuotientMap.of_surjective_continuous hp p.continuous).isCoinducing.locallyConnectedSpace
  obtain ⟨W, hw, hW⟩ := common_winding p a
  let U := connectedComponentIn (interior W) (p a)
  have ho : IsOpen U := isOpen_interior.connectedComponentIn
  have hu : U ∈ 𝓝 (p a) := connectedComponentIn_mem_nhds (interior_mem_nhds.mpr hw)
  have hsub : U ⊆ W := (connectedComponentIn_subset _ _).trans interior_subset
  refine ⟨U, hu, fun f hf ↦ ?_⟩
  let e := (ContinuousMap.subtypeVal U).comp f
  have he : Injective e := Subtype.val_injective.comp hf
  obtain ⟨z, hz⟩ : ∃ z, e z ≠ p a := by
    by_contra! hn
    exact Circle.neg_ne_self 1 (he ((hn _).trans (hn _).symm))
  obtain ⟨V, Z, hv, hw', hzv, hxw, hd⟩ := t2_separation hz
  obtain ⟨b, hb, hbb⟩ := pinch (e ⁻¹' V) (hv.preimage e.continuous) ⟨z, hzv⟩
  obtain ⟨r, hr, hr'⟩ := supported_degree (e.continuous.isClosedEmbedding he) hv b hbb
  have hra : ∀ᶠ y in 𝓝 (p a), r y = 1 :=
    (hw'.eventually_mem hxw).mono fun y hy ↦ hr' y (fun hy' ↦ disjoint_left.mp hd hy' hy)
  have ha : p a ∈ U := mem_of_mem_nhds hu
  obtain ⟨l, hl⟩ := local_lift p hp hc ho isPreconnected_connectedComponentIn a ha r (by
    intro g
    refine hW _ (fun s hs ↦ ?_) r hra
    let i := ContinuousMap.subtypeVal (p ⁻¹' U)
    let x : ↥(p ⁻¹' U) := ⟨a, ha⟩
    exact (map_comp (s.comp p) i x g).symm.trans (map_constant _ x
      (fun t ↦ (hs _ (hsub t.property)).trans (hs _ (hsub ha)).symm) g))
  have heq : r.comp e = b := ContinuousMap.ext hr
  have hnull : (r.comp e).Nullhomotopic := by
    let exp : C(ℝ, Circle) := Circle.exp
    have hn : (l.comp f).Nullhomotopic := (id_nullhomotopic ℝ).comp_left (l.comp f)
    rw [show r.comp e = exp.comp (l.comp f) from ContinuousMap.ext fun t ↦ (hl (f t)).symm]
    exact hn.comp_right exp
  rw [heq] at hnull
  obtain ⟨c, hbc⟩ := hnull
  have hnull' : ContractibleSpace Circle :=
    (contractible_iff_id_nullhomotopic Circle).mpr ⟨c, hb.symm.trans hbc⟩
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  have : Nontrivial (FundamentalGroup Circle 1) := i.toEquiv.nontrivial
  exact not_subsingleton (FundamentalGroup Circle 1) inferInstance

end TopologyByExample.PolishSpaces
