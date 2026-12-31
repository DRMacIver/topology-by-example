/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Height
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Supports at successor heights

Take the set of pairs of a coordinate and the support of a tree node ending
there. Pull the increasing numbering of the tree back along this representation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel

/-- The support of a node through the last coordinate of its domain. -/
def Prefix (ξ X t : ZFSet.{u}) : Prop :=
  dom t = insert ξ ξ ∧ X ⊆ dom t ∧ ∀ i ∈ dom t, i ∈ X ↔ ZFSet.pair i (zfNat 1) ∈ t

/-- The ground set of all successor nodes, expressed as tagged supports. -/
def nodes (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ X ↦ ∃ t ∈ T, Prefix ξ X t) (aleph1In V) (powersetIn V (aleph1In V))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e t ξ X : ZFSet.{u}}

theorem nodes_mem (ht : T ∈ V) : nodes V T ∈ V := by
  have h1 := zfNat_mem (M := V) 1
  exact pairSep_mem (by unfold Prefix; zfdef) aleph1In_mem (powersetIn_mem aleph1In_mem)

theorem Prefix.support (h : Prefix ξ X t) :
    X = ZFSet.sep (fun i ↦ ZFSet.pair i (zfNat 1) ∈ t) (dom t) := by
  refine ZFSet.ext fun i ↦ ?_
  rw [ZFSet.mem_sep]
  exact ⟨fun hi ↦ ⟨h.2.1 hi, (h.2.2 _ (h.2.1 hi)).mp hi⟩, fun hi ↦ (h.2.2 _ hi.1).mpr hi.2⟩

theorem Prefix.pair_mem (h : Prefix ξ X t) (hT : T ∈ V) (ht : t ∈ T) (hξ : ξ ∈ aleph1In V) :
    ZFSet.pair ξ X ∈ nodes V T := by
  have hv := trans hT ht
  have h1 := zfNat_mem (M := V) 1
  have hx : X ∈ V := h.support.symm ▸ sep_mem_of_definable (by zfdef) (dom_mem hv)
  have hd : dom t ∈ aleph1In V := h.1.symm ▸ succ_mem_aleph1 hξ
  exact pair_mem_pairSep.mpr ⟨hξ, (mem_powersetIn aleph1In_mem).mpr
    ⟨hx, fun _ hi ↦ isOrdinal_aleph1In.isTransitive _ hd (h.2.1 hi)⟩, t, ht, h⟩

theorem Codes.exists_numbering (h : Codes V T c e) :
    ∃ j ∈ V, IsInjection (nodes V T) (aleph1In V) j ∧
      ∀ {ξ X η Y}, ZFSet.pair ξ X ∈ nodes V T → ZFSet.pair η Y ∈ nodes V T → ξ ∈ η →
        apply j (ZFSet.pair ξ X) ∈ apply j (ZFSet.pair η Y) := by
  obtain ⟨r, hr, hi, hm⟩ := h.exists_height_injection
  have hT := h.mem
  have hw := aleph1In_mem (M := V)
  have hp := powersetIn_mem hw
  have h1 := zfNat_mem (M := V) 1
  let P (u i : ZFSet.{u}) := ∃ ξ ∈ aleph1In V, ∃ X ∈ powersetIn V (aleph1In V),
    ∃ t ∈ T, u = ZFSet.pair ξ X ∧ Prefix ξ X t ∧ i = apply r t
  have hs (u) (hu : u ∈ nodes V T) : ∃ i ∈ aleph1In V, P u i := by
    obtain ⟨ξ, hξ, X, hx, rfl, t, ht, hd⟩ := ZFSet.mem_pairSep.mp hu
    exact ⟨_, apply_mem_codomain hi.1 ht, ξ, hξ, X, hx, t, ht, rfl, hd, rfl⟩
  obtain ⟨j, hj, hf, hh⟩ := exists_selector_of_definable (nodes_mem hT) hw
    (P := P) (by unfold P Prefix; zfdef) hs
  refine ⟨_, hj, isInjection_of_apply_inj hf ?_, ?_⟩
  · intro u hu v hv huv
    obtain ⟨ξ, -, X, -, s, hs, rfl, hx, he⟩ := hh u hu
    obtain ⟨η, -, Y, -, t, ht, rfl, hy, he'⟩ := hh v hv
    obtain rfl := hi.apply_inj hs ht (he.symm.trans (huv.trans he'))
    rw [hx.support, hy.support, eq_of_insert_self_eq (hx.1.symm.trans hy.1)]
  intro ξ X η Y hu hv hξη
  obtain ⟨ξ', hξ, X', -, s, hs, heq, hx, he⟩ := hh _ hu
  obtain ⟨η', hη, Y', -, t, ht, heq', hy, he'⟩ := hh _ hv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
  rw [he, he']
  apply hm s hs t ht
  rw [hx.1, hy.1]
  have ho := isOrdinal_aleph1In.mem hη
  refine (ZFSet.isOrdinal_succ (ho.mem hξη)).mem_of_subset_of_mem (ZFSet.isOrdinal_succ ho)
    (fun i hi ↦ ?_) (ZFSet.mem_insert _ _)
  exact (ZFSet.mem_insert_iff.mp hi).elim (fun h ↦ h.symm ▸ hξη) (fun h ↦ ho.isTransitive _ hξη h)

end TopologyByExample.Forcing.OrbitTree
