/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProtectedTree.Guide
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Guided
public import TopologyByExample.Forcing.Capture.Mixed.Preserve.Product
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Alignment
public import TopologyByExample.Forcing.ProperIteration.Guarded
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.NoNewReals.Total
import TopologyByExample.Forcing.SouslinExtension.Sequences

/-!
# Preserving the distinguished tree

The stage is always a marking order with a quiet, ccc guide. This
gives total properness and PIC independently of preservation. When
the guide is the protected tree, product genericity ensures its
preservation. This last argument extends to mixed iterations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset CaptureMarks ProperIteration

variable {M N : CTM.{u}} {S A κ : ZFSet.{u}} {R : ForcingPoset N.carrier}

/-- The union condition of a single-model marking series is a total master. -/
theorem CaptureMarks.Sound.totallyProper (h : Sound R A) (hf : Quiet R) :
    RowHitting.TotallyProper N.carrier (poset R h.mem) := by
  intro θ hθ hr h₁ _ K hk _ _ p hp hpk
  have hk' : PPointLimit.Model N.carrier θ K := ⟨hθ, hr, h₁, hk⟩
  obtain ⟨Q, hh⟩ := h.single hf hk' hp hpk paths_empty (empty_mem _) (clear_empty hp)
  refine ⟨_, hh.below hh.start, fun D hd hs hd' ↦ ?_⟩
  obtain ⟨q, hq, hqk, hq'⟩ := hh.full D hd hs hd'
  exact ⟨_, hq, hqk, hh.below hq'⟩

namespace ProtectedTree

/-- The interpretation of a protected stage, independently of its names. -/
structure Stage (S : ZFSet.{u}) (N : CTM.{u}) (R : ForcingPoset N.carrier) : Prop where
  /-- The ground tree is present. -/
  mem : S ∈ N.carrier
  /-- When the tree is still Souslin it guides the markings. -/
  active : ∀ hs : IsBinarySouslinTreeIn N.carrier S,
    R = poset (souslinTreePoset S mem hs) trees_mem
  /-- In other extensions the order still marks all trees. -/
  inactive : ¬ IsBinarySouslinTreeIn N.carrier S → R = poset (pointPoset N.carrier) trees_mem

/-- A property that companions in the iteration must also have. -/
def Preserves (S : ZFSet.{u}) (N : CTM.{u}) (R : ForcingPoset N.carrier) : Prop :=
  ∀ H (hg : IsGeneric R H), IsBinarySouslinTreeIn N.carrier S →
    IsBinarySouslinTreeIn (N.extend _ hg).carrier S

/-- A tree guide does not add countable subsets of old sets. -/
theorem quiet (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S) :
    Quiet (souslinTreePoset S hS hT) :=
  fun _ hg ↦ ⟨subset_genericExtension _ hg.one_mem, fun _ hz _ hy hs hc ↦
    (souslinTree_countable_mem N hS hT hg hz hy hc hs).1⟩

/-- The marking interpretation also works for arbitrary prefixes of a mixed iteration. -/
theorem Stage.marking (h : Stage S N R) : Guided N R := by
  by_cases ht : IsBinarySouslinTreeIn N.carrier S
  · exact ⟨_, _, ⟨trees_mem, fun _ h ↦ h, souslinTreePoset_hasCCC S h.mem ht⟩,
      quiet h.mem ht, h.active ht⟩
  have hc : HasCCC N.carrier (pointPoset N.carrier) := fun _ hx ha ↦
    isCountableIn_of_subset hx (singleton_mem (empty_mem _)) ha.1
      (isCountableIn_singleton (empty_mem _))
  have hq : Quiet (pointPoset N.carrier) := fun _ hg ↦
    ⟨subset_genericExtension _ hg.one_mem,
      (RowHitting.totallyProper_onePoint (empty_mem N.carrier)).hasMasters.noNew _ hg⟩
  exact ⟨_, _, ⟨trees_mem, fun _ h ↦ h, hc⟩, hq, h.inactive ht⟩

/-- Each stage supplies a total master. -/
theorem Stage.totallyProper (h : Stage S N R) : RowHitting.TotallyProper N.carrier R := by
  obtain ⟨_, _, hs, hq, rfl⟩ := h.marking
  exact hs.totallyProper hq

/-- Each stage satisfies the proper isomorphism condition. -/
theorem Stage.pic (h : Stage S N R) : IsPicIn N.carrier R := by
  obtain ⟨_, _, hs, hq, rfl⟩ := h.marking
  exact hs.pic hq

/-- The protected tree remains Souslin after a marking stage. -/
theorem Stage.preserves (h : Stage S N R) : Preserves S N R := by
  intro H hg ht
  obtain ⟨hm, ha, -⟩ := h
  have hs : Sound (souslinTreePoset S hm ht) (trees N.carrier) :=
    ⟨trees_mem, fun _ h ↦ h, souslinTreePoset_hasCCC S hm ht⟩
  have hq := quiet hm ht
  obtain rfl := ha ht
  exact isBinarySouslinTreeIn_of_hasCCC (N := (N.extend _ hg).carrier)
    (subset_genericExtension _ hg.one_mem)
    (proper_preserves_aleph1 N _ (hs.proper hq) hg) hm ht
    (CaptureMixed.marking_keeps hs hq H hg)

/-- Every evaluation of the canonical names has the stage interpretation. -/
theorem supplies (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) : Supplies (spec hS hT hκ ho) (Stage S) := by
  apply (iteration (souslinTreePoset S hS hT)).supplies
  intro N hMN Q hd
  let P := (souslinTreePoset S hS hT).over hMN
  rw [hd.unique (describes P)]
  refine ⟨hMN hS, fun hs ↦ ?_, fun hs ↦ ?_⟩
  · rw [order, guide, ite_eq_left (show IsBinarySouslinTreeIn N.carrier P.P from hs)]
    rfl
  rw [order, guide, ite_eq_right (show ¬ IsBinarySouslinTreeIn N.carrier P.P from hs)]

/-- A mixed proper iteration preserves the tree when each component does so. -/
theorem preserved {B : CSIterSpec M κ} (hp : CSIterAllProper M B)
    (h : Supplies B (Preserves S)) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hg : IsGeneric (csIterPoset M B (ZFSet.mem_insert _ _)) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier S :=
  PartitionForcing.Different.souslin_iteration_of_step hp (fun γ hγ K hK ↦ h.stage γ hγ K hK)
    hS hT _ _ _ hg

end ProtectedTree

end TopologyByExample.Forcing
