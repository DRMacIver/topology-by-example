/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChainCondition
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Source
public import TopologyByExample.Forcing.RestrictedMartin.CoverValues
import TopologyByExample.Forcing.Capture.Mixed.Final.Transfer

/-!
# The profile of the horizontal model

Let `G` be generic for the preparation of length `ω₂` and let `H` be generic for the horizontal
order at `ω₂`. This order is the product of the iteration of the reals and an order `D` of discrete
patterns. The extension by the iteration has the profile `HorProfile`. Over this extension `D` has
the countable chain condition and adds no countable subsets of old sets, so `ω₁`, `ω₂` and `ω₃` and
the values of the cardinals in `HorProfile` do not change (`HorProfile.of_omegaCovers`). Therefore
`M[G][H]` has the same profile (`SourceData.horProfile`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel CapturePatterns CaptureHorizontal

variable {M : CTM.{u}}

/-- The horizontal profile passes to a larger model with the same `ω₃`, the same countable
subsets of old sets, and old covers of size `ℵ₁` for sets of size `ℵ₁`. -/
theorem HorProfile.of_omegaCovers {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hV : HorProfile V) (h : OmegaCovers V W) (h3 : alephNatIn W 3 = alephNatIn V 3) :
    HorProfile W where
  not_borel := mt h.borelIn hV.not_borel
  covering := h.meagreCoveringEqAleph1In_iff.mpr hV.covering
  not_bounding := mt h.boundingNumberEqAleph1In_iff.mp hV.not_bounding
  not_splitting := mt h.splittingNumberEqAleph1In_iff.mp hV.not_splitting
  localization := SameReals.oneBoundLocalizationIn
    ⟨h.subset, h.omegaFunsIn_eq, h.aleph1⟩ hV.localization
  continuum := by
    rw [ContinuumEqAleph2In, h.powersetIn_omega_eq, h.aleph2]
    exact ⟨h.hasInjectionIn_up hV.continuum.1, h.hasInjectionIn_up hV.continuum.2⟩
  aleph3_inj := by
    rw [h3, h.aleph1]
    exact injection_powersetIn_up hV.aleph3_inj h.subset (alephNatIn_mem 3) aleph1In_mem

/-- The extension by the preparation and the horizontal order at `ω₂` has the horizontal
profile. -/
theorem SourceData.horProfile {hP : PowerBase M} (sd : SourceData hP) {G H : Set ZFSet.{u}}
    (hg : IsGeneric (fullPrep M) G)
    (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H) :
    HorProfile (((M.extend _ hg).extend _ hH).carrier) := by
  let N := M.extend _ hg
  let d := sd.chainAt hg
  have hκ : d.κ ∈ d.δ := ZFSet.mem_insert d.κ d.κ
  let P := (d.realIter hκ).poset
  let D := d.discPoset hκ
  have main {H} (hH : IsGeneric (d.horPoset hκ) H) : HorProfile (N.extend _ hH).carrier := by
    obtain ⟨I, J, hI, hJ, hprod, he, -⟩ := CaptureJoint.split_generic hH
    have hc : HasCCC N.carrier (prodPoset P D) :=
      (CaptureJoint.matching P D).embedding.hasCCC (d.hor_ccc hκ)
    have hc' := CoherentTree.prod_hasCCC_comm hc
    have hPc : HasCCC N.carrier P := (prodInl P D).hasCCC hc
    have hDc : HasCCC N.carrier D := (prodInl D P).hasCCC hc'
    let W := N.extend P hI
    let D' := D.lift (N := W.carrier) (subset_genericExtension P hI.one_mem)
    have hJ' : IsGeneric D' J := second_generic hI hJ hprod
    have hD : HasAleph2CC W.carrier D' := fun A hA ha ↦
      hasInjectionIn_trans hA omega_mem aleph1In_mem
        (thinIn_of_prod_hasCCC hPc hc' hI A hA ha.1 ha.2)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    have hcov := CaptureFinal.omegaCovers_of_noNew_aleph2CC W D'
      (noNew_after_ccc (System.noNew hDc) hDc hc' hI) hD hJ'
    have hN : W.extend D' hJ' = N.extend _ hH :=
      CTM.eq_of_carrier_eq ((joint_extension hI hJ').symm.trans he)
    exact hN ▸ ((sd.chain hg).profile I hI).of_omegaCovers hcov
      (CaptureFinal.aleph3In_eq_of_aleph2CC D' hD hJ' hcov.aleph1)
  have key : ∀ i (hi : i ∈ d.δ), i = d.κ → ∀ {H} (hH : IsGeneric (d.horPoset hi) H),
      HorProfile (N.extend _ hH).carrier := by
    rintro _ _ rfl
    exact main
  exact key _ (sd.toSource.last hg) (sd.chain hg).length.symm hH

end TopologyByExample.Forcing.CaptureSymmetry
