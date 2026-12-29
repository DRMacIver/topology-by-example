/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FedorchukNotLocallyConnected
public import TopologyByExample.Spaces.CompactHausdorffBatch8ConnectedOstaszewski
import all TopologyByExample.Spaces.CompactHausdorffBatch8ConnectedOstaszewski
import TopologyByExample.Theorems.ProductStages

/-!
# The connected Ostaszewski compactum is not locally connected

At the first split of the point `∞` the new coordinate oscillates as a function of the distance
from `∞` in the earlier coordinates, so the argument for the closed topologist's sine curve applies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

open TopologyByExample.ProductStages

namespace TopologyByExample.ConnectedOstaszewski

open OrdinalCombinatorics

/-- The least element of the index set of the stages. -/
noncomputable local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successors in the index set of the stages. -/
noncomputable local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

private theorem splitMap_factor (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α) {x y : Ambient}
    (h : distBelow α hα x infty = distBelow α hα y infty) :
    splitMap D α x = splitMap D α y := by
  have hV := validBefore_splitMap D α
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ splitMap D ξ) hV := by
    rw [splitMap_eq_buildStep D α]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hmp]
  unfold stageMapPos
  rw [h]

private theorem not_locallyConnectedSpace_XSet (D : ConnOstData) :
    ¬ LocallyConnectedSpace (XSet D) := by
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  obtain ⟨α, hα⟩ : ∃ α : StageOrd, ⊥ < α := ⟨Order.succ ⊥, Order.lt_succ _⟩
  set p : Ambient := infty with hp
  have hval (k : ℕ) (ε : ℝ) (hε : 0 < ε) : ∃ x : XSet D, 0 < distBelow α hα x.val p ∧
      distBelow α hα x.val p < ε ∧ ((x.val α : UnitI) : ℝ) = denseUnitI k := by
    obtain ⟨z, ⟨hzU, hzX⟩, -, hne, hg⟩ := splitMap_spec2 D hα (δ := ⊥) hα k
      (U := {y | distBelow α hα y p < ε})
      (isOpen_lt (continuous_distBelow_left α hα p) continuous_const)
      (fun x y hxy ↦ by simp only [mem_ofPred_eq, distBelow_sat_left hα hxy])
      (by
        change distBelow α hα p p < ε
        rwa [(distBelow_eq_zero_iff α hα p p).2 (agree_refl α p)])
    obtain ⟨x, hx, hxz⟩ := XSet_surj D α hzX
    have hne' : ¬ Agree α x p := fun h ↦ hne (agree_trans (agree_symm hxz) h)
    refine ⟨⟨x, hx⟩, (distBelow_pos_iff α hα x p).2 hne', ?_, ?_⟩
    · rw [distBelow_sat_left hα hxz]
      exact hzU
    · change ((x α : UnitI) : ℝ) = _
      rw [(hx α).resolve_left hne', splitMap_sat D α hxz, hg]
  obtain ⟨k, l, hkl⟩ := exists_ne_of_denseRange dense_range_denseUnitI
  refine not_locallyConnectedSpace_of_oscillation (X := XSet D)
    (δ := fun x ↦ distBelow α hα x.val p) (g := fun x ↦ ((x.val α : UnitI) : ℝ))
    ((continuous_distBelow_left α hα p).comp continuous_subtypeVal)
    (continuous_subtypeVal.comp ((continuous_apply α).comp continuous_subtypeVal))
    (fun x y h0 hxy ↦ ?_) (fun h ↦ hkl (Subtype.ext h)) (hval k) (hval l)
  have hx := (x.property α).resolve_left ((distBelow_pos_iff α hα x.val p).1 h0)
  have hy := (y.property α).resolve_left ((distBelow_pos_iff α hα y.val p).1 (hxy ▸ h0))
  change ((x.val α : UnitI) : ℝ) = (y.val α : UnitI)
  rw [hx, hy, splitMap_factor D hα hxy]

/-- The connected Ostaszewski compactum is not locally connected. -/
theorem not_locallyConnectedSpace {h : Diamond} : ¬ LocallyConnectedSpace (Space h) :=
  not_locallyConnectedSpace_XSet (chosenData h)

end TopologyByExample.ConnectedOstaszewski
