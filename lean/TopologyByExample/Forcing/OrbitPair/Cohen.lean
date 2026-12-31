/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Basic
public import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Keeping the first coordinate after Cohen forcing

The numbered order is ccc after adding a Cohen real. The finite changes of bits
are absolute, and a generic set over the larger model is still generic over the
ground model. Thus the same tables read and translate the new generic branches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitPair

open TransitiveModel OrbitTree

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {R D π X z j : ZFSet.{u}}

/-- The presentation of the first coordinate as a forcing poset. -/
@[expose] noncomputable def first (h : Start V R D π X z j) : ForcingPoset V where
  P := aleph1In V
  le := R
  one := ∅
  P_mem := aleph1In_mem
  le_mem := h.mem
  one_mem := empty_mem V
  one_mem_P := omega_subset_aleph1In ZFSet.omega_zero
  le_subset := h.sub
  le_refl := h.order.refl
  le_trans := fun {_ _ _} h₁ h₂ ↦ h.order.trans _ (ZFSet.pair_mem_prod.mp (h.sub h₁)).1
    _ (ZFSet.pair_mem_prod.mp (h.sub h₁)).2 _ (ZFSet.pair_mem_prod.mp (h.sub h₂)).2 h₁ h₂
  le_one := h.order.top

theorem first_hasCCC (h : Start V R D π X z j) : HasCCC V (first h) :=
  fun A hA ha ↦ h.order.countable A hA ha.1 ha.2

/-- Only the ccc of the order has to be preserved in an extension. -/
theorem start_of_ccc (h : Start V R D π X z j) (hs : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (hc : HasCCC W ((first h).lift hs)) : Start W R D π X z j := by
  have hf := finSubsetsIn_eq_of_subset hs aleph1In_mem
  have hg {F} (hF : Hechler.IsGenericSet W (aleph1In V) R F) :
      Hechler.IsGenericSet V (aleph1In V) R F :=
    ⟨hF.sub, hF.zero, hF.up, hF.dir, fun D hd ↦ hF.meets D (hs hd)⟩
  refine ⟨hs h.mem, ho.symm ▸ h.sub, ?_, hs h.table, hs h.action, ?_, ?_, ?_, ?_, ?_, ?_,
    hs h.nodes, hs h.labels, isInjection_of_subset h.label ?_, hs h.numbers, ho.symm ▸ h.num,
    h.num_mono, ?_, ?_⟩
  · refine ⟨ho.symm ▸ h.order.refl, ho.symm ▸ h.order.top, ho.symm ▸ h.order.trans, ?_⟩
    rw [ho]
    exact fun A hA ha hx ↦ hc A hA ⟨ha, hx⟩
  · rw [ho, hf]
    exact h.func
  · rw [ho, hf]
    exact h.top
  · rw [ho]
    exact h.id
  · rw [ho, hf]
    exact h.mul
  · rw [ho, hf]
    exact h.order_iff
  · rw [ho]
    exact h.fixed
  · intro x hx
    obtain ⟨hx, hx'⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨hs hx, hx'⟩
  · rw [ho, hf]
    exact fun {_} hF {_} hδ {_} hξ ↦ h.node_mem (hg hF) hδ hξ
  · rw [ho, hf]
    exact fun {_} hδ {_ _} hF hG ↦ h.branch_flip hδ (hg hF) (hg hG)

/-- The same branch, labels, and symmetries can be used over a Cohen extension. -/
theorem start_cohen {M : CTM.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (zfNat 1) (trans omega_mem (zfNat_mem_omega 1))) G)
    (h : Start M.carrier R D π X z j) : Start (M.extend _ hG).carrier R D π X z j :=
  start_of_ccc h (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq M _ (cohenPoset_hasCCC _) hG)
    (cohenPoset_preserves_hasCCC M _ hG _ (first_hasCCC h))

end TopologyByExample.Forcing.OrbitPair
