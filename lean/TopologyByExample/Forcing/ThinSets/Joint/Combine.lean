/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Test
public import TopologyByExample.Forcing.ThinSets.Joint.PointFamilies
public import TopologyByExample.Forcing.ThinSets.Joint.Stage
import TopologyByExample.Forcing.ThinSets.Step

/-!
# Adding thin sets, free sequences and free sets of points in one stage

Force first for thin sets, then for free sequences, then for free sets
of points. The later steps preserve the uncountability of the thin sets
and the free sequences added by earlier steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ThinSets.Joint

open TransitiveModel ProperIteration RowHitting FarRelationRows.Joint

/-- All old admissible relations on the chosen set acquire uncountable thin sets. -/
@[expose] def AddsThinSets (X : ZFSet.{u}) (N : CTM.{u}) (P : ForcingPoset N.carrier) : Prop :=
  ∀ R ∈ N.carrier, R ⊆ ZFSet.prod X X → Admits N.carrier X R →
    ∀ G (hG : IsGeneric P G), HasThinSet (N.extend P hG).carrier X R

/-- One stage satisfying all three requirements. -/
theorem exists_stage_of_free {T : Test.{u}} (h : T.HasStage) (N : CTM.{u}) (hc : CHIn N.carrier)
    {X : ZFSet.{u}} (hX : X ∈ N.carrier) (hs : X ⊆ realsIn N.carrier)
    (hu : ¬ IsCountableIn N.carrier X) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ IsPicIn N.carrier Q ∧
      TotallyProper N.carrier Q ∧ T.Frees N Q ∧ AddsThinSets X N Q ∧
        PointProduct.FreeCopy.Frees N.carrier Q.le := by
  obtain ⟨P, ho, hp, ht, hP⟩ := exists_stagePoset N hX hs hu
  obtain ⟨Q, ho, hpic, htot, hf, h⟩ := h.append hc ho hp ht
  obtain ⟨W, hw, hfam, hW⟩ := PointProduct.FreeCopy.append_points hc ho hpic htot
  obtain ⟨⟨hpw, htw⟩, -⟩ := (PointProduct.FreeCopy.frees_iff hw).mp hfam
  refine ⟨W, hw, hpw, htw, fun R hR hr hh H hH ↦ ?_, fun R hR hRs ha H hH ↦ ?_, hfam⟩
  · obtain ⟨G, hG, hsub⟩ := hW H hH
    exact (hf R hR hr hh G hG).mono (subset_genericExtension _ hG.one_mem) hsub subset_rfl
  obtain ⟨K, hK, hsub⟩ := hW H hH
  obtain ⟨G, hG, hsub'⟩ := h K hK
  exact (hP R hR hRs ha G hG).mono (hsub'.trans hsub)
    ((proper_preserves_aleph1 N _ hpw.proper hH).trans
      (proper_preserves_aleph1 N _ hp.proper hG).symm)
    (subset_genericExtension _ hG.one_mem hX)

end TopologyByExample.Forcing.ThinSets.Joint
