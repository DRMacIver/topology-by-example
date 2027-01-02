/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Relabel
public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Forcing.Internal.RelabelFamilies
public import TopologyByExample.Forcing.Internal.RelabelSeparation

/-!
# Paracompactness and Corson families on a copy

Use a common set of indices on both sides. The counts of members meeting
a neighbourhood are then literally over the same set, even if the family
has repeated members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel Internal

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ A B U V x y f : ZFSet.{u}} (e : Relabel M X)
variable (h : τ ∈ powersetIn M (powersetIn M X))
include h

variable {I J s t : ZFSet.{u}}

theorem indexedCover (hi : I ∈ M) (hs : s ∈ funsIn M I (powersetIn M X)) :
    IndexedCover (e.image X) (e.family τ) I (e.indexed hi s) ↔ IndexedCover X τ I s := by
  rw [IndexedCover, IndexedCover, e.forall_image]
  refine and_congr (forall₂_congr fun i hv ↦ ?_) <|
    forall₂_congr fun x hx ↦ exists_congr fun i ↦ and_congr_right fun hv ↦ ?_
  · rw [e.indexed_apply hi hs hv, e.mem_family h (e.indexed_part hi hs hv)]
  · rw [e.indexed_apply hi hs hv, e.label_part hx (e.indexed_part hi hs hv)]

theorem locallyFiniteFamily (hi : I ∈ M) (hs : s ∈ funsIn M I (powersetIn M X)) :
    LocallyFiniteFamily M (e.image X) (e.family τ) I (e.indexed hi s) ↔
      LocallyFiniteFamily M X τ I s := by
  rw [LocallyFiniteFamily, LocallyFiniteFamily, e.forall_image]
  refine forall₂_congr fun x hx ↦ e.exists_family.trans <| exists_congr fun U ↦
    and_congr_right fun hu ↦ and_congr (e.label_part hx (e.power.sub h hu)) <|
      exists_congr fun F ↦ and_congr_right' <| forall₂_congr fun i hv ↦ ?_
  rw [e.indexed_apply hi hs hv, e.exists_image]
  refine imp_congr ?_ Iff.rfl
  exact exists_congr fun y ↦ and_congr_right fun hy ↦
    e.label_part (e.sub (e.indexed_part hi hs hv) hy) (e.power.sub h hu)

theorem paracompact : Paracompact M (e.image X) (e.family τ) ↔ Paracompact M X τ := by
  refine forall₂_congr fun I hi ↦ (e.forall_indexed hi).trans <| forall₂_congr fun s hs ↦
    imp_congr (e.indexedCover h hi hs) <| exists_congr fun J ↦ and_congr_right fun hj ↦
      (e.exists_indexed hj).trans <| exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  rw [e.indexedCover h hj ht, e.locallyFiniteFamily h hj ht]
  refine and_congr_right' <| and_congr_right' <| forall₂_congr fun j hj' ↦
    exists_congr fun i ↦ and_congr_right fun hi' ↦ ?_
  rw [e.indexed_apply hj ht hj', e.indexed_apply hi hs hi',
    e.image_subset (e.indexed_part hj ht hj') (e.indexed_part hi hs hi')]

theorem subspace (ha : A ∈ powersetIn M X) :
    subspaceOpens M (e.family τ) (e.image A) = (e.part ha).family (subspaceOpens M τ A) := by
  have hm := (e.part ha).mem
  have ht := (e.power.part h).mem
  ext B
  rw [mem_subspaceOpens (e.family_mem h) (e.image_mem hm), e.exists_family,
    family, (e.part ha).power.mem_image]
  constructor
  · rintro ⟨U, hu, rfl⟩
    exact ⟨_, (mem_subspaceOpens ht hm).mpr ⟨U, hu, rfl⟩,
      e.inter (e.sub (e.power.sub h hu)) (e.sub ha)⟩
  · rintro ⟨C, hc, rfl⟩
    obtain ⟨U, hu, rfl⟩ := (mem_subspaceOpens ht hm).mp hc
    exact ⟨U, hu, (e.inter (e.sub (e.power.sub h hu)) (e.sub ha)).symm⟩

theorem hereditaryParacompact :
    HereditarilyParacompact M (e.image X) (e.family τ) ↔ HereditarilyParacompact M X τ := by
  refine e.forall_power.trans <| forall₂_congr fun A ha ↦ ?_
  rw [e.subspace h ha]
  have hm := (e.part ha).mem
  have ht := (e.power.part h).mem
  exact (e.part ha).paracompact ((mem_powersetIn (powersetIn_mem hm)).mpr
    ⟨subspaceOpens_mem ht hm, fun _ hv ↦ (ZFSet.mem_sep.mp hv).1⟩)

theorem corsonFamily (hi : I ∈ M) (hs : s ∈ funsIn M I (powersetIn M X))
    (ht : t ∈ funsIn M I (powersetIn M X)) :
    CorsonFamily M (e.image X) (e.family τ) I (e.indexed hi s) (e.indexed hi t) ↔
      CorsonFamily M X τ I s t := by
  simp only [CorsonFamily, e.forall_image]
  refine and_congr (forall₂_congr fun i hv ↦ ?_) (and_congr (forall₂_congr fun x hx ↦ ?_)
    (forall₂_congr fun x hx ↦ forall₂_congr fun y hy ↦
      imp_congr (not_congr (e.label_eq hx hy)) <| exists_congr fun i ↦
        and_congr_right fun hv ↦ ?_))
  · have ha := e.indexed_part hi hs hv
    have hb := e.indexed_part hi ht hv
    rw [e.indexed_apply hi hs hv, e.indexed_apply hi ht hv, e.complement_open h ha,
      e.mem_family h hb, e.image_subset ha hb]
  · refine exists_congr fun J ↦ and_congr_right' <| and_congr_right' <|
      forall₂_congr fun i hv ↦ ?_
    rw [e.indexed_apply hi ht hv, e.label_part hx (e.indexed_part hi ht hv)]
  · have ha := e.indexed_part hi hs hv
    have hb := e.indexed_part hi ht hv
    simp only [e.indexed_apply hi hs hv, e.indexed_apply hi ht hv, e.label_part hx ha,
      e.label_part hy ha, e.label_part hx hb, e.label_part hy hb]

theorem corson : HasCorsonFamily M (e.image X) (e.family τ) ↔ HasCorsonFamily M X τ := by
  refine exists_congr fun I ↦ and_congr_right fun hi ↦ (e.exists_indexed hi).trans <|
    exists_congr fun s ↦ and_congr_right fun hs ↦ (e.exists_indexed hi).trans <|
      exists_congr fun t ↦ and_congr_right fun ht ↦ e.corsonFamily h hi hs ht

end TopologyByExample.Forcing.Relabel
