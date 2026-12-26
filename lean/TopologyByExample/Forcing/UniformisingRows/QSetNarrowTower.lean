/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.InternalForms.MartinTowerIn
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UniformisingRows.CodedMartin
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.QSetIteration.Ground
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UniformisingRows.ProductModel
import TopologyByExample.Forcing.UniformisingRows.ProductTower
import all TopologyByExample.Forcing.Examples.NSVGammaNModel
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerSouslin.Stages
import all TopologyByExample.Forcing.Universe.QSet

/-!
# A `Q`-set and a tower with Martin's axiom, without small nonmeagre sets

There is a model with an uncountable `Q`-set, `cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂` and `𝔟 = 𝔰 = ℵ₁`, in which
some increasing `ω₁`-tower has `σ`-centred posets all restrictions of which satisfy Martin's axiom
for `ℵ₁` dense sets. There is such a model with a Souslin tree and one without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

/-- The poset with one condition. -/
private noncomputable def onePoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := {∅}
  le := ZFSet.prod {∅} {∅}
  one := ∅
  P_mem := singleton_mem (empty_mem V)
  le_mem := prod_mem (singleton_mem (empty_mem V)) (singleton_mem (empty_mem V))
  one_mem := empty_mem V
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset _ h := h
  le_refl _ h := ZFSet.pair_mem_prod.mpr ⟨h, h⟩
  le_trans _ _ _ h h' := ZFSet.pair_mem_prod.mpr
    ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
  le_one _ h := ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_singleton.mpr rfl⟩

/-- The product of a ccc poset with the poset with one condition is ccc. -/
private theorem hasCCC_onePoset_prod {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hQ : HasCCC V Q) : HasCCC V (b3ProdPoset (onePoset V) Q) := by
  have hR : Definable2 V (fun x p ↦ ∃ z ∈ (onePoset V).P, x = ZFSet.pair z p) :=
    ((PureDelta0.bex 2 (PureDelta0.isPair 0 2 1)).toDefinable2 (M := V) [(onePoset V).P]
      (by simp [(onePoset V).P_mem])).of_iff fun _ _ ↦ Iff.rfl
  refine hasCCC_of_reflects hQ hR (fun x hx ↦ ?_) ?_
  · obtain ⟨z, hz, p, hp, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨p, hp, z, hz, rfl⟩
  · rintro x - x' - p hp q hq ⟨z, hz, rfl⟩ ⟨z', hz', rfl⟩ hpq
    refine (b3ProdPoset_compat_iff (P := onePoset V) (Q := Q) hz hp hz' hq).mpr ⟨?_, hpq⟩
    have h1 := (onePoset V).one_mem_P
    rw [ZFSet.mem_singleton.mp hz, ZFSet.mem_singleton.mp hz']
    exact ⟨_, h1, (onePoset V).le_refl _ h1, (onePoset V).le_refl _ h1⟩

/-- If `S` remains a Souslin tree in the extensions by a ccc poset `Q`, then its product with `Q` is
ccc. -/
private theorem hasCCC_souslinTree_prod_of_preserves {V : CTM.{u}} {Q : ForcingPoset V.carrier}
    (hQ : HasCCC V.carrier Q) {S : ZFSet.{u}} (hS : S ∈ V.carrier)
    (hST : IsBinarySouslinTreeIn V.carrier S)
    (h : ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (V.extend Q hH).carrier S) :
    HasCCC V.carrier (b3ProdPoset (b3SouslinTreePoset S hS hST) Q) := by
  refine prod_hasCCC_of_thinIn hQ fun H hH A hA hAS hanti ↦ ?_
  have hSH : S ∈ (V.extend Q hH).carrier := subset_genericExtension Q hH.one_mem hS
  refine b3SouslinTreePoset_hasCCC S hSH (h H hH) A hA ⟨hAS, fun p hp q hq hne ⟨r, hr, h1, h2⟩ ↦
    hanti p hp q hq hne ⟨r, hr, (b3SouslinTreePoset_le_iff hS hST).mpr ?_,
      (b3SouslinTreePoset_le_iff hS hST).mpr ?_⟩⟩
  · exact (b3SouslinTreePoset_le_iff hSH (h H hH)).mp h1
  · exact (b3SouslinTreePoset_le_iff hSH (h H hH)).mp h2

/-- The axiom for reducts of `σ`-centred posets gives an uncountable `Q`-set. -/
theorem CodedMartin.existsQSetIn {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
    {I : ZFSet.{u}} {s : Prop} (hN : CodedMartin V N I s) : ExistsQSetIn N := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (cantorRealsIn_mem (M := V)) not_isCountableIn_cantorRealsIn
  have hfr : ZFSet.IsFunc (aleph1In V) (ran f) f := ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩, hff.2⟩
  have hR := ran_mem hf
  refine ⟨ran f, hN.subset hR, fun h ↦ ?_, hN.isQSetIn hR (fun x hx ↦ ?_)
    (hasInjectionIn_ran_of_func aleph1In_mem hf hff)⟩
  · have hinj : HasInjectionIn N (aleph1In N) (ran f) := hN.aleph1 ▸
      ⟨f, hN.subset hf, hfr, fun a ha b hb x hx ↦ hfi a ha b hb x (by
        obtain ⟨c, hc⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp (hff.1 hc)).2)⟩
    exact not_isCountableIn_aleph1In (hasInjectionIn_trans aleph1In_mem (hN.subset hR) hω hinj h)
  · obtain ⟨a, ha⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hff.1 ha)).2

