/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentQuotientCurves
public import TopologyByExample.Theorems.DispersionHomotopyTests
public import TopologyByExample.Theorems.DispersionLightDimension
public import TopologyByExample.Theorems.DispersionLightFactor
public import TopologyByExample.Theorems.LocalSimpleNonNormal
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.QuotientDimensionOne
import Mathlib.Tactic.TypeStar

/-!
# Further criteria for local simple connectivity

We extend the local simple connectivity transfer in two directions:
1. Coherent compactly generated $R_0$ spaces of covering dimension at most one have a
   weak Hausdorff Kolmogorov quotient of dimension at most one, yielding local simple
   connectivity from local path connectedness and semilocal simple connectivity.
2. Locally Hausdorff spaces with a countable dispersion set satisfy light factorisation
   for compact Hausdorff domains through compact Hausdorff spaces of dimension at most one;
   combined with contracting loops inside an open Hausdorff neighbourhood, local path
   connectedness and semilocal simple connectivity imply local simple connectivity.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace SeparationQuotient
open scoped unitInterval

namespace TopologyByExample.LocalSimpleExtensions

universe u

variable {X : Type u} [TopologicalSpace X]

local instance : PathConnectedSpace unitInterval :=
  isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)

/-- A coherent compactly generated $R_0$ space of covering dimension at most one that is
locally path connected and semilocally simply connected is locally simply connected. -/
theorem of_r0_coherent_k2_dimOne [R0Space X] [CoherentSpace X] [CompactlyGeneratedSpace X]
    [DimAtMostOneSpace X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have : FiniteDimensionalSpace X := PolishSpaces.dimAtMostOne_finiteDimensional
  have : KCSpace (SeparationQuotient X) :=
    KolmogorovQuotient.kc_of_coherent_finiteDimensional
  have : WeakHausdorffSpace (SeparationQuotient X) := weakHausdorff_of_kc
  have := KolmogorovQuotient.quotient_dim (X := X)
  exact LocalSimpleNonNormal.of_quotient_weakHausdorff_dimOne h

private theorem no_circle_of_locallyHausdorff_dispersion [LocallyHausdorffSpace X]
    [HasCountableDispersionSet X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) :
    ∀ x : X, ∃ U ∈ 𝓝 x, ∀ e : C(Circle, X), range e ⊆ U → ¬ Injective e := by
  have : T1Space X := LocallyHausdorffSpace.t1
  intro x
  obtain ⟨U, ho, hx, hpaths⟩ := PolishSpaces.trivial_paths h x
  refine ⟨U, ho.mem_nhds hx, fun e hsub he ↦ ?_⟩
  let γ : Path (1 : Circle) (1 : Circle) :=
    ⟨⟨Bouquet.unitToCircle, Bouquet.continuous_unitToCircle⟩,
      by simp [Bouquet.unitToCircle], by simp [Bouquet.unitToCircle, Circle.exp_two_pi]⟩
  have hloop : (γ.map e.continuous).Homotopic (Path.refl (e 1)) :=
    hpaths (γ.map e.continuous) (Path.refl (e 1))
      (fun t ↦ hsub (mem_range_self (γ t))) (fun _ ↦ hsub (mem_range_self 1))
  obtain ⟨H⟩ := hloop
  let π : I × I → I × Circle := Prod.map id Bouquet.unitToCircle
  have hπ_cont : Continuous π := continuous_id.prodMap Bouquet.continuous_unitToCircle
  have hπ_surj : Surjective π := surjective_id.prodMap Bouquet.surjective_unitToCircle
  have hπ_quot : IsQuotientMap π := hπ_cont.isClosedMap.isQuotientMap hπ_cont hπ_surj
  have hdesc : ∀ a b : I × I, π a = π b → H a = H b := by
    rintro ⟨s₁, t₁⟩ ⟨s₂, t₂⟩ hab
    have hs : s₁ = s₂ := congrArg Prod.fst hab
    have ht : Bouquet.unitToCircle t₁ = Bouquet.unitToCircle t₂ := congrArg Prod.snd hab
    subst hs
    have h0 (s : I) : H (s, 0) = e 1 :=
      (H.prop' s 0 (Or.inl rfl)).trans (γ.map e.continuous).source
    have h1 (s : I) : H (s, 1) = e 1 :=
      (H.prop' s 1 (Or.inr rfl)).trans (γ.map e.continuous).target
    rcases Bouquet.unitToCircle_eq_iff.mp ht with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact (h0 s₁).trans (h1 s₁).symm
    · exact (h1 s₁).trans (h0 s₁).symm
  let F : C(I × Circle, X) :=
    ⟨fun u ↦ H (hπ_surj u).choose, by
      rw [hπ_quot.continuous_iff]
      have hfun : (fun u ↦ H (hπ_surj u).choose) ∘ π = H :=
        funext fun a ↦ hdesc _ a (hπ_surj (π a)).choose_spec
      rw [hfun]
      exact H.continuous⟩
  have hF_apply (s t : I) : F (s, Bouquet.unitToCircle t) = H (s, t) :=
    hdesc _ (s, t) (hπ_surj (s, Bouquet.unitToCircle t)).choose_spec
  have hF0 (w : Circle) : F (0, w) = e w := by
    obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle w
    exact (hF_apply 0 t).trans (H.map_zero_left t)
  have hF1 (w : Circle) : F (1, w) = e 1 := by
    obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle w
    exact (hF_apply 1 t).trans (H.map_one_left t)
  obtain ⟨Y, _, _, _, g, q, _, _, hl, heq⟩ := MonotoneLight.factorization_of_locallyHausdorff F
  have : DimAtMostOneSpace Y := MonotoneLight.dimension q hl
  have hqg (u : I × Circle) : q (g u) = F u := DFunLike.congr_fun heq u
  let fmap : C(Circle, Y) :=
    ⟨fun w ↦ g (0, w), g.continuous.comp (continuous_const.prodMk continuous_id)⟩
  have hfinj : Injective fmap := fun a b hab ↦
    he ((hF0 a).symm.trans ((hqg (0, a)).symm.trans ((congrArg q hab).trans
      ((hqg (0, b)).trans (hF0 b)))))
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (fmap.continuous.isClosedEmbedding hfinj)
    (ContinuousMap.id Circle)
  have hconn_circle : IsConnected (univ : Set Circle) := by
    have : PathConnectedSpace Circle :=
      Bouquet.surjective_unitToCircle.pathConnectedSpace Bouquet.continuous_unitToCircle
    exact isConnected_univ
  have htop_const : ∀ w : Circle, g (1, w) = g (1, 1) := by
    have hsub1 : g '' ({(1 : I)} ×ˢ (univ : Set Circle)) ⊆ q ⁻¹' {e 1} := by
      rintro _ ⟨⟨s, w⟩, ⟨rfl, _⟩, rfl⟩
      exact (hqg (1, w)).trans (hF1 w)
    have hconn1 : IsPreconnected (g '' ({(1 : I)} ×ˢ (univ : Set Circle))) :=
      (isPreconnected_singleton.prod hconn_circle.isPreconnected).image g g.continuous.continuousOn
    intro w
    exact hl (e 1) _ hsub1 hconn1
      ⟨(1, w), ⟨mem_singleton 1, mem_univ w⟩, rfl⟩
      ⟨(1, 1), ⟨mem_singleton 1, mem_univ 1⟩, rfl⟩
  have : ContractibleSpace Circle :=
    ⟨⟨ContinuousMap.const Circle (), ContinuousMap.const Unit (r (g (1, 1))),
      ContinuousMap.Homotopic.symm ⟨{
        toFun := fun u ↦ r (g u)
        continuous_toFun := r.continuous.comp g.continuous
        map_zero_left := fun w ↦ hr w
        map_one_left := fun w ↦ congrArg r (htop_const w) }⟩,
      ContinuousMap.Homotopic.refl _⟩⟩
  exact CWManifolds.circle_not_contractible this

/-- A locally Hausdorff space with a countable dispersion set that is locally path
connected and semilocally simply connected is locally simply connected. -/
theorem of_locallyHausdorff_dispersion [LocallyHausdorffSpace X]
    [HasCountableDispersionSet X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have hnc := no_circle_of_locallyHausdorff_dispersion h
  intro x W hw
  obtain ⟨U, hu, hnU⟩ := hnc x
  obtain ⟨H, hHx, hT2⟩ := LocallyHausdorffSpace.out x
  obtain ⟨S, hs, ho, hxS⟩ := mem_nhds_iff.mp (Filter.inter_mem (Filter.inter_mem hw hu) hHx)
  let V := pathComponentIn S x
  have hVo : IsOpen V := ho.pathComponentIn x
  have hxV : x ∈ V := mem_pathComponentIn_self hxS
  have hVsub : V ⊆ (W ∩ U) ∩ H := pathComponentIn_subset.trans hs
  have hVpc : PathConnectedSpace V :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hxS)
  have hVH : V ⊆ H := hVsub.trans inter_subset_right
  have : T2Space V := by
    let f : V → H := fun y ↦ ⟨y.val, hVH y.property⟩
    have hf : IsEmbedding f :=
      IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk (fun y ↦ hVH y.property))
        continuous_subtypeVal IsEmbedding.subtypeVal
    exact hf.t2Space
  have : UniqueSequentialLimitsSpace V := ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  have : HasCountableDispersionSet V := by
    obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := X)
    refine ⟨(Subtype.val : V → X) ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩
    intro s hs hconn a ha b hb
    have hsub : (Subtype.val : V → X) '' s ⊆ Dᶜ := by
      rintro _ ⟨y, hy, rfl⟩
      exact hs hy
    have hss := hDtd _ hsub (hconn.image Subtype.val continuous_subtypeVal.continuousOn)
    exact Subtype.ext (hss (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  have hVsc : SimplyConnectedSpace V :=
    simply_connected_iff_loops_nullhomotopic.mpr ⟨hVpc, fun y p ↦
      DispersionCompact.contract_loop p fun e _ he ↦
        hnU ((ContinuousMap.subtypeVal V).comp e)
          (by
            rintro _ ⟨w, rfl⟩
            exact (hVsub (e w).property).1.2)
          (Subtype.val_injective.comp he)⟩
  exact ⟨V, hVo.mem_nhds hxV, hVo, hVsub.trans (inter_subset_left.trans inter_subset_left), hVsc⟩

end TopologyByExample.LocalSimpleExtensions
