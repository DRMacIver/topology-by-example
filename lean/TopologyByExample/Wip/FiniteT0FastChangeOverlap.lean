/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastCompareCover
public import TopologyByExample.Wip.FiniteT0FastCylinderGlue
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Changing the overlap of a double mapping cylinder

Precomposing both attaching maps by a surjection on fundamental groups
leaves the fundamental group of the double cylinder unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open Function Set AsphericalUnion CWComplexes

private theorem bijective {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
    (e : ContinuousMap.HomotopyEquiv S T) (x : S) :
    Bijective (FundamentalGroup.map e.toFun x) := by
  have eq : (⇑(homotopyEquivFundamentalGroupMulEquiv e x)) = FundamentalGroup.map e.toFun x := by
    ext p
    change (FundamentalGroup.mapOfEq e.toFun (rfl : e.toFun x = e.toFun x) p).asHom = _
    rw [FundamentalGroup.mapOfEq_apply]
    obtain ⟨q⟩ := p
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  rw [← eq]
  exact (homotopyEquivFundamentalGroupMulEquiv e x).bijective

variable {A B X Y : Type} [PartialOrder A] [PartialOrder B] [PartialOrder X] [PartialOrder Y]
    (f : A →o X) (g : A →o Y) (h : B →o A)

/-- The comparison map fixes both targets. -/
def changeOverlap : C(DoubleCylinder (f.comp h) (g.comp h), DoubleCylinder f g) where
  toFun
    | left x => left x
    | right y => right y
    | mid a => mid (h a)
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    rintro (x | y | a) (u | v | b) t <;> first | exact t | exact h.monotone t

private theorem hu : MapsTo (changeOverlap f g h) (U (f.comp h) (g.comp h)) (U f g) := by
  rintro (x | y | a) t <;> exact t

private theorem hv : MapsTo (changeOverlap f g h) (V (f.comp h) (g.comp h)) (V f g) := by
  rintro (x | y | a) t <;> exact t

variable [TopologicalSpace A] [Topology.IsUpperSet A] [TopologicalSpace B] [Topology.IsUpperSet B]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]

private def leftEquiv :
    ContinuousMap.HomotopyEquiv (U (f.comp h) (g.comp h)) (U f g) where
  toFun := onSet _ (hu f g h)
  invFun := (first (f.comp h) (g.comp h)).equiv.invFun.comp (first f g).equiv.toFun
  left_inv := (homotopicRel_of_le (by
    rintro ⟨x | y | a, t⟩ <;>
      first | exact False.elim t | exact le_rfl)).homotopic.symm
  right_inv := (homotopicRel_of_le (by
    rintro ⟨x | y | a, t⟩ <;>
      first | exact False.elim t | exact le_rfl)).homotopic.symm

private def rightEquiv :
    ContinuousMap.HomotopyEquiv (V (f.comp h) (g.comp h)) (V f g) where
  toFun := onSet _ (hv f g h)
  invFun := (second (f.comp h) (g.comp h)).equiv.invFun.comp (second f g).equiv.toFun
  left_inv := (homotopicRel_of_le (by
    rintro ⟨x | y | a, t⟩ <;>
      first | exact False.elim t | exact le_rfl)).homotopic.symm
  right_inv := (homotopicRel_of_le (by
    rintro ⟨x | y | a, t⟩ <;>
      first | exact False.elim t | exact le_rfl)).homotopic.symm

theorem change_bijective [PathConnectedSpace A] [PathConnectedSpace B]
    [PathConnectedSpace X] [PathConnectedSpace Y] (b : B)
    (hs : Surjective (FundamentalGroup.map (continuousMap h) b)) :
    Bijective (FundamentalGroup.map (changeOverlap f g h) (mid b)) := by
  let e := (homeomorphOfOrderIso (overlap f g)).toHomotopyEquiv
  let d := (homeomorphOfOrderIso (overlap (f.comp h) (g.comp h))).toHomotopyEquiv
  have := pathConnectedSpace_of_homotopyEquiv (first f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv e.symm
  have := pathConnectedSpace_of_homotopyEquiv (leftEquiv f g h)
  have := pathConnectedSpace_of_homotopyEquiv (rightEquiv f g h)
  have := pathConnectedSpace_of_homotopyEquiv d.symm
  refine bijective_of_cover (open_left _ _) (open_right _ _) (cover _ _)
    (open_left _ _) (open_right _ _) (cover _ _) _ (hu f g h) (hv f g h) (d b)
    (bijective (leftEquiv f g h) _) (bijective (rightEquiv f g h) _) ?_
  intro p
  obtain ⟨q, rfl⟩ := (bijective e (h b)).2 p
  obtain ⟨r, rfl⟩ := hs q
  refine ⟨FundamentalGroup.map d.toFun b r, ?_⟩
  obtain ⟨s⟩ := r
  refine Quotient.inductionOn s fun γ ↦ ?_
  rfl

assert_standard_axioms change_bijective

end TopologyByExample.FinitePoset.DoubleCylinder
