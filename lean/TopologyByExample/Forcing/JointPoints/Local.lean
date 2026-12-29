/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Maps

/-!
# Local choices in an elementary submodel

At a point of a subspace in the elementary submodel we need a relatively
small patch from the submodel inside an arbitrary neighbourhood. We also
choose a small cover of the points where a promise loses positivity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K θ T v F W U P x : ZFSet.{u}}

namespace Context

variable (M : Context V I J θ K)
include M

theorem diff (ht : T ∈ K) (hf : F ∈ K) : T \ F ∈ K := by
  have he : T \ F = ZFSet.sep (fun x ↦ x ∉ F) T := ZFSet.ext fun _ ↦
    by simp
  rw [he]
  exact sep_mem_model M.toModel ht (.not (.mem (.var M.nonempty 0) (.const hf)))

theorem local_patch (S : System V I) (hv : v ∈ finSubsetsIn V I) (hvk : v ∈ K)
    (ht : T ∈ K) (hs : T ⊆ tuples V I) (hx : x ∈ T) (hxk : x ∈ K)
    (hu : U ∈ opens V I v) (hxu : x ∈ U) :
    ∃ W ∈ K, W ∈ opens V I v ∧ (∃ y ∈ K, y ∈ T ∧ y ∈ W) ∧
      ∀ y ∈ T, y ∈ closure V I v W → y ∈ U := by
  have hO := M.opens_model hv hvk
  have hB := basis_mem S.mem
  have hne := M.nonempty
  obtain ⟨D, hd, hd', he⟩ := S.localFamily hv (M.trans ht) (subset_closure hs hx)
  obtain ⟨hd, ho, hc⟩ := (mem_ctbl (M.trans hO)).mp hd
  have hb := (mem_ctbl hB).mpr (And.intro hd (And.intro
    (show D ⊆ basis V I from fun _ h ↦ (mem_basis S.mem).mpr ⟨v, hv, ho h⟩) hc))
  obtain ⟨E, hek, he, heo, he', hes⟩ := witness M.toModel M.families
    (R := fun E ↦ (∀ W ∈ E, W ∈ opens V I v) ∧ (∀ W ∈ E, ∃ y ∈ T, y ∈ W) ∧
      ∀ B ∈ opens V I v, x ∈ B → ∃ W ∈ E, ∀ y ∈ T, y ∈ closure V I v W → y ∈ B)
    (by have hX := M.points; simp only [mem_closure]; bdef hne)
    ⟨D, hb, fun _ h ↦ ho h, hd', he⟩
  obtain ⟨W, hw, h⟩ := hes U hu hxu
  have hwk := M.countable_subset hek ((mem_ctbl hB).mp he).2.2 hw
  exact ⟨W, hwk, heo _ hw, witness M.toModel ht (R := fun y ↦ y ∈ W)
    (by bdef hne) (he' W hw), h⟩

theorem small_support (H : Ideal V I J) (hw : W ∈ J) (hk : W ∈ K) :
    ∃ v ∈ K, v ∈ finSubsetsIn V I ∧ W ∈ opens V I v := by
  obtain ⟨v, hv, ho⟩ := (mem_basis H.mem).mp (H.sub hw)
  obtain ⟨v, hk, hv, ho⟩ := witness M.toModel M.finite (R := fun v ↦ OpenAt V I v W)
    (M.b_openAt (.var M.nonempty 0) (.const hk)) ⟨v, hv, (openAt_iff H.mem hv).mpr ho⟩
  exact ⟨v, hk, hv, (openAt_iff H.mem hv).mp ho⟩

theorem cover_bad (H : Ideal V I J) (hp : Promises V I J v P) (hk : P ∈ K) :
    ∃ W ∈ K, W ∈ J ∧ bad V I J P ⊆ W := by
  have hne := M.nonempty
  have hj := M.ideal
  have hX := M.points
  obtain ⟨W, hw, hb⟩ := H.covers_bad hp
  obtain ⟨Z, hk, hj, hz⟩ := witness M.toModel M.ideal (R := fun Z ↦
    ∀ x ∈ tuples V I, ∀ U ∈ J, U = ZFSet.sUnion (through P x) → x ∈ Z)
    (by simp only [eq_union_through_iff, ZFSet.subset_def]; bdef hne)
    ⟨W, hw, fun _ hx _ hu he ↦ hb (mem_bad.mpr ⟨hx, he ▸ hu⟩)⟩
  exact ⟨Z, hk, hj, fun _ h ↦ hz _ (mem_bad.mp h).1 _ (mem_bad.mp h).2 rfl⟩

end Context

end TopologyByExample.Forcing.CompactPoints.Joint