/-- The model. The argument says whether there are no Souslin trees. -/
private theorem exists_product_model (sh : Bool) : ∃ N : CTM.{u},
    ExistsQSetIn N.carrier ∧ ExistsMartinNSVTowerIn N.carrier ∧
      (sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) (aleph2In N.carrier) ∧
      HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier)) (aleph2In N.carrier) ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
  -- a tower and a Souslin tree in a constructible model, and a Cohen real
  obtain ⟨V₀, -, hGCH₀, hDiam⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, hB, hBt⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  obtain ⟨S, hS, hST⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam.2
  have hz : zfNat.{u} 1 ∈ V₀.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hcc : HasCCC V₀.carrier (cohenPoset V₀.carrier (zfNat 1) hz) := cohenPoset_hasCCC hz
  obtain ⟨Gc, hGc, -⟩ := exists_generic V₀ (cohenPoset V₀.carrier (zfNat 1) hz)
    (cohenPoset V₀.carrier (zfNat 1) hz).one_mem_P
  have hV : V₀.carrier ⊆ (V₀.extend _ hGc).carrier := subset_genericExtension _ hGc.one_mem
  have h1 := ccc_aleph1In_eq V₀ _ hcc hGc
  have hGCH := ccc_small_preserves_gchIn V₀ _ hcc (hasInjectionIn_trans
    (cohenPoset V₀.carrier (zfNat 1) hz).P_mem omega_mem aleph1In_mem cohenPoset_one_isCountableIn
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hGCH₀ hGc
  obtain ⟨A, hA, hAt, hAB⟩ := exists_cohen_intersected_tower V₀ hB hBt hGc
  have hc := cohenReal1_mem V₀ hGc
  have hcω : cohenReal1 V₀ hGc ⊆ ZFSet.omega := fun n hn ↦ ((mem_cohenReal1_iff V₀ hGc).mp hn).1
  have hQ : HasCCC _ (nsvProdPoset V₀.carrier (V₀.extend _ hGc).carrier hV hB hc) :=
    nsvProdPoset_hasCCC V₀ hB hBt hGc
  have hSV : IsBinarySouslinTreeIn (V₀.extend _ hGc).carrier S :=
    cohenPoset_one_preserves_binarySouslinTree V₀ hS hST hGc
  have hSQ := hasCCC_souslinTree_prod_of_preserves hQ (hV hS) hSV fun H hH ↦
    nsvProdPoset_preserves_binarySouslinTree V₀ hB hBt hS hST hGc hH
  have hclub₀ := fun C ↦ ccc_club_contains_ground_club V₀ _ hcc hGc (C := C)
  -- the auxiliary poset
  obtain ⟨U, hU, hU1, hU2⟩ : ∃ U : ForcingPoset (V₀.extend _ hGc).carrier,
      HasCCC _ (b3ProdPoset U (nsvProdPoset V₀.carrier (V₀.extend _ hGc).carrier hV hB hc)) ∧
        (sh = true → ∀ x ∈ U.P, x = U.one) ∧
          (sh = false → U = b3SouslinTreePoset S (hV hS) hSV) := by
    cases sh
    · exact ⟨_, hSQ, fun h ↦ (Bool.false_ne_true h).elim, fun _ ↦ rfl⟩
    · exact ⟨_, hasCCC_onePoset_prod hQ, fun _ x hx ↦ ZFSet.mem_singleton.mp hx,
        fun h ↦ (Bool.false_ne_true h.symm).elim⟩
  obtain ⟨N, I, hI, hIc, hN, hclub, hcover, hc2, hp2, hnon, hcov, hb, hs⟩ :=
    exists_product_iteration (sh = true) (V₀.extend _ hGc) hGCH _ hU
  refine ⟨N, hN.codedMartin.existsQSetIn, hN.existsMartinNSVTowerIn h1 hcω hAB hA hAt
    fun C hC hCc ↦ ?_, ?_, hc2, hp2, hnon, hcov, hb, hs⟩
  · obtain ⟨C₁, hC₁, hC₁c, h⟩ := hclub C hC hCc
    obtain ⟨C₀, hC₀, hC₀c, h'⟩ := hclub₀ C₁ hC₁ hC₁c
    exact ⟨C₀, hC₀, hC₀c, h'.trans h⟩
  · cases sh
    · refine iff_of_false Bool.false_ne_true (not_not_intro ⟨S, hN.subset (hV hS), ?_⟩)
      obtain rfl := hU2 rfl
      exact isBinarySouslinTreeIn_of_hasCCC hN.subset hN.aleph1 (hV hS) hSV
        (HechlerSouslin.hasCCC_of_prod (Q := (b3SouslinTreePoset S (hV hS) hSV).lift hN.subset)
          (T := (nsvProdPoset V₀.carrier (V₀.extend _ hGc).carrier hV hB hc).lift hN.subset)
            hN.thin)
    · exact iff_of_true rfl (hN.not_existsBinarySouslinTreeIn rfl hI hIc
        (hN.hasCCC_souslinTree_prod h1 (hU1 rfl) hcover))

namespace UniverseProfile

/-- `𝔰 = 𝔟 = ℵ₁ < cov(ℳ) = non(ℳ) = 𝔠 = ℵ₂`, with an uncountable `Q`-set and a tower whose posets
satisfy Martin's axiom for `ℵ₁` dense sets. The argument says whether there are no Souslin trees. -/
theorem exists_qset_narrow_martinTower (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsMartinNSVTowerIn N.carrier := by
  obtain ⟨N, hQ, hNM, hT, h0, h1, hn, hcov, hb, hs⟩ := exists_product_model.{u} sh
  have hP := powersetIn_mem (omega_mem (M := N.carrier))
  have hc : ContinuumEqAleph2In N.carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem fun h ↦
      hcov (chIn_implies_meagreCoveringEqAleph1In h), h0⟩
  have hp : PowerAleph1EqContinuumIn N.carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hP h1 hc.1
  have hCH := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨N, holds_withQSet ?_ hT hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs), hc, hNM⟩
  constructor <;> simp [withQSet, withTree, *]

/-- The profile of `realised_qset_narrow` with a Souslin tree, and with a tower whose posets satisfy
Martin's axiom for `ℵ₁` dense sets. -/
theorem realised_qset_narrow_tree_martinTower : ∃ N : CTM.{u},
    (withQSet true false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsMartinNSVTowerIn N.carrier :=
  exists_qset_narrow_martinTower false

/-- The profile of `realised_qset_narrow` without Souslin trees, and with a tower whose posets
satisfy Martin's axiom for `ℵ₁` dense sets. -/
theorem realised_qset_narrow_noTree_martinTower : ∃ N : CTM.{u},
    (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsMartinNSVTowerIn N.carrier :=
  exists_qset_narrow_martinTower true

assert_standard_axioms realised_qset_narrow_tree_martinTower
assert_standard_axioms realised_qset_narrow_noTree_martinTower

end UniverseProfile

end TopologyByExample.Forcing
