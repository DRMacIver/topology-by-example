/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Branches
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Projection to the height of a countable elementary submodel

The projection separates any two members of the submodel. In particular, a perfect closed
set belonging to the submodel has a perfect projection. Every basic open set meeting that
projection yields two different witnesses by elementarity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows PPointLimit

/-- The points of a set satisfying a finite assignment. -/
def slice (D U : ZFSet.{u}) := ZFSet.sep (fun x ↦ Hits x U) D

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D K θ U a b x y : ZFSet.{u}}

theorem mem_slice : x ∈ slice D U ↔ x ∈ D ∧ Hits x U := ZFSet.mem_sep

theorem slice_mem (hd : D ∈ V) (hU : U ∈ V) : slice D U ∈ V :=
  sep_mem_of_definable (by zfdef) hd

theorem hits_iff_bit (h : U ∈ basic V a) :
    Hits x U ↔ ∀ i ∈ fst U, i ∈ x ↔ i ∈ snd U := by
  constructor
  · intro hu i hi
    change x ∩ fst U = snd U at hu
    rw [← hu, ZFSet.mem_inter, and_iff_left hi]
  · intro hu
    ext i
    rw [ZFSet.mem_inter]
    exact ⟨fun hi ↦ (hu i hi.2).mp hi.1, fun hi ↦
      ⟨(hu i ((mem_basic h).2.2 hi)).mpr hi, (mem_basic h).2.2 hi⟩⟩

