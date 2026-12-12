/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFixedRows
public import TopologyByExample.Wip.FiniteT0FullFPPModelsCircle
import TopologyByExample.Wip.FiniteT0ReducedWeakPoint
import TopologyByExample.Wip.FiniteT0FullHomologyCertExamples
import TopologyByExample.Wip.FiniteT0FullHomologyCertValues
import TopologyByExample.Wip.FiniteT0FullPi1CertCircle
import TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point models of the circle

Deleting point one of the eleven-point model preserves the homotopy type
of the order complex. The remaining ten points dismantle to the four-point
circle. We use the fixed-point certificate on the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedCircle

open FiniteT0 UpperBound Set Topology McCord.Realization Pi1Cert.Examples
open HomologyCert.Examples MapSearch.FPPModels

/-- The eleven-point fixed-point model. -/
abbrev C := fppCircleElevenCode.Space

private def circleData : ComponentHomotopyData circle4Code :=
  .ofCert ⟨false, true, false, true⟩ true circle4_pi1Values
    (iff_of_true (asphericalSpace_of_heightAtMostOne
      (show HeightAtMostOne circle4Code.Space by decide +kernel)) rfl)
    circle_sound (by decide +kernel)

private def rest : Piece :=
  ⟨2045, [(6, 2), (2, 4), (4, 0), (7, 3), (8, 5), (5, 9)], 1545,
    circle4Code, [0, 3, 9, 10], circleData⟩

private def point : C := ⟨1, by decide⟩

/-- The homotopy coordinates of the circle. -/
@[expose] def data : HomotopyValues :=
  ⟨false, true, true, false, true, false, false, true, false⟩

theorem agrees : data.Agrees C := by
  have hu : fppCircleElevenCode.upsOK
      [1841, 1986, 1876, 1960, 1808, 800, 1344, 1664, 256, 512, 1024] = true := by
    decide +kernel
  have hc : ContractibleSpace (OfFinite (Ioi point)) :=
    Code.contractible_mask_realization hu (m := 1984)
      (by simp only [Set.mem_Ioi, lt_iff_le_not_ge]; decide +kernel)
      ⟨10, by decide⟩ (steps := [(8, 6), (6, 10), (9, 7), (7, 10)]) (by decide +kernel)
  let e := homotopyEquivDeleteOfContractibleUpper point hc
  have w : SameWeakHomotopyCoordinates C ↥({point}ᶜ : Set C) :=
    (SameWeakHomotopyCoordinates.of_homeomorph
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := C)).symm).trans
      ((sameWeakHomotopyCoordinates_of_homotopyEquiv_realizations e).trans
        (SameWeakHomotopyCoordinates.of_homeomorph
          (Topology.IsUpperSet.WithUpperSetHomeomorph (α := ↥({point}ᶜ : Set C)))))
  have he : ({point}ᶜ : Set C) = ↑(fppCircleElevenCode.maskSet rest.mask) := by
    apply Set.ext
    simp only [mem_compl_iff, mem_singleton_iff, Finset.mem_coe]
    decide +kernel
  rw [he] at w
  obtain ⟨g⟩ := Code.nonempty_homotopyEquiv_of_pieceCheck hu (p := rest)
    (by decide +kernel) (by decide +kernel)
  have h := rest.data.agrees.of_homotopyEquiv g
  exact ⟨(w .simplyConnected rfl).trans h.simplyConnected,
    (w .aspherical rfl).trans h.aspherical,
    (w .abelianFundamentalGroup rfl).trans h.abelianFundamentalGroup,
    (w .finiteFundamentalGroup rfl).trans h.finiteFundamentalGroup,
    (w .torsionFreeFundamentalGroup rfl).trans h.torsionFreeFundamentalGroup,
    (w .acyclic rfl).trans h.acyclic, (w .rationallyAcyclic rfl).trans h.rationallyAcyclic,
    (w .torsionFreeHomology rfl).trans h.torsionFreeHomology,
    (w .trivialFirstHomology rfl).trans h.trivialFirstHomology⟩

theorem wide : ¬ DimAtMostOneSpace C := by
  intro h
  apply (FinitePoset.dimAtMostOneSpace_iff.mp h ⟨8, by decide⟩).not_gt
  apply (two_lt_ncard_iff (Set.toFinite _)).mpr
  refine ⟨⟨0, by decide⟩, ⟨1, by decide⟩, ⟨2, by decide⟩, ?_, ?_, ?_,
    by decide, by decide, by decide⟩
  all_goals
    constructor
    · change ∀ ⦃x : C⦄, x ≤ _ → _ ≤ x
      decide +kernel
    · decide +kernel

theorem number : eulerNumber C = 0 := by
  rw [Code.eulerNumber_space]
  decide +kernel

/-- A path visiting every point of the 11-point order. -/
@[expose] def path2 : Fence.Walk fppCircleElevenCode.Space 11 :=
  Fence.Data.walk
    ⟨[0, 4, 2, 6, 1, 7, 3, 5, 8, 9, 10],
    [0, 2, 2, 1, 1, 3, 3, 5, 5, 7, 10],
    [0, 4, 2, 6, 1, 7, 3, 5, 8, 9, 10]⟩
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The rigid finite order for profile 2778211520. -/
@[expose] def witnessModel : Certified 2778211520 := by
  refine ⟨FixedWedge.fenced (.ofCode fppCircleElevenCode) path2, ?_⟩
  unfold Model.Realises
  have := fppCircleEleven_pathConnectedSpace
  have eq : FixedWedge.profile data true true true true = wordRow32 2778211520 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  have : PathConnectedSpace (Model.ofCode fppCircleElevenCode).carrier :=
    fppCircleEleven_pathConnectedSpace
  exact FixedWedge.fenced_agrees (.ofCode fppCircleElevenCode) wide
    (iff_of_true fppCircleEleven_fixedPointProperty rfl) agrees rfl
    (iff_of_true ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero C).mpr number) rfl) path2

theorem witness : wordRow32 2778211520 ∈ realisedRows := witnessModel.mem

assert_standard_axioms witness

end TopologyByExample.FinitePoset.FixedCircle
