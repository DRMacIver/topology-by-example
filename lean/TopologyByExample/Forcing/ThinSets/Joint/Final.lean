/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Joint
public import TopologyByExample.Forcing.ThinSets.Joint.Combine
import TopologyByExample.Forcing.FarRelationRows.Alternation
import TopologyByExample.Forcing.Iteration.SequenceIterands
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.ThinSets.Step

/-!
# The thin set principle from simultaneous forcing at limit stages

Choose a fixed ground family of reals of size `ℵ₁`. Given a relation on
that family in the last model, reflect its auxiliary record to a limit
stage. The trace recovers the whole relation and witnesses admissibility.
As the next stage adds thin sets for all such relations, no bookkeeping
assumption on the number of relations is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ThinSets.Joint

open TransitiveModel CompactPoints ProperIteration StageReflect FarRelationRows MillerReflect

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-- The final principle from an iterand at the limit stages. -/
theorem jointIterand_of_thin {J : CSIterSpec M (aleph2In M.carrier)} (hCH : CHIn M.carrier)
    (hX : X ∈ M.carrier) (hs : X ⊆ realsIn M.carrier)
    (hi : HasBijectionIn M.carrier (aleph1In M.carrier) X)
    (hp : Supplies J fun N Q ↦ IsPicIn N.carrier Q)
    (ht : Supplies J fun N Q ↦ RowHitting.TotallyProper N.carrier Q)
    (ha : Supplies J fun N Q ↦ CHIn N.carrier → aleph1In N.carrier = aleph1In M.carrier →
      AddsThinSets X N Q) :
    JointIterand M J fun N ↦ ThinSetPrincipleIn N.carrier where
  pic := hp
  totallyProper := ht
  last S hAll hSJ G hG := by
    obtain ⟨e, he, hi⟩ := hi
    have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
    have hXW := ground_subset hG hX
    refine ⟨X, hXW, hs.trans (PartitionForcing.realsIn_mono (ground_subset hG)),
      ⟨e, ground_subset hG he, by rw [h1]; exact hi⟩, fun R hR hr h ↦ ?_⟩
    obtain ⟨T, hT, ht, h⟩ := h.exists_guess hXW hR hr
    obtain ⟨α, hα, hαb, -, C, hC, htrace⟩ := exists_stage_relation hG hAll hCH hT ht
      (fun x _ ↦ x = x) (by zfdef) (fun x hx ↦ ⟨x, hx, rfl⟩) fun _ _ _ _ _ _ _ _ ↦ rfl
    have hN := ground_stage hG hα
    have h1N := stage_aleph1In_eq hG hAll hα
    have hNM := h1N.symm.trans h1
    have hXN := hN hX
    obtain ⟨hrN, haN⟩ := h _ (stage_subset hG hα) h1N hXN
      (hs.trans (PartitionForcing.realsIn_mono hN))
      ⟨e, hN he, by rw [hNM]; exact hi⟩ C hC htrace
    have hRN : R ∈ (stage hG hα).carrier := hrN ▸ relOf_mem hC
    have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
      (ground_subset hG (trans aleph2In_mem hα)) hαb
    have hα' := isLimitOrdinal_aleph2In.2.2 α hα
    obtain ⟨H, hH, he⟩ := exists_split_upTo hG hα hα'
    have hK := generic_upTo hG hα
    have hthin := (hSJ α hα hl).stage ha hα hK (ProperIteration.csIter_ch _ hCH hAll hα hK)
      hNM R hRN hr haN H hH
    have hpic := (hSJ α hα hl).stage hp hα hK
    exact hthin.mono (he ▸ stage_subset hG hα')
      (h1N.trans (proper_preserves_aleph1 _ _ hpic.proper hH).symm)
      (subset_genericExtension _ hH.one_mem hXN)

end TopologyByExample.Forcing.ThinSets.Joint
