/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.LocalTests
public import TopologyByExample.Forcing.ProperModels.BigFamilyRows
import TopologyByExample.Forcing.CanjarIteration.Definable

/-!
# Bounding gives preservation on directed rows

Choose one point of the named set in each row. A ground-model slalom confines these points
to finite sets, so in each row we can take a common predecessor of all the possibilities.
The set of such predecessors is a local test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing.Different ProperPreservation RowHitting FilterMiller

/-- Any proper bounding poset preserves the closed sets for a family of directed rows. -/
theorem rowPreservingOn_directed {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : IsProperIn N.carrier Q) (hb : GivesBounding N Q) {e r : ZFSet.{u}}
    (he : e ∈ N.carrier) (hr : r ∈ N.carrier) (hd : DirectedRows e r) :
    RowPreservingOn N.carrier Q e r := by
  classical
  refine LocalTests.rowPreservingOn hQ (.of_generic he hr ?_) he hr
  intro G hG X hX hmX
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have heW := hsub he
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hωW := hsub hω
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun m i ↦
    i ∈ X ∧ ZFSet.pair m i ∈ e) hωW hωW (by zfdef) fun m hm ↦ by
      obtain ⟨i, hi, hmi⟩ := hmX.2 m hm
      exact ⟨i, hmX.1 hi, hi, hmi⟩
  obtain ⟨S, hS, hfS⟩ := hb G hG _ hω f hf hff
  have hSN := hS.mem
  let B := ZFSet.sep (fun i ↦ ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ZFSet.pair m j ∈ e → ZFSet.pair m j ∈ S → ZFSet.pair i j ∈ r) ZFSet.omega
  have hB : B ∈ N.carrier := sep_mem_of_definable (by zfdef) hω
  refine ⟨B, hB, ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩, fun i hi ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨hx, hex⟩ := hfs _ hm
    have hF := (hS.fin n).inter_of_left {x | ZFSet.pair (zfNat n) x ∈ e}
    obtain ⟨i, hi, hie, h⟩ := exists_common hd hm ⟨_, hmX.1 hx, hex⟩ hF.toFinset
      (fun x j ↦ ZFSet.pair j x ∈ r) fun x hx ↦ by
        obtain ⟨hxS, hxe⟩ := hF.mem_toFinset.mp hx
        exact ⟨x, (ZFSet.pair_mem_prod.mp (hS.sub hxS)).2, hxe, fun _ _ h ↦ h⟩
    obtain ⟨l, hl, hle, hli, -⟩ := hd.2 _ hm i hi i hi hie hie
    exact ⟨l, ZFSet.mem_sep.mpr ⟨hl, _, hm, fun j _ hje hjS ↦
      h j (hF.mem_toFinset.mpr ⟨hjS, hje⟩) l hl hli⟩, hle⟩
  · obtain ⟨-, m, hm, h⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨hx, hme⟩ := hfs m hm
    have hmf := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hm)
    exact ⟨_, hx, h _ (apply_mem_codomain hff hm) hme (hfS hmf)⟩

end TopologyByExample.Forcing.CreatureModel
