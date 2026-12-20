/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.ReadyPieces
public import TopologyByExample.Slices.Dispersion.WeakProfile
public import TopologyByExample.Slices.Dispersion.CompactStarProfile
import all TopologyByExample.Slices.Dispersion.TailCover
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Six choices in the marked direct wedge

The two star cylinders control α₁ and countable π-weight. The finite-support
space loses Baireness, and the plane loses the fixed-point property.
A corner cube sets the two possible global arc signs when semilocal
contractibility is absent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PolishSpaces Refinements

variable {X : Type} [TopologicalSpace X] [T1Space X] {a b p m A F : Prop}

/-- A pointed contraction supplies all three positive algebraic signs
as well as a marked neighbourhood for the next attachment. -/
theorem ready_of_contraction {x : X} (hg : IsGδ ({x} : Set X))
    (H : (ContinuousMap.const X x).HomotopyRel (ContinuousMap.id X) {x})
    (hn : ∀ y, IsPreconnected ({y}ᶜ : Set X)) (ha : Alpha.Space .one X ↔ a)
    (hb : BaireSpace X) (hz : CountableDimensionalSpace X) (hp : CountablePiWeight X ↔ p)
    (hd : ¬HasCountableDispersionSet X) (hl : LocallyArcConnectedSpace X)
    (hs : StronglyParacompactSpace X) (hc : SubparacompactSpace X)
    (hw : WeightAtMostContinuum X) (hA : ArcConnectedSpace X) (hf : FixedPointProperty X ↔ F) :
    Ready a True True p True True True True True True True True True F := by
  have : ContractibleSpace X :=
    ⟨⟨{ toFun := ContinuousMap.const X ()
        invFun := ContinuousMap.const Unit x
        left_inv := ⟨H.toHomotopy⟩
        right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩
  have h : Factor X a True True p False True True True True F :=
    ⟨alphaOne_iff.trans ha, iff_true_intro hb, iff_true_intro hz, hp, iff_false_intro hd,
      iff_true_intro (semi_of_weak weak_of_contractible), iff_true_intro hs, iff_true_intro hc,
      iff_true_intro hw, contractible_simplyConnected, contractible_acyclic, hf,
      ⟨x, isClosed_singleton⟩⟩
  exact ⟨X, inferInstance, x, ⟨h.part, inferInstance, hg, fun y _ ↦ hn y, iff_true_intro hl,
    iff_true_intro hA⟩, PilotDirect.good_of_contraction H⟩

/-- The thickened weak star loses α₁. -/
theorem readyWeak :
    Ready False True True True True True True True True True True True True True :=
  ready_of_contraction PilotWeak.isGδ_root PilotWeak.contraction PilotWeak.punctured
    (iff_false_intro PilotWeak.not_alphaOne) PilotWeak.baireSpace
    PilotWeak.countableDimensionalSpace (iff_true_intro PilotWeak.countablePiWeight)
    PilotWeak.not_hasCountableDispersionSet PilotWeak.locallyArcConnectedSpace
    PilotWeak.stronglyParacompact PilotWeak.subparacompact PilotWeak.weightAtMostContinuum
    PilotWeak.arcConnectedSpace (iff_true_intro PilotWeak.fixedPointProperty)

open PilotCompactStar in
/-- The compact star cylinder loses countable π-weight. -/
theorem readyCompactStar :
    Ready True True True False True True True True True True True True True True :=
  ready_of_contraction isGδ_root contraction punctured (iff_true_intro alphaOne_cylinder)
    baireSpace_cylinder countableDimensionalSpace_cylinder (iff_false_intro not_countablePiWeight)
    not_hasCountableDispersionSet locallyArcConnectedSpace_cylinder stronglyParacompact_cylinder
    subparacompact_cylinder weightAtMostContinuum_cylinder arcConnectedSpace_cylinder
    (iff_true_intro fixedPointProperty_cylinder)

private theorem plane_subpara : SubparacompactSpace (ℝ × ℝ) := by
  let K (n : ℕ) := Metric.closedBall (0 : ℝ × ℝ) n
  refine subparacompact_of_closed_cover (fun n ↦ (Subtype.val : K n → ℝ × ℝ))
    (fun _ ↦ Metric.isClosed_closedBall.isClosedEmbedding_subtypeVal) ?_
    (fun _ ↦ subparacompact_compact)
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt (dist x 0)
  exact ⟨n, ⟨x, Metric.mem_closedBall.mpr hn.le⟩, rfl⟩

private def planeContraction :
    (ContinuousMap.const (ℝ × ℝ) 0).HomotopyRel (ContinuousMap.id (ℝ × ℝ)) {0} where
  toFun z := z.1.val • z.2
  continuous_toFun := (continuous_subtypeVal.comp continuous_fst).smul continuous_snd
  map_zero_left := fun _ ↦ zero_smul ℝ _
  map_one_left := fun _ ↦ one_smul ℝ _
  prop' := by
    rintro t x (rfl : x = 0)
    exact smul_zero _

/-- The plane has no cut points, and translation has no fixed point. -/
theorem readyPlane :
    Ready True True True True True True True True True True True True True False := by
  have := realLine_embeddableInRealLine
  have := embeddableInRealLine_countableDimensional (X := ℝ)
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := ℝ × ℝ)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := ℝ × ℝ)
  exact ready_of_contraction (IsGδ.singleton _) planeContraction preconnected_punctured_prod
    (iff_true_intro Alpha.firstCountable) inferInstance prod_countableDimensional
    (iff_true_intro CountablePiWeight.of_second)
    (no_dispersion_of_embedding (IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal)
      square_no_dispersion)
    inferInstance strong_of_paracompact plane_subpara
    CompactHausdorff.secondCountable_weightAtMostContinuum inferInstance
    (iff_false_intro (prod_not_fixedPointProperty_of_left realLine_not_fixedPointProperty))

private theorem choose_a (a : Prop) :
    Ready a True True True True True True True True True True True True True := by
  by_cases h : a
  · simpa only [h] using readySquare
  simpa only [h] using readyWeak

private theorem choose_b (b : Prop) :
    Ready True b True True True True True True True True True True True True := by
  by_cases h : b
  · simpa only [h] using readySquare
  simpa only [h] using readyTail

private theorem choose_p (p : Prop) :
    Ready True True True p True True True True True True True True True True := by
  by_cases h : p
  · simpa only [h] using readySquare
  simpa only [h] using readyCompactStar

private theorem choose_F (F : Prop) :
    Ready True True True True True True True True True True True True True F := by
  by_cases h : F
  · simpa only [h] using readySquare
  simpa only [h] using readyPlane

private theorem choose_corner (hm : m → A) :
    Ready True True True True True True m True True True True True A True := by
  by_cases h : m
  · simpa only [h, hm h] using readySquare
  by_cases k : A
  · simpa [h, k] using readyCorner (r := .plain) (by intro e; cases e)
  simpa [h, k] using readyCorner (r := .restricted) (by intro e; cases e)

/-- Combine the six choices. The restricted corner is used exactly when
global arc connectedness is absent. -/
theorem readyChoices (hm : m → A) :
    Ready a b True p True True m True True True True True A F := by
  have left := (choose_a a).join (choose_b b)
  have right := (choose_p p).join (choose_F F)
  simpa only [true_and, and_true] using (left.join right).join (choose_corner hm)

assert_standard_axioms readyChoices

end TopologyByExample.Pilot
