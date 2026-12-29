/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FedorchukNotLocallyConnected
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
import all TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
import TopologyByExample.Theorems.ProductStages

/-!
# The connected Ivanov compactum and its square are not locally connected

At a split point `p` the new coordinate is a sum of bumps with pairwise disjoint closed supports
that shrink to `p`. In the open set where the new coordinate differs from the value outside the
supports, each support is relatively clopen and misses the fibre of `p`. So no point of that fibre
that is a limit of maxima of the bumps has small connected neighbourhoods. The square maps onto
the compactum.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

open TopologyByExample.ProductStages

namespace TopologyByExample

namespace IvanovCore

open OrdinalCombinatorics

/-- The least element of the index set of the stages. -/
noncomputable local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successors in the index set of the stages. -/
noncomputable local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

private theorem not_locallyConnectedSpace_XSet {FD : FiberData unitInterval} (D : IvanovData FD) :
    ¬ LocallyConnectedSpace (XSet D) := by
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  obtain ⟨α, hα⟩ : ∃ α : StageOrd, ⊥ < α := ⟨Order.succ ⊥, Order.lt_succ _⟩
  set p := splitPt D α with hp
  set M := FD.toMetricFiberData
  have hdc := continuous_distBelow_left M α hα p
  obtain ⟨k, hk⟩ : ∃ k, FD.denseSeq k ≠ FD.pt0 := by
    by_contra! h
    have hr : range FD.denseSeq ⊆ {FD.pt0} := by
      rintro _ ⟨k, rfl⟩
      exact h k
    exact FD.pt0_ne_pt1 (closure_minimal hr isClosed_singleton (FD.dense_range FD.pt1)).symm
  have hbad (x : XSet D) (h : 0 < distBelow M α hα x.val p) : x.val α = splitMap D α x.val :=
    (x.property α).resolve_left ((distBelow_pos_iff M α hα x.val p).1 h)
  refine not_locallyConnectedSpace_of_small (X := XSet D)
    (δ := fun x ↦ distBelow M α hα x.val p) (g := fun x ↦ ((x.val α : unitInterval) : ℝ))
    (hdc.comp continuous_subtypeVal)
    (continuous_subtypeVal.comp ((continuous_apply α).comp continuous_subtypeVal))
    (u := FD.denseSeq k) (fun ε hε ↦ ?_) (U := {x | x.val α ≠ FD.pt0})
    (isOpen_ne_fun ((continuous_apply α).comp continuous_subtypeVal) continuous_const)
    (fun x hx ↦ (Subtype.ext hx).trans_ne hk) fun x hx0 hxu ↦ ?_
  · obtain ⟨z, ⟨hzU, hzX⟩, -, hne, hg⟩ := splitMap_specSplit D hα (δ := ⊥) hα
      (fun ξ hξ ↦ (not_lt_bot hξ).elim) k (U := {y | distBelow M α hα y p < ε})
      (isOpen_lt hdc continuous_const)
      (fun x y hxy ↦ by simp only [mem_ofPred_eq, distBelow_sat_left M hα hxy])
      (by
        change distBelow M α hα p p < ε
        rwa [(distBelow_eq_zero_iff M α hα p p).2 (agree_refl α p)])
    obtain ⟨x, hx, hxz⟩ := XSet_surj D α hzX
    have hne' : ¬ Agree α x p := fun h ↦ hne (agree_trans (agree_symm hxz) h)
    refine ⟨⟨x, hx⟩, (distBelow_pos_iff M α hα x p).2 hne', ?_, ?_⟩
    · rw [distBelow_sat_left M hα hxz]
      exact hzU
    · change ((x α : unitInterval) : ℝ) = _
      rw [(hx α).resolve_left hne', splitMap_sat D α hxz, hg]
  · obtain ⟨hpt, hmp⟩ := splitPt_and_splitMap_pos D hα
    set pc := pieceRec D hα (fun ξ _ ↦ stage D ξ) (validBefore_stage D α)
      (chooseSplitPoint_mem D _ (validBefore_stage D α)) with hpc
    have hxv : splitMap D α x.val = FD.denseSeq k := (hbad x hx0).symm.trans (Subtype.ext hxu)
    have hmem : ∃ r, x.val ∈ (pc r).piece.set := by
      by_contra hno
      refine hk (hxv.symm.trans ?_)
      rw [hmp]
      exact dite_eq_right hno
    obtain ⟨r, hr⟩ := hmem
    have hval (y : Ambient unitInterval) (hy : y ∈ (pc r).piece.set) :
        splitMap D α y = (pc r).piece.fn y := by
      rw [hmp]
      exact stageMapPos_eq_of_mem D hα _ _ _ hy
    have hin (y : Ambient unitInterval) (hy : (pc r).piece.fn y ≠ FD.pt0) :
        y ∈ (pc r).piece.set := by_contra fun h ↦ hy ((pc r).piece.fnOut y h)
    have hpos (y : Ambient unitInterval) (hy : distBelow M α hα y p ≤ 0) :
        y ∉ (pc r).piece.set := fun h ↦ by
      have hag : Agree α y p := by_contra fun h' ↦
        hy.not_gt ((distBelow_pos_iff M α hα y p).2 h')
      exact (pc r).piece.notMem (((pc r).piece.sat (hpt ▸ hag)).1 h)
    refine ⟨{y | (pc r).piece.fn y.val ≠ FD.pt0}, {y | y.val ∈ ((pc r).piece.set)ᶜ},
      isOpen_ne_fun ((pc r).piece.fnCont.comp continuous_subtypeVal) continuous_const,
      (pc r).piece.isClosed.isOpen_compl.preimage continuous_subtypeVal,
      disjoint_left.2 fun y hy hy' ↦ hy' (hin _ hy), fun y hy ↦ ?_, ?_, fun z hz ↦ hpos _ hz⟩
    · by_cases hyK : y.val ∈ (pc r).piece.set
      · have h0 : 0 < distBelow M α hα y.val p := by
          by_contra h
          exact hpos _ (not_lt.1 h) hyK
        exact Or.inl fun h ↦ hy ((hbad y h0).trans ((hval _ hyK).trans h))
      · exact Or.inr hyK
    · change (pc r).piece.fn x.val ≠ FD.pt0
      rw [← hval _ hr, hxv]
      exact hk

end IvanovCore

namespace IvanovConn

open OrdinalCombinatorics

/-- The connected Ivanov compactum is not locally connected. -/
theorem not_locallyConnectedSpace {h : Diamond} : ¬ LocallyConnectedSpace (Space h) :=
  IvanovCore.not_locallyConnectedSpace_XSet _

end IvanovConn

namespace IvanovConnSquare

open OrdinalCombinatorics

/-- The square of the connected Ivanov compactum is not locally connected. -/
theorem not_locallyConnectedSpace {h : Diamond} : ¬ LocallyConnectedSpace (Space h) := by
  have : CompactSpace (Space h) := compactSpace
  have : T2Space (IvanovConn.Space h) := IvanovConn.t2Space
  exact not_locallyConnectedSpace_of_surjective (X := Space h) IvanovConn.not_locallyConnectedSpace
    (f := Prod.fst) continuous_fst fun x ↦ ⟨(x, x), rfl⟩

end IvanovConnSquare

end TopologyByExample
