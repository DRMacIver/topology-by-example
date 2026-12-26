/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureIteration.Link

/-!
# Definability of the final tree in a prefix extension

For a nice name, the generic filter and the canonical name of a node
suffice to test membership of that node. This gives a graph in the
intermediate extension for the map from the quotient to the trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

variable {G : Set ZFSet.{u}} {P : ForcingPoset M.carrier} {a x : ZFSet.{u}}

/-- Membership test for a nice name in terms of the filter as a set. -/
theorem mem_val_nice (ho : P.one = ∅) (hG : IsGeneric P G)
    (ha : a ∈ laverNiceB M.carrier P.P P.le) :
    x ∈ val G a ↔ ∃ u ∈ genericSet P G, ZFSet.pair (check ∅ x) u ∈ a := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  constructor
  · intro h
    obtain ⟨c, u, hu, hug, he⟩ := mem_val.mp h
    have hc := (ZFSet.pair_mem_prod.mp (((mem_laverNiceB P.P_mem).mp ha).2.1 hu)).1
    obtain ⟨t, -, rfl⟩ := mem_finSeqsCkImg.mp hc
    rw [val_check h0] at he
    exact ⟨u, (mem_genericSet hG.subset).mpr hug, he ▸ hu⟩
  rintro ⟨u, hug, hu⟩
  exact mem_val.mpr ⟨_, _, hu, (mem_genericSet hG.subset).mp hug, val_check h0 x⟩

namespace Link

variable {I : C.Iter f (insert j j)} (L : Link I m U X)
include L

/-- The map reading the final tree has a definable graph in the prefix extension. -/
theorem graph (hG : IsGeneric I.prev.poset G) : Definable2 (M.extend _ hG).carrier
    (fun p t ↦ p ∈ (remaining I hG).P ∧ t = lastTree G X j p) := by
  let V := (M.extend _ hG).carrier
  have h : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hP := (remaining I hG).P_mem
  have hF : genericSet I.prev.poset G ∈ V := genericSet_mem_genericExtension _ hG.toIsFilter
  have hj := h I.prev.mem
  have hX := h L.table.mem
  have hS := finSeqs_mem_of_mem (omega_mem (M := V))
  have hck : Definable2 V (fun y x ↦ y = check ∅ x) :=
    ((definable2_check (M := V) (empty_mem V)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ V, check ∅ x ∈ V := fun _ hx ↦ check_mem (empty_mem _) hx
  have hd : Definable2 V (fun p t ↦ p ∈ (remaining I hG).P ∧
      (j ∉ dom p → t = finSeqs ZFSet.omega) ∧
      (j ∈ dom p → ∀ x ∈ V, x ∈ t ↔ ∃ u ∈ genericSet I.prev.poset G,
        ZFSet.pair (check ∅ x) u ∈ apply X (apply p j))) := by
    zfdef [hck, hcm, apply_def (V := V), apply_internal (V := V)]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ ?_
  by_cases hmem : j ∈ dom (ρ 0)
  · have hp' := ((I.mem_quotient I.prev hG).mp hp).1
    have hn := apply_mem_codomain L.table.indexes.1 (hp'.entry hmem)
    have hv := (L.table.name (hp'.entry hmem)).value hG
    rw [lastTree_of_mem hmem, internal_ext (hρ 1) hv]
    refine ⟨fun h x hx ↦ (h.2 hmem x hx).trans (mem_val_nice rfl hG hn).symm,
      fun h ↦ ⟨fun hn ↦ (hn hmem).elim, fun _ x hx ↦ (h x hx).trans (mem_val_nice rfl hG hn)⟩⟩
  rw [lastTree_of_notMem hmem]
  exact ⟨fun h ↦ h.1 hmem, fun h ↦ ⟨fun _ ↦ h, fun hm ↦ (hmem hm).elim⟩⟩

end Link

end Plan

end TopologyByExample.Forcing.CaptureIteration
