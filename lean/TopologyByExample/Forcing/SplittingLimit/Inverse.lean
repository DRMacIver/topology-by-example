/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Absoluteness
import TopologyByExample.Forcing.SplittingLimit.Capture
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Pulling back a good trace

At a successor step the new trace is the inverse image of a trace on the iterand, via a
relation belonging to the extended submodel. Compose that relation with each test matrix.
Reflection of a witness to the submodel gives a bit of the original trace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit PartitionTight

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {H J K N R X Y E g h θ a i j : ZFSet.{u}}

private theorem compose (hm : Model W θ N) (hx : X ∈ N) (hy : Y ∈ N) (he : E ∈ N) (hr : R ∈ N) :
    ∃ R' ∈ N, ∀ y ∈ Y, ∀ i ∈ aleph1In W, ∀ j ∈ aleph1In W,
      ZFSet.pair y (ZFSet.pair i j) ∈ R' ↔
        ∃ x ∈ X, ZFSet.pair x y ∈ E ∧ ZFSet.pair x (ZFSet.pair i j) ∈ R := by
  have ho := hm.aleph1 hx
  have hp := hm.prod_mem ho ho
  have hne : ∃ x, x ∈ N := ⟨_, hx⟩
  have hz := sep_mem_model hm (hm.prod_mem hy hp)
    (R := fun z ↦ ∃ y ∈ Y, ∃ t ∈ ZFSet.prod (aleph1In W) (aleph1In W),
      z = ZFSet.pair y t ∧ ∃ x ∈ X, ZFSet.pair x y ∈ E ∧ ZFSet.pair x t ∈ R) (by bdef hne)
  refine ⟨_, hz, ?_⟩
  intro y hy i hi j hj
  have ht := ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hy, ht⟩)]
  refine ⟨?_, fun h ↦ ⟨y, hy, _, ht, rfl, h⟩⟩
  rintro ⟨y', _, t, _, hh, hp⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hh
  exact hp

/-- The trace on the ground conditions pulled back from the next stage passes every test. -/
theorem Good.inverse (hh : Good W H J N h)
    (e : Extension V W) (hJ : J ∈ V) (hk : K ∈ V) (hg : g ∈ V)
    (hm : Model W θ N) (hkn : K ⊆ N) (hδ : Model.height W N = Model.height V K)
    (hx : X ∈ K) (hy : Y ∈ N) (he : E ∈ N) (hs : ∀ y ∈ h, y ∈ N ∧ y ∈ Y)
    (hback : ∀ x ∈ X, x ∈ N → x ∈ K)
    (hpre : ∀ x, x ∈ g ↔ x ∈ K ∧ x ∈ X ∧ ∃ y ∈ h, ZFSet.pair x y ∈ E) :
    Good V H J K g := by
  intro R hr
  have hx' := hkn hx
  have hr' := hkn hr
  obtain ⟨R', hr'N, hr'e⟩ := compose hm hx' hy he hr'
  have hne : ∃ x, x ∈ N := ⟨_, hx'⟩
  refine (e.tested hJ (inter_mem hk aleph1In_mem) hg (trans hk hr)).mp ?_
  change Tested W H J (Model.height V K) g R
  rw [← hδ]
  refine (hh R' hr'N).congr ?_ (subset_height hm hx' ZFSet.omega_zero)
  intro i hi j hj
  obtain ⟨hi, hio⟩ := ZFSet.mem_inter.mp hi
  obtain ⟨hj, hjo⟩ := ZFSet.mem_inter.mp hj
  constructor
  · rintro ⟨y, hyh, hyR⟩
    have hy' := (hs _ hyh).1
    have hw := (hr'e _ (hs _ hyh).2 _ hio _ hjo).mp hyR
    have hd := sep_mem_model hm hx' (R := fun x ↦
      ZFSet.pair x y ∈ E ∧ ZFSet.pair x (ZFSet.pair i j) ∈ R) (by bdef hne)
    obtain ⟨x, hxn, hxd⟩ := hm.pick hd (by
      obtain ⟨x, hxx, hh⟩ := hw
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hxx, hh⟩⟩)
    obtain ⟨hxx, hxy, hxr⟩ := ZFSet.mem_sep.mp hxd
    exact ⟨x, (hpre x).mpr ⟨hback _ hxx hxn, hxx, y, hyh, hxy⟩, hxr⟩
  · rintro ⟨x, hxg, hxr⟩
    obtain ⟨-, hxx, y, hyh, hxy⟩ := (hpre x).mp hxg
    exact ⟨y, hyh, (hr'e _ (hs _ hyh).2 _ hio _ hjo).mpr ⟨x, hxx, hxy, hxr⟩⟩

end TopologyByExample.Forcing.SplittingLimit
