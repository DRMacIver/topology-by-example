/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreePoints.IterandPoset
public import TopologyByExample.Forcing.PointChains.Copies
import TopologyByExample.Forcing.FreePoints.Ideal

/-!
# Orders for individual point families

For a family without an uncountable free subset, use the singleton index
set to obtain an order with small conditions and a canonical decoding.
The generic extension contains an uncountable free subset of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration NamedOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ T F : ZFSet.{u}}

theorem sec_prod {W : ZFSet.{u}} (h : T ⊆ powersetIn V W) :
    sec V W (ZFSet.prod {∅} T) ∅ = T := by
  ext t
  rw [sec, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_right (ZFSet.mem_singleton.mpr rfl)]
  exact and_iff_right_of_imp fun ht ↦ h ht

/-- Under CH the order for one point family has a copy on pairs from
any sufficiently large set `κ`. -/
theorem exists_order (hCH : CHIn V) (hκ : κ ∈ V)
    (hpair : ∀ a ∈ κ, ∀ b ∈ κ, ZFSet.pair a b ∈ κ)
    (hpw : HasInjectionIn V (powersetIn V (aleph1In V)) κ)
    (hT : T ∈ V) (hF : F ∈ V) (hf : IsPointFamilyIn V T F)
    (hno : ∀ D ∈ V, D ⊆ T → IsFreeIn D → IsCountableIn V D) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs κ) r),
      ∃ A : Diagram (orderPoset (pairs_mem hκ) hr ho), A.points = T := by
  have ht : T ⊆ rlsq V := fun t h ↦
    (mem_powersetIn natPairs_mem).mpr ⟨trans hT h, hf.subset t h⟩
  have hc : F ⊆ realsIn V := fun A h ↦
    (mem_powersetIn omega_mem).mpr ⟨trans hF h, hf.subset_omega A h⟩
  have hx : ({∅} : ZFSet.{u}) ∈ V := singleton_mem (empty_mem V)
  have hs {a b c : ZFSet.{u}} (h : a ⊆ b) : ZFSet.prod c a ⊆ ZFSet.prod c b := by
    intro z hz
    obtain ⟨x, h₁, y, h₂, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h h₂⟩
  have h : Fams V {∅} (ZFSet.prod {∅} T) (ZFSet.prod {∅} F) := by
    refine ⟨hx, prod_mem hx hT, hs ht, prod_mem hx hF, fun ξ hξ ↦ ?_,
      fun _ h _ h' _ _ ↦ (ZFSet.mem_singleton.mp h).trans (ZFSet.mem_singleton.mp h').symm⟩
    rwa [ZFSet.mem_singleton.mp hξ, sec_prod ht, sec_prod hc]
  obtain ⟨J, hJ⟩ := h.exists_maxIdeal
  have S : Single V {∅} (ZFSet.prod {∅} T) (ZFSet.prod {∅} F) J ∅ :=
    ⟨⟨h, hJ⟩, rfl, by rw [sec_prod ht]; exact hno⟩
  have hi := FreeCopy.code_inject_of_small hCH hκ hpair hpw S.toSetting
    (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ PartitionForcing.small_empty) (hs hc)
  obtain ⟨s, hs, L⟩ := FreeCopy.exists_lists_of_size hκ (code_mem S.poset) hi
  have hP : (orderPoset (pairs_mem hκ) (codedOrder_mem hκ hs) L.isOrderOn).P = coded s κ := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      S.poset.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  exact ⟨_, codedOrder_mem hκ hs, L.isOrderOn,
    ⟨_, _, _, κ, s, S, hκ, hs, L, hP, L.isCopy hκ hs⟩, sec_prod ht⟩

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier}

/-- The coded order adds a free subset of its designated family. -/
theorem Diagram.exists_free (A : Diagram Q) {H} (hH : IsGeneric Q H) :
    ∃ D ∈ (N.extend Q hH).carrier, D ⊆ A.points ∧
      ¬ IsCountableIn (N.extend Q hH).carrier D ∧ IsFreeIn D := by
  obtain ⟨H', hH', he⟩ := A.copy.exists_extend hH
  obtain ⟨D, hD, hs, hc, hf⟩ := A.single.toSetting.exists_free hH' A.single.mem
  have key {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
      (e : W = W') (h : ¬ IsCountableIn W D) : ¬ IsCountableIn W' D := e ▸ h
  exact ⟨D, he ▸ hD, hs, key he hc, hf⟩

end TopologyByExample.Forcing.PointProduct.Single
