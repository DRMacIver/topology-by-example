/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Issue
public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Boundedness of bad rows for the product with a Souslin tree

Apply the Souslin antichain bound to the dense open set of nodes
beyond which there are no bad rows. The same argument applies to
ordinary dense sets and to dense markings below a condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PartitionForcing

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {E : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- All sufficiently high tests on one pattern can be met. -/
theorem good_above (ht : IsBinarySouslinTreeIn V D.T)
    (hr : D.Request R) (hu : u ∈ D.U) (hp : p ∈ D.forcing.poset.P) :
    ∃ α ∈ aleph1In V, ∀ d ∈ D.T, α ⊆ dom d → ∀ z ∈ D.toScheme.sets,
      ZFSet.pair u (ZFSet.pair d z) ∈ D.rules → D.Good R p d z := by
  let P (x : ZFSet.{u}) := ∀ d ∈ D.T, x ⊆ d → ∀ z ∈ D.toScheme.sets,
    ZFSet.pair d z ∉ D.bad R u p
  have hT := D.tree
  have hs := D.toScheme.sets_mem
  have hb := trans D.families_mem (D.bad_mem hr hu hp)
  have hd : Definable1 V P := by unfold P; zfdef
  have hm (x) (_hx : x ∈ D.T) (y) (_hy : y ∈ D.T) (hxy : x ⊆ y) (hx : P x) : P y :=
    fun d hdy h ↦ hx d hdy (fun _ hz ↦ h (hxy hz))
  have he (x) (hx : x ∈ D.T) : ∃ y ∈ D.T, x ⊆ y ∧ P y := by
    by_contra! hn
    apply D.nowhere hr hu hp hx
    intro y hy hxy
    have h := hn y hy hxy
    unfold P at h
    push Not at h
    exact h
  obtain ⟨α, hα, h⟩ := ht.exists_level D.tree hd hm he
  refine ⟨_, hα, fun d hd hαd z hz hrule ↦ ?_⟩
  by_contra hn
  exact h d hd hαd d hd (fun _ h ↦ h) z hz
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hz⟩, hrule, d, hd, z, hz, rfl, hn⟩)

/-- An ordinary dense set ignores the reading node. -/
theorem dense_request (he : E ∈ V) (hd : D.forcing.poset.IsDense E) :
    D.Request (fun _ q ↦ q ∈ E) := by
  refine ⟨by zfdef, fun _ _ _ _ _ _ _ h ↦ h, ?_⟩
  intro p hp x hx
  obtain ⟨q, hq, hqp⟩ := hd p hp
  exact ⟨_, hqp, x, hx, fun _ h ↦ h, hq⟩

/-- A marking below p defines a request on the whole product. -/
theorem mark_request (hm : Marks D.forcing.poset p D.T E) (hp : p ∈ D.forcing.poset.P) :
    D.Request (MarkAt D.forcing p E) := by
  have hs := D.forcing.poset.P_mem
  have hv := trans hs hp
  have hE := hm.mem
  refine ⟨?_, ?_, ?_⟩
  · unfold MarkAt
    zfdef
  · intro x _ y hy hxy q _ h r hr hpr hqr
    exact hm.up _ x y hy (h r hr hpr hqr) hxy
  intro q hq x hx
  by_cases he : ∃ r, D.forcing.poset.Le r q ∧ D.forcing.poset.Le r p
  · obtain ⟨r, hrq, hrp⟩ := he
    obtain ⟨s, hsr, y, hy, hxy, hsy⟩ := hm.dense _ hrp _ hx
    exact ⟨s, hsr.trans hrq, y, hy, hxy, fun t ht _ hst ↦
      hm.down _ _ y hsy (D.forcing.le_iff.mpr ⟨ht, hsr.mem_left, hst⟩)⟩
  refine ⟨q, D.forcing.poset.le_refl q hq, x, hx, fun _ h ↦ h, fun r hr hpr hqr ↦ ?_⟩
  exact (he ⟨r, D.forcing.le_iff.mpr ⟨hr, hq, hqr⟩,
    D.forcing.le_iff.mpr ⟨hr, hp, hpr⟩⟩).elim

end Table

end TopologyByExample.Forcing.TreePromises