theorem Closed.slice (h : Closed V a D) (ha : a ∈ V) (hU : U ∈ basic V a) :
    Closed V a (slice D U) := by
  refine ⟨fun _ hx ↦ h.1 (mem_slice.mp hx).1, ?_⟩
  intro x hx hh
  refine mem_slice.mpr ⟨h.2 x hx ?_, ?_⟩
  · intro W hw hw'
    obtain ⟨y, hy, hy'⟩ := hh W hw hw'
    exact ⟨y, (mem_slice.mp hy).1, hy'⟩
  obtain ⟨y, hy, hy'⟩ := hh _ (hood_mem ha (mem_basic hU).2.1) hits_self
  exact (mem_slice.mp hy).2.congr fun i hi ↦ (hits_hood.mp hy' i hi).symm

theorem Perfect.slice (h : Perfect V a D) (ha : a ∈ V) (hU : U ∈ basic V a)
    (hu : ∃ x ∈ D, Hits x U) : Perfect V a (slice D U) := by
  obtain ⟨x, hx, hu⟩ := hu
  refine ⟨h.1.slice ha hU, ⟨x, mem_slice.mpr ⟨hx, hu⟩⟩, ?_⟩
  intro z hz W hW hw
  obtain ⟨hz, hu⟩ := mem_slice.mp hz
  have hv := union_mem_finSubsetsIn ha (mem_basic hU).2.1 (mem_basic hW).2.1
  obtain ⟨y, hy, hn, hy'⟩ := h.2.2 z hz _ (hood_mem ha hv) hits_self
  exact ⟨y, mem_slice.mpr ⟨hy, hu.of_hood (fun _ hi ↦ ZFSet.mem_union.mpr (.inl hi)) hy'⟩, hn,
    hw.of_hood (fun _ hi ↦ ZFSet.mem_union.mpr (.inr hi)) hy'⟩

theorem basic_mem_model (h : Model V θ K) (hx : x ∈ K) (hu : U ∈ basic V (Model.height V K)) :
    fst U ∈ K ∧ snd U ∈ K ∧ U ∈ K := by
  have hm := trans aleph1In_mem h.height_mem
  have hf := basic_support hm hu
  have hg := (mem_basic hu).2
  have h₁ := h.finite_mem hx (finite_of_mem_finSubsetsIn hm hg.1)
    fun _ hi ↦ (ZFSet.mem_inter.mp (hf hi)).1
  have h₂ := h.finite_mem hx
    (finite_of_mem_finSubsetsIn hm (mem_finSubsetsIn_of_subset hm hg.1 hg.2))
    fun _ hi ↦ (ZFSet.mem_inter.mp (hf (hg.2 hi))).1
  exact ⟨h₁, h₂, (mem_basic hu).1.symm ▸ h.pair h₁ h₂⟩

theorem slice_model (h : Model V θ K) (hd : D ∈ K) (hu : U ∈ basic V (Model.height V K)) :
    slice D U ∈ K := by
  obtain ⟨h₁, h₂, _⟩ := basic_mem_model h hd hu
  exact h.sep hd (PureDelta0.ball 1 ((PureDelta0.mem 0 1).iff (.mem 0 3))) [fst U, snd U]
    (by simp [h₁, h₂]) fun _ _ ↦ (hits_iff_bit hu).symm

theorem cut_inj (h : Model V θ K) (hx : x ∈ K) (hy : y ∈ K) (hxs : x ⊆ aleph1In V)
    (hys : y ⊆ aleph1In V) (he : x ∩ Model.height V K = y ∩ Model.height V K) :
    x = y := by
  refine h.eq_of_forall_mem_iff hx hy fun i hi ↦ ?_
  have he' : i ∈ x ∩ Model.height V K ↔ i ∈ y ∩ Model.height V K := he ▸ Iff.rfl
  have e := ZFSet.mem_inter.symm.trans (he'.trans ZFSet.mem_inter)
  exact ⟨fun h ↦ (e.mp ⟨h, ZFSet.mem_inter.mpr ⟨hi, hxs h⟩⟩).1,
    fun h ↦ (e.mpr ⟨h, ZFSet.mem_inter.mpr ⟨hi, hys h⟩⟩).1⟩

theorem Perfect.project_height (h : Perfect V (aleph1In V) D) (hm : Model V θ K) (hd : D ∈ K) :
    Perfect V (Model.height V K) (project V (Model.height V K) D) := by
  have hdV := hm.trans hd
  have ha := trans aleph1In_mem hm.height_mem
  obtain ⟨x, hx⟩ := h.2.1
  refine ⟨closed_project h.1 hdV aleph1In_mem ha zfInter_subset_right,
    ⟨_, (mem_project ha hdV).mpr ⟨x, hx, rfl⟩⟩, ?_⟩
  intro t ht U hU hu
  obtain ⟨u, huD, heu⟩ := (mem_project ha hdV).mp ht
  have hs := basic_support ha hU
  obtain ⟨y, hyK, hy⟩ := hm.pick (slice_model hm hd hU)
    ⟨u, mem_slice.mpr ⟨huD, (inter_hits hs).mp (heu ▸ hu)⟩⟩
  obtain ⟨hyd, hyu⟩ := mem_slice.mp hy
  by_cases hyt : y ∩ Model.height V K = t
  · obtain ⟨z, hz, hn, hz'⟩ := h.2.2 y hyd U (basic_of_level hm.height_mem hU) hyu
    obtain ⟨v, hvK, hv, hn'⟩ := hm.witness (slice_model hm hd hU) (P := fun v ↦ v ≠ y)
      (PureDelta0.eq 0 1).not [y] (by simp [hyK]) (fun _ _ ↦ Iff.rfl)
      ⟨z, mem_slice.mpr ⟨hz, hz'⟩, hn⟩
    obtain ⟨hv, hv'⟩ := mem_slice.mp hv
    have hs' (x) (hx : x ∈ D) := ((mem_powersetIn aleph1In_mem).mp (h.1.1 hx)).2
    exact ⟨_, (mem_project ha hdV).mpr ⟨v, hv, rfl⟩, fun e ↦
      hn' (cut_inj hm hvK hyK (hs' _ hv) (hs' _ hyd) (e.trans hyt.symm)),
      (inter_hits hs).mpr hv'⟩
  exact ⟨_, (mem_project ha hdV).mpr ⟨y, hyd, rfl⟩, hyt, (inter_hits hs).mpr hyu⟩

theorem Perfect.exists_project (h : Perfect V (aleph1In V) D) (hd : D ∈ V) :
    ∃ a ∈ aleph1In V, Perfect V a (project V a D) := by
  obtain ⟨_, _, hm, hs⟩ := exists_model (singleton_mem hd) (isCountableIn_singleton hd)
  exact ⟨_, hm.height_mem, h.project_height hm (hs (ZFSet.mem_singleton.mpr rfl))⟩

end TopologyByExample.Forcing.SplittingLimit
