/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Closed.Names
public import TopologyByExample.Forcing.FarRelationRows.RowsOfCopies
public import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Chain arguments for copies of forcing orders

Suppose a countable model contains both a forcing order and a copy.
It also contains a map witnessing that the one is a copy of the
other. We use this map to transfer lower bounds for chains meeting
the dense sets of the model. For simultaneous masters along a chain
of models, take a map from the least model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NamedOrder.IsCopy

open TransitiveModel NoNewReals PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V}
  {π θ K : ZFSet.{u}} (C : IsCopy R Q π)

include C

/-- Form the image of the chain and pull back dense sets. -/
theorem boundsAt (hK : Model V θ K) (hP : R.P ∈ K) (hL : R.le ∈ K)
    (hP' : Q.P ∈ K) (hL' : Q.le ∈ K) (hQ : Closed.BoundsAt Q K) :
    Closed.BoundsAt R K := by
  obtain ⟨f, hf, H⟩ := C.exists_mem_submodel hK hP hL hP' hL'
  intro U hU _ hs ht hd
  let A := ZFSet.sep (fun y ↦ ∃ x ∈ U, ZFSet.pair x y ∈ f) Q.P
  have hA : A ∈ V := by
    have := H.mem
    exact sep_mem_of_definable (by zfdef) Q.P_mem
  have hu {x} (hx : x ∈ U) := ZFSet.mem_inter.mp (hs hx)
  have ha {y} : y ∈ A ↔ ∃ x ∈ U, apply f x = y := by
    refine ⟨fun hy ↦ ?_, ?_⟩
    · obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hy
      exact ⟨x, hx, (H.pair_iff (hu hx).1).mp h⟩
    rintro ⟨x, hx, rfl⟩
    exact ZFSet.mem_sep.mpr ⟨H.map_mem (hu hx).1, x, hx, (H.pair_iff (hu hx).1).mpr rfl⟩
  have hak : A ⊆ K := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := ha.mp hy
    exact H.map_mem_submodel hK hf hP' (hu hx).1 (hu hx).2
  have hc := isCountableIn_of_subset hA hK.elem.1 hak hK.elem.2.1
  obtain ⟨q, hq, hl⟩ := hQ A hA hc (fun _ hy ↦ ZFSet.mem_inter.mpr
    ⟨ZFSet.sep_subset hy, hak hy⟩) (fun y hy z hz ↦ by
      obtain ⟨x, hx, rfl⟩ := ha.mp hy
      obtain ⟨w, hw, rfl⟩ := ha.mp hz
      exact (ht x hx w hw).imp (H.le_iff _ (hu hx).1 _ (hu hw).1).mp
        (H.le_iff _ (hu hw).1 _ (hu hx).1).mp) fun D hD _ hdd ↦ by
      have hne : ∃ x, x ∈ K := ⟨_, hf⟩
      obtain ⟨x, hx, hh⟩ := hd _ (sep_mem_model hK hP
        (R := fun x ↦ ∃ y ∈ D, ZFSet.pair x y ∈ f) (by bdef hne))
        ZFSet.sep_subset fun a haa ↦ by
          obtain ⟨d, hD, hd⟩ := hdd _ (H.map_mem haa)
          obtain ⟨u, hu, rfl⟩ := H.onto d hd.mem_left
          exact ⟨_, ZFSet.mem_sep.mpr ⟨hu, _, hD, (H.pair_iff hu).mpr rfl⟩,
            (H.le_iff _ hu _ haa).mpr hd⟩
      obtain ⟨hxR, y, hy, hxy⟩ := ZFSet.mem_sep.mp hh
      exact ⟨y, ha.mpr ⟨x, hx, (H.pair_iff hxR).mp hxy⟩, hy⟩
  obtain ⟨a, haa, rfl⟩ := H.onto q hq
  exact ⟨a, haa, fun x hx ↦ (H.le_iff a haa x (hu hx).1).mpr
    (hl _ (ha.mpr ⟨x, hx, rfl⟩))⟩

/-- Pull back a simultaneous master using a single map for the entire chain. -/
theorem chainMastersWith {B : ZFSet.{u} → Prop} (hQ : ChainMasters Q)
    (hb : ∀ N, B N → Q.P ∈ N ∧ Q.le ∈ N) : ChainMastersWith R B := by
  intro θ T p hT hne hP hL hB hp hpN
  obtain ⟨N, hN, hmin⟩ := hT.exists_least hne
  have hm (K) (hK : K ∈ T) := hb K (hB K hK)
  obtain ⟨f, hf, H⟩ := C.exists_mem_submodel (hT.model _ hN) (hP _ hN) (hL _ hN)
    (hm _ hN).1 (hm _ hN).2
  have hf' (K) (hK : K ∈ T) : f ∈ K := by
    rcases hmin K hK with rfl | h
    · exact hf
    exact hT.subset hN hK h hf
  obtain ⟨q, hq, hg⟩ := hQ hT hne (fun _ hK ↦ (hm _ hK).1) (fun _ hK ↦ (hm _ hK).2)
    (H.map_mem hp) fun _ hK ↦
      H.map_mem_submodel (hT.model _ hK) (hf' _ hK) (hm _ hK).1 hp (hpN _ hK)
  obtain ⟨a, ha, rfl⟩ := H.onto q hq.mem_left
  exact ⟨a, (H.le_iff _ ha _ hp).mpr hq, fun _ hK ↦
    H.isNGenericIn (hT.model _ hK) (hf' _ hK) (hm _ hK).1 ha (hg _ hK)⟩

end TopologyByExample.Forcing.NamedOrder.IsCopy
