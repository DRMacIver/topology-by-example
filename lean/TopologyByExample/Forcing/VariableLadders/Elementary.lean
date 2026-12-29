/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Limit
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Finite assignments and countable elementary submodels

A countable assignment in a model is bounded by its height. For a
specified finite family of strips every finite assignment below that
height is in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K θ p J f X x β : ZFSet.{u}}

theorem lookup (hK : Model V θ K) (hf : f ∈ K) (hx : x ∈ K) : apply f x ∈ K := by
  have he : apply f x =
      ZFSet.sUnion (ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ f) (ZFSet.sUnion (ZFSet.sUnion f))) := by
    unfold apply
    congr 1
    ext y
    rw [ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right_of_imp (fun h ↦ mem_ran.mpr ⟨_, h⟩),
      and_iff_right_of_imp snd_mem_sUnion_sUnion]
  rw [he]
  exact hK.sUnion_mem (hK.section_mem (hK.sUnion_mem (hK.sUnion_mem hf)) hf hx)

theorem union_in_model (hK : Model V θ K) {s : ZFSet.{u}} (hp : p ∈ K) (hs : s ∈ K) :
    p ∪ s ∈ K :=
  elemSubmodel_union_mem hK.mem hK.regular hK.omega hK.elem.2.2 hp hs

theorem below_height (hK : Model V θ K) (hp : p ∈ K) (hn : IsCountableIn V p)
    (hs : p ⊆ entries V X) : p ⊆ ZFSet.prod (ZFSet.prod X (Model.height V K)) ZFSet.omega := by
  intro z hz
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  obtain ⟨c, hc, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  have h := hK.unpair (hK.unpair (hK.countable_subset hp hn hz)).1
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc,
    ZFSet.mem_inter.mpr ⟨h.2, hy⟩⟩, hv⟩

theorem marks_in_model (hK : Model V θ K) (hJ : J ⊆ K) (hx : x ∈ K)
    (hβ : β ⊆ Model.height V K) (hf : {z | z ∈ p}.Finite)
    (hp : p ⊆ ZFSet.prod (ZFSet.prod J β) ZFSet.omega) : p ∈ K := by
  refine hK.finite_mem hx hf fun z hz ↦ ?_
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hp hz)
  obtain ⟨c, hc, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  exact hK.pair (hK.pair (hJ hc) (ZFSet.mem_inter.mp (hβ hy)).1)
    (hK.countable_subset (hK.omega_mem hx) isCountableIn_omega hv)

theorem height_positive (hK : Model V θ K) (hx : x ∈ K) :
    (∅ : ZFSet.{u}) ∈ Model.height V K :=
  ZFSet.mem_inter.mpr ⟨hK.countable_subset (hK.omega_mem hx) isCountableIn_omega
    (zfNat_mem_omega 0), omega_subset_aleph1In (zfNat_mem_omega 0)⟩

end TopologyByExample.Forcing.VariableLadders
