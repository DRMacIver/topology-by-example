/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankTest
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.DendriteWeak
public import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Spaces.CWCircleBase
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.QuotientDimensionOne
import Mathlib.Tactic.TypeStar

/-!
# Local simple connectivity without normality or Hausdorffness

If every continuous map from a compact first-countable Hausdorff space factors
through a compact Hausdorff space of dimension at most one injecting into `X`,
then any embedded circle whose inclusion contracts in `X` already contracts
inside a compact normal Hausdorff one-dimensional space, which is impossible
because an embedded circle is a retract there. Combined with local path
connectedness this yields a basis of open simply connected neighbourhoods, and
the Kolmogorov quotient extends the result to preregular spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace SeparationQuotient
open scoped unitInterval

namespace TopologyByExample.LocalSimpleNonNormal

universe u

variable {X : Type u} [TopologicalSpace X]

local instance : PathConnectedSpace unitInterval :=
  isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)

private theorem no_circle_of_test_semiSimple (ht : CurveRank.Test X)
    [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    ∀ x : X, ∃ U ∈ 𝓝 x, ∀ e : C(Circle, X), range e ⊆ U → ¬ Injective e := by
  intro x
  obtain ⟨U, ho, hx, hpaths⟩ := PolishSpaces.trivial_paths h x
  refine ⟨U, ho.mem_nhds hx, fun e hsub he ↦ ?_⟩
  apply CWManifolds.circle_not_simplyConnected
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨?_, fun z p ↦ ?_⟩
  · exact Bouquet.surjective_unitToCircle.pathConnectedSpace Bouquet.continuous_unitToCircle
  · have hloop : (p.map e.continuous).Homotopic (Path.refl (e z)) :=
      hpaths (p.map e.continuous) (Path.refl (e z))
        (fun t ↦ hsub (mem_range_self (p t))) (fun _ ↦ hsub (mem_range_self z))
    obtain ⟨H⟩ := hloop
    let Φ : C(Circle ⊕ (I × I), X) :=
      ⟨Sum.elim e (fun q ↦ H q), e.continuous.sumElim H.continuous⟩
    obtain ⟨K, _, _, _, _, g, i, hi, heq⟩ := ht.factor Φ
    have hge (w : Circle) : i (g (Sum.inl w)) = e w := DFunLike.congr_fun heq (Sum.inl w)
    have hgH (q : I × I) : i (g (Sum.inr q)) = H q := DFunLike.congr_fun heq (Sum.inr q)
    let fmap : C(Circle, K) := g.comp ⟨Sum.inl, continuous_inl⟩
    have hfinj : Injective fmap :=
      fun a b hab ↦ he ((hge a).symm.trans ((congrArg i hab).trans (hge b)))
    obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (fmap.continuous.isClosedEmbedding hfinj)
      (ContinuousMap.id Circle)
    let F : Path.Homotopy (p.map fmap.continuous) (Path.refl (fmap z)) :=
      { toFun := fun q ↦ g (Sum.inr q)
        continuous_toFun := g.continuous.comp continuous_inr
        map_zero_left := fun t ↦
          hi ((hgH (0, t)).trans ((H.map_zero_left t).trans (hge (p t)).symm))
        map_one_left := fun t ↦ hi ((hgH (1, t)).trans ((H.map_one_left t).trans (hge z).symm))
        prop' := fun s t ht' ↦ by
          rcases ht' with rfl | rfl
          · exact hi ((hgH (s, 0)).trans ((H.prop' s 0 (Or.inl rfl)).trans
              (by change e (p 0) = i (fmap (p 0)); rw [p.source]; exact (hge z).symm)))
          · exact hi ((hgH (s, 1)).trans ((H.prop' s 1 (Or.inr rfl)).trans
              (by change e (p 1) = i (fmap (p 1)); rw [p.target]; exact (hge z).symm))) }
    exact LocalHomotopy.loop_map (p.map fmap.continuous) p r (hr z).symm ⟨F⟩
      (fun t ↦ (hr (p t)).symm)

private theorem contract_loop_in_subset (ht : CurveRank.Test X) {V : Set X}
    (hn : ∀ e : C(Circle, X), range e ⊆ V → ¬ Injective e)
    {y : V} (p : Path y y) : p.Homotopic (Path.refl y) := by
  let pX : Path y.val y.val := p.map continuous_subtypeVal
  obtain ⟨K, _, _, _, _, g, i, hi, heq⟩ := ht.factor pX.toContinuousMap
  have hg (t : I) : i (g t) = pX t := DFunLike.congr_fun heq t
  have hnc : NoSimpleClosedCurve (range g) := by
    intro e he
    refine hn (i.comp ((ContinuousMap.subtypeVal (range g)).comp e)) ?_
      (hi.comp (Subtype.val_injective.comp he))
    rintro _ ⟨z, rfl⟩
    obtain ⟨t, ht'⟩ := (e z).property
    have : i (e z).val = (p t).val := (congrArg i ht').symm.trans (hg t)
    exact this.symm ▸ (p t).property
  let z0 : range g := ⟨g 0, mem_range_self 0⟩
  let q : Path z0 z0 :=
    ⟨⟨_, g.continuous.rangeFactorization⟩, rfl, Subtype.ext (hi
      ((hg 1).trans (pX.target.trans (pX.source.symm.trans (hg 0).symm))))⟩
  have hq : q.Homotopic (Path.refl z0) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom
      ((hnc.subsingleton_fundamentalGroup z0).elim (.of ⟦q⟧) 1))
  have hmem (k : range g) : i k.val ∈ V := by
    obtain ⟨t, ht'⟩ := k.property
    exact (congrArg i ht'.symm |>.trans (hg t)).symm ▸ (p t).property
  let liftI : C(range g, V) :=
    ⟨fun k ↦ ⟨i k.val, hmem k⟩, (i.continuous.comp continuous_subtypeVal).subtype_mk hmem⟩
  exact LocalHomotopy.loop_map q p liftI
    (Subtype.ext (pX.source.symm.trans (hg 0).symm)) hq
    (fun t ↦ Subtype.ext (hg t).symm)

/-- Under `CurveRank.Test`, local path connectedness and semilocal simple
connectivity yield local simple connectivity. -/
theorem localSimple_of_test (ht : CurveRank.Test X) [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have hnc := no_circle_of_test_semiSimple ht h
  intro x W hw
  obtain ⟨U, hu, hnU⟩ := hnc x
  obtain ⟨S, hs, ho, hxS⟩ := mem_nhds_iff.mp (Filter.inter_mem hw hu)
  let V := pathComponentIn S x
  have hVo : IsOpen V := ho.pathComponentIn x
  have hxV : x ∈ V := mem_pathComponentIn_self hxS
  have hVsub : V ⊆ W ∩ U := pathComponentIn_subset.trans hs
  have hVpc : PathConnectedSpace V :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hxS)
  have hVsc : SimplyConnectedSpace V :=
    simply_connected_iff_loops_nullhomotopic.mpr ⟨hVpc, fun y p ↦
      contract_loop_in_subset ht
        (fun e he ↦ hnU e (he.trans (hVsub.trans inter_subset_right))) p⟩
  exact ⟨V, hVo.mem_nhds hxV, hVo, hVsub.trans inter_subset_left, hVsc⟩

/-- In a weak Hausdorff space of covering dimension at most one, local path
connectedness and semilocal simple connectivity imply local simple
connectivity. -/
theorem of_weakHausdorff_dimOne [WeakHausdorffSpace X] [DimAtMostOneSpace X]
    [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    LocalHomotopy.LocalSimple X :=
  localSimple_of_test CurveRank.of_weak h

/-- In a space with unique sequential limits and a countable dispersion set,
local path connectedness and semilocal simple connectivity imply local simple
connectivity. -/
theorem of_uniqueSequentialLimits_dispersion [UniqueSequentialLimitsSpace X]
    [HasCountableDispersionSet X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X :=
  localSimple_of_test CurveRank.of_dispersion h

section QuotientTransfer

private theorem locallyPathConnected_quotient [LocallyPathConnectedSpace X] :
    LocallyPathConnectedSpace (SeparationQuotient X) := by
  constructor
  intro q
  obtain ⟨x, rfl⟩ := surjective_mk q
  rw [Filter.hasBasis_self]
  intro U hU
  obtain ⟨V, ⟨hVx, hVpc⟩, hVU⟩ :=
    (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp
      (continuous_mk.continuousAt.preimage_mem_nhds hU)
  refine ⟨mk '' V, ?_, hVpc.image continuous_mk, image_subset_iff.mpr hVU⟩
  exact isOpenMap_mk.image_mem_nhds hVx

private theorem semiSimple_quotient (h : LocalHomotopy.SemiSimple X) :
    LocalHomotopy.SemiSimple (SeparationQuotient X) := by
  classical
  let s : SeparationQuotient X → X := surjInv surjective_mk
  have hs_eq (q : SeparationQuotient X) : mk (s q) = q := surjInv_eq surjective_mk q
  have hs_cont : Continuous s := isInducing_mk.continuous_iff.mpr
    (show Continuous (mk ∘ s) by rw [show mk ∘ s = id from funext hs_eq]; exact continuous_id)
  intro q
  obtain ⟨U, hU, hloops⟩ := h (s q)
  refine ⟨s ⁻¹' U, hs_cont.continuousAt.preimage_mem_nhds hU, fun p hp ↦ ?_⟩
  exact LocalHomotopy.loop_map (p.map hs_cont) p ⟨mk, continuous_mk⟩ (hs_eq q).symm
    (hloops (p.map hs_cont) hp) (fun t ↦ (hs_eq (p t)).symm)

private theorem preimage_homotopyEquiv (V : Set (SeparationQuotient X)) :
    Nonempty (ContinuousMap.HomotopyEquiv (mk ⁻¹' V : Set X) V) := by
  classical
  let s : SeparationQuotient X → X := surjInv surjective_mk
  have hs_eq (q : SeparationQuotient X) : mk (s q) = q := surjInv_eq surjective_mk q
  have hs_cont : Continuous s := isInducing_mk.continuous_iff.mpr
    (show Continuous (mk ∘ s) by rw [show mk ∘ s = id from funext hs_eq]; exact continuous_id)
  let qMap : C((mk ⁻¹' V : Set X), V) :=
    ⟨fun x ↦ ⟨mk x.val, x.property⟩, (continuous_mk.comp continuous_subtypeVal).subtype_mk _⟩
  have hs_mem (y : V) : s y.val ∈ mk ⁻¹' V := by
    change mk (s y.val) ∈ V
    rw [hs_eq]
    exact y.property
  let iMap : C(V, (mk ⁻¹' V : Set X)) :=
    ⟨fun y ↦ ⟨s y.val, hs_mem y⟩, (hs_cont.comp continuous_subtypeVal).subtype_mk hs_mem⟩
  refine ⟨qMap, iMap, ⟨{
    toFun := fun z ↦ if z.1 = 0 then iMap (qMap z.2) else z.2
    continuous_toFun := ?_
    map_zero_left := fun _ ↦ ite_eq_left rfl
    map_one_left := fun _ ↦ ite_eq_right one_ne_zero }⟩, ?_⟩
  · refine (continuous_congr_of_inseparable (g := Prod.snd) ?_).mpr continuous_snd
    intro z
    split
    · have hsep : Inseparable (s (mk z.2.val)) z.2.val := mk_eq_mk.mp (hs_eq (mk z.2.val))
      exact Topology.IsInducing.subtypeVal.inseparable_iff.mp hsep
    · exact Inseparable.rfl
  · rw [show qMap.comp iMap = ContinuousMap.id _ from
      ContinuousMap.ext fun y ↦ Subtype.ext (hs_eq y.val)]

private theorem localSimple_of_quotient (h : LocalHomotopy.LocalSimple (SeparationQuotient X)) :
    LocalHomotopy.LocalSimple X := by
  intro x W hW
  obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.mp hW
  have hU_sat : mk ⁻¹' (mk '' U) = U := by
    ext y
    constructor
    · rintro ⟨z, hz, hyz⟩
      exact (mk_eq_mk.mp hyz).mem_open_iff hUo |>.mp hz
    · exact fun hy ↦ ⟨y, hy, rfl⟩
  have hV_nhds : mk '' U ∈ 𝓝 (mk x) := (isOpenMap_mk U hUo).mem_nhds (mem_image_of_mem mk hxU)
  obtain ⟨V, hVnhds, hVo, hVU, hVsc⟩ := h (mk x) (mk '' U) hV_nhds
  refine ⟨mk ⁻¹' V, continuous_mk.continuousAt.preimage_mem_nhds hVnhds, hVo.preimage continuous_mk,
    (preimage_mono hVU).trans (hU_sat.subset.trans hUW), ?_⟩
  exact (preimage_homotopyEquiv V).some.simplyConnectedSpace_iff.mpr hVsc

/-- If the Kolmogorov quotient is weak Hausdorff and has covering dimension at most
one, then local path connectedness and semilocal simple connectivity imply local
simple connectivity. -/
theorem of_quotient_weakHausdorff_dimOne [WeakHausdorffSpace (SeparationQuotient X)]
    [DimAtMostOneSpace (SeparationQuotient X)] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have := locallyPathConnected_quotient (X := X)
  exact localSimple_of_quotient (of_weakHausdorff_dimOne (semiSimple_quotient h))

/-- In a preregular space of covering dimension at most one, local path
connectedness and semilocal simple connectivity imply local simple
connectivity. -/
theorem of_r1_dimOne [R1Space X] [DimAtMostOneSpace X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have := KolmogorovQuotient.quotient_weak (X := X)
  have := KolmogorovQuotient.quotient_dim (X := X)
  exact of_quotient_weakHausdorff_dimOne h

/-- In a preregular space with a countable dispersion set, local path
connectedness and semilocal simple connectivity imply local simple
connectivity. -/
theorem of_r1_dispersion [R1Space X] [HasCountableDispersionSet X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) :=
    ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  have := KolmogorovQuotient.hasCountableDispersionSet_of (X := X)
  have := locallyPathConnected_quotient (X := X)
  exact localSimple_of_quotient (of_uniqueSequentialLimits_dispersion (semiSimple_quotient h))

end QuotientTransfer

end TopologyByExample.LocalSimpleNonNormal
